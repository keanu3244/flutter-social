import 'status_models.dart';

/// 在线状态数据
class OnlineStatusData {
  /// 用户ID
  final int uid;

  /// 在线状态
  final bool online;

  /// 当前是否在通话中
  final bool call;

  /// 最后一次心跳的时间戳
  final int onlineTs;

  /// 客户端展示状态
  final StatusClientShow? clientShow;

  const OnlineStatusData({
    required this.uid,
    required this.online,
    required this.call,
    required this.onlineTs,
    this.clientShow,
  });

  factory OnlineStatusData.fromJson(Map<String, dynamic> json) =>
      OnlineStatusData(
        uid: (json['uid'] as num? ?? 0).toInt(),
        online: (json['online'] ?? false) as bool,
        call: (json['call'] ?? false) as bool,
        onlineTs: (json['online_ts'] as num? ?? 0).toInt(),
        clientShow: json['client_show'] == null
            ? null
            : StatusClientShow.fromJson(
                json['client_show'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'online': online,
    'call': call,
    'online_ts': onlineTs,
    'client_show': clientShow?.toJson(),
  };
}
