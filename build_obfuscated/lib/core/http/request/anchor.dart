import '../../../data/models/anchor_models.dart';
import '../../../services/user_service.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 主播相关接口
class tZlAJNFqCajb {
  static final tYUoGCb9bUFp _fHZTOjSDZ2u = tYUoGCb9bUFp();

  /// 获取主播推荐列表
  /// [page] 页码，从 0 开始
  /// [uid] 访问用户的 uid
  /// [area] 区域: 0 默认、1 英语、2 阿语（可选）
  static Future<tpEkpjblQbGN> getRecommendList(
      {required int page, int? area}) async {
    return _fHZTOjSDZ2u.postDataOrThrow<tpEkpjblQbGN>(
      tlgOuUQtm6ib.recommendList,
      data: {
        'page': page,
        'uid': tBx8KGbOZXjG.to.uid,
        if (area != null) 'area': area
      },
      fromJson: (puVAvS6LIGn) =>
          tpEkpjblQbGN.fromJson(puVAvS6LIGn as Map<String, dynamic>),
    );
  }

  /// 发起搭讪
  static Future<String> sendGreet(
      {required int fromUid, required int toUid}) async {
    return _fHZTOjSDZ2u.postDataOrThrow<String>(
      tlgOuUQtm6ib.sendGreet,
      data: {'from_uid': fromUid, 'to_uid': toUid},
      fromJson: (pIHzmvchxEvz) => (pIHzmvchxEvz ?? '').toString(),
    );
  }

  /// 打招呼语列表（GET）
  static Future<t8MLJ33WGnjb> getGreetList(
      {required int uid, required String cv}) async {
    return _fHZTOjSDZ2u.getDataOrThrow<t8MLJ33WGnjb>(
      tlgOuUQtm6ib.greetList,
      queryParameters: {'uid': uid, 'cv': cv},
      fromJson: (pDTQAlM4A4Z) =>
          t8MLJ33WGnjb.fromJson(pDTQAlM4A4Z as Map<String, dynamic>),
    );
  }

  /// 拉黑/取消拉黑用户
  static Future<dynamic> blockUser({
    required int from,
    required List<int> targetUidList,
    required eHQyOHbHE7Oy userBlackOptStatus,
  }) async {
    return _fHZTOjSDZ2u.postDataOrThrow<dynamic>(
      tlgOuUQtm6ib.blockUser,
      data: {
        'from': from,
        'target_uid_list': targetUidList,
        'user_black_opt_status': userBlackOptStatus.code
      },
      fromJson: (pqrZR0bOj4DS) => pqrZR0bOj4DS,
    );
  }

  /// 检查是否被拉黑
  static Future<tYlG62bexEpM> checkBlock({required int targetUid}) async {
    return _fHZTOjSDZ2u.postDataOrThrow<tYlG62bexEpM>(
      tlgOuUQtm6ib.checkBlock,
      data: {'target_uid': targetUid},
      fromJson: (puzK8ocJtGVV) =>
          tYlG62bexEpM.fromJson(puzK8ocJtGVV as Map<String, dynamic>),
    );
  }
}
