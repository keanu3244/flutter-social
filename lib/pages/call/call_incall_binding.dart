import 'package:get/get.dart';

import 'call_incall_logic.dart';

class CallInCallBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CallInCallLogic>(CallInCallLogic());
  }
}

