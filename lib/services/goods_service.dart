import 'dart:async';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app.dart';
import '../core/http/request/pay.dart';
import '../core/logger/app_logger.dart';
import '../data/models/pay_models.dart';
import '../i18n/translation_keys.dart';
import '../i18n/translation_service.dart';
import '../routes/app_routes.dart';
import 'user_service.dart';

/// 商品渠道与档位的全局服务，统一负责金币商店相关数据与操作。
class GoodsService extends GetxService {
  GoodsService();

  static GoodsService get to => Get.find<GoodsService>();

  static const int _firstChargeCountdownCycleSeconds = 10 * 60;
  static DateTime? _countdownAnchor;

  final UserService _userService = UserService.to;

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
  final RxInt countdownSeconds = 0.obs;

  Timer? _countdownTimer;

  /// 应用启动时触发，串行拉取渠道与商品数据。
  Future<void> bootstrap() async {
    if (pageLoading.value) return;
    await refreshAll();
  }

  @override
  void onClose() {
    _stopCountdown();
    super.onClose();
  }

  Future<void> refreshAll() async {
    if (pageLoading.value) return;
    pageLoading.value = true;
    try {
      await _userService.refreshWalletInfo();
      await _fetchChannels();
    } catch (e, s) {
      appLogger.e('刷新金币商店失败', e, s);
      SmartDialog.showToast(TranslationKeys.systemError.tr);
    } finally {
      pageLoading.value = false;
    }
  }

