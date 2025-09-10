import '../../../data/models/api_response.dart';
import '../../../data/models/anchor_models.dart';
import '../http_client.dart';

/// 应用相关接口
class AppRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取活动/资源位配置
  /// POST /api/app/active/activity_conf/get
  static const String activityConfigApi = '/api/app/active/activity_conf/get';

  static Future<ApiResponse<GetActivityConfigResponseData>> getActivityConfig({
    required BannerResourceType type,
  }) async {
    final response = await _httpClient.post(
      activityConfigApi,
      data: {
        'type': type.value,
      },
    );
    return ApiResponse.fromJson(
      response.data,
      (data) => GetActivityConfigResponseData.fromJson(data as Map<String, dynamic>),
    );
  }
}

