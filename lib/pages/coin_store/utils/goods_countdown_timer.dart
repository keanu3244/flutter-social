import 'dart:async';

import 'package:get/get.dart';

/// 商品倒计时工具（10分钟循环）：
/// - 暴露剩余秒数的响应式值，供 UI 使用；
/// - 到 0 自动重置为完整周期并继续循环；
/// - 不随页面可见性/前后台暂停（由业务明确要求）。
class GoodsCountdownTimer {
  GoodsCountdownTimer({required int cycleSeconds})
      : assert(cycleSeconds > 0),
        _cycleSeconds = cycleSeconds,
        remainingSeconds = 0.obs;

  final int _cycleSeconds;
  final RxInt remainingSeconds;

  Timer? _timer;

  /// 开始倒计时；如传入 seedSeconds 则从该值起跳
  void start({int? seedSeconds}) {
    if (seedSeconds != null && seedSeconds > 0) {
      remainingSeconds.value = seedSeconds;
    } else if (remainingSeconds.value <= 0) {
      remainingSeconds.value = _cycleSeconds;
    }

    _timer ??= Timer.periodic(const Duration(seconds: 1), (timer) {
      final int next = remainingSeconds.value - 1;
      if (next <= 0) {
        remainingSeconds.value = _cycleSeconds;
      } else {
        remainingSeconds.value = next;
      }
    });
  }

  /// 重置为完整的倒计时周期
  void resetCycle() {
    remainingSeconds.value = _cycleSeconds;
  }

  /// 停止倒计时并清空剩余时间
  void stop() {
    remainingSeconds.value = 0;
    _timer?.cancel();
    _timer = null;
  }

  /// 释放资源
  void dispose() {
    stop();
  }
}

