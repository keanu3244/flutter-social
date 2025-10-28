import '../../core/error/app_exceptions.dart';
import '../../core/http/request/gift.dart';
import '../../core/logger/app_logger.dart';
import '../../data/models/gift_models.dart';
import '../../data/models/user_models.dart';
import '../../i18n/translation_service.dart';

/// 礼物墙数据仓库，负责请求接口并维护简单的内存缓存。
class GiftWallRepository {
  GiftWallRepository({this.cacheTtl = const Duration(minutes: 1)});

  /// 缓存存活时间，默认 1 分钟。
  final Duration cacheTtl;

  final Map<_CacheKey, _CacheEntry> _cache = <_CacheKey, _CacheEntry>{};

  /// 拉取指定来源类型的礼物墙数据。
  Future<GiftWallSnapshot> fetchGiftWall(
    GiftFromType fromType, {
    bool force = false,
  }) async {
    final String language = TranslationService.currentLanguage;
    final _CacheKey key = _CacheKey(fromType: fromType, language: language);
    final _CacheEntry? cached = _cache[key];
    if (!force && cached != null && !_isExpired(cached.timestamp)) {
      return cached.snapshot;
    }

    try {
      final ListGiftWallResponseData response = await GiftRequest.listGiftWall(
        fromType: fromType,
      );
      final List<GiftWallTabItem> tabs = response.tabList
          .map(_sanitizeTab)
          .whereType<GiftWallTabItem>()
          .toList(growable: false);
      final GiftWallSnapshot snapshot = GiftWallSnapshot(
        fromType: fromType,
        language: language,
        tabs: tabs,
        fetchedAt: DateTime.now(),
      );
      _cache[key] = _CacheEntry(snapshot: snapshot);
      return snapshot;
    } catch (error, stack) {
      final AppException appError = ExceptionHandler.handleError(error);
      appLogger.e('加载礼物墙失败: ${appError.message}', appError, stack);
      throw appError;
    }
  }

  /// 解析礼物名称，按照当前语言优先级降级。
  String resolveGiftName(GiftWallItem gift, {String? languageCode}) {
    final AppI18n? i18n = gift.giftNameI18n;
    if (i18n == null) return gift.giftId?.toString() ?? '';
    final String language = languageCode ?? TranslationService.currentLanguage;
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
    return gift.giftId?.toString() ?? '';
  }

  /// 解析礼物单价文本。
  String formatPrice(GiftWallItem gift) {
    final num? price = gift.price;
    if (price == null) return '0';
    if (price is int || price == price.roundToDouble()) {
      return price.toInt().toString();
    }
    return price.toStringAsFixed(2);
  }

  /// 解析礼物图片资源。
  String? resolveGiftImageUrl(GiftWallItem gift) {
    final String? resUrl = gift.resUrl?.trim();
    if (resUrl != null && resUrl.isNotEmpty) return resUrl;
    final String? iconUrl = gift.iconUrl?.trim();
    if (iconUrl != null && iconUrl.isNotEmpty) return iconUrl;
    return null;
  }

  bool _isExpired(DateTime timestamp) {
    return DateTime.now().difference(timestamp) > cacheTtl;
  }

  GiftWallTabItem? _sanitizeTab(GiftWallTabItem tab) {
    final List<GiftWallItem> valid = tab.gifts
        .where((GiftWallItem item) => item.giftId != null && item.resType != 1)
        .toList();
    if (valid.isEmpty) return null;
    return GiftWallTabItem(
      tabName: tab.tabName,
      tabType: tab.tabType,
      gifts: valid,
    );
  }
}

/// 礼物墙数据快照，包含基础列表与元信息。
class GiftWallSnapshot {
  const GiftWallSnapshot({
    required this.fromType,
    required this.language,
    required this.tabs,
    required this.fetchedAt,
  });

  final GiftFromType fromType;
  final String language;
  final List<GiftWallTabItem> tabs;
  final DateTime fetchedAt;
}

class _CacheKey {
  const _CacheKey({required this.fromType, required this.language});

  final GiftFromType fromType;
  final String language;

  @override
  bool operator ==(Object other) {
    return other is _CacheKey &&
        other.fromType == fromType &&
        other.language == language;
  }

  @override
  int get hashCode => Object.hash(fromType, language);
}

class _CacheEntry {
  _CacheEntry({required this.snapshot}) : timestamp = DateTime.now();

  final GiftWallSnapshot snapshot;
  final DateTime timestamp;
}
