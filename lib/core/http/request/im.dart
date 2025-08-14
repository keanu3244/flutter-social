import '../../../data/models/api_response.dart';
import '../../../data/models/login_models.dart';
import '../http_client.dart';

enum Direction {
  /// 向前
  forward,

  /// 向后
  backward,
}

class ImRequest {
  static final HttpClient _httpClient = HttpClient();

  static const String contactFetchApi = '/api/v1/im/contact/fetch';

  /// 快速登录
  static Future<ApiResponse<dynamic>> contactFetch({
    required int size,
    required int versionId,
    // 方向
    Direction direction = Direction.forward,

    /// 最后一条消息的bus_type
    int? lastBusType,
  }) async {
    final response = await _httpClient.post(
      contactFetchApi,
      data: {
        'size': size,
        'version_id': versionId,
        'direction': direction.index,
        'last_bus_type': lastBusType,
      },
    );
    return ApiResponse.fromJson(response.data, (data) => data);
  }
}
