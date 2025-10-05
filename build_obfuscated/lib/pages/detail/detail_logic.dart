import 'package:get/get.dart';

class tbRcMecDkaRj extends GetxController {
  final Rxn<dynamic> args = Rxn<dynamic>();

  @override
  void onInit() {
    super.onInit();
    args.value = Get.arguments;
  }
}
