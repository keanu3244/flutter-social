import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import 'home_logic.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import '../../widgets/keep_alive_wrapper.dart';
import 'tab_view/video_tab/video_tab_view.dart';
import 'tab_view/message_tab/message_tab_view.dart';
import 'tab_view/me_tab/me_tab_view.dart';
import '../../services/im_service.dart';
import '../../i18n/index.dart';

class HomeView extends GetView<HomeLogic> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: controller.onPageChanged,
        children: const <Widget>[
          KeepAliveWrapper(child: VideoTabView()),
          KeepAliveWrapper(child: MessageTabView()),
          KeepAliveWrapper(child: MeTabView()),
        ],
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.selectedTabIndex.value,
          onTap: controller.onTabSelected,
          unselectedLabelStyle: TextStyle(
            fontSize: 12.sp,
            color: AppColor.textColorText6.color,
          ),
          selectedLabelStyle: TextStyle(
            fontSize: 12.sp,
            color: AppColor.primaryColorPrimary.color,
          ),
          selectedItemColor: AppColor.primaryColorPrimary.color,
          unselectedItemColor: AppColor.textColorText6.color,
          type: BottomNavigationBarType.fixed,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Assets.images.tabbarVideo.image(
                width: 40.w,
                height: 40.w,
                matchTextDirection: true,
              ),
              activeIcon: Assets.images.tabbarVideoActive.image(
                width: 40.w,
                height: 40.w,
                matchTextDirection: true,
              ),
              label: TranslationKeys.tabVideo.tr,
            ),
            BottomNavigationBarItem(
              icon: _MessageTabIcon(
                icon: Assets.images.tabbarMessage.image(
                  width: 40.w,
                  height: 40.w,
                  matchTextDirection: true,
                ),
              ),
              activeIcon: _MessageTabIcon(
                icon: Assets.images.tabbarMessageActive.image(
                  width: 40.w,
                  height: 40.w,
                  matchTextDirection: true,
                ),
              ),
              label: TranslationKeys.tabMessage.tr,
            ),
            BottomNavigationBarItem(
              icon: Assets.images.tabbarMe.image(
                width: 40.w,
                height: 40.w,
                matchTextDirection: true,
              ),
              activeIcon: Assets.images.tabbarMeActive.image(
                width: 40.w,
                height: 40.w,
                matchTextDirection: true,
              ),
              label: TranslationKeys.tabMe.tr,
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageTabIcon extends StatelessWidget {
  final Widget icon;
  const _MessageTabIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return Obx(() {
      final unread = ImService.to.totalUnread.value;
      return Stack(
        clipBehavior: Clip.none,
        children: [
          icon,
          if (unread > 0)
            Positioned(
              left: isRtl ? 0 : null,
              right: isRtl ? null : 0,
              top: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                constraints: BoxConstraints(minWidth: 16.w, minHeight: 16.h),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  unread > 99 ? '99+' : '$unread',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }
}
