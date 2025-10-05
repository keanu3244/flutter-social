import '../../../data/models/anchor_models.dart';
import '../../../services/user_service.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 主播相关接口
class trejzLHrgYab {
  static final twC25AbbdGjj _f0nztBQ3A1t = twC25AbbdGjj();

  /// 获取主播推荐列表
  /// [page] 页码，从 0 开始
  /// [uid] 访问用户的 uid
  /// [area] 区域: 0 默认、1 英语、2 阿语（可选）
  static Future<tGBy7rrXQZq> getRecommendList(
      {required int page, int? area}) async {
    return _f0nztBQ3A1t.postDataOrThrow<tGBy7rrXQZq>(
      tysMvabLFxkt.recommendList,
      data: {
        'page': page,
        'uid': tGzFj3bvSc8k.to.uid,
        if (area != null) 'area': area
      },
      fromJson: (pDZh9jdsg5T) =>
          tGBy7rrXQZq.fromJson(pDZh9jdsg5T as Map<String, dynamic>),
    );
  }

  /// 发起搭讪
  static Future<String> sendGreet(
      {required int fromUid, required int toUid}) async {
    return _f0nztBQ3A1t.postDataOrThrow<String>(
      tysMvabLFxkt.sendGreet,
      data: {'from_uid': fromUid, 'to_uid': toUid},
      fromJson: (pWT0o1bp1fMbb) => (pWT0o1bp1fMbb ?? '').toString(),
    );
  }

  /// 打招呼语列表（GET）
  static Future<thtjXYgtk9w> getGreetList(
      {required int uid, required String cv}) async {
    return _f0nztBQ3A1t.getDataOrThrow<thtjXYgtk9w>(
      tysMvabLFxkt.greetList,
      queryParameters: {'uid': uid, 'cv': cv},
      fromJson: (p4YZzcHzpg) =>
          thtjXYgtk9w.fromJson(p4YZzcHzpg as Map<String, dynamic>),
    );
  }

  /// 拉黑/取消拉黑用户
  static Future<dynamic> blockUser({
    required int from,
    required List<int> targetUidList,
    required eEOPSHbDjvn2 userBlackOptStatus,
  }) async {
    return _f0nztBQ3A1t.postDataOrThrow<dynamic>(
      tysMvabLFxkt.blockUser,
      data: {
        'from': from,
        'target_uid_list': targetUidList,
        'user_black_opt_status': userBlackOptStatus.code
      },
      fromJson: (pmhTkFbPI0CX) => pmhTkFbPI0CX,
    );
  }

  /// 检查是否被拉黑
  static Future<tMgsVfcwcZhw> checkBlock({required int targetUid}) async {
    return _f0nztBQ3A1t.postDataOrThrow<tMgsVfcwcZhw>(
      tysMvabLFxkt.checkBlock,
      data: {'target_uid': targetUid},
      fromJson: (pbfzwdcTzfdt) =>
          tMgsVfcwcZhw.fromJson(pbfzwdcTzfdt as Map<String, dynamic>),
    );
  }
}
