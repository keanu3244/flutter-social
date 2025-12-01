class LoginRequest {
  final String deviceId;

  LoginRequest({required this.deviceId});

  Map<String, dynamic> toJson() {
    return {'device_id': deviceId};
  }
}

class LoginResponse {
  final int uid;
  final String session;
  final bool firstLogin;

  LoginResponse({
    required this.uid,
    required this.session,
    required this.firstLogin,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      uid: json['uid'] as int,
      session: json['session'] as String,
      firstLogin: json['first_login'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {'uid': uid, 'session': session, 'first_login': firstLogin};
  }
}

// 移除本地 UserInfo，占用名改由 user_models.dart 提供更完整的用户资料模型。

/// 手机验证码请求来源
enum PhoneCodeSource {
  /// 登录/注册页面
  register('register'),

  /// 手机号绑定页面
  bind('bind');

  final String value;
  const PhoneCodeSource(this.value);
}

/// 发送手机验证码请求
class PhoneCodeRequest {
  /// 手机号区码
  final String phoneArea;

  /// 公钥加密后手机号码（不带手机区码加密）
  final String phone;

  /// md5加密手机号码
  final String secret;

  /// 请求页面
  final PhoneCodeSource source;

  /// 国家编码
  final String region;

  PhoneCodeRequest({
    required this.phoneArea,
    required this.phone,
    required this.secret,
    required this.source,
    required this.region,
  });

  Map<String, dynamic> toJson() {
    return {
      'phone_area': phoneArea,
      'phone': phone,
      'secret': secret,
      'source': source.value,
      'region': region,
    };
  }
}

/// 发送手机验证码响应
class PhoneCodeResponse {
  final String requestId;

  PhoneCodeResponse({required this.requestId});

  factory PhoneCodeResponse.fromJson(Map<String, dynamic> json) {
    return PhoneCodeResponse(
      requestId: json['request_id'] as String? ?? '',
    );
  }
}

/// 手机号登录请求
class PhoneLoginRequest {
  /// 验证码发送结果id（发送验证码接口返回数据）
  final String requestId;

  /// md5加密手机号&验证码，加密格式：md5(手机号#验证码)
  final String secret;

  /// 公钥加密后手机号码
  final String phone;

  /// 手机号区码
  final String phoneArea;

  /// 手机号区码对应国家编码
  final String phoneCountry;

  /// 验证码
  final String code;

  /// sim卡国家编码
  final String simCountry;

  /// sim卡运营商
  final String simOper;

  /// 时区
  final String timezone;

  PhoneLoginRequest({
    required this.requestId,
    required this.secret,
    required this.phone,
    required this.phoneArea,
    required this.phoneCountry,
    required this.code,
    required this.simCountry,
    required this.simOper,
    required this.timezone,
  });

  Map<String, dynamic> toJson() {
    return {
      'request_id': requestId,
      'secret': secret,
      'phone': phone,
      'phone_area': phoneArea,
      'phone_country': phoneCountry,
      'code': code,
      'sim_country': simCountry,
      'sim_oper': simOper,
      'timezone': timezone,
    };
  }
}
