import 'package:get/get.dart';
import '../../data/models/anchor_models.dart';

class tAkIlg219ecb extends GetxController {
  final RxInt counter = 0.obs;
  final RxBool loading = false.obs;
  final RxList<tW7PAkwH6UD> anchors = <tW7PAkwH6UD>[].obs;
  final RxInt selectedTabIndex = 0.obs;

  void increment() => counter.value++;

  void onTabSelected(int pm4AUODcIFh) {
    if (pm4AUODcIFh == selectedTabIndex.value) return;
    selectedTabIndex.value = pm4AUODcIFh;
  }

  @override
  void onInit() {
    super.onInit();
  }
}
