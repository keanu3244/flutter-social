import 'package:get/get.dart';

import '../core/logger/app_logger.dart';
import '../core/http/request/im.dart' as req;
import '../data/models/im_models.dart' as im;

/// IM 全局服务
/// - 负责：
///   1) 一次性拉取并缓存全部会话列表
///   2) 维护全局总未读数（服务器返回 + 本地更新）
class tW7wmzbIf5vu extends GetxService {
  static tW7wmzbIf5vu get to => Get.isRegistered<tW7wmzbIf5vu>()
      ? Get.find()
      : Get.put(tW7wmzbIf5vu(), permanent: true);

  /// 会话列表（全量缓存）
  final RxList<im.tpl5Qdb40LOb> conversations = <im.tpl5Qdb40LOb>[].obs;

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
      final List<im.tpl5Qdb40LOb> luJcA2bTwwme = [];

      // 分页游标
      int lWDtEmcVma1c = 0;
      int? lBoj5mLd5Mjb;

      while (true) {
        final l3fwQ227wep = await req.tl3EOiHMHtn.contactFetch(
          size: pageSize,
          versionId: lWDtEmcVma1c,
          direction: req.e7EMEvbwXBK3.evqUQFFkqIww,
          lastBusType: lBoj5mLd5Mjb,
        );

        if (l3fwQ227wep.contacts != null && l3fwQ227wep.contacts!.isNotEmpty) {
          luJcA2bTwwme.addAll(l3fwQ227wep.contacts!);
        }

        // 更新下次请求的游标
        lWDtEmcVma1c = l3fwQ227wep.nextVersionId ?? lWDtEmcVma1c;
        lBoj5mLd5Mjb = l3fwQ227wep.nextBusType;

        final lEDTiocIXLiZ =
            l3fwQ227wep.hasMore == im.eyC4plbGSMZo.evORH2T2uMEh;
        if (!lEDTiocIXLiZ) break;
      }

      conversations.assignAll(luJcA2bTwwme);
      vv2M49bh76Ol.i('IM 会话加载完成，共 ${luJcA2bTwwme.length} 条');
    } catch (e, s) {
      vv2M49bh76Ol.e('拉取会话列表失败: $e', e, s);
      rethrow;
    } finally {
      isFetchingConversations.value = false;
    }
  }

  /// 刷新全局总未读数（以服务端为准）
  Future<void> refreshTotalUnread() async {
    try {
      final lkSEZtcW0tok = await req.tl3EOiHMHtn.getUnreadTotal();
      totalUnread.value = lkSEZtcW0tok.num ?? 0;
      vv2M49bh76Ol.d('刷新总未读数: ${totalUnread.value}');
    } catch (e, s) {
      vv2M49bh76Ol.e('刷新总未读数失败: $e', e, s);
      rethrow;
    }
  }

  /// 从本地会话列表计算总未读（仅作为兜底/对比）
  int computeLocalTotalUnread() {
    return conversations.fold<int>(
        0,
        (pcxjiUDdphE, phwxa9WByZQ) =>
            pcxjiUDdphE + (phwxa9WByZQ.unreadCount ?? 0));
  }

  /// 将某个会话未读数清零（服务端 + 本地状态）
  Future<void> clearConversationUnread(int pt0Mz7rjjf5) async {
    try {
      await req.tl3EOiHMHtn.clearUnreadCount(contactId: pt0Mz7rjjf5);
      // 本地同步
      final lx9jRQCDJYt = conversations
          .indexWhere((p3VwRhcGkYsE) => p3VwRhcGkYsE.contactId == pt0Mz7rjjf5);
      if (lx9jRQCDJYt >= 0) {
        final lA7zIlbJtjld = conversations[lx9jRQCDJYt];
        final lscegscFEFKT = lA7zIlbJtjld.unreadCount ?? 0;
        conversations[lx9jRQCDJYt] = im.tpl5Qdb40LOb(
          contactId: lA7zIlbJtjld.contactId,
          contactType: lA7zIlbJtjld.contactType,
          contactBusType: lA7zIlbJtjld.contactBusType,
          peerUser: lA7zIlbJtjld.peerUser,
          versionId: lA7zIlbJtjld.versionId,
          updateTime: lA7zIlbJtjld.updateTime,
          updateTimeMs: lA7zIlbJtjld.updateTimeMs,
          lastMsg: lA7zIlbJtjld.lastMsg,
          unreadGiftCount: lA7zIlbJtjld.unreadGiftCount,
          unreadCount: 0,
          unreadContent: lA7zIlbJtjld.unreadContent,
          isOfficial: lA7zIlbJtjld.isOfficial,
        );
        // 若服务端未读以服务器为准，这里只做乐观更新
        totalUnread.value =
            (totalUnread.value - lscegscFEFKT).clamp(0, 1 << 31);
      }
    } catch (e, s) {
      vv2M49bh76Ol.e('清空会话未读失败: $e', e, s);
      rethrow;
    }
  }

  /// 清空所有会话未读（服务端 + 本地状态）
  Future<void> clearAllUnread() async {
    try {
      await req.tl3EOiHMHtn.clearAllUnreadCount();
      // 本地同步
      totalUnread.value = 0;
      if (conversations.isNotEmpty) {
        conversations.assignAll(
          conversations.map((pozzGmb4hV8db) => im.tpl5Qdb40LOb(
                contactId: pozzGmb4hV8db.contactId,
                contactType: pozzGmb4hV8db.contactType,
                contactBusType: pozzGmb4hV8db.contactBusType,
                peerUser: pozzGmb4hV8db.peerUser,
                versionId: pozzGmb4hV8db.versionId,
                updateTime: pozzGmb4hV8db.updateTime,
                updateTimeMs: pozzGmb4hV8db.updateTimeMs,
                lastMsg: pozzGmb4hV8db.lastMsg,
                unreadGiftCount: pozzGmb4hV8db.unreadGiftCount,
                unreadCount: 0,
                unreadContent: pozzGmb4hV8db.unreadContent,
                isOfficial: pozzGmb4hV8db.isOfficial,
              )),
        );
      }
    } catch (e, s) {
      vv2M49bh76Ol.e('清空所有未读失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshConversations();
    await refreshTotalUnread();
  }
}
