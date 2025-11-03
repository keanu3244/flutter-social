import 'dart:async';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app.dart';
import '../core/http/request/pay.dart';
import '../core/logger/app_logger.dart';
import '../data/models/pay_models.dart';
import '../i18n/translation_keys.dart';
import '../routes/app_routes.dart';
import '../pages/coin_store/data/coin_store_repository.dart';
import '../pages/coin_store/utils/first_charge_timer.dart';
import 'app_config_service.dart';
import 'event_bus_service.dart';
import 'events/order_events.dart';
import 'purchase_service/purchase_service.dart';
import 'user_service.dart';

/// 金币商店服务：统一维护支付渠道、商品档位、首充信息及下单能力
class GoodsService extends GetxService {
  GoodsService({CoinStoreRepository? repository, FirstChargeTimer? timer})
    : _repository = repository ?? CoinStoreRepository(),
      _timer = timer ?? FirstChargeTimer(cycleSeconds: _countdownCycleSeconds);

  static GoodsService get to => Get.find<GoodsService>();

  static const int _countdownCycleSeconds = 15 * 60;

  final UserService _userService = UserService.to;
  final CoinStoreRepository _repository;
  final FirstChargeTimer _timer;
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

  final RxList<ProductItem> firstChargeProducts = <ProductItem>[].obs;
  final RxBool firstChargeAvailable = false.obs;
  final RxInt firstChargeIndex = 0.obs;

  final Rxn<GoodsError> error = Rxn<GoodsError>();

  String? _latestProductRequestKey;

  Timer? _orderPollingTimer;
  String? _pendingOrderId;
  bool _orderPollingBusy = false;
  int _orderPollingAttempts = 0;
  static const int _maxOrderPollingAttempts = 20;
  static const Duration _orderPollingInterval = Duration(seconds: 3);
  StreamSubscription<OrderNotificationEvent>? _orderNotificationSub;

