import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/online_status_models.dart';

/// 在线状态接口请求
class OnlineStatusRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 刷新在线状态
  ///
  /// 参数：uids - 用户ID列表
  /// 响应：OnlineStatusData 列表
  static Future<List<OnlineStatusData>> refresh({required List<int> uids}) async {
    return _httpClient.postDataOrThrow<List<OnlineStatusData>>(
      OnlineStatusEndpoints.refresh,
      data: {
        'uids': uids,
      },
      fromJson: (d) {
        final list = (d as List<dynamic>? ?? const []);
        return list
            .map((e) => OnlineStatusData.fromJson(e as Map<String, dynamic>))
            .toList();
      },
    );
  }
}

