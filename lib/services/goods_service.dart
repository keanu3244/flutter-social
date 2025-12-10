import 'dart:async';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../constants/h5_web_link.dart';
import '../core/http/request/pay.dart';
import '../core/logger/app_logger.dart';
import '../data/models/pay_models.dart';
import '../data/repository/coin_store_repository.dart';
import '../features/first_charge/first_charge_feature.dart';
import '../features/goods/goods_countdown_timer.dart';
import '../i18n/translation_keys.dart';
import '../pages/h5_web/h5_web_arguments.dart';
import '../routes/app_routes.dart';
import 'app_config_service.dart';
import 'event_bus_service.dart';
import 'events/order_events.dart';
import 'purchase_service/purchase_service.dart';
import 'user_service.dart';

/// 金币商店服务：统一维护支付渠道、商品档位与下单能力
class GoodsService extends GetxService {
  GoodsService({
    required CoinStoreRepository repository,
    required FirstChargeFeature firstChargeFeature,
  }) : _repository = repository,
       _firstChargeFeature = firstChargeFeature;

  static GoodsService get to => Get.find<GoodsService>();

  final UserService _userService = UserService.to;
  final CoinStoreRepository _repository;
  final FirstChargeFeature _firstChargeFeature;
  final AppConfigService _appConfigService = AppConfigService.to;
  final EventBusService _eventBus = EventBusService.to;

  final RxBool pageLoading = false.obs;
  final RxBool channelLoading = false.obs;
  final RxBool productLoading = false.obs;
  final RxBool confirming = false.obs;

  final RxList<MannerItem> channels = <MannerItem>[].obs;
  final Rxn<MannerItem> selectedChannel = Rxn<MannerItem>();
  final RxInt selectedChannelIndex = (-1).obs;

  final RxList<ProductItem> products = <ProductItem>[].obs;
  final Rxn<ProductItem> selectedProduct = Rxn<ProductItem>();
  final RxInt selectedProductIndex = (-1).obs;

  final Rxn<GoodsError> error = Rxn<GoodsError>();

  String? _latestProductRequestKey;

  Timer? _orderPollingTimer;
  String? _pendingOrderId;
  bool _orderPollingBusy = false;
  int _orderPollingAttempts = 0;
  static const int _maxOrderPollingAttempts = 20;
  static const Duration _orderPollingInterval = Duration(seconds: 3);
  StreamSubscription<OrderNotificationEvent>? _orderNotificationSub;

  // 监听登录态变化：登录后自动刷新金币商店；登出后清空状态
  Worker? _uidWorker;

  // 当已有刷新任务在进行时，记录一次额外刷新需求，避免登录阶段的刷新被忽略
  bool _pendingRefresh = false;

  FirstChargeFeature get firstChargeFeature => _firstChargeFeature;

  // ======================== 商品倒计时（10分钟循环） ========================
  static const int _goodsCountdownCycleSeconds = 10 * 60;
  final GoodsCountdownTimer _goodsTimer = GoodsCountdownTimer(
    cycleSeconds: _goodsCountdownCycleSeconds,
  );

  /// 商品倒计时文本：未启动/为 0 时返回 "00:00"；小时为 0 时按 "00:mm:ss"；否则 "HH:mm:ss"。
  String get goodsCountdownText {
    final int seconds = _goodsTimer.remainingSeconds.value;
    if (seconds <= 0) return '00:00';
    final Duration duration = Duration(seconds: seconds);
    final int hours = duration.inHours;
    final int minutes = duration.inMinutes.remainder(60);
    final int secs = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:'
          '${minutes.toString().padLeft(2, '0')}:'
          '${secs.toString().padLeft(2, '0')}';
    }
    return '00:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  /// 启动应用时调用，串行刷新钱包、渠道与商品
  Future<void> bootstrap() async {
    if (pageLoading.value) return;
    await refreshAll();
    unawaited(_appConfigService.ensureLoaded());
  }

