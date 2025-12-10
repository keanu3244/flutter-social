import 'dart:async';

import 'package:drift/drift.dart' as drift;
import 'package:get/get.dart';

import '../core/http/request/im.dart' as req;
import '../core/http/request/user.dart' as user_req;
import '../core/logger/app_logger.dart';
import '../data/local/database/app_database.dart';
import '../data/local/database/im_local_data_source.dart';
import '../data/models/im_local_models.dart';
import '../data/models/im_models.dart' as im;
import '../data/repository/im_repository.dart';
import 'im_facade.dart';

/// 官方账号固定 UID
const int kOfficialAccountUid = 100000;

/// 官方账号 contactBusType
const int kOfficialAccountBusType = 100;

/// IM 全局服务
/// - 负责：
///   1) 一次性拉取并缓存全部会话列表
///   2) 维护全局总未读数（服务器返回 + 本地更新）
class ImService extends GetxService {
  static ImService get to => Get.isRegistered<ImService>()
      ? Get.find()
      : Get.put(ImService(), permanent: true);

  // 使用 getter 延迟获取，避免在构造时立即触发 Get.find 影响单测注入
  ImFacade get _facade => ImFacade.to;

  /// 会话列表（全量缓存）
  final RxList<im.ContactsData> conversations = <im.ContactsData>[].obs;

  /// 服务器返回的全局未读数
  final RxInt totalUnread = 0.obs;

  /// 是否正在拉取会话
  final RxBool isFetchingConversations = false.obs;

  StreamSubscription<List<LocalConversation>>? _conversationSub;

  @override
  void onInit() {
    super.onInit();
    _conversationSub = _facade.watchConversations().listen((
      List<LocalConversation> locals,
    ) {
      conversations.assignAll(
        locals.map((e) => e.toRemoteContactsData()).toList(growable: false),
      );
      totalUnread.value = locals.fold<int>(
        0,
        (sum, item) => sum + item.unreadCount,
      );
    });
  }

  @override
  void onClose() {
    _conversationSub?.cancel();
    super.onClose();
  }

  /// 拉取全部会话
  /// - 按分页协议循环，直至 has_more = 0
  /// - 默认每页 100 条，可按需调整
  Future<void> refreshConversations({int pageSize = 100}) async {
    if (isFetchingConversations.value) return;

    isFetchingConversations.value = true;
    try {
      int versionId = 0;
      int? lastBusType;
      bool hasMore = true;
      while (hasMore) {
        final ConversationSyncResult result = await _facade.syncConversations(
          pageSize: pageSize,
          versionId: versionId,
          direction: req.Direction.forward,
          lastBusType: lastBusType,
        );
        versionId = result.nextVersionId;
        lastBusType = result.nextBusType;
        hasMore = result.hasMore;
      }
      // 同步完成后，确保官方账号会话存在
      await _ensureOfficialAccountConversation();
      appLogger.logger.i('IM 会话同步完成');
    } catch (e, s) {
      appLogger.logger.e(
        '拉取会话列表失败: $e',
        error: e,
        stackTrace: s,
      );
      rethrow;
    } finally {
      isFetchingConversations.value = false;
    }
  }

  /// 确保官方账号会话存在
  /// 如果本地会话列表中没有官方账号（uid: 100000），则插入一条
  /// 获取资料失败时会进行重试，最多重试 3 次
  Future<void> _ensureOfficialAccountConversation({int retryCount = 0}) async {
    const int maxRetries = 3;
    final String officialContactKey = ImRepository.contactKeyFor(
      peerUid: kOfficialAccountUid,
    );

    // 检查本地是否已存在官方账号会话
    final bool exists = _facade.conversations.any(
      (item) =>
          item.peerUid == kOfficialAccountUid ||
          item.contactId == officialContactKey,
    );

    if (exists) {
      appLogger.logger.d('官方账号会话已存在，跳过插入');
      return;
    }

    // 先获取官方账号资料
    String? nick;
    String? portrait;
    try {
      final userInfo = await user_req.UserRequest.getUserInfo(kOfficialAccountUid);
      nick = userInfo.nick.trim();
      portrait = userInfo.portrait.trim();
      if (nick.isEmpty) nick = null;
      if (portrait.isEmpty) portrait = null;
    } catch (e, s) {
      appLogger.logger.w(
        '获取官方账号资料失败 (第 ${retryCount + 1} 次): $e',
        error: e,
        stackTrace: s,
      );
      // 获取失败时进行重试
      if (retryCount < maxRetries) {
        final delay = Duration(seconds: 2 << retryCount); // 指数退避: 2s, 4s, 8s
        appLogger.logger.d('将在 ${delay.inSeconds} 秒后重试获取官方账号资料');
        Future.delayed(delay, () => _ensureOfficialAccountConversation(retryCount: retryCount + 1));
      } else {
        appLogger.logger.e('获取官方账号资料失败，已达到最大重试次数 $maxRetries');
      }
      return;
    }

    // 插入官方账号会话（包含头像和昵称）
    final int now = DateTime.now().millisecondsSinceEpoch;
    final ConversationTableCompanion companion = ConversationTableCompanion(
      contactId: drift.Value(officialContactKey),
      peerUid: const drift.Value(kOfficialAccountUid),
      peerName: drift.Value(nick),
      peerAvatar: drift.Value(portrait),
      contactBusType: const drift.Value(kOfficialAccountBusType),
      isOfficial: const drift.Value(true),
      unreadCount: const drift.Value(0),
      unreadGiftCount: const drift.Value(0),
      localUpdatedAt: drift.Value(now),
    );

    final ImLocalDataSource local = Get.find<ImLocalDataSource>();
    await local.upsertConversations([companion]);
    appLogger.logger.i('已插入官方账号会话: uid=$kOfficialAccountUid, nick=$nick');
  }

