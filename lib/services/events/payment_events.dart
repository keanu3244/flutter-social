/// 内购支付成功事件
/// 当任意内购流程（苹果 / 谷歌）在客户端判定支付成功时派发此事件。
class IapPaymentSuccessEvent {
  const IapPaymentSuccessEvent({
    this.orderId,
    this.goodsCode,
  });

  /// 服务器订单号（可能为空）
  final String? orderId;

  /// 商品编码（本地 goodsCode，可用于调试或扩展）
  final int? goodsCode;
}

