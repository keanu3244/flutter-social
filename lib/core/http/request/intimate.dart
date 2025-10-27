import '../../../data/models/intimate_models.dart';
import '../endpoints.dart';
import '../http_client.dart';

/// 亲密联系人接口
class IntimateRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取亲密联系人列表
  static Future<IntimateListResponseData> list({
    required int page,
    required int pageSize,
  }) async {
    return _httpClient.getDataOrThrow<IntimateListResponseData>(
      IntimateEndpoints.list,
      queryParameters: {'page': page, 'pageSize': pageSize},
      fromJson: IntimateListResponseData.fromJson,
    );
  }
}
