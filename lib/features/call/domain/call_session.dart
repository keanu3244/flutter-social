import 'package:inke_1v1_demo/data/models/im_models.dart' as im;

import 'call_role.dart';

/// 通话会话模型（只保留页面/状态机需要的关键字段）
class CallSession {
  CallSession({
    required this.liveId,
    required this.peerUid,
    required this.peerNickname,
    required this.peerAvatar,
    required this.role,
    required this.mediaType,
    this.costUnit,
    bool? cameraOnPreferred,
    DateTime? inviteAt,
    this.isRobotCall = false,
    this.robotRecordId,
    this.robotStreamUrl,
    this.robotHasTwoCompleted = false,
    this.robotRemainingCount,
  }) : cameraOnPreferred = cameraOnPreferred ?? true,
       inviteAt = inviteAt ?? DateTime.now();

  /// 连线/会话 ID（服务端 live_id）
  final String liveId;
  final int peerUid;
  String peerNickname;
  String peerAvatar;
  final CallRole role;
  final im.MediaType mediaType;
  int? costUnit; // 金币/分钟（优先以长连 media.call 的 cost_unit 为准）

  /// UI 偏好：在"呼叫页"切换，建立媒体后由通话页读取初始化
  bool cameraOnPreferred;

  /// 呼叫发起时间（或来电到达时间）
  final DateTime inviteAt;

  /// 房间号（优先使用长链 live_info.room_id；兜底为 liveId）
  String? roomId;

  /// 我方推流ID（由长链 live_info.stream 中 uid==self 提供）
  String? selfStreamId;

  /// 对方流ID（由长链 live_info.stream 中 uid==peer 提供）
  String? remoteStreamId;

  /// 系统提示文案（live_info.sys_tips_i18n 解析后的当前语言文案）
  String? sysTips;

  // ==================== 机器人通话字段 ====================

  /// 是否为机器人通话（与真实 ZEGO 通话区分）
  final bool isRobotCall;

  /// 机器人视频记录 ID（用于 callSession 接口上报状态）
  final int? robotRecordId;

  /// 机器人 HLS 视频流地址
  final String? robotStreamUrl;

  /// 今日是否已完成两次免费视频（用于判断是否需要弹充值弹窗）
  final bool robotHasTwoCompleted;

  /// 剩余免费次数（来自 peerVideo 接口）
  final int? robotRemainingCount;
}
