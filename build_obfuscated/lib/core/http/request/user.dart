import '../../../data/models/login_models.dart';
import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class tuXMw4bDxFxfb {
  static final tOesmscLzKxgb _fkwWVObjO8mJ = tOesmscLzKxgb();

  /// 快速登录（返回解析后的数据，失败抛异常）
  static Future<tqIC4NeCyrB> singleLogin(t5IPMVb7e3p3 pF2WsvrNfoE) async {
    return _fkwWVObjO8mJ.postDataOrThrow<tqIC4NeCyrB>(
      tXmgnmvCv0J.singleLogin,
      data: pF2WsvrNfoE.toJson(),
      fromJson: (pOpUM0bbYnN0) =>
          tqIC4NeCyrB.fromJson(pOpUM0bbYnN0 as Map<String, dynamic>),
    );
  }

  /// 获取用户信息（强类型返回 UserInfo，失败抛异常）
  static Future<um.thAeTqcsThO1> getUserInfo(int? pOb3yabc2Nbx) async {
    return _fkwWVObjO8mJ.getDataOrThrow<um.thAeTqcsThO1>(
      tXmgnmvCv0J.getUserInfo,
      queryParameters: {"get_uid": pOb3yabc2Nbx},
      fromJson: (pNgUjjXYCJY) =>
          um.thAeTqcsThO1.fromJson(pNgUjjXYCJY as Map<String, dynamic>),
    );
  }

  /// 搜索用户信息（GET）
  /// 参数：uid（必填，string），cv（可选）
  /// 返回：GetUserInfoSearchResponseData
  static Future<um.t6Jz345Muyf> searchUserInfo({
    required String uid,
    String? cv,
  }) async {
    return _fkwWVObjO8mJ.getDataOrThrow<um.t6Jz345Muyf>(
      tXmgnmvCv0J.userInfoSearch,
      queryParameters: {
        'uid': uid,
        if (cv != null) 'cv': cv,
      },
      fromJson: (ptrYK4bsopQC) =>
          um.t6Jz345Muyf.fromJson(ptrYK4bsopQC as Map<String, dynamic>),
    );
  }
}
