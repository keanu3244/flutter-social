import '../../../services/user_service.dart';
import '../../utils/device_info/device_info_model.dart';
import '../../utils/device_info/device_info_utils.dart';
import '../endpoints.dart';
import '../http_client.dart';

/// 客户端相关辅助接口
class ClientRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 上传激活等客户端日志
  /// POST /api/v1/client/kfk/uploadLog
  /// - 参考 iOS 侧 `RequestConfig` 参数收集逻辑
  static Future<void> uploadLog({
    required String afid,
    required String cv,
    required String osversion,
    required String mdEid,
    required String mdEtype,
  }) async {
    final payload = await _buildPayload(
      afid: afid,
      cv: cv,
      osversion: osversion,
      mdEid: mdEid,
      mdEtype: mdEtype,
    );

    return _httpClient.postDataOrThrow<dynamic>(
      ClientEndpoints.uploadLog,
      data: payload,
      fromJson: (d) => d,
    );
  }

  /// 通用客户端日志上报
  /// POST /api/v1/client/log
  /// - 接收任意 Map 参数并返回服务端的布尔结果
  /// - 需要登录后才能调用，未登录时直接返回 false
  static Future<bool> sendLog(Map<String, dynamic> data) async {
    // 未登录时直接返回 false
    if (!UserService.to.isLoggedIn.value) {
      return false;
    }
    return _httpClient.postDataOrThrow<bool>(
      ClientEndpoints.log,
      data: {"log_info": data},
      fromJson: (d) => d,
    );
  }

  static Future<Map<String, dynamic>> _buildPayload({
    required String afid,
    required String mdEid,
    required String mdEtype,
    required String cv,
    required String osversion,
  }) async {
    final DeviceInfo? deviceInfo = DeviceInfoUtils.allDeviceInfo;
    final String recordTime = DateTime.now().millisecondsSinceEpoch.toString();

    return {
      'afid': afid,
      'uuid': deviceInfo?.udid ?? '',
      'md_eid': mdEid,
      'cv': cv,
      'record_time': recordTime,
      'osversion': osversion,
      'md_etype': mdEtype,
    };
  }
}
