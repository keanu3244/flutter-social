/// 登录配置接口返回模型
class LoginConfig {
  /// 心跳检测开关，0 表示关闭，1 表示开启
  final int heartbeatCheck;

  const LoginConfig({
    required this.heartbeatCheck,
  });

  factory LoginConfig.fromJson(Map<String, dynamic> json) {
    final dynamic rawValue = json['heartbeat_check'];
    int parsed = 0;
    if (rawValue is int) {
      parsed = rawValue;
    } else if (rawValue is String) {
      parsed = int.tryParse(rawValue) ?? 0;
    }
    return LoginConfig(heartbeatCheck: parsed);
  }

  Map<String, dynamic> toJson() => {
    'heartbeat_check': heartbeatCheck,
  };

  /// 是否处于审核模式（heartbeat_check 非 0 即代表开启）
  bool get jiabai => heartbeatCheck != 0;
}