  Future<void> _fetchChannels() async {
    final int? uid = _userService.uid;
    if (uid == null) {
      SmartDialog.showToast(TranslationKeys.notLoggedIn.tr);
      channels.clear();
      products.clear();
      selectedChannel.value = null;
      selectedProduct.value = null;
      selectedChannelIndex.value = -1;
      selectedProductIndex.value = -1;
      return;
    }

    channelLoading.value = true;
    try {
      final res = await PayRequest.getMannerList(
        uid: uid,
        cv: AppConstants.cv,
        lcaLang: TranslationService.to.currentLanguage,
        lcaCoun: Get.deviceLocale?.countryCode,
      );

      final List<MannerItem> filtered =
          res.mannerList
              .where(
                (item) =>
                    (item.status ?? 0) == 1 &&
                    item.mannerId != null &&
                    (item.icon?.isNotEmpty ?? false),
              )
              .toList()
            ..sort((a, b) => (b.sort ?? 0).compareTo(a.sort ?? 0));

      channels.assignAll(filtered);
      if (filtered.isEmpty) {
        selectedChannel.value = null;
        products.clear();
        selectedProduct.value = null;
        selectedChannelIndex.value = -1;
        selectedProductIndex.value = -1;
        firstChargeProducts.clear();
        firstChargeAvailable.value = false;
        return;
      }

      final MannerItem defaultChannel = filtered.first;
      selectedChannelIndex.value = 0;
      selectedChannel.value = defaultChannel;
      selectedProductIndex.value = -1;
      selectedProduct.value = null;
      await _fetchProducts(defaultChannel);
    } catch (e, s) {
      appLogger.e('获取充值渠道失败', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      channelLoading.value = false;
    }
  }

  Future<void> selectChannel(MannerItem channel) async {
    final int index = channels.indexOf(channel);
    if (index < 0) return;
    if (selectedChannelIndex.value == index) {
      return;
    }
    selectedChannelIndex.value = index;
    selectedChannel.value = channel;
    selectedProductIndex.value = -1;
    selectedProduct.value = null;
    await _fetchProducts(channel);
  }

  Future<void> _fetchProducts(MannerItem channel) async {
    final int? uid = _userService.uid;
    final PaymentManner? manner = channel.mannerId;
    if (uid == null || manner == null) {
      products.clear();
      selectedProduct.value = null;
      selectedProductIndex.value = -1;
      return;
    }

    productLoading.value = true;
    try {
      final res = await PayRequest.getProductsList(
        uid: uid,
        cv: AppConstants.cv,
        mannerId: manner,
        lcaLang: TranslationService.to.currentLanguage,
        lcaCoun: Get.deviceLocale?.countryCode,
        subChannel: channel.subChannel,
      );
      products.assignAll(res.payments);
      final ProductItem? defaultProduct = _pickDefaultProduct(res.payments);
      selectedProduct.value = defaultProduct;
      if (defaultProduct != null) {
        final int defaultIndex = products.indexOf(defaultProduct);
        selectedProductIndex.value = defaultIndex >= 0 ? defaultIndex : 0;
      } else {
        selectedProductIndex.value = -1;
      }
      await _fetchFirstCharge(channel);
    } catch (e, s) {
      appLogger.e('获取充值档位失败', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      products.clear();
      selectedProduct.value = null;
      selectedProductIndex.value = -1;
      firstChargeProducts.clear();
      firstChargeAvailable.value = false;
    } finally {
      productLoading.value = false;
    }
  }

  Future<void> _fetchFirstCharge(MannerItem channel) async {
    final int? uid = _userService.uid;
    final PaymentManner? manner = channel.mannerId;
    if (uid == null || manner == null) {
      firstChargeProducts.clear();
      firstChargeAvailable.value = false;
      _stopCountdown();
      return;
    }

    try {
      final res = await PayRequest.getGlobalFirstProducts(
        uid: uid,
        cv: AppConstants.cv,
        mannerId: manner,
        lcaLang: TranslationService.to.currentLanguage,
        lcaCoun: Get.deviceLocale?.countryCode,
        subChannel: channel.subChannel,
      );

      firstChargeProducts.assignAll(res.payments);
      firstChargeAvailable.value =
          res.isFirstCharge && firstChargeProducts.isNotEmpty;

      if (firstChargeAvailable.value &&
          firstChargeProducts.any((item) => item.isCountDown == true)) {
        _startCountdown();
      } else {
        _stopCountdown();
      }
    } catch (e, s) {
      appLogger.e('获取首充信息失败', e, s);
      firstChargeProducts.clear();
      firstChargeAvailable.value = false;
      _stopCountdown();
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
    if (product == null || manner?.mannerId == null) {
      SmartDialog.showToast(TranslationKeys.coinStoreNoProducts.tr);
      return;
    }

    if (manner!.mannerId == PaymentManner.apple ||
        manner.mannerId == PaymentManner.google) {
      SmartDialog.showToast(TranslationKeys.coinStoreIapComingSoon.tr);
      return;
    }

    confirming.value = true;
    try {
      final CreateOrderResponse res = await PayRequest.createOrder(
        chargeId: product.id,
        mannerId: manner.mannerId!,
        subChannel: manner.subChannel,
        fBackU: 'third_party_payment_jump',
        fFailU: 'third_party_payment_jump',
      );

      if ((res.href?.isNotEmpty ?? false)) {
        final bool external = manner.isOutside ?? false;
        await _openPaymentUrl(res.href!, external: external);
      } else {
        SmartDialog.showToast(TranslationKeys.systemError.tr);
      }
    } catch (e, s) {
      appLogger.e('创建订单失败', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      confirming.value = false;
    }
  }

  Future<void> openHistory() async {
    final Uri url = _buildH5Url('/finance/index.html#/gold-record');
    await AppRoute.h5B.toNamed(arguments: url.toString());
  }

  Future<void> openCustomerService() async {
    final Uri url = _buildH5Url('/help-and-feedback/index.html#/index');
    await AppRoute.h5B.toNamed(arguments: url.toString());
  }

  void setFirstChargeIndex(int index) {
    firstChargeIndex.value = index;
  }

  String get countdownText {
    final int seconds = countdownSeconds.value;
    if (seconds <= 0) return '00:00';
    final Duration duration = Duration(seconds: seconds);
    final int minutes = duration.inMinutes.remainder(60);
    final int hours = duration.inHours;
    final int secs = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  ProductItem? _pickDefaultProduct(List<ProductItem> list) {
    if (list.isEmpty) return null;
    for (final ProductItem item in list) {
      if (item.isDefault == true) return item;
    }
    return list.first;
  }

  void _startCountdown() {
    if (_countdownTimer != null) {
      if (countdownSeconds.value <= 0) {
        countdownSeconds.value = _firstChargeCountdownCycleSeconds;
      }
      return;
    }

    _countdownAnchor ??= DateTime.now();
    final int elapsedSeconds =
        DateTime.now().difference(_countdownAnchor!).inSeconds;
    final int remainInCycle = _firstChargeCountdownCycleSeconds -
        (elapsedSeconds % _firstChargeCountdownCycleSeconds);
    countdownSeconds.value = remainInCycle == 0
        ? _firstChargeCountdownCycleSeconds
        : remainInCycle;

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final int next = countdownSeconds.value - 1;
      if (next <= 0) {
        countdownSeconds.value = _firstChargeCountdownCycleSeconds;
      } else {
        countdownSeconds.value = next;
      }
    });
  }

  void _stopCountdown() {
    countdownSeconds.value = 0;
    _countdownTimer?.cancel();
    _countdownTimer = null;
  }

  Uri _buildH5Url(String pathWithFragment) {
    final String base = AppConstants.h5Url.toString();
    final String replaced =
        base.contains('app5') ? base.replaceFirst('app5', 'h5') : base;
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
