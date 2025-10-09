import '../../../data/models/login_models.dart';
import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class tCzfcucj9Ecl {
  static final tbm2p1bTu93c _fU2OO9bdqOT = tbm2p1bTu93c();

  /// 快速登录（返回解析后的数据，失败抛异常）
  static Future<tiYaYjMzjQ> singleLogin(tQJykMbXqAKZ plrRC2Dd598) async {
    return _fU2OO9bdqOT.postDataOrThrow<tiYaYjMzjQ>(
      tZ6CqlYS97j.singleLogin,
      data: plrRC2Dd598.toJson(),
      fromJson: (pLTocdcRDo2b) =>
          tiYaYjMzjQ.fromJson(pLTocdcRDo2b as Map<String, dynamic>),
    );
  }

  /// 获取用户信息（强类型返回 UserInfo，失败抛异常）
  static Future<um.tfsDHRbSDiIH> getUserInfo(int? pBlDscbxTNCk) async {
    return _fU2OO9bdqOT.getDataOrThrow<um.tfsDHRbSDiIH>(
      tZ6CqlYS97j.getUserInfo,
      queryParameters: {"get_uid": pBlDscbxTNCk},
      fromJson: (pfmaudbTPRbY) =>
          um.tfsDHRbSDiIH.fromJson(pfmaudbTPRbY as Map<String, dynamic>),
    );
  }

  /// 搜索用户信息（GET）
  /// 参数：uid（必填，string），cv（可选）
  /// 返回：GetUserInfoSearchResponseData
  static Future<um.tz47TabwCLRi> searchUserInfo({
    required String uid,
    String? cv,
  }) async {
    return _fU2OO9bdqOT.getDataOrThrow<um.tz47TabwCLRi>(
      tZ6CqlYS97j.userInfoSearch,
      queryParameters: {
        'uid': uid,
        if (cv != null) 'cv': cv,
      },
      fromJson: (p6wTYZb99Xek) =>
          um.tz47TabwCLRi.fromJson(p6wTYZb99Xek as Map<String, dynamic>),
    );
  }
}
