/// 通话状态枚举（统一驱动页面与流程）
///
/// idle            空闲
/// ringingOutgoing 我方发起呼叫，等待对方接听
/// ringingIncoming 来电响铃，等待我方选择
/// connecting      双方已同意，等待建立媒体通道
/// inCall          通话中
/// ended           已结束（包含被拒绝/取消/超时/挂断）
enum CallState {
  idle,
  ringingOutgoing,
  ringingIncoming,
  connecting,
  inCall,
  ended,
}

