import 'package:get/get.dart';

import 'call_ringing_logic.dart';

class CallRingingBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CallRingingLogic>(CallRingingLogic());
  }
}

