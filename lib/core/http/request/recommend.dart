import '../../../data/models/recommend_models.dart';
import '../endpoints.dart';
import '../http_client.dart';

/// 推荐相关接口
class RecommendRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取首页标签
  static Future<GetIndexTagResponse> indexTag() async {
    return _httpClient.postDataOrThrow<GetIndexTagResponse>(
      RecommendEndpoints.indexTag,
      fromJson: (d) => GetIndexTagResponse.fromJson(d as Map<String, dynamic>),
    );
  }
}
