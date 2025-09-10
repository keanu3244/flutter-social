import '../http_client.dart';
import '../endpoints.dart';

enum Direction {
  /// 向前
  forward,

  /// 向后
  backward,
}

class ImRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 拉取会话（返回 data，失败抛异常）
  static Future<dynamic> contactFetch({
    required int size,
    required int versionId,
    // 方向
    Direction direction = Direction.forward,

    /// 最后一条消息的bus_type
    int? lastBusType,
  }) async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.contactFetch,
      data: {
        'size': size,
        'version_id': versionId,
        'direction': direction.index,
        'last_bus_type': lastBusType,
      },
      fromJson: (d) => d,
    );
  }
}
