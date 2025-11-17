import 'package:get/get.dart';

import 'text_edit_logic.dart';

/// 文本编辑页 Binding
class TextEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TextEditLogic>(() => TextEditLogic());
  }
}