  @override
  void onInit() {
    super.onInit();
    _orderNotificationSub = _eventBus.on<OrderNotificationEvent>().listen(
      _onOrderNotification,
    );
    // 登录态变化时，自动刷新或清空金币商店数据
    _uidWorker = ever<bool>(_userService.isLoggedIn, (isLoggedIn) async {
      if (isLoggedIn) {
        // 避免并发重复拉取，由 pageLoading 自身防抖
        unawaited(refreshAll());
      } else {
        // 登出：停止轮询并清空本地状态，避免残留数据
        _stopOrderPolling();
        pageLoading.value = false;
        channelLoading.value = false;
        productLoading.value = false;
        confirming.value = false;

        channels.clear();
        products.clear();
        selectedChannel.value = null;
        selectedProduct.value = null;
        selectedChannelIndex.value = -1;
        selectedProductIndex.value = -1;
        _firstChargeFeature.reset();
        _goodsTimer.stop();
        _latestProductRequestKey = null;
        error.value = null;
      }
    });
  }

  @override
  void onClose() {
    _stopOrderPolling();
    _orderNotificationSub?.cancel();
    _uidWorker?.dispose();
    _goodsTimer.dispose();
    super.onClose();
  }

  Future<void> refreshAll() async {
    if (pageLoading.value) {
      _pendingRefresh = true;
      return;
    }

    pageLoading.value = true;
    error.value = null;
    try {
      await _userService.refreshWalletInfo();
      await _loadChannels();
    } catch (e, s) {
      error.value = GoodsError(GoodsErrorType.network, '$e');
      appLogger.logger.e(
        '刷新金币商店失败',
        error: e,
        stackTrace: s,
      );
      SmartDialog.showToast(TranslationKeys.systemError.tr);
    } finally {
      pageLoading.value = false;
      if (_pendingRefresh) {
        _pendingRefresh = false;
        await refreshAll();
      }
    }
  }

  /// 拉取渠道列表并根据现有选择加载初始商品
  Future<void> _loadChannels() async {
    final int? uid = _userService.uid;
    if (uid == null) {
      final GoodsError err = GoodsError(
        GoodsErrorType.notLoggedIn,
        TranslationKeys.notLoggedIn.tr,
      );
      error.value = err;
      channels.clear();
      products.clear();
      selectedChannel.value = null;
      selectedProduct.value = null;
      selectedChannelIndex.value = -1;
      selectedProductIndex.value = -1;
      _firstChargeFeature.reset();
      _goodsTimer.stop();
      _latestProductRequestKey = null;
      SmartDialog.showToast(err.message);
      return;
    }

    channelLoading.value = true;
    try {
      final List<MannerItem> fetched = await _repository.fetchChannels(
        uid: uid,
      );
      channels.assignAll(fetched);
      if (fetched.isNotEmpty) {
        error.value = null;
      }
      if (fetched.isEmpty) {
        selectedChannel.value = null;
        selectedChannelIndex.value = -1;
        products.clear();
        selectedProduct.value = null;
        selectedProductIndex.value = -1;
        _firstChargeFeature.reset();
        _goodsTimer.stop();
        _latestProductRequestKey = null;
        return;
      }

      final int nextIndex = fetched.indexWhere(
        (e) => e.mannerId == selectedChannel.value?.mannerId && e.subChannel == selectedChannel.value?.subChannel,
      );
      if (nextIndex >= 0) {
        selectedChannelIndex.value = nextIndex;
        selectedChannel.value = fetched[nextIndex];
      } else {
        selectedChannelIndex.value = 0;
        selectedChannel.value = fetched.first;
      }
      await _loadProductsForSelected(uid: uid);
    } catch (e, s) {
      error.value = GoodsError(GoodsErrorType.network, '$e');
      appLogger.logger.e(
        '获取充值渠道失败',
        error: e,
        stackTrace: s,
      );
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      channelLoading.value = false;
    }
  }

