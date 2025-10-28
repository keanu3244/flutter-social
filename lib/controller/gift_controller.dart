import 'package:get/get.dart';

import '../core/error/app_exceptions.dart';
import '../core/http/request/gift.dart';
import '../core/logger/app_logger.dart';
import '../data/models/gift_models.dart';
import '../data/models/user_models.dart';
import '../i18n/index.dart';

/// 管理礼物墙数据的通用控制器，可在具体页面按需注册复用。
class GiftController extends GetxController {
  GiftController({GiftFromType fromType = defaultFromType})
    : _currentFromType = fromType;

  static GiftController get to => Get.find();

  /// 默认使用 IM 场景，保持与聊天送礼流程一致。
  static const GiftFromType defaultFromType = GiftFromType.im;

  final RxList<GiftWallTabItem> _tabs = <GiftWallTabItem>[].obs;
  final RxBool _loading = false.obs;
  final RxnString _errorMessage = RxnString();

  GiftFromType _currentFromType;

  RxList<GiftWallTabItem> get tabsRx => _tabs;
  List<GiftWallTabItem> get tabs => _tabs;
  bool get isLoading => _loading.value;
  String? get errorMessage => _errorMessage.value;
  bool get hasData => _tabs.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    preloadGiftTabs();
  }

  /// 预加载礼物墙数据，可根据不同的来源类型进行缓存。
  Future<AppException?> preloadGiftTabs({
    bool force = false,
    GiftFromType? fromType,
  }) async {
    final GiftFromType target = fromType ?? _currentFromType;
    if (_loading.value) return null; // 避免并发请求
    if (!force && _tabs.isNotEmpty && target == _currentFromType) {
      return null; // 数据已存在且来源一致时直接复用
    }
    _loading.value = true;
    _errorMessage.value = null;
    _currentFromType = target;
    try {
      final ListGiftWallResponseData response = await GiftRequest.listGiftWall(
        fromType: target,
      );
      final List<GiftWallTabItem> mappedTabs = response.tabList
          .map(_sanitizeTab)
          .whereType<GiftWallTabItem>()
          .toList(growable: false);
      _tabs.assignAll(mappedTabs);
      return null;
    } catch (error, stack) {
      final AppException appError = ExceptionHandler.handleError(error);
      _errorMessage.value = appError.message;
      _tabs.clear();
      appLogger.e('加载礼物列表失败: $error', error, stack);
      return appError;
    } finally {
      _loading.value = false;
    }
  }

  Future<AppException?> refreshGiftTabs({GiftFromType? fromType}) =>
      preloadGiftTabs(force: true, fromType: fromType);

  /// 手动切换来源类型（例如聊天/音视频页面共用时）。
  Future<void> changeFromType(GiftFromType fromType) async {
    await preloadGiftTabs(force: true, fromType: fromType);
  }

  GiftWallTabItem? _sanitizeTab(GiftWallTabItem tab) {
    final List<GiftWallItem> validGifts = tab.gifts
        .where(_isGiftValid)
        .toList(growable: false);
    if (validGifts.isEmpty) {
      return null;
    }
    return GiftWallTabItem(
      tabName: tab.tabName,
      tabType: tab.tabType,
      gifts: validGifts,
    );
  }

  bool _isGiftValid(GiftWallItem gift) => gift.giftId != null;

  /// 获取礼物展示名称（按当前语言优先级回退）。
  String displayGiftName(GiftWallItem gift) {
    final String name = _resolveGiftName(gift.giftNameI18n).trim();
    if (name.isNotEmpty) {
      return name;
    }
    final int? id = gift.giftId;
    if (id != null) {
      return id.toString();
    }
    return TranslationKeys.noData.tr;
  }

  /// 格式化礼物价格。
  String displayGiftPrice(GiftWallItem gift) => _formatPrice(gift.price);

  /// 选取礼物展示图片地址。
  String? resolveGiftImageUrl(GiftWallItem gift) {
    final String? main = gift.resUrl?.trim();
    if (main != null && main.isNotEmpty) {
      return main;
    }
    final String? icon = gift.iconUrl?.trim();
    if (icon != null && icon.isNotEmpty) {
      return icon;
    }
    return null;
  }

  GiftWallItem? firstGiftOrNull() {
    for (final GiftWallTabItem tab in _tabs) {
      if (tab.gifts.isNotEmpty) {
        return tab.gifts.first;
      }
    }
    return null;
  }

  String _resolveGiftName(AppI18n? i18n) {
    if (i18n == null) {
      return '';
    }
    final String language = TranslationService.currentLanguage;
    switch (language) {
      case 'zh':
        if (i18n.zh.isNotEmpty) return i18n.zh;
        if (i18n.zhTw.isNotEmpty) return i18n.zhTw;
        break;
      case 'ar':
        if (i18n.ar.isNotEmpty) return i18n.ar;
        break;
      case 'en':
      default:
        if (i18n.en.isNotEmpty) return i18n.en;
        break;
    }
    if (i18n.en.isNotEmpty) return i18n.en;
    if (i18n.zh.isNotEmpty) return i18n.zh;
    if (i18n.zhTw.isNotEmpty) return i18n.zhTw;
    if (i18n.ar.isNotEmpty) return i18n.ar;
    return '';
  }

  String _formatPrice(num? price) {
    if (price == null) {
      return '0';
    }
    if (price is int || price == price.roundToDouble()) {
      return price.toInt().toString();
    }
    return price.toStringAsFixed(2);
  }
}
