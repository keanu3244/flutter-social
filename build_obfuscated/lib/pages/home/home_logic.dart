import 'package:get/get.dart';
import '../../data/models/anchor_models.dart';

class tqKzpdbSDI6M extends GetxController {
  final RxInt counter = 0.obs;
  final RxBool loading = false.obs;
  final RxList<tVvxuhbJkv2z> anchors = <tVvxuhbJkv2z>[].obs;
  final RxInt selectedTabIndex = 0.obs;

  void increment() => counter.value++;

  void onTabSelected(int pWDrAQSmQiz) {
    if (pWDrAQSmQiz == selectedTabIndex.value) return;
    selectedTabIndex.value = pWDrAQSmQiz;
  }

  @override
  void onInit() {
    super.onInit();
  }
}
