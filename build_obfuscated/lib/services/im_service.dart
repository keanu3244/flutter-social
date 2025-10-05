import 'package:get/get.dart';

import '../core/logger/app_logger.dart';
import '../core/http/request/im.dart' as req;
import '../data/models/im_models.dart' as im;

/// IM 全局服务
/// - 负责：
///   1) 一次性拉取并缓存全部会话列表
///   2) 维护全局总未读数（服务器返回 + 本地更新）
class tDblo4bvGYJib extends GetxService {
  static tDblo4bvGYJib get to => Get.isRegistered<tDblo4bvGYJib>()
      ? Get.find()
      : Get.put(tDblo4bvGYJib(), permanent: true);

  /// 会话列表（全量缓存）
  final RxList<im.tifTAebaoQDP> conversations = <im.tifTAebaoQDP>[].obs;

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
      final List<im.tifTAebaoQDP> l10gphc53wEh = [];

      // 分页游标
      int lzLXZXbAcSzR = 0;
      int? lxwsvT2Y99h;

      while (true) {
        final le5cawfNTsf = await req.tk0AC5U5ij6.contactFetch(
          size: pageSize,
          versionId: lzLXZXbAcSzR,
          direction: req.eZa4r4bT8tU2.ev81tanM3PRU,
          lastBusType: lxwsvT2Y99h,
        );

        if (le5cawfNTsf.contacts != null && le5cawfNTsf.contacts!.isNotEmpty) {
          l10gphc53wEh.addAll(le5cawfNTsf.contacts!);
        }

        // 更新下次请求的游标
        lzLXZXbAcSzR = le5cawfNTsf.nextVersionId ?? lzLXZXbAcSzR;
        lxwsvT2Y99h = le5cawfNTsf.nextBusType;

        final lYvFkAbvGUjg =
            le5cawfNTsf.hasMore == im.eY4BCgc2rOt7.evy40yOavLtu;
        if (!lYvFkAbvGUjg) break;
      }

      conversations.assignAll(l10gphc53wEh);
      vnjXehcyxKuH.i('IM 会话加载完成，共 ${l10gphc53wEh.length} 条');
    } catch (e, s) {
      vnjXehcyxKuH.e('拉取会话列表失败: $e', e, s);
      rethrow;
    } finally {
      isFetchingConversations.value = false;
    }
  }

  /// 刷新全局总未读数（以服务端为准）
  Future<void> refreshTotalUnread() async {
    try {
      final lFUhJobOFlXJ = await req.tk0AC5U5ij6.getUnreadTotal();
      totalUnread.value = lFUhJobOFlXJ.num ?? 0;
      vnjXehcyxKuH.d('刷新总未读数: ${totalUnread.value}');
    } catch (e, s) {
      vnjXehcyxKuH.e('刷新总未读数失败: $e', e, s);
      rethrow;
    }
  }

  /// 从本地会话列表计算总未读（仅作为兜底/对比）
  int computeLocalTotalUnread() {
    return conversations.fold<int>(
        0,
        (pDwyYAJOX0B, pqw7WowjHU9) =>
            pDwyYAJOX0B + (pqw7WowjHU9.unreadCount ?? 0));
  }

  /// 将某个会话未读数清零（服务端 + 本地状态）
  Future<void> clearConversationUnread(int p3FxdLckkDE) async {
    try {
      await req.tk0AC5U5ij6.clearUnreadCount(contactId: p3FxdLckkDE);
      // 本地同步
      final lNldQP8IwHT = conversations
          .indexWhere((pHeoL2bTosL7) => pHeoL2bTosL7.contactId == p3FxdLckkDE);
      if (lNldQP8IwHT >= 0) {
        final li2CyJb53XJT = conversations[lNldQP8IwHT];
        final lSCc9Wb0tqD7 = li2CyJb53XJT.unreadCount ?? 0;
        conversations[lNldQP8IwHT] = im.tifTAebaoQDP(
          contactId: li2CyJb53XJT.contactId,
          contactType: li2CyJb53XJT.contactType,
          contactBusType: li2CyJb53XJT.contactBusType,
          peerUser: li2CyJb53XJT.peerUser,
          versionId: li2CyJb53XJT.versionId,
          updateTime: li2CyJb53XJT.updateTime,
          updateTimeMs: li2CyJb53XJT.updateTimeMs,
          lastMsg: li2CyJb53XJT.lastMsg,
          unreadGiftCount: li2CyJb53XJT.unreadGiftCount,
          unreadCount: 0,
          unreadContent: li2CyJb53XJT.unreadContent,
          isOfficial: li2CyJb53XJT.isOfficial,
        );
        // 若服务端未读以服务器为准，这里只做乐观更新
        totalUnread.value =
            (totalUnread.value - lSCc9Wb0tqD7).clamp(0, 1 << 31);
      }
    } catch (e, s) {
      vnjXehcyxKuH.e('清空会话未读失败: $e', e, s);
      rethrow;
    }
  }

  /// 清空所有会话未读（服务端 + 本地状态）
  Future<void> clearAllUnread() async {
    try {
      await req.tk0AC5U5ij6.clearAllUnreadCount();
      // 本地同步
      totalUnread.value = 0;
      if (conversations.isNotEmpty) {
        conversations.assignAll(
          conversations.map((pPSGImbI5uyA) => im.tifTAebaoQDP(
                contactId: pPSGImbI5uyA.contactId,
                contactType: pPSGImbI5uyA.contactType,
                contactBusType: pPSGImbI5uyA.contactBusType,
                peerUser: pPSGImbI5uyA.peerUser,
                versionId: pPSGImbI5uyA.versionId,
                updateTime: pPSGImbI5uyA.updateTime,
                updateTimeMs: pPSGImbI5uyA.updateTimeMs,
                lastMsg: pPSGImbI5uyA.lastMsg,
                unreadGiftCount: pPSGImbI5uyA.unreadGiftCount,
                unreadCount: 0,
                unreadContent: pPSGImbI5uyA.unreadContent,
                isOfficial: pPSGImbI5uyA.isOfficial,
              )),
        );
      }
    } catch (e, s) {
      vnjXehcyxKuH.e('清空所有未读失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshConversations();
    await refreshTotalUnread();
  }
}
