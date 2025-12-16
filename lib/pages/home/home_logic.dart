import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../data/models/anchor_models.dart';
import 'models/home_tab.dart';
import 'tab_view/video_tab/video_tab_view.dart';
import 'tab_view/message_tab/message_tab_view.dart';
import 'tab_view/me_tab/me_tab_view.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import '../../widgets/app_image.dart';
import '../../widgets/keep_alive_wrapper.dart';
import '../../i18n/index.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeLogic extends GetxController {
  // ==================== 底部导航 Tab 索引常量 ====================

  /// 视频 Tab 索引
  static const int tabIndexVideo = 0;

  /// 消息 Tab 索引
  static const int tabIndexMessage = 1;

  /// 我的 Tab 索引
  static const int tabIndexMe = 2;

  // ==================== 状态 ====================

  final RxInt counter = 0.obs;
  final RxBool loading = false.obs;
  final RxList<AnchorItem> anchors = <AnchorItem>[].obs;
  final RxInt selectedTabIndex = 0.obs;
  late final PageController pageController;

  /// 首页 tab 列表，使用 .obs 实现响应式
  late final RxList<HomeTab> tabs;

  /// 检查 tab 索引是否有效
  bool isValidTabIndex(int index) {
    return index >= 0 && index < tabs.length;
  }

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
    _initializeTabs();
    pageController = PageController(initialPage: selectedTabIndex.value);
  }

  void _initializeTabs() {
    tabs = <HomeTab>[
      HomeTab(
        labelKey: TranslationKeys.tabVideo,
        builder: () => const KeepAliveWrapper(child: VideoTabView()),
        icon: AppImage.asset(
          name: Assets.images.tabbarVideo.path,
          width: 40.w,
          height: 40.w,
          matchTextDirection: true,
        ),
        activeIcon: AppImage.asset(
          name: Assets.images.tabbarVideoActive.path,
          width: 40.w,
          height: 40.w,
          matchTextDirection: true,
        ),
      ),
      HomeTab(
        labelKey: TranslationKeys.tabMessage,
        builder: () => const KeepAliveWrapper(child: MessageTabView()),
        icon: AppImage.asset(
          name: Assets.images.tabbarMessage.path,
          width: 40.w,
          height: 40.w,
          matchTextDirection: true,
        ),
        activeIcon: AppImage.asset(
          name: Assets.images.tabbarMessageActive.path,
          width: 40.w,
          height: 40.w,
          matchTextDirection: true,
        ),
      ),
      HomeTab(
        labelKey: TranslationKeys.tabMe,
        builder: () => const KeepAliveWrapper(child: MeTabView()),
        icon: AppImage.asset(
          name: Assets.images.tabbarMe.path,
          width: 40.w,
          height: 40.w,
          matchTextDirection: true,
        ),
        activeIcon: AppImage.asset(
          name: Assets.images.tabbarMeActive.path,
          width: 40.w,
          height: 40.w,
          matchTextDirection: true,
        ),
      ),
    ].obs;
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
