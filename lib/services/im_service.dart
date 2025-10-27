import 'package:get/get.dart';

import '../core/logger/app_logger.dart';
import '../core/http/request/im.dart' as req;
import '../data/models/im_models.dart' as im;

/// IM 全局服务
/// - 负责：
///   1) 一次性拉取并缓存全部会话列表
///   2) 维护全局总未读数（服务器返回 + 本地更新）
class ImService extends GetxService {
  static ImService get to => Get.isRegistered<ImService>()
      ? Get.find()
      : Get.put(ImService(), permanent: true);

  /// 会话列表（全量缓存）
  final RxList<im.ContactsData> conversations = <im.ContactsData>[].obs;

  /// 服务器返回的全局未读数
  final RxInt totalUnread = 0.obs;

  /// 是否正在拉取会话
  final RxBool isFetchingConversations = false.obs;

  /// 拉取全部会话
  /// - 按分页协议循环，直至 has_more = 0
  /// - 默认每页 100 条，可按需调整
  Future<void> refreshConversations({int pageSize = 100}) async {
    if (isFetchingConversations.value) return;

    isFetchingConversations.value = true;
    try {
      final List<im.ContactsData> all = [];

      // 分页游标
      int versionId = 0;
      int? lastBusType;

      while (true) {
        final res = await req.ImRequest.contactFetch(
          size: pageSize,
          versionId: versionId,
          direction: req.Direction.forward,
          lastBusType: lastBusType,
        );

        if (res.contacts != null && res.contacts!.isNotEmpty) {
          all.addAll(res.contacts!);
        }

        // 更新下次请求的游标
        versionId = res.nextVersionId ?? versionId;
        lastBusType = res.nextBusType;

        final hasMore = res.hasMore == im.ContactsHasMore.yes;
        if (!hasMore) break;
      }

      conversations.assignAll(all);
      appLogger.i('IM 会话加载完成，共 ${all.length} 条');
    } catch (e, s) {
      appLogger.e('拉取会话列表失败: $e', e, s);
      rethrow;
    } finally {
      isFetchingConversations.value = false;
    }
  }

  /// 刷新全局总未读数（以服务端为准）
  Future<void> refreshTotalUnread() async {
    try {
      final data = await req.ImRequest.getUnreadTotal();
      totalUnread.value = data.num ?? 0;
      appLogger.d('刷新总未读数: ${totalUnread.value}');
    } catch (e, s) {
      appLogger.e('刷新总未读数失败: $e', e, s);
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
      final idx = conversations.indexWhere(
        (e) => (e.contactId ?? 0).toInt() == normalizedId,
      );
      if (idx >= 0) {
        final item = conversations[idx];
        final old = item.unreadCount ?? 0;
        conversations[idx] = im.ContactsData(
          contactId: normalizedId,
          contactType: item.contactType,
          contactBusType: item.contactBusType,
          peerUser: item.peerUser,
          versionId: item.versionId,
          updateTime: item.updateTime,
          updateTimeMs: item.updateTimeMs,
          lastMsg: item.lastMsg,
          unreadGiftCount: item.unreadGiftCount,
          unreadCount: 0,
          unreadContent: item.unreadContent,
          isOfficial: item.isOfficial,
        );
        // 若服务端未读以服务器为准，这里只做乐观更新
        totalUnread.value = (totalUnread.value - old).clamp(0, 1 << 31);
      }
    } catch (e, s) {
      appLogger.e('清空会话未读失败: $e', e, s);
      rethrow;
    }
  }

  /// 清空所有会话未读（服务端 + 本地状态）
  Future<void> clearAllUnread() async {
    try {
      await req.ImRequest.clearAllUnreadCount();
      // 本地同步
      totalUnread.value = 0;
      if (conversations.isNotEmpty) {
        conversations.assignAll(
          conversations.map(
            (e) => im.ContactsData(
              contactId: e.contactId,
              contactType: e.contactType,
              contactBusType: e.contactBusType,
              peerUser: e.peerUser,
              versionId: e.versionId,
              updateTime: e.updateTime,
              updateTimeMs: e.updateTimeMs,
              lastMsg: e.lastMsg,
              unreadGiftCount: e.unreadGiftCount,
              unreadCount: 0,
              unreadContent: e.unreadContent,
              isOfficial: e.isOfficial,
            ),
          ),
        );
      }
    } catch (e, s) {
      appLogger.e('清空所有未读失败: $e', e, s);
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
    final int index = conversations.indexWhere(
      (e) => (e.contactId ?? 0).toInt() == contactId.toInt(),
    );
    final im.ContactsData? existing = index >= 0 ? conversations[index] : null;

    final int timestampMs =
        message.updateTimeMs ??
        message.createTimeMs ??
        DateTime.now().millisecondsSinceEpoch;

    final im.ContactsData updated = im.ContactsData(
      contactId: contactId,
      contactType: existing?.contactType ?? im.ContactType.single,
      contactBusType: existing?.contactBusType,
      peerUser: im.ContactsPeerUserData(
        uid: peerUid,
        nick: peerName,
        portrait: peerAvatar,
        headframe: existing?.peerUser?.headframe,
      ),
      versionId: existing?.versionId,
      updateTime: timestampMs ~/ 1000,
      updateTimeMs: timestampMs,
      lastMsg: message,
      unreadGiftCount: existing?.unreadGiftCount,
      unreadCount: 0,
      unreadContent: existing?.unreadContent,
      isOfficial: existing?.isOfficial,
    );

    if (existing != null) {
      conversations.removeAt(index);
      conversations.insert(0, updated);
    } else {
      conversations.insert(0, updated);
    }
  }

  Future<void> init() async {
    await refreshConversations();
    await refreshTotalUnread();
  }
}
