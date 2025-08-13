class LoginRequest {
  final String deviceId;
  final String secret;
  final String simCountry;
  final String simOper;
  final String timezone;

  LoginRequest({
    required this.deviceId,
    required this.secret,
    required this.simCountry,
    required this.simOper,
    required this.timezone,
  });

  Map<String, dynamic> toJson() {
    return {
      'device_id': deviceId,
      'secret': secret,
      'sim_country': simCountry,
      'sim_oper': simOper,
      'timezone': timezone,
    };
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
