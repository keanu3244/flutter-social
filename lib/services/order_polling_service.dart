import 'dart:async';

import 'package:get/get.dart';

import '../core/http/request/pay.dart';
import '../core/logger/app_logger.dart';
import '../data/models/pay_models.dart';

/// 订单轮询状态
enum OrderPollingStatus {
  /// 轮询中
  polling,

  /// 支付成功
  paySuccess,

  /// 支付失败
  payFailed,

  /// 超时
  timeout,

  /// 已取消
  cancelled,
}

/// 订单轮询结果
class OrderPollingResult {
  final OrderPollingStatus status;
  final OrderStatusData? data;
  final String? errorMessage;

  const OrderPollingResult({
    required this.status,
    this.data,
    this.errorMessage,
  });

  bool get isSuccess => status == OrderPollingStatus.paySuccess;
  bool get isFailed => status == OrderPollingStatus.payFailed;
  bool get isTimeout => status == OrderPollingStatus.timeout;
}

/// 订单状态轮询服务
///
/// 负责轮询订单支付状态，支持超时、取消等功能
class OrderPollingService extends GetxService {
  static OrderPollingService get to => Get.find<OrderPollingService>();

  Timer? _timer;
  String? _pendingOrderId;
  bool _isPolling = false;
  int _attempts = 0;

  // 配置参数
  static const int _maxAttempts = 20; // 最大轮询次数
  static const Duration _pollingInterval = Duration(seconds: 3); // 轮询间隔

  /// 当前是否正在轮询
  bool get isPolling => _isPolling;

  /// 当前轮询的订单 ID
  String? get pendingOrderId => _pendingOrderId;

  @override
  void onClose() {
    stopPolling();
    super.onClose();
  }

  /// 开始轮询订单状态
  ///
  /// [orderId] 要轮询的订单 ID
  /// 返回 Future，成功时包含订单数据，失败或超时时抛出异常
  Future<OrderPollingResult> startPolling(String orderId) async {
    if (_isPolling) {
      appLogger.logger.w('已有轮询任务正在进行，先停止现有任务');
      stopPolling();
    }

    _pendingOrderId = orderId;
    _isPolling = true;
    _attempts = 0;

    appLogger.logger.i('开始轮询订单状态: $orderId');

    final completer = Completer<OrderPollingResult>();

    _timer = Timer.periodic(_pollingInterval, (_) async {
      if (!_isPolling) {
        _timer?.cancel();
        if (!completer.isCompleted) {
          completer.complete(
            const OrderPollingResult(
              status: OrderPollingStatus.cancelled,
              errorMessage: '轮询已取消',
            ),
          );
        }
        return;
      }

      _attempts++;
      appLogger.logger.d('轮询订单状态 (第 $_attempts 次): $orderId');

      // 检查是否超时
      if (_attempts >= _maxAttempts) {
        stopPolling();
        if (!completer.isCompleted) {
          appLogger.logger.w('订单轮询超时: $orderId');
          completer.complete(
            const OrderPollingResult(
              status: OrderPollingStatus.timeout,
              errorMessage: '订单状态查询超时',
            ),
          );
        }
        return;
      }

      try {
        final OrderStatusData orderStatus = await PayRequest.getOrderStatus(
          orderId: orderId,
        );

        // 检查支付状态
        if (orderStatus.status == OrderStatus.paid) {
          stopPolling();
          if (!completer.isCompleted) {
            appLogger.logger.i('订单支付成功: $orderId');
            completer.complete(
              OrderPollingResult(
                status: OrderPollingStatus.paySuccess,
                data: orderStatus,
              ),
            );
          }
        } else if (orderStatus.status == OrderStatus.failed) {
          stopPolling();
          if (!completer.isCompleted) {
            appLogger.logger.w('订单支付失败: $orderId');
            completer.complete(
              OrderPollingResult(
                status: OrderPollingStatus.payFailed,
                data: orderStatus,
                errorMessage: '支付失败',
              ),
            );
          }
        }
        // 其他状态（pending）继续轮询
      } catch (e, s) {
        appLogger.logger.w(
          '轮询订单状态出错: $orderId',
          error: e,
          stackTrace: s,
        );
        // 出错时不立即停止，继续重试
      }
    });

    return completer.future;
  }

  /// 停止当前轮询任务
  void stopPolling() {
    if (!_isPolling) return;

    appLogger.logger.i('停止订单轮询: $_pendingOrderId');
    _timer?.cancel();
    _timer = null;
    _pendingOrderId = null;
    _isPolling = false;
    _attempts = 0;
  }

  /// 重置轮询状态（用于测试或特殊情况）
  void reset() {
    stopPolling();
  }
}
