import '../../../data/models/anchor_models.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 应用相关接口
class AppRequest {
  static final HttpClient _httpClient = HttpClient();

  static Future<GetActivityConfigResponseData> getActivityConfig({
    required BannerResourceType type,
  }) async {
    return _httpClient.postDataOrThrow<GetActivityConfigResponseData>(
      AppEndpoints.activityConfig,
      data: {
        'type': type.value,
      },
      fromJson: (d) => GetActivityConfigResponseData.fromJson(d as Map<String, dynamic>),
    );
  }
}
