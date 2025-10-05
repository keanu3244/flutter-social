import '../../../data/models/login_models.dart';
import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class t2uOfkc3ptsC {
  static final tEeY76bzJVcw _fZ3kH4bnkmm2 = tEeY76bzJVcw();

  /// 快速登录（返回解析后的数据，失败抛异常）
  static Future<tNTeON4cU1eb> singleLogin(t77jR6bODaDX pfk3KHYB5JS) async {
    return _fZ3kH4bnkmm2.postDataOrThrow<tNTeON4cU1eb>(
      tA6uU42suh0.singleLogin,
      data: pfk3KHYB5JS.toJson(),
      fromJson: (p83fMZbsFIxo) =>
          tNTeON4cU1eb.fromJson(p83fMZbsFIxo as Map<String, dynamic>),
    );
  }

  /// 获取用户信息（强类型返回 UserInfo，失败抛异常）
  static Future<um.tAZ5r0bEhciV> getUserInfo(int? pEmrQwT1qSN) async {
    return _fZ3kH4bnkmm2.getDataOrThrow<um.tAZ5r0bEhciV>(
      tA6uU42suh0.getUserInfo,
      queryParameters: {"get_uid": pEmrQwT1qSN},
      fromJson: (pmWXZHG7nAV) =>
          um.tAZ5r0bEhciV.fromJson(pmWXZHG7nAV as Map<String, dynamic>),
    );
  }

  /// 搜索用户信息（GET）
  /// 参数：uid（必填，string），cv（可选）
  /// 返回：GetUserInfoSearchResponseData
  static Future<um.tVNUrCXgijy> searchUserInfo({
    required String uid,
    String? cv,
  }) async {
    return _fZ3kH4bnkmm2.getDataOrThrow<um.tVNUrCXgijy>(
      tA6uU42suh0.userInfoSearch,
      queryParameters: {
        'uid': uid,
        if (cv != null) 'cv': cv,
      },
      fromJson: (pa4NpHbwWwUC) =>
          um.tVNUrCXgijy.fromJson(pa4NpHbwWwUC as Map<String, dynamic>),
    );
  }
}
