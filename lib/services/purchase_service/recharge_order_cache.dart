import '../../constants/storage_keys.dart';
import '../../core/storage/storage_service.dart';
import '../../data/models/pay_models.dart';

mixin RechargeOrderCache {
  // 订单创建存储
  List<CreateOrderResponse> orderCacheList = [];
  final StorageService _storage = StorageService();

  void addCacheOrder(CreateOrderResponse value) {
    // 同一订单号只保留最新的一份，避免重复记录
    if (value.orderId != null) {
      orderCacheList.removeWhere(
        (element) => element.orderId == value.orderId,
      );
    }
    orderCacheList.add(value);
    _storage.write(
      StorageKey.orderCreateList,
      orderCacheList.map((e) => e.toJson()).toList(),
    );
  }

  void removeCacheOrderItem(String goodsCode) {
    // 删除所有 goodsCode 的订单
    orderCacheList.removeWhere((element) => element.productId == goodsCode);
    _storage.write(
      StorageKey.orderCreateList,
      orderCacheList.map((e) => e.toJson()).toList(),
    );
  }

  void removeAllOrderCache() {
    orderCacheList.clear();
    _storage.remove(StorageKey.orderCreateList);
  }

  void setOrderCreateList(List<CreateOrderResponse> value) {
    orderCacheList = value;
    _storage.write(
      StorageKey.orderCreateList,
      orderCacheList.map((e) => e.toJson()).toList(),
    );
  }

  /// 初始化订单缓存
  void orderCacheInit() {
    // 读取本地存储的支付订单
    List<dynamic>? orderCacheListLocal = _storage.read(StorageKey.orderCreateList);
    if (orderCacheListLocal != null) {
      setOrderCreateList(
        orderCacheListLocal
            .map((e) => CreateOrderResponse.fromJson(e))
            .toList(),
      );
    } else {
      setOrderCreateList([]);
    }
  }
}
