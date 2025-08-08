import 'package:get/get.dart';

class DetailLogic extends GetxController {
  final Rxn<dynamic> args = Rxn<dynamic>();

  @override
  void onInit() {
    super.onInit();
    args.value = Get.arguments;
  }
}
