/// 首充相关订单通知事件，当客户端回调订单状态时触发
class OrderNotificationEvent {
  const OrderNotificationEvent(this.orderId);

  final String orderId;
}