  Future<void> selectChannel(MannerItem channel) async {
    final int index = channels.indexOf(channel);
    if (index < 0) return;
    if (selectedChannelIndex.value == index) return;
    selectedChannelIndex.value = index;
    selectedChannel.value = channel;
    selectedProductIndex.value = -1;
    selectedProduct.value = null;
    final int? uid = _userService.uid;
    if (uid == null) return;
    await _loadProductsForSelected(uid: uid);
  }

  /// 针对当前选中渠道刷新商品列表，使用请求 Key 避免竞态覆盖
  Future<void> _loadProductsForSelected({required int uid}) async {
    final MannerItem? channel = selectedChannel.value;
    final PaymentManner? manner = channel?.mannerId;
    if (channel == null || manner == null) {
      products.clear();
      selectedProduct.value = null;
      selectedProductIndex.value = -1;
      _firstChargeFeature.reset();
      _goodsTimer.stop();
      _latestProductRequestKey = null;
      return;
    }

    final String requestKey = _buildChannelKey(channel);
    _latestProductRequestKey = requestKey;
    productLoading.value = true;
    try {
      final GetProductsListResponse productResponse = await _repository.fetchProducts(
        uid: uid,
        manner: manner,
        subChannel: channel.subChannel,
      );
      if (_latestProductRequestKey != requestKey) {
        return;
      }

      products.assignAll(productResponse.payments);
      if (products.isEmpty) {
        selectedProduct.value = null;
        selectedProductIndex.value = -1;
        _goodsTimer.stop();
      } else {
        final ProductItem? defaultProduct = _pickDefaultProduct(products);
        selectedProduct.value = defaultProduct ?? products.first;
        selectedProductIndex.value = defaultProduct != null ? products.indexOf(defaultProduct) : 0;
        _updateGoodsCountdownByProducts(products);
      }

      await _firstChargeFeature.load(
        uid: uid,
        channel: channel,
        requestKey: requestKey,
      );
      error.value = null;
    } catch (e, s) {
      if (_latestProductRequestKey != requestKey) {
        return;
      }
      error.value = GoodsError(GoodsErrorType.network, '$e');
      appLogger.logger.e(
        '获取充值档位失败',
        error: e,
        stackTrace: s,
      );
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      products.clear();
      selectedProduct.value = null;
      selectedProductIndex.value = -1;
      _firstChargeFeature.reset();
      _goodsTimer.stop();
      _latestProductRequestKey = null;
    } finally {
      if (_latestProductRequestKey == requestKey) {
        productLoading.value = false;
      }
    }
  }

  /// 根据商品列表决定是否启动/停止 10 分钟循环倒计时
  void _updateGoodsCountdownByProducts(List<ProductItem> list) {
    final bool hasCountdown = list.any((e) => e.isCountDown == true);
    if (hasCountdown) {
      _goodsTimer.resetCycle();
      _goodsTimer.start();
    } else {
      _goodsTimer.stop();
    }
  }

  void selectProduct(ProductItem product) {
    if (productLoading.value) return;
    final int index = products.indexOf(product);
    if (index < 0) return;
    if (selectedProductIndex.value == index) return;
    selectedProductIndex.value = index;
    selectedProduct.value = product;
  }

  Future<void> confirmRecharge() async {
    final ProductItem? product = selectedProduct.value;
    final MannerItem? manner = selectedChannel.value;
    if (product == null) {
      SmartDialog.showToast(TranslationKeys.coinStoreNoProducts.tr);
      return;
    }
    if (manner == null || manner.mannerId == null) {
      SmartDialog.showToast(TranslationKeys.coinStoreNoChannels.tr);
      return;
    }

    trackFirstRechargePopupClick();
    await _submitOrder(product: product, manner: manner);
  }

  Future<void> confirmFirstCharge(ProductItem product) async {
    final MannerItem? manner = selectedChannel.value;
    if (manner == null || manner.mannerId == null) {
      SmartDialog.showToast(TranslationKeys.coinStoreNoChannels.tr);
      return;
    }
    trackFirstRechargePopupClick();
    await _submitOrder(product: product, manner: manner);
  }