  FirstChargeTimer get timer => _timer;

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
  }

  @override
  void onClose() {
    _timer.dispose();
    _stopOrderPolling();
    _orderNotificationSub?.cancel();
    super.onClose();
  }

  Future<void> refreshAll() async {
    if (pageLoading.value) return;
    pageLoading.value = true;
    error.value = null;
    try {
      await _userService.refreshWalletInfo();
      await _loadChannels();
    } catch (e, s) {
      error.value = GoodsError(GoodsErrorType.network, '$e');
      appLogger.e('刷新金币商店失败', e, s);
      SmartDialog.showToast(TranslationKeys.systemError.tr);
    } finally {
      pageLoading.value = false;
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
      firstChargeProducts.clear();
      firstChargeAvailable.value = false;
      firstChargeIndex.value = 0;
      _timer.stop();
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
        firstChargeProducts.clear();
        firstChargeAvailable.value = false;
        firstChargeIndex.value = 0;
        _timer.stop();
        _latestProductRequestKey = null;
        return;
      }

      final int nextIndex = fetched.indexWhere(
        (e) =>
            e.mannerId == selectedChannel.value?.mannerId &&
            e.subChannel == selectedChannel.value?.subChannel,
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
      appLogger.e('获取充值渠道失败', e, s);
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
      firstChargeProducts.clear();
      firstChargeAvailable.value = false;
      firstChargeIndex.value = 0;
      _timer.stop();
      _latestProductRequestKey = null;
      return;
    }

    final String requestKey = _buildChannelKey(channel);
    _latestProductRequestKey = requestKey;
    productLoading.value = true;
    try {
      final GetProductsListResponse productResponse = await _repository
          .fetchProducts(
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
      } else {
        final ProductItem? defaultProduct = _pickDefaultProduct(products);
        selectedProduct.value = defaultProduct ?? products.first;
        selectedProductIndex.value = defaultProduct != null
            ? products.indexOf(defaultProduct)
            : 0;
      }

      await _loadFirstCharge(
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
      appLogger.e('获取充值档位失败', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      products.clear();
      selectedProduct.value = null;
      selectedProductIndex.value = -1;
      firstChargeProducts.clear();
      firstChargeAvailable.value = false;
      firstChargeIndex.value = 0;
      _timer.stop();
      _latestProductRequestKey = null;
    } finally {
      if (_latestProductRequestKey == requestKey) {
        productLoading.value = false;
      }
    }
  }

  /// 刷新首充商品并驱动倒计时
  Future<void> _loadFirstCharge({
    required int uid,
    required MannerItem channel,
    required String requestKey,
  }) async {
    final PaymentManner? manner = channel.mannerId;
    if (manner == null) {
      firstChargeProducts.clear();
      firstChargeAvailable.value = false;
      _timer.stop();
      return;
    }

    try {
      final GetProductsListResponse response = await _repository
          .fetchFirstChargeProducts(
            uid: uid,
            manner: manner,
            subChannel: channel.subChannel,
          );
      if (_latestProductRequestKey != requestKey) {
        return;
      }

      firstChargeProducts.assignAll(response.payments);
      firstChargeAvailable.value =
          response.isFirstCharge && firstChargeProducts.isNotEmpty;
      firstChargeIndex.value = 0;
      if (firstChargeAvailable.value &&
          firstChargeProducts.any((item) => item.isCountDown == true)) {
        _timer.resetCycle();
        _timer.start();
      } else {
        _timer.stop();
      }
    } catch (e, s) {
      if (_latestProductRequestKey != requestKey) {
        return;
      }
      appLogger.e('获取首充信息失败', e, s);
      firstChargeProducts.clear();
      firstChargeAvailable.value = false;
      firstChargeIndex.value = 0;
      _timer.stop();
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
    final Uri url = _buildH5Url('/finance/index.html#/gold-record');
    await AppRoute.h5B.toNamed(arguments: url.toString());
  }

  Future<void> openCustomerService() async {
    final Uri url = _buildH5Url('/help-and-feedback/index.html#/index');
    await AppRoute.h5B.toNamed(arguments: url.toString());
  }

  Future<void> openFirstChargeRule() async {
    final Uri url = _buildH5Url('/pages/firstDepositRule/index.html');
    await AppRoute.h5B.toNamed(arguments: url.toString());
  }

  void setFirstChargeIndex(int index) {
    firstChargeIndex.value = index;
  }

  RxInt get countdownSeconds => _timer.remainingSeconds;

  String get countdownText {
    final int seconds = _timer.remainingSeconds.value;
    if (seconds <= 0) return '00:00';
    final Duration duration = Duration(seconds: seconds);
    final int hours = duration.inHours;
    final int minutes = duration.inMinutes.remainder(60);
    final int secs = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '00:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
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
      appLogger.e('创建订单失败', e, s);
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
      appLogger.e('查询订单状态失败', e, s);
    } finally {
      _orderPollingBusy = false;
    }
  }

  Future<void> _handleOrderPaid(OrderStatusData data) async {
    _stopOrderPolling();
    await _onRechargePaid();
  }

  Future<void> _onRechargePaid() async {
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

  Future<void> _handleIapPurchase({
    required ProductItem product,
  }) async {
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
      appLogger.e('首充内购流程异常', e, s);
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
    appLogger.d('首充入口曝光');
  }

  void trackFirstRechargeEnterClick() {
    appLogger.d('首充入口点击');
  }

  void trackFirstRechargePopupShow() {
    appLogger.d('首充弹窗曝光');
  }

  void trackFirstRechargePopupClick() {
    appLogger.d('首充弹窗点击');
  }

  void _trackFirstRechargeResult({required bool success}) {
    appLogger.d('首充支付结果: success=$success');
  }

  Uri _buildH5Url(String pathWithFragment) {
    final String base = AppConstants.h5Url.toString();
    final String replaced = base.contains('app5')
        ? base.replaceFirst('app5', 'h5')
        : base;
    return Uri.parse('$replaced$pathWithFragment');
  }

  Future<void> _openPaymentUrl(String url, {required bool external}) async {
    if (url.isEmpty) return;
    final Uri uri = Uri.parse(url);
    final LaunchMode mode = external
        ? LaunchMode.externalApplication
        : LaunchMode.inAppBrowserView;

    try {
      final bool ok = await launchUrl(uri, mode: mode);
      if (!ok) {
        SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      }
    } catch (e, s) {
      appLogger.e('打开支付链接失败', e, s);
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
