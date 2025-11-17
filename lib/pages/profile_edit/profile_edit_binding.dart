import 'package:get/get.dart';

import 'profile_edit_logic.dart';

/// 我的资料编辑页 Binding：仅注入自身 Logic
class ProfileEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProfileEditLogic());
  }
}

