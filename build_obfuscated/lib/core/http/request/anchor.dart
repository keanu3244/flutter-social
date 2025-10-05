import '../../../data/models/anchor_models.dart';
import '../../../services/user_service.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 主播相关接口
class t0k447RYbn3 {
  static final tEeY76bzJVcw _fDBleZjUrN0 = tEeY76bzJVcw();

  /// 获取主播推荐列表
  /// [page] 页码，从 0 开始
  /// [uid] 访问用户的 uid
  /// [area] 区域: 0 默认、1 英语、2 阿语（可选）
  static Future<tj8IPkqorDe> getRecommendList(
      {required int page, int? area}) async {
    return _fDBleZjUrN0.postDataOrThrow<tj8IPkqorDe>(
      te1vQti8FDT.recommendList,
      data: {
        'page': page,
        'uid': tbut8icXHKmL.to.uid,
        if (area != null) 'area': area
      },
      fromJson: (pHVnWAj82f8) =>
          tj8IPkqorDe.fromJson(pHVnWAj82f8 as Map<String, dynamic>),
    );
  }

  /// 发起搭讪
  static Future<String> sendGreet(
      {required int fromUid, required int toUid}) async {
    return _fDBleZjUrN0.postDataOrThrow<String>(
      te1vQti8FDT.sendGreet,
      data: {'from_uid': fromUid, 'to_uid': toUid},
      fromJson: (pnc0Ytc0Hle3) => (pnc0Ytc0Hle3 ?? '').toString(),
    );
  }

  /// 打招呼语列表（GET）
  static Future<tf6olNgZqve> getGreetList(
      {required int uid, required String cv}) async {
    return _fDBleZjUrN0.getDataOrThrow<tf6olNgZqve>(
      te1vQti8FDT.greetList,
      queryParameters: {'uid': uid, 'cv': cv},
      fromJson: (pk4Ds4PcexS) =>
          tf6olNgZqve.fromJson(pk4Ds4PcexS as Map<String, dynamic>),
    );
  }

  /// 拉黑/取消拉黑用户
  static Future<dynamic> blockUser({
    required int from,
    required List<int> targetUidList,
    required e00BirbWTelx userBlackOptStatus,
  }) async {
    return _fDBleZjUrN0.postDataOrThrow<dynamic>(
      te1vQti8FDT.blockUser,
      data: {
        'from': from,
        'target_uid_list': targetUidList,
        'user_black_opt_status': userBlackOptStatus.code
      },
      fromJson: (pNdKSCb1ksvP) => pNdKSCb1ksvP,
    );
  }

  /// 检查是否被拉黑
  static Future<t1dvJickAd6r> checkBlock({required int targetUid}) async {
    return _fDBleZjUrN0.postDataOrThrow<t1dvJickAd6r>(
      te1vQti8FDT.checkBlock,
      data: {'target_uid': targetUid},
      fromJson: (peCw4nbWfmAi) =>
          t1dvJickAd6r.fromJson(peCw4nbWfmAi as Map<String, dynamic>),
    );
  }
}
