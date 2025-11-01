import 'package:get/get.dart';

import '../../services/goods_service.dart';

class CoinStoreBinding extends Bindings {
  @override
  void dependencies() {
    // 全局服务已在 InitialBinding 中注册，这里确保实例已就绪
    Get.find<GoodsService>();
  }
}