  Future<void> openHistory() async {
    final Uri url = H5WebLink.financeGoldRecord.toUri();
    await AppRoute.h5web.toNamed(
      arguments: H5WebArguments(
        url: url.toString(),
        isAppendedOriginalParams: true,
      ),
    );
  }

  Future<void> openCustomerService() async {
    final Uri url = H5WebLink.helpAndFeedback.toUri();
    await AppRoute.h5web.toNamed(
      arguments: H5WebArguments(
        url: url.toString(),
        isAppendedOriginalParams: true,
      ),
    );
  }

  void setFirstChargeIndex(int index) {
    _firstChargeFeature.selectIndex(index);
  }

  ProductItem? _pickDefaultProduct(List<ProductItem> list) {
    if (list.isEmpty) return null;
    for (final ProductItem item in list) {
      if (item.isDefault == true) return item;
    }
    return null;
  }

  String _buildChannelKey(MannerItem channel) {
    final int id = channel.mannerId?.code ?? 0;
    final String sub = channel.subChannel ?? '';
    return '$id::$sub';
  }

  void _onOrderNotification(OrderNotificationEvent event) {
    if (event.orderId.isEmpty) return;
    _handleOrderCreated(event.orderId);
    unawaited(_pollOrderStatus());
  }

  Future<void> _submitOrder({
    required ProductItem product,
    required MannerItem manner,
  }) async {
    final PaymentManner? mannerId = manner.mannerId;
    final int? chargeId = product.id;
    if (chargeId == null) {
      SmartDialog.showToast(TranslationKeys.systemError.tr);
      return;
    }
    if (mannerId == null) {
      SmartDialog.showToast(TranslationKeys.coinStoreNoChannels.tr);
      return;
    }
    if (mannerId == PaymentManner.apple || mannerId == PaymentManner.google) {
      await _handleIapPurchase(product: product);
      return;
    }

    confirming.value = true;
    try {
      final CreateOrderResponse res = await PayRequest.createOrder(
        chargeId: chargeId,
        mannerId: mannerId,
        subChannel: manner.subChannel,
        fBackU: 'third_party_payment_jump',
        fFailU: 'third_party_payment_jump',
      );

      if ((res.href?.isNotEmpty ?? false)) {
        _handleOrderCreated(res.orderId);
        final bool external = manner.isOutside ?? false;
        await _openPaymentUrl(res.href!, external: external);
      } else {
        _handleOrderCreated(res.orderId);
        if ((res.orderId?.isNotEmpty ?? false)) {
          // 无跳转链接时仍尝试轮询订单状态
        } else {
          SmartDialog.showToast(TranslationKeys.systemError.tr);
        }
      }
    } catch (e, s) {
      appLogger.logger.e(
        '创建订单失败',
        error: e,
        stackTrace: s,
      );
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      confirming.value = false;
    }
  }

  void _handleOrderCreated(String? orderId) {
    if (orderId == null || orderId.isEmpty) return;
    _pendingOrderId = orderId;
    _orderPollingAttempts = 0;
    _orderPollingBusy = false;
    _orderPollingTimer?.cancel();
    _orderPollingTimer = Timer.periodic(
      _orderPollingInterval,
      (_) => _pollOrderStatus(),
    );
  }