  /// 刷新全局总未读数（以服务端为准）
  Future<void> refreshTotalUnread() async {
    try {
      final data = await req.ImRequest.getUnreadTotal();
      totalUnread.value = data.num ?? 0;
      appLogger.logger.d('刷新总未读数: ${totalUnread.value}');
    } catch (e, s) {
      appLogger.logger.e(
        '刷新总未读数失败: $e',
        error: e,
        stackTrace: s,
      );
      rethrow;
    }
  }

  /// 从本地会话列表计算总未读（仅作为兜底/对比）
  int computeLocalTotalUnread() {
    return conversations.fold<int>(0, (acc, it) => acc + (it.unreadCount ?? 0));
  }

  /// 将某个会话未读数清零（服务端 + 本地状态）
  Future<void> clearConversationUnread(num contactId) async {
    try {
      await req.ImRequest.clearUnreadCount(contactId: contactId);
      final int normalizedId = contactId.toInt();
      final String? contactKey = _resolveContactKey(normalizedId);
      if (contactKey != null) {
        await _facade.markConversationRead(contactKey);
      }
    } catch (e, s) {
      appLogger.logger.e(
        '清空会话未读失败: $e',
        error: e,
        stackTrace: s,
      );
      rethrow;
    }
  }

  /// 清空所有会话未读（服务端 + 本地状态）
  Future<void> clearAllUnread() async {
    try {
      await req.ImRequest.clearAllUnreadCount();
      // 本地同步
      totalUnread.value = 0;
      for (final LocalConversation item in _facade.conversations) {
        unawaited(_facade.markConversationRead(item.contactId));
      }
    } catch (e, s) {
      appLogger.logger.e(
        '清空所有未读失败: $e',
        error: e,
        stackTrace: s,
      );
      rethrow;
    }
  }

  /// 发送消息或收到新消息时，本地刷新会话列表的最后一条信息。
  void upsertConversationWithMessage({
    required num contactId,
    required int peerUid,
    required String peerName,
    required String peerAvatar,
    required im.ContactsMessageData message,
  }) {
    // 兼容旧调用，实际刷新交由数据库监听处理
    appLogger.logger.d('upsertConversationWithMessage 已由本地数据库接管，忽略直接更新');
  }

  Future<void> init() async {
    await refreshConversations();
    await refreshTotalUnread();
  }

  /// 根据远端 contactId / 对端 uid 删除本地会话及相关消息
  /// 用于远端删除成功后，立即同步本地缓存，保证 UI 及时刷新。
  Future<void> deleteLocalConversationByRemote({
    num? remoteContactId,
    int? peerUid,
  }) async {
    final String key = ImRepository.contactKeyFor(
      peerUid: peerUid,
      remoteContactId: remoteContactId,
    );
    if (key == 'unknown') return;
    await _facade.deleteConversation(key);
  }

  /// 清空本地所有会话与消息（本地缓存层面），常用于“删除全部会话”后即时生效。
  Future<void> clearLocalConversations() {
    // 直接调用仓储层的清理接口
    return Get.find<ImRepository>().clearAll();
  }

  String? _resolveContactKey(int remoteContactId) {
    for (final LocalConversation item in _facade.conversations) {
      final int? storedRemoteId = item.remoteContactId;
      if (storedRemoteId != null && storedRemoteId == remoteContactId) {
        return item.contactId;
      }
    }
    for (final im.ContactsData item in conversations) {
      final num? contactId = item.contactId;
      if (contactId != null && contactId.toInt() == remoteContactId) {
        final int? peerUid = item.peerUser?.uid;
        return ImRepository.contactKeyFor(
          peerUid: peerUid,
          remoteContactId: remoteContactId,
        );
      }
    }
    return null;
  }
}
