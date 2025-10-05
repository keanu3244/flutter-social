import '../../../data/models/login_models.dart';
import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class tehbqEbJQ2fn {
  static final twC25AbbdGjj _fs8RXDbjTvMbb = twC25AbbdGjj();

  /// 快速登录（返回解析后的数据，失败抛异常）
  static Future<trxgHqCvV5D> singleLogin(tUfxKNbWeoHr pO0jGcbRmDpl) async {
    return _fs8RXDbjTvMbb.postDataOrThrow<trxgHqCvV5D>(
      tREuZQzRNVP.singleLogin,
      data: pO0jGcbRmDpl.toJson(),
      fromJson: (pXDbdPbP7q1jb) =>
          trxgHqCvV5D.fromJson(pXDbdPbP7q1jb as Map<String, dynamic>),
    );
  }

  /// 获取用户信息（强类型返回 UserInfo，失败抛异常）
  static Future<um.tvgsvvbO9lMhb> getUserInfo(int? pwD6iiMypbkb) async {
    return _fs8RXDbjTvMbb.getDataOrThrow<um.tvgsvvbO9lMhb>(
      tREuZQzRNVP.getUserInfo,
      queryParameters: {"get_uid": pwD6iiMypbkb},
      fromJson: (pIGrcRPhnwo) =>
          um.tvgsvvbO9lMhb.fromJson(pIGrcRPhnwo as Map<String, dynamic>),
    );
  }

  /// 搜索用户信息（GET）
  /// 参数：uid（必填，string），cv（可选）
  /// 返回：GetUserInfoSearchResponseData
  static Future<um.thaj65EybMc> searchUserInfo({
    required String uid,
    String? cv,
  }) async {
    return _fs8RXDbjTvMbb.getDataOrThrow<um.thaj65EybMc>(
      tREuZQzRNVP.userInfoSearch,
      queryParameters: {
        'uid': uid,
        if (cv != null) 'cv': cv,
      },
      fromJson: (pumZ6LbHTN6jb) =>
          um.thaj65EybMc.fromJson(pumZ6LbHTN6jb as Map<String, dynamic>),
    );
  }
}
