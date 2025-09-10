import '../../../data/models/login_models.dart';
import '../http_client.dart';
import '../endpoints.dart';

class UserRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 快速登录（返回解析后的数据，失败抛异常）
  static Future<LoginResponse> singleLogin(
    LoginRequest data,
  ) async {
    return _httpClient.postDataOrThrow<LoginResponse>(
      UserEndpoints.singleLogin,
      data: data.toJson(),
      fromJson: (d) => LoginResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 获取用户信息（返回 data，失败抛异常）
  static Future<dynamic> getUserInfo(int? getUid) async {
    return _httpClient.getDataOrThrow<dynamic>(
      UserEndpoints.getUserInfo,
      queryParameters: {"get_uid": getUid},
      fromJson: (d) => d,
    );
  }
}
