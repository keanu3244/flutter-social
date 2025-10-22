import '../../constants/app.dart';
import '../../data/models/app_options.dart';

/// AGW 配置，与原生实现保持一致的密钥与网关地址。
class AgwConfig {
  AgwConfig._();

  static AgwEnvironmentOptions get _env {
    final release = AppConstants.agw;
    return release;
  }

  /// AES 密钥（同时作为 IV），与 Swift 侧保持一致。
  static String get secretKey => _env.secretKey;

  /// secretId 前置信息，与 Swift 侧保持一致。
  static String get secretId => _env.secretId;

  /// AGW 网关地址。
  static Uri get agwUri => Uri.parse(_env.host);
}
