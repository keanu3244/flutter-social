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
