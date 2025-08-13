class LoginRequest {
  final String deviceId;

  LoginRequest({required this.deviceId});

  Map<String, dynamic> toJson() {
    return {'device_id': deviceId};
  }
}

class LoginResponse {
  final String? token;
  final UserInfo? userInfo;

  LoginResponse({this.token, this.userInfo});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] as String?,
      userInfo: json['user_info'] != null
          ? UserInfo.fromJson(json['user_info'] as Map<String, dynamic>)
          : null,
    );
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
