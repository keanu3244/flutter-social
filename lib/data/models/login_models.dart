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

class UserInfo {
  final String? userId;
  final String? username;
  final String? avatar;

  UserInfo({this.userId, this.username, this.avatar});

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      userId: json['user_id'] as String?,
      username: json['username'] as String?,
      avatar: json['avatar'] as String?,
    );
  }
}
