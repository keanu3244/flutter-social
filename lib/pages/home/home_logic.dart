import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../data/models/anchor_models.dart';

class HomeLogic extends GetxController {
  final RxInt counter = 0.obs;
  final RxBool loading = false.obs;
  final RxList<AnchorItem> anchors = <AnchorItem>[].obs;
  final RxInt selectedTabIndex = 0.obs;
  late final PageController pageController;

  void increment() => counter.value++;

  void onTabSelected(int index) {
    if (index == selectedTabIndex.value) return;
    selectedTabIndex.value = index;
    pageController.jumpToPage(index);
  }

  void onPageChanged(int index) {
    if (selectedTabIndex.value == index) return;
    selectedTabIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: selectedTabIndex.value);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
