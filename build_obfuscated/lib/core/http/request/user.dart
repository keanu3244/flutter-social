import '../../../data/models/login_models.dart';
import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class tgrrOxbj6AGw {
  static final tYUoGCb9bUFp _fNkBDucQaaAH = tYUoGCb9bUFp();

  /// 快速登录（返回解析后的数据，失败抛异常）
  static Future<tL7SrfYOoQB> singleLogin(tWOcCccO5ru1 puQMJePhoOs) async {
    return _fNkBDucQaaAH.postDataOrThrow<tL7SrfYOoQB>(
      twGFK8Kklmhb.singleLogin,
      data: puQMJePhoOs.toJson(),
      fromJson: (pgWfvkclHb5Z) =>
          tL7SrfYOoQB.fromJson(pgWfvkclHb5Z as Map<String, dynamic>),
    );
  }

  /// 获取用户信息（强类型返回 UserInfo，失败抛异常）
  static Future<um.tWIu9pcGQhyz> getUserInfo(int? pBYYfppZ2n1) async {
    return _fNkBDucQaaAH.getDataOrThrow<um.tWIu9pcGQhyz>(
      twGFK8Kklmhb.getUserInfo,
      queryParameters: {"get_uid": pBYYfppZ2n1},
      fromJson: (pCBIc8MQtu) =>
          um.tWIu9pcGQhyz.fromJson(pCBIc8MQtu as Map<String, dynamic>),
    );
  }

  /// 搜索用户信息（GET）
  /// 参数：uid（必填，string），cv（可选）
  /// 返回：GetUserInfoSearchResponseData
  static Future<um.t2rhRn3RITJ> searchUserInfo({
    required String uid,
    String? cv,
  }) async {
    return _fNkBDucQaaAH.getDataOrThrow<um.t2rhRn3RITJ>(
      twGFK8Kklmhb.userInfoSearch,
      queryParameters: {
        'uid': uid,
        if (cv != null) 'cv': cv,
      },
      fromJson: (pYH5eTbawwOQ) =>
          um.t2rhRn3RITJ.fromJson(pYH5eTbawwOQ as Map<String, dynamic>),
    );
  }
}
