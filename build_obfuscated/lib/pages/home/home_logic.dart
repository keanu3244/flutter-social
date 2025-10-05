import 'package:get/get.dart';
import '../../data/models/anchor_models.dart';

class tplAnW8vLFV extends GetxController {
  final RxInt counter = 0.obs;
  final RxBool loading = false.obs;
  final RxList<tZ1yKQlMDt9> anchors = <tZ1yKQlMDt9>[].obs;
  final RxInt selectedTabIndex = 0.obs;

  void increment() => counter.value++;

  void onTabSelected(int pN6JWezLi0y) {
    if (pN6JWezLi0y == selectedTabIndex.value) return;
    selectedTabIndex.value = pN6JWezLi0y;
  }

  @override
  void onInit() {
    super.onInit();
  }
}
