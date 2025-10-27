import 'user_models.dart';

/// 呼叫来源枚举
enum CallFrom {
  other(0),
  home(1),
  profile(2),
  imChat(3),
  speedEntry(4),
  imCallRecord(5),
  homeAll(101),
  homeAsian(102),
  homeEnglish(103),
  intimate(401),
  callHistory(402);

  final int code;
  const CallFrom(this.code);

  static CallFrom fromCode(int value) {
    return CallFrom.values.firstWhere(
      (e) => e.code == value,
      orElse: () => CallFrom.other,
    );
  }
}

/// 拨打接口返回信息
class LinkCallResponse {
  /// 当前呼叫的连线 ID
  final String liveId;

  /// 呼叫消耗的金币单位
  final num costUnit;

  const LinkCallResponse({required this.liveId, required this.costUnit});

  factory LinkCallResponse.fromJson(Map<String, dynamic> json) =>
      LinkCallResponse(
        liveId: (json['live_id'] ?? '') as String,
        costUnit: json['cost_unit'] as num? ?? 0,
      );

  Map<String, dynamic> toJson() => {'live_id': liveId, 'cost_unit': costUnit};
}

/// 获取 Zego token 返回
class ZegoTokenResponse {
  /// Zego 应用 ID
  final int appId;

  /// 鉴权 token
  final String token;

  const ZegoTokenResponse({required this.appId, required this.token});

  factory ZegoTokenResponse.fromJson(Map<String, dynamic> json) =>
      ZegoTokenResponse(
        appId: (json['app_id'] as num? ?? 0).toInt(),
        token: (json['token'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {'app_id': appId, 'token': token};
}

/// 机器人视频信息
class RobotVideoResponseData {
  final int uid;
  final String nickname;
  final String avatarUrl;
  final String streamUrl;
  final int recordId;
  final String? countryName;
  final int gender;
  final int age;
  final bool hasTwoCompleted;
  final int remainingCount;

  const RobotVideoResponseData({
    required this.uid,
    required this.nickname,
    required this.avatarUrl,
    required this.streamUrl,
    required this.recordId,
    this.countryName,
    required this.gender,
    required this.age,
    required this.hasTwoCompleted,
    required this.remainingCount,
  });

  factory RobotVideoResponseData.fromJson(Map<String, dynamic> json) =>
      RobotVideoResponseData(
        uid: (json['uid'] as num? ?? 0).toInt(),
        nickname: (json['nickname'] ?? '') as String,
        avatarUrl: (json['avatar_url'] ?? '') as String,
        streamUrl: (json['stream_url'] ?? '') as String,
        recordId: (json['record_id'] as num? ?? 0).toInt(),
        countryName: json['country_name']?.toString(),
        gender: (json['gender'] as num? ?? 0).toInt(),
        age: (json['age'] as num? ?? 0).toInt(),
        hasTwoCompleted: (json['has_two_completed'] ?? false) as bool,
        remainingCount: (json['remaining_count'] as num? ?? 0).toInt(),
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'nickname': nickname,
    'avatar_url': avatarUrl,
    'stream_url': streamUrl,
    'record_id': recordId,
    'country_name': countryName,
    'gender': gender,
    'age': age,
    'has_two_completed': hasTwoCompleted,
    'remaining_count': remainingCount,
  };
}

/// 主动拨打机器人视频返回
class RobotFixVideoResponseData {
  final int uid;
  final String nickname;
  final int gender;
  final int age;
  final String avatarUrl;
  final String streamUrl;
  final int recordId;
  final bool paid;
  final String? countryName;
  final bool? hasTwoCompleted;

  const RobotFixVideoResponseData({
    required this.uid,
    required this.nickname,
    required this.gender,
    required this.age,
    required this.avatarUrl,
    required this.streamUrl,
    required this.recordId,
    required this.paid,
    this.countryName,
    this.hasTwoCompleted,
  });

  factory RobotFixVideoResponseData.fromJson(Map<String, dynamic> json) =>
      RobotFixVideoResponseData(
        uid: (json['uid'] as num? ?? 0).toInt(),
        nickname: (json['nickname'] ?? '') as String,
        gender: (json['gender'] as num? ?? 0).toInt(),
        age: (json['age'] as num? ?? 0).toInt(),
        avatarUrl: (json['avatar_url'] ?? '') as String,
        streamUrl: (json['stream_url'] ?? '') as String,
        recordId: (json['record_id'] as num? ?? 0).toInt(),
        paid: (json['paid'] ?? false) as bool,
        countryName: json['country_name']?.toString(),
        hasTwoCompleted: json['has_two_completed'] as bool?,
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'nickname': nickname,
    'gender': gender,
    'age': age,
    'avatar_url': avatarUrl,
    'stream_url': streamUrl,
    'record_id': recordId,
    'paid': paid,
    'country_name': countryName,
    'has_two_completed': hasTwoCompleted,
  };
}

/// 通话记录信息
class CallRecordData {
  final int uid;
  final String portrait;
  final String nick;
  final bool online;
  final int handUpType;
  final int calledDuration;
  final int callTime;
  final AppI18n? texts;

  const CallRecordData({
    required this.uid,
    required this.portrait,
    required this.nick,
    required this.online,
    required this.handUpType,
    required this.calledDuration,
    required this.callTime,
    this.texts,
  });

  factory CallRecordData.fromJson(Map<String, dynamic> json) => CallRecordData(
    uid: (json['uid'] as num? ?? 0).toInt(),
    portrait: (json['portrait'] ?? '') as String,
    nick: (json['nick'] ?? '') as String,
    online: (json['online'] ?? false) as bool,
    handUpType: (json['hand_up_type'] as num? ?? 0).toInt(),
    calledDuration: (json['called_duration'] as num? ?? 0).toInt(),
    callTime: (json['call_time'] as num? ?? 0).toInt(),
    texts: json['texts'] == null
        ? null
        : AppI18n.fromJson(json['texts'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'portrait': portrait,
    'nick': nick,
    'online': online,
    'hand_up_type': handUpType,
    'called_duration': calledDuration,
    'call_time': callTime,
    'texts': texts?.toJson(),
  };
}
