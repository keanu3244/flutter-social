import '../../../data/models/login_models.dart';
import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class UserRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 快速登录（返回解析后的数据，失败抛异常）
  static Future<LoginResponse> singleLogin(LoginRequest data) async {
    return _httpClient.postDataOrThrow<LoginResponse>(
      UserEndpoints.singleLogin,
      data: data.toJson(),
      fromJson: (d) => LoginResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 获取用户信息（强类型返回 UserInfo，失败抛异常）
  static Future<um.UserInfo> getUserInfo(
    int? getUid, {
    CancelToken? cancelToken,
  }) async {
    return _httpClient.getDataOrThrow<um.UserInfo>(
      UserEndpoints.getUserInfo,
      queryParameters: {"get_uid": getUid},
      cancelToken: cancelToken,
      fromJson: (d) {
        return um.UserInfo.fromJson(d as Map<String, dynamic>);
      },
    );
  }

  /// 搜索用户信息（GET）
  /// 参数：uid（必填，string），cv（可选）
  /// 返回：GetUserInfoSearchResponseData
  static Future<um.GetUserInfoSearchResponseData> searchUserInfo({
    required String uid,
    String? cv,
  }) async {
    return _httpClient.getDataOrThrow<um.GetUserInfoSearchResponseData>(
      UserEndpoints.userInfoSearch,
      queryParameters: {'uid': uid, if (cv != null) 'cv': cv},
      fromJson: (d) =>
          um.GetUserInfoSearchResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 获取用户信息状态
  static Future<dynamic> getUserInfoStatus() async {
    return _httpClient.postDataOrThrow<dynamic>(
      UserEndpoints.userInfoStatus,
      fromJson: (d) => d,
    );
  }

  /// 发送手机验证码
  static Future<PhoneCodeResponse> sendPhoneCode(PhoneCodeRequest data) async {
    return _httpClient.postDataOrThrow<PhoneCodeResponse>(
      UserEndpoints.phoneCode,
      data: data.toJson(),
      fromJson: (d) => PhoneCodeResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 手机号登录
  static Future<LoginResponse> phoneLogin(PhoneLoginRequest data) async {
    return _httpClient.postDataOrThrow<LoginResponse>(
      UserEndpoints.phoneLogin,
      data: data.toJson(),
      fromJson: (d) => LoginResponse.fromJson(d as Map<String, dynamic>),
    );
  }
}
