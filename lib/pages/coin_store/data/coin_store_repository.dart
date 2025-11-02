import 'dart:collection';

import 'package:get/get.dart';

import '../../../constants/app.dart';
import '../../../core/http/request/pay.dart';
import '../../../data/models/pay_models.dart';
import '../../../i18n/translation_service.dart';

/// 金币商店数据仓库：封装接口访问并在短时间内复用渠道数据
class CoinStoreRepository {
  CoinStoreRepository({Duration channelCacheTtl = const Duration(minutes: 2)})
    : _channelCacheTtl = channelCacheTtl;

  final Duration _channelCacheTtl;
  final Map<int, _CacheEntry<List<MannerItem>>> _channelCache = HashMap();

  /// 获取支付渠道，附带 TTL 缓存，减少重复请求
  Future<List<MannerItem>> fetchChannels({required int uid}) async {
    final DateTime now = DateTime.now();
    final _CacheEntry<List<MannerItem>>? cached = _channelCache[uid];
    if (cached != null && now.difference(cached.timestamp) < _channelCacheTtl) {
      return cached.data;
    }

    final GetMannerListResponse response = await PayRequest.getMannerList(
      uid: uid,
      cv: AppConstants.cv,
      lcaLang: TranslationService.to.currentLanguage,
      lcaCoun: Get.deviceLocale?.countryCode,
    );

    final List<MannerItem> filtered =
        response.mannerList
            .where(
              (item) =>
                  (item.status ?? 0) == 1 &&
                  item.mannerId != null &&
                  (item.icon?.isNotEmpty ?? false),
            )
            .toList()
          ..sort((a, b) => (b.sort ?? 0).compareTo(a.sort ?? 0));

    _channelCache[uid] = _CacheEntry<List<MannerItem>>(filtered, now);
    return filtered;
  }

  Future<GetProductsListResponse> fetchProducts({
    required int uid,
    required PaymentManner manner,
    String? subChannel,
  }) {
    return PayRequest.getProductsList(
      uid: uid,
      cv: AppConstants.cv,
      mannerId: manner,
      lcaLang: TranslationService.to.currentLanguage,
      lcaCoun: Get.deviceLocale?.countryCode,
      subChannel: subChannel,
    );
  }

  Future<GetProductsListResponse> fetchFirstChargeProducts({
    required int uid,
    required PaymentManner manner,
    String? subChannel,
  }) {
    return PayRequest.getGlobalFirstProducts(
      uid: uid,
      cv: AppConstants.cv,
      mannerId: manner,
      lcaLang: TranslationService.to.currentLanguage,
      lcaCoun: Get.deviceLocale?.countryCode,
      subChannel: subChannel,
    );
  }
}

class _CacheEntry<T> {
  const _CacheEntry(this.data, this.timestamp);

  final T data;
  final DateTime timestamp;
}
