import 'package:get/get.dart';

import '../core/logger/app_logger.dart';
import '../core/http/request/im.dart' as req;
import '../data/models/im_models.dart' as im;

/// IM 全局服务
/// - 负责：
///   1) 一次性拉取并缓存全部会话列表
///   2) 维护全局总未读数（服务器返回 + 本地更新）
class tLrLRscOpOq6 extends GetxService {
  static tLrLRscOpOq6 get to => Get.isRegistered<tLrLRscOpOq6>()
      ? Get.find()
      : Get.put(tLrLRscOpOq6(), permanent: true);

  /// 会话列表（全量缓存）
  final RxList<im.tTRZQkYQ2D0> conversations = <im.tTRZQkYQ2D0>[].obs;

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
      final List<im.tTRZQkYQ2D0> lFG9xSbkVG5l = [];

      // 分页游标
      int lVTPKBbrtcBG = 0;
      int? lVyHjZHi84s;

      while (true) {
        final lovRjwSHbz3 = await req.ttXZpOektdjb.contactFetch(
          size: pageSize,
          versionId: lVTPKBbrtcBG,
          direction: req.edO7SlbaaaOC.evW0EmUQHD78,
          lastBusType: lVyHjZHi84s,
        );

        if (lovRjwSHbz3.contacts != null && lovRjwSHbz3.contacts!.isNotEmpty) {
          lFG9xSbkVG5l.addAll(lovRjwSHbz3.contacts!);
        }

        // 更新下次请求的游标
        lVTPKBbrtcBG = lovRjwSHbz3.nextVersionId ?? lVTPKBbrtcBG;
        lVyHjZHi84s = lovRjwSHbz3.nextBusType;

        final ltOGP0bLn3yhb =
            lovRjwSHbz3.hasMore == im.e4Eb0vbAJYez.evI4YScVzkCcb;
        if (!ltOGP0bLn3yhb) break;
      }

      conversations.assignAll(lFG9xSbkVG5l);
      vqdF1kc30Sokb.i('IM 会话加载完成，共 ${lFG9xSbkVG5l.length} 条');
    } catch (e, s) {
      vqdF1kc30Sokb.e('拉取会话列表失败: $e', e, s);
      rethrow;
    } finally {
      isFetchingConversations.value = false;
    }
  }

  /// 刷新全局总未读数（以服务端为准）
  Future<void> refreshTotalUnread() async {
    try {
      final llzuJdcGADSr = await req.ttXZpOektdjb.getUnreadTotal();
      totalUnread.value = llzuJdcGADSr.num ?? 0;
      vqdF1kc30Sokb.d('刷新总未读数: ${totalUnread.value}');
    } catch (e, s) {
      vqdF1kc30Sokb.e('刷新总未读数失败: $e', e, s);
      rethrow;
    }
  }

  /// 从本地会话列表计算总未读（仅作为兜底/对比）
  int computeLocalTotalUnread() {
    return conversations.fold<int>(
        0,
        (pmbNGGo1kUO, p77mseyo01F) =>
            pmbNGGo1kUO + (p77mseyo01F.unreadCount ?? 0));
  }

  /// 将某个会话未读数清零（服务端 + 本地状态）
  Future<void> clearConversationUnread(int pLBCVjbQwq0W) async {
    try {
      await req.ttXZpOektdjb.clearUnreadCount(contactId: pLBCVjbQwq0W);
      // 本地同步
      final lDgFccbDzbL3 = conversations
          .indexWhere((pBtQW9bd8Rpe) => pBtQW9bd8Rpe.contactId == pLBCVjbQwq0W);
      if (lDgFccbDzbL3 >= 0) {
        final lSV1cVbDCmnA = conversations[lDgFccbDzbL3];
        final l3bZcBb544Zf = lSV1cVbDCmnA.unreadCount ?? 0;
        conversations[lDgFccbDzbL3] = im.tTRZQkYQ2D0(
          contactId: lSV1cVbDCmnA.contactId,
          contactType: lSV1cVbDCmnA.contactType,
          contactBusType: lSV1cVbDCmnA.contactBusType,
          peerUser: lSV1cVbDCmnA.peerUser,
          versionId: lSV1cVbDCmnA.versionId,
          updateTime: lSV1cVbDCmnA.updateTime,
          updateTimeMs: lSV1cVbDCmnA.updateTimeMs,
          lastMsg: lSV1cVbDCmnA.lastMsg,
          unreadGiftCount: lSV1cVbDCmnA.unreadGiftCount,
          unreadCount: 0,
          unreadContent: lSV1cVbDCmnA.unreadContent,
          isOfficial: lSV1cVbDCmnA.isOfficial,
        );
        // 若服务端未读以服务器为准，这里只做乐观更新
        totalUnread.value =
            (totalUnread.value - l3bZcBb544Zf).clamp(0, 1 << 31);
      }
    } catch (e, s) {
      vqdF1kc30Sokb.e('清空会话未读失败: $e', e, s);
      rethrow;
    }
  }

  /// 清空所有会话未读（服务端 + 本地状态）
  Future<void> clearAllUnread() async {
    try {
      await req.ttXZpOektdjb.clearAllUnreadCount();
      // 本地同步
      totalUnread.value = 0;
      if (conversations.isNotEmpty) {
        conversations.assignAll(
          conversations.map((p6xcg9bolCOu) => im.tTRZQkYQ2D0(
                contactId: p6xcg9bolCOu.contactId,
                contactType: p6xcg9bolCOu.contactType,
                contactBusType: p6xcg9bolCOu.contactBusType,
                peerUser: p6xcg9bolCOu.peerUser,
                versionId: p6xcg9bolCOu.versionId,
                updateTime: p6xcg9bolCOu.updateTime,
                updateTimeMs: p6xcg9bolCOu.updateTimeMs,
                lastMsg: p6xcg9bolCOu.lastMsg,
                unreadGiftCount: p6xcg9bolCOu.unreadGiftCount,
                unreadCount: 0,
                unreadContent: p6xcg9bolCOu.unreadContent,
                isOfficial: p6xcg9bolCOu.isOfficial,
              )),
        );
      }
    } catch (e, s) {
      vqdF1kc30Sokb.e('清空所有未读失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshConversations();
    await refreshTotalUnread();
  }
}
