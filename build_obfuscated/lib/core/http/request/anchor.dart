import '../../../data/models/anchor_models.dart';
import '../../../services/user_service.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 主播相关接口
class tkKZZbRp2Neb {
  static final tOesmscLzKxgb _fpVOhzEEhSab = tOesmscLzKxgb();

  /// 获取主播推荐列表
  /// [page] 页码，从 0 开始
  /// [uid] 访问用户的 uid
  /// [area] 区域: 0 默认、1 英语、2 阿语（可选）
  static Future<tLrVa3LPDE5> getRecommendList(
      {required int page, int? area}) async {
    return _fpVOhzEEhSab.postDataOrThrow<tLrVa3LPDE5>(
      tWbgtgTZno1.recommendList,
      data: {
        'page': page,
        'uid': tL4btwbgMsml.to.uid,
        if (area != null) 'area': area
      },
      fromJson: (p6LSOXMFczbb) =>
          tLrVa3LPDE5.fromJson(p6LSOXMFczbb as Map<String, dynamic>),
    );
  }

  /// 发起搭讪
  static Future<String> sendGreet(
      {required int fromUid, required int toUid}) async {
    return _fpVOhzEEhSab.postDataOrThrow<String>(
      tWbgtgTZno1.sendGreet,
      data: {'from_uid': fromUid, 'to_uid': toUid},
      fromJson: (pXVV6zbsgWGp) => (pXVV6zbsgWGp ?? '').toString(),
    );
  }

  /// 打招呼语列表（GET）
  static Future<tgfZ8bbfJBFw> getGreetList(
      {required int uid, required String cv}) async {
    return _fpVOhzEEhSab.getDataOrThrow<tgfZ8bbfJBFw>(
      tWbgtgTZno1.greetList,
      queryParameters: {'uid': uid, 'cv': cv},
      fromJson: (p6kmaAxSkqc) =>
          tgfZ8bbfJBFw.fromJson(p6kmaAxSkqc as Map<String, dynamic>),
    );
  }

  /// 拉黑/取消拉黑用户
  static Future<dynamic> blockUser({
    required int from,
    required List<int> targetUidList,
    required e5uyFWblL2v9 userBlackOptStatus,
  }) async {
    return _fpVOhzEEhSab.postDataOrThrow<dynamic>(
      tWbgtgTZno1.blockUser,
      data: {
        'from': from,
        'target_uid_list': targetUidList,
        'user_black_opt_status': userBlackOptStatus.code
      },
      fromJson: (pofq4GbSt2k8) => pofq4GbSt2k8,
    );
  }

  /// 检查是否被拉黑
  static Future<tQ4eEmc8AuRm> checkBlock({required int targetUid}) async {
    return _fpVOhzEEhSab.postDataOrThrow<tQ4eEmc8AuRm>(
      tWbgtgTZno1.checkBlock,
      data: {'target_uid': targetUid},
      fromJson: (p32PtFbRVTG3) =>
          tQ4eEmc8AuRm.fromJson(p32PtFbRVTG3 as Map<String, dynamic>),
    );
  }
}
