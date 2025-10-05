import 'package:get/get.dart';

import '../core/logger/app_logger.dart';
import '../core/http/request/im.dart' as req;
import '../data/models/im_models.dart' as im;

/// IM 全局服务
/// - 负责：
///   1) 一次性拉取并缓存全部会话列表
///   2) 维护全局总未读数（服务器返回 + 本地更新）
class twkcqicHgzGk extends GetxService {
  static twkcqicHgzGk get to => Get.isRegistered<twkcqicHgzGk>()
      ? Get.find()
      : Get.put(twkcqicHgzGk(), permanent: true);

  /// 会话列表（全量缓存）
  final RxList<im.tDFXIgbRSL27> conversations = <im.tDFXIgbRSL27>[].obs;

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
      final List<im.tDFXIgbRSL27> lE57qhc3Fah5 = [];

      // 分页游标
      int lfBHsLbs0hqb = 0;
      int? ld9O9k2BETbb;

      while (true) {
        final l6ynyMXi8uk = await req.tXfwIhHcdz1.contactFetch(
          size: pageSize,
          versionId: lfBHsLbs0hqb,
          direction: req.ezbgwacOsAfz.evLs6JohLYYu,
          lastBusType: ld9O9k2BETbb,
        );

        if (l6ynyMXi8uk.contacts != null && l6ynyMXi8uk.contacts!.isNotEmpty) {
          lE57qhc3Fah5.addAll(l6ynyMXi8uk.contacts!);
        }

        // 更新下次请求的游标
        lfBHsLbs0hqb = l6ynyMXi8uk.nextVersionId ?? lfBHsLbs0hqb;
        ld9O9k2BETbb = l6ynyMXi8uk.nextBusType;

        final ljU6ivbpljFN =
            l6ynyMXi8uk.hasMore == im.eIzqXtcLMho5.evQIk2fb8ViIr;
        if (!ljU6ivbpljFN) break;
      }

      conversations.assignAll(lE57qhc3Fah5);
      vSHuVqccsSzm.i('IM 会话加载完成，共 ${lE57qhc3Fah5.length} 条');
    } catch (e, s) {
      vSHuVqccsSzm.e('拉取会话列表失败: $e', e, s);
      rethrow;
    } finally {
      isFetchingConversations.value = false;
    }
  }

  /// 刷新全局总未读数（以服务端为准）
  Future<void> refreshTotalUnread() async {
    try {
      final llgO64bpEkwN = await req.tXfwIhHcdz1.getUnreadTotal();
      totalUnread.value = llgO64bpEkwN.num ?? 0;
      vSHuVqccsSzm.d('刷新总未读数: ${totalUnread.value}');
    } catch (e, s) {
      vSHuVqccsSzm.e('刷新总未读数失败: $e', e, s);
      rethrow;
    }
  }

  /// 从本地会话列表计算总未读（仅作为兜底/对比）
  int computeLocalTotalUnread() {
    return conversations.fold<int>(
        0,
        (pc8k5gcozOx, piQUBAgSVxK) =>
            pc8k5gcozOx + (piQUBAgSVxK.unreadCount ?? 0));
  }

  /// 将某个会话未读数清零（服务端 + 本地状态）
  Future<void> clearConversationUnread(int pX8APdbWv8FU) async {
    try {
      await req.tXfwIhHcdz1.clearUnreadCount(contactId: pX8APdbWv8FU);
      // 本地同步
      final lVFNJFxZxuG = conversations
          .indexWhere((pgrscubRfs6D) => pgrscubRfs6D.contactId == pX8APdbWv8FU);
      if (lVFNJFxZxuG >= 0) {
        final loBKj1bXiOxeb = conversations[lVFNJFxZxuG];
        final lCYRTrbDxUEH = loBKj1bXiOxeb.unreadCount ?? 0;
        conversations[lVFNJFxZxuG] = im.tDFXIgbRSL27(
          contactId: loBKj1bXiOxeb.contactId,
          contactType: loBKj1bXiOxeb.contactType,
          contactBusType: loBKj1bXiOxeb.contactBusType,
          peerUser: loBKj1bXiOxeb.peerUser,
          versionId: loBKj1bXiOxeb.versionId,
          updateTime: loBKj1bXiOxeb.updateTime,
          updateTimeMs: loBKj1bXiOxeb.updateTimeMs,
          lastMsg: loBKj1bXiOxeb.lastMsg,
          unreadGiftCount: loBKj1bXiOxeb.unreadGiftCount,
          unreadCount: 0,
          unreadContent: loBKj1bXiOxeb.unreadContent,
          isOfficial: loBKj1bXiOxeb.isOfficial,
        );
        // 若服务端未读以服务器为准，这里只做乐观更新
        totalUnread.value =
            (totalUnread.value - lCYRTrbDxUEH).clamp(0, 1 << 31);
      }
    } catch (e, s) {
      vSHuVqccsSzm.e('清空会话未读失败: $e', e, s);
      rethrow;
    }
  }

  /// 清空所有会话未读（服务端 + 本地状态）
  Future<void> clearAllUnread() async {
    try {
      await req.tXfwIhHcdz1.clearAllUnreadCount();
      // 本地同步
      totalUnread.value = 0;
      if (conversations.isNotEmpty) {
        conversations.assignAll(
          conversations.map((p5nevccXToTO) => im.tDFXIgbRSL27(
                contactId: p5nevccXToTO.contactId,
                contactType: p5nevccXToTO.contactType,
                contactBusType: p5nevccXToTO.contactBusType,
                peerUser: p5nevccXToTO.peerUser,
                versionId: p5nevccXToTO.versionId,
                updateTime: p5nevccXToTO.updateTime,
                updateTimeMs: p5nevccXToTO.updateTimeMs,
                lastMsg: p5nevccXToTO.lastMsg,
                unreadGiftCount: p5nevccXToTO.unreadGiftCount,
                unreadCount: 0,
                unreadContent: p5nevccXToTO.unreadContent,
                isOfficial: p5nevccXToTO.isOfficial,
              )),
        );
      }
    } catch (e, s) {
      vSHuVqccsSzm.e('清空所有未读失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshConversations();
    await refreshTotalUnread();
  }
}
