/// 通话结束原因（用于调试与问题追踪，不参与业务逻辑分支）。
enum CallEndReason {
  /// 用户在通话页主动点击挂断。
  manualHangup,

  /// 来电阶段选择拒接。
  rejectIncoming,

  /// 主叫方在响铃阶段主动取消。
  cancelOutgoing,

  /// 后端/对端发出的挂断事件（media.hung-up）。
  remoteHungUp,

  /// 后端/对端发出的取消事件（media.cancel）。
  mediaCancel,

  /// 呼叫阶段 60 秒超时未接通。
  ringingTimeout,

  /// 接听接口返回未接受或失败后强制结束。
  answerRejected,

  /// 接听失败（dn_err=400）导致来电结束。
  answerFailed,

  /// 其它未分类/兜底场景。
  unknown,

  /// 加白模式下的假呼叫超时结束（模拟对方未接听）。
  fakeCallTimeout,

  /// 机器人通话用户主动挂断。
  robotHangup,

  /// 机器人通话用户拒接。
  robotRejected,

  /// 机器人呼入超时未接听。
  robotIncomingTimeout,
}
