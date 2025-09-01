import '../../../data/models/api_response.dart';
import '../../../data/models/login_models.dart';
import '../http_client.dart';

class UserRequest {
  static final HttpClient _httpClient = HttpClient();

  static const String singleLoginApi = '/api/user/account/single_login';

  /// 快速登录
  static Future<ApiResponse<LoginResponse>> singleLogin(
    LoginRequest data,
  ) async {
    final response = await _httpClient.post(
      singleLoginApi,
      data: data.toJson(),
    );
    return ApiResponse.fromJson(
      response.data,
      (data) => LoginResponse.fromJson(data as Map<String, dynamic>),
    );
  }

  static const String getUserInfoApi = '/api/user/info/get';

  /// 获取用户信息
  static Future<ApiResponse<dynamic>> getUserInfo(int? getUid) async {
    final response = await _httpClient.get(
      getUserInfoApi,
      queryParameters: {"get_uid": getUid},
    );
    return ApiResponse.fromJson(response.data, (data) => data);
  }
}
