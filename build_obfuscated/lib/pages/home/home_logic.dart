import 'package:get/get.dart';
import '../../data/models/anchor_models.dart';

class tSAbahboITV4 extends GetxController {
  final RxInt counter = 0.obs;
  final RxBool loading = false.obs;
  final RxList<tOc2WonT5a1> anchors = <tOc2WonT5a1>[].obs;
  final RxInt selectedTabIndex = 0.obs;

  void increment() => counter.value++;

  void onTabSelected(int p4OeRfrjIy5) {
    if (p4OeRfrjIy5 == selectedTabIndex.value) return;
    selectedTabIndex.value = p4OeRfrjIy5;
  }

  @override
  void onInit() {
    super.onInit();
  }
}
