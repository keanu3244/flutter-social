import 'package:get/get.dart';

import 'coin_store_logic.dart';

class CoinStoreBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoinStoreLogic>(() => CoinStoreLogic());
  }
}
