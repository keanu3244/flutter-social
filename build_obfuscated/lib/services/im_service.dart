import 'package:get/get.dart';

import '../core/logger/app_logger.dart';
import '../core/http/request/im.dart' as req;
import '../data/models/im_models.dart' as im;

/// IM 全局服务
/// - 负责：
///   1) 一次性拉取并缓存全部会话列表
///   2) 维护全局总未读数（服务器返回 + 本地更新）
class tZDbEobVy2Cc extends GetxService {
  static tZDbEobVy2Cc get to => Get.isRegistered<tZDbEobVy2Cc>()
      ? Get.find()
      : Get.put(tZDbEobVy2Cc(), permanent: true);

  /// 会话列表（全量缓存）
  final RxList<im.tIKKdZDKJCT> conversations = <im.tIKKdZDKJCT>[].obs;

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
      final List<im.tIKKdZDKJCT> lFS8vubDXoHfb = [];

      // 分页游标
      int lcTfRlbzA9yY = 0;
      int? l7HJeUIrfKl;

      while (true) {
        final lQC0wls61rM = await req.tylsn6vaxoA.contactFetch(
          size: pageSize,
          versionId: lcTfRlbzA9yY,
          direction: req.eKklImcsp6xz.evBzxzcIEFE2,
          lastBusType: l7HJeUIrfKl,
        );

        if (lQC0wls61rM.contacts != null && lQC0wls61rM.contacts!.isNotEmpty) {
          lFS8vubDXoHfb.addAll(lQC0wls61rM.contacts!);
        }

        // 更新下次请求的游标
        lcTfRlbzA9yY = lQC0wls61rM.nextVersionId ?? lcTfRlbzA9yY;
        l7HJeUIrfKl = lQC0wls61rM.nextBusType;

        final lPuETbcZ1qlZ = lQC0wls61rM.hasMore == im.e4ucYqbgq8X.evdJQksnvjDZ;
        if (!lPuETbcZ1qlZ) break;
      }

      conversations.assignAll(lFS8vubDXoHfb);
      vQN4V4bC0alI.i('IM 会话加载完成，共 ${lFS8vubDXoHfb.length} 条');
    } catch (e, s) {
      vQN4V4bC0alI.e('拉取会话列表失败: $e', e, s);
      rethrow;
    } finally {
      isFetchingConversations.value = false;
    }
  }

  /// 刷新全局总未读数（以服务端为准）
  Future<void> refreshTotalUnread() async {
    try {
      final le5lPGbL1A1eb = await req.tylsn6vaxoA.getUnreadTotal();
      totalUnread.value = le5lPGbL1A1eb.num ?? 0;
      vQN4V4bC0alI.d('刷新总未读数: ${totalUnread.value}');
    } catch (e, s) {
      vQN4V4bC0alI.e('刷新总未读数失败: $e', e, s);
      rethrow;
    }
  }

  /// 从本地会话列表计算总未读（仅作为兜底/对比）
  int computeLocalTotalUnread() {
    return conversations.fold<int>(
        0,
        (p0wi0FTDfgJ, p3UVUXIVJ2r) =>
            p0wi0FTDfgJ + (p3UVUXIVJ2r.unreadCount ?? 0));
  }

  /// 将某个会话未读数清零（服务端 + 本地状态）
  Future<void> clearConversationUnread(int pCq7wyWv4v9) async {
    try {
      await req.tylsn6vaxoA.clearUnreadCount(contactId: pCq7wyWv4v9);
      // 本地同步
      final lKAPgjDtywt = conversations
          .indexWhere((pCqo10b40AKd) => pCqo10b40AKd.contactId == pCq7wyWv4v9);
      if (lKAPgjDtywt >= 0) {
        final ljreAPbHUbMd = conversations[lKAPgjDtywt];
        final lBhoDlcg6Np5 = ljreAPbHUbMd.unreadCount ?? 0;
        conversations[lKAPgjDtywt] = im.tIKKdZDKJCT(
          contactId: ljreAPbHUbMd.contactId,
          contactType: ljreAPbHUbMd.contactType,
          contactBusType: ljreAPbHUbMd.contactBusType,
          peerUser: ljreAPbHUbMd.peerUser,
          versionId: ljreAPbHUbMd.versionId,
          updateTime: ljreAPbHUbMd.updateTime,
          updateTimeMs: ljreAPbHUbMd.updateTimeMs,
          lastMsg: ljreAPbHUbMd.lastMsg,
          unreadGiftCount: ljreAPbHUbMd.unreadGiftCount,
          unreadCount: 0,
          unreadContent: ljreAPbHUbMd.unreadContent,
          isOfficial: ljreAPbHUbMd.isOfficial,
        );
        // 若服务端未读以服务器为准，这里只做乐观更新
        totalUnread.value =
            (totalUnread.value - lBhoDlcg6Np5).clamp(0, 1 << 31);
      }
    } catch (e, s) {
      vQN4V4bC0alI.e('清空会话未读失败: $e', e, s);
      rethrow;
    }
  }

  /// 清空所有会话未读（服务端 + 本地状态）
  Future<void> clearAllUnread() async {
    try {
      await req.tylsn6vaxoA.clearAllUnreadCount();
      // 本地同步
      totalUnread.value = 0;
      if (conversations.isNotEmpty) {
        conversations.assignAll(
          conversations.map((pVEhYicYzsF4) => im.tIKKdZDKJCT(
                contactId: pVEhYicYzsF4.contactId,
                contactType: pVEhYicYzsF4.contactType,
                contactBusType: pVEhYicYzsF4.contactBusType,
                peerUser: pVEhYicYzsF4.peerUser,
                versionId: pVEhYicYzsF4.versionId,
                updateTime: pVEhYicYzsF4.updateTime,
                updateTimeMs: pVEhYicYzsF4.updateTimeMs,
                lastMsg: pVEhYicYzsF4.lastMsg,
                unreadGiftCount: pVEhYicYzsF4.unreadGiftCount,
                unreadCount: 0,
                unreadContent: pVEhYicYzsF4.unreadContent,
                isOfficial: pVEhYicYzsF4.isOfficial,
              )),
        );
      }
    } catch (e, s) {
      vQN4V4bC0alI.e('清空所有未读失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshConversations();
    await refreshTotalUnread();
  }
}
