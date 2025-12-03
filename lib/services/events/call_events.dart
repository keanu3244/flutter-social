import '../../features/call/domain/call_end_reason.dart';

/// 通话结束事件
///
/// 当任意通话结束时（无论是主动挂断、被动挂断、超时等）触发此事件。
/// 订阅方可据此刷新通话记录列表或执行其他清理操作。
class CallEndedEvent {
  const CallEndedEvent({
    required this.reason,
    this.liveId,
    this.peerUid,
  });

  /// 通话结束原因
  final CallEndReason reason;

  /// 通话会话 ID（可能为空，如来电未接通）
  final String? liveId;

  /// 对端用户 UID（可能为空）
  final int? peerUid;

  @override
  String toString() =>
      'CallEndedEvent(reason: $reason, liveId: $liveId, peerUid: $peerUid)';
}
