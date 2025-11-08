import '../endpoints.dart';
import '../http_client.dart';

/// 推送相关接口
class PushRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 注册推送 token
  static Future<void> register({
    required String deviceId,
    required String app,
    required String model,
    required int platform,
    required int version,
    required String id,
    required int pushType,
    required String token,
    Map<String, dynamic>? extraMeta,
  }) async {
    final Map<String, dynamic> meta = <String, dynamic>{
      'push_type': pushType,
      'token': token,
      if (extraMeta != null) ...extraMeta,
    };

    final Map<String, dynamic> payload = <String, dynamic>{
      'device_id': deviceId,
      'app': app,
      'model': model,
      'platform': platform,
      'version': version,
      'id': id,
      'meta': [meta],
    };

    await _httpClient.postDataOrThrow<dynamic>(
      PushEndpoints.register,
      data: payload,
      fromJson: (d) => d,
    );
  }
}
