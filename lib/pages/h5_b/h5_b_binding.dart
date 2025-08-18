import 'package:get/get.dart';

import 'h5_b_logic.dart';

class H5BBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<H5BLogic>(() => H5BLogic());
  }
}
