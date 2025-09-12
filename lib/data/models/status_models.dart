/// 通用的客户端展示状态模型与枚举

// Client show status（增强枚举，显式携带后端数值）
enum ClientShowStatus {
  online(1),
  inCall(2),
  busy(3),
  justActive(4),
  activeOneDayAgo(5),
  activeTowDayAgo(6),
  other(7);

  final int code;
  const ClientShowStatus(this.code);

  static ClientShowStatus fromCode(int v) {
    switch (v) {
      case 1:
        return ClientShowStatus.online;
      case 2:
        return ClientShowStatus.inCall;
      case 3:
        return ClientShowStatus.busy;
      case 4:
        return ClientShowStatus.justActive;
      case 5:
        return ClientShowStatus.activeOneDayAgo;
      case 6:
        return ClientShowStatus.activeTowDayAgo;
      case 7:
      default:
        return ClientShowStatus.other;
    }
  }
}

/// 客户端展示状态（由 TS 接口转换）
/// 对应字段：
/// - is_callable: 是否可呼叫
/// - show_text: 展示文案
/// - show_text_color: 文案颜色
/// - status: 状态码（1=online 2=in_call 3=busy 4=just_active 5=active_one_day_ago 6=active_tow_day_ago 7=other）
/// - status_bg_color: 背景色
/// - status_color: 状态点颜色
class StatusClientShow {
  final bool isCallable;
  final String showText;
  final String showTextColor;
  /// 1=online 2=in_call 3=busy 4=just_active 5=active_one_day_ago 6=active_tow_day_ago 7=other
  final ClientShowStatus status;
  final String statusBgColor;
  final String statusColor;

  const StatusClientShow({
    required this.isCallable,
    required this.showText,
    required this.showTextColor,
    required this.status,
    required this.statusBgColor,
    required this.statusColor,
  });

  factory StatusClientShow.fromJson(Map<String, dynamic> json) => StatusClientShow(
        isCallable: (json['is_callable'] ?? false) as bool,
        showText: (json['show_text'] ?? '') as String,
        showTextColor: (json['show_text_color'] ?? '') as String,
        status: ClientShowStatus.fromCode((json['status'] as num? ?? 7).toInt()),
        statusBgColor: (json['status_bg_color'] ?? '') as String,
        statusColor: (json['status_color'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {
        'is_callable': isCallable,
        'show_text': showText,
        'show_text_color': showTextColor,
        'status': status.code,
        'status_bg_color': statusBgColor,
        'status_color': statusColor,
      };
}