  Future<void> _pollOrderStatus() async {
    if (_orderPollingBusy) return;
    final String? orderId = _pendingOrderId;
    if (orderId == null || orderId.isEmpty) {
      _stopOrderPolling();
      return;
    }
    if (_orderPollingAttempts >= _maxOrderPollingAttempts) {
      _stopOrderPolling();
      _trackFirstRechargeResult(success: false);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      return;
    }
    _orderPollingAttempts++;
    _orderPollingBusy = true;
    try {
      final OrderStatusData data = await PayRequest.getOrderStatus(
        orderId: orderId,
      );
      final OrderStatus? status = data.status;
      if (status == OrderStatus.paid) {
        await _handleOrderPaid(data);
      } else if (status == OrderStatus.failed) {
        _stopOrderPolling();
        _trackFirstRechargeResult(success: false);
        SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      }
    } catch (e, s) {
      appLogger.logger.e(
        '查询订单状态失败',
        error: e,
        stackTrace: s,
      );
    } finally {
      _orderPollingBusy = false;
    }
  }

  Future<void> _handleOrderPaid(OrderStatusData data) async {
    _stopOrderPolling();
    await _onRechargePaid();
  }

  Future<void> _onRechargePaid() async {
    // 要求：内购或三方支付成功后立即清理首充倒计时
    try {
      _firstChargeFeature.stopCountdown();
    } catch (_) {}
    _trackFirstRechargeResult(success: true);
    try {
      await _userService.refreshWalletInfo();
    } catch (_) {}
    unawaited(refreshAll());
    try {
      await SmartDialog.dismiss(tag: 'first-charge-dialog');
    } catch (_) {}
    SmartDialog.showToast(TranslationKeys.coinStorePaymentSuccess.tr);
  }

  Future<void> _handleIapPurchase({required ProductItem product}) async {
    final int? chargeId = product.id;
    if (chargeId == null) {
      SmartDialog.showToast(TranslationKeys.systemError.tr);
      return;
    }

    confirming.value = true;
    try {
      final PurchaseResult result = await PurchaseService.to.launchPay(
        chargeId,
        'first_charge_popup',
      );
      if (result.status == RechargeStatus.paySuccess) {
        await _onRechargePaid();
      } else {
        _trackFirstRechargeResult(success: false);
      }
    } catch (e, s) {
      appLogger.logger.e(
        '首充内购流程异常',
        error: e,
        stackTrace: s,
      );
      _trackFirstRechargeResult(success: false);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      confirming.value = false;
    }
  }

  void _stopOrderPolling() {
    _orderPollingTimer?.cancel();
    _orderPollingTimer = null;
    _pendingOrderId = null;
    _orderPollingAttempts = 0;
    _orderPollingBusy = false;
  }

  void trackFirstRechargeEnterShow() {
    appLogger.logger.d('首充入口曝光');
  }

  void trackFirstRechargeEnterClick() {
    appLogger.logger.d('首充入口点击');
  }

  void trackFirstRechargePopupShow() {
    appLogger.logger.d('首充弹窗曝光');
  }

  void trackFirstRechargePopupClick() {
    appLogger.logger.d('首充弹窗点击');
  }

  void _trackFirstRechargeResult({required bool success}) {
    appLogger.logger.d('首充支付结果: success=$success');
  }

  // 已使用 H5WebLink.toUri 统一生成 H5 地址，此处移除未使用的方法。

  Future<void> _openPaymentUrl(String url, {required bool external}) async {
    // 变更：统一改为使用内置 H5 WebView 页面承载三方支付流程，
    // 依赖 lib/pages/h5_web/* 处理页面标题、外部 Scheme 跳转与回跳参数（third_party_payment_jump）。
    if (url.isEmpty) return;
    try {
      await AppRoute.h5web.toNamed(
        arguments: H5WebArguments(
          url: url,
          // 不追加原始业务参数，保持与服务端下发的支付链接一致
          isAppendedOriginalParams: false,
          // 可按需指定标题/是否展示原生导航栏
          // navTitle: TranslationKeys.recharge.tr,
          // showBar: true,
        ),
      );
    } catch (e, s) {
      appLogger.logger.e(
        '打开支付 H5 失败',
        error: e,
        stackTrace: s,
      );
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }
}

class GoodsError {
  const GoodsError(this.type, this.message);

  final GoodsErrorType type;
  final String message;
}

enum GoodsErrorType { notLoggedIn, network, unknown }
