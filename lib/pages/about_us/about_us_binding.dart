import 'package:get/get.dart';

import 'about_us_logic.dart';

/// 关于我们页面依赖注入
class AboutUsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AboutUsLogic>(AboutUsLogic());
  }
}
