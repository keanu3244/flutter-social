import '../../../data/models/anchor_models.dart';
import '../../../services/user_service.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 主播相关接口
class t87sfPZsuZA {
  static final tbm2p1bTu93c _fZq3OVFfMzx = tbm2p1bTu93c();

  /// 获取主播推荐列表
  /// [page] 页码，从 0 开始
  /// [uid] 访问用户的 uid
  /// [area] 区域: 0 默认、1 英语、2 阿语（可选）
  static Future<tl3Xsiu4aOf> getRecommendList(
      {required int page, int? area}) async {
    return _fZq3OVFfMzx.postDataOrThrow<tl3Xsiu4aOf>(
      t5NVKcySzVb.recommendList,
      data: {
        'page': page,
        'uid': tM1PembQ6SFA.to.uid,
        if (area != null) 'area': area
      },
      fromJson: (pTSGkebWkne4) =>
          tl3Xsiu4aOf.fromJson(pTSGkebWkne4 as Map<String, dynamic>),
    );
  }

  /// 发起搭讪
  static Future<String> sendGreet(
      {required int fromUid, required int toUid}) async {
    return _fZq3OVFfMzx.postDataOrThrow<String>(
      t5NVKcySzVb.sendGreet,
      data: {'from_uid': fromUid, 'to_uid': toUid},
      fromJson: (pGQDCwbCiawn) => (pGQDCwbCiawn ?? '').toString(),
    );
  }

  /// 打招呼语列表（GET）
  static Future<tTAULGpDP1jb> getGreetList(
      {required int uid, required String cv}) async {
    return _fZq3OVFfMzx.getDataOrThrow<tTAULGpDP1jb>(
      t5NVKcySzVb.greetList,
      queryParameters: {'uid': uid, 'cv': cv},
      fromJson: (pMKnE5v7augb) =>
          tTAULGpDP1jb.fromJson(pMKnE5v7augb as Map<String, dynamic>),
    );
  }

  /// 拉黑/取消拉黑用户
  static Future<dynamic> blockUser({
    required int from,
    required List<int> targetUidList,
    required e2PAincvrV8 userBlackOptStatus,
  }) async {
    return _fZq3OVFfMzx.postDataOrThrow<dynamic>(
      t5NVKcySzVb.blockUser,
      data: {
        'from': from,
        'target_uid_list': targetUidList,
        'user_black_opt_status': userBlackOptStatus.code
      },
      fromJson: (pY1AJQb9fx9d) => pY1AJQb9fx9d,
    );
  }

  /// 检查是否被拉黑
  static Future<tpdeuYb1mncq> checkBlock({required int targetUid}) async {
    return _fZq3OVFfMzx.postDataOrThrow<tpdeuYb1mncq>(
      t5NVKcySzVb.checkBlock,
      data: {'target_uid': targetUid},
      fromJson: (pj1byXbgZR8hb) =>
          tpdeuYb1mncq.fromJson(pj1byXbgZR8hb as Map<String, dynamic>),
    );
  }
}
