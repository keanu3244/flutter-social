import 'package:get/get.dart';
import '../../data/models/anchor_models.dart';

class tVxD065hKpcb extends GetxController {
  final RxInt counter = 0.obs;
  final RxBool loading = false.obs;
  final RxList<tNUvzSoYewV> anchors = <tNUvzSoYewV>[].obs;
  final RxInt selectedTabIndex = 0.obs;

  void increment() => counter.value++;

  void onTabSelected(int p0unuPJ2r0T) {
    if (p0unuPJ2r0T == selectedTabIndex.value) return;
    selectedTabIndex.value = p0unuPJ2r0T;
  }

  @override
  void onInit() {
    super.onInit();
  }
}
