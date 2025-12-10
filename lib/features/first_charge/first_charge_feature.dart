import 'package:get/get.dart';

import '../../core/logger/app_logger.dart';
import '../../data/models/pay_models.dart';
import '../../data/repository/coin_store_repository.dart';
import 'first_charge_state.dart';
import 'first_charge_timer.dart';

/// 首充功能服务：集中维护首充商品、倒计时与可见性状态
class FirstChargeFeature extends GetxService {
  FirstChargeFeature({
    required CoinStoreRepository repository,
    FirstChargeTimer? timer,
    int countdownCycleSeconds = _defaultCountdownCycleSeconds,
  }) : _repository = repository,
       _timer = timer ?? FirstChargeTimer(cycleSeconds: countdownCycleSeconds) {
    _timerWorker = ever<int>(_timer.remainingSeconds, _handleCountdownTick);
  }

  static const int _defaultCountdownCycleSeconds = 15 * 60;

  static FirstChargeFeature get to => Get.find<FirstChargeFeature>();

  final CoinStoreRepository _repository;
  final FirstChargeTimer _timer;
  final Rx<FirstChargeState> state = FirstChargeState.initial().obs;

  Worker? _timerWorker;
  String? _latestRequestKey;

  @override
  void onClose() {
    _timerWorker?.dispose();
    _timer.dispose();
    super.onClose();
  }

  /// 清空当前首充状态，通常在渠道失效或用户退出时调用
  void reset({String? errorMessage}) {
    _timer.stop();
    _latestRequestKey = null;
    state.value = FirstChargeState.initial().copyWith(
      errorMessage: errorMessage,
    );
  }

  /// 为指定渠道刷新首充商品数据
  Future<void> load({
    required int uid,
    required MannerItem channel,
    required String requestKey,
  }) async {
    final PaymentManner? manner = channel.mannerId;
    if (manner == null) {
      reset();
      return;
    }

    _latestRequestKey = requestKey;
    state.value = state.value.copyWith(loading: true, errorMessage: null);

    try {
      final GetProductsListResponse response = await _repository
          .fetchFirstChargeProducts(
            uid: uid,
            manner: manner,
            subChannel: channel.subChannel,
          );

      if (_latestRequestKey != requestKey) {
        return;
      }

      final List<ProductItem> products = response.payments;
      final bool available = response.isFirstCharge && products.isNotEmpty;
      final FirstChargeState next = state.value.copyWith(
        loading: false,
        available: available,
        products: products,
        selectedIndex: 0,
        countdownSeconds: 0,
      );
      state.value = next;

      // 要求：首充倒计时固定 15 分钟循环，拉取到首充档位即可启动，与商品倒计时独立
      if (available) {
        _timer.resetCycle();
        _timer.start();
      } else {
        _timer.stop();
        _handleCountdownTick(0);
      }
    } catch (e, s) {
      if (_latestRequestKey != requestKey) {
        return;
      }
      appLogger.logger.e(
        '获取首充商品失败',
        error: e,
        stackTrace: s,
      );
      reset(errorMessage: '$e');
      state.value = state.value.copyWith(loading: false);
    }
  }

  /// 更新首充商品选中索引
  void selectIndex(int index) {
    final FirstChargeState current = state.value;
    if (!current.available || current.products.isEmpty) return;
    final int safeIndex = index.clamp(0, current.products.length - 1);
    if (safeIndex == current.selectedIndex) return;
    state.value = current.copyWith(selectedIndex: safeIndex);
  }

  /// 当前倒计时展示文本
  String get countdownText => state.value.countdownText;

  /// 当前首充商品列表
  List<ProductItem> get products => state.value.products;

  /// 当前是否具备首充活动
  bool get isAvailable =>
      state.value.available && state.value.products.isNotEmpty;

  /// 触发倒计时跳变
  void _handleCountdownTick(int seconds) {
    final FirstChargeState current = state.value;
    if (current.countdownSeconds == seconds) return;
    state.value = current.copyWith(countdownSeconds: seconds);
  }

  /// 外部请求停止首充倒计时（例如支付成功后立即清理）
  void stopCountdown() {
    _timer.stop();
    _handleCountdownTick(0);
  }
}
