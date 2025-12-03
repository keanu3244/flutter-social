import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import 'home_logic.dart';
import 'models/home_tab.dart';
import '../../services/im_service.dart';
import 'widgets/home_first_charge_floating.dart';

class HomeView extends GetView<HomeLogic> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Obx(
            () => PageView(
              controller: controller.pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: controller.onPageChanged,
              children: controller.tabs.map((tab) => tab.builder()).toList(),
            ),
          ),
          // 首充浮窗
          const HomeFirstChargeFloating(),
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
          items: controller.tabs
              .asMap()
              .entries
              .map(
                (entry) => _buildBottomNavItem(entry.key, entry.value),
              )
              .toList(),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavItem(int index, HomeTab tab) {
    // 动态获取翻译，支持语言切换后自动更新
    final label = tab.labelKey.tr;
    // message tab 在索引 1，需要显示未读数
    if (index == 1) {
      return BottomNavigationBarItem(
        icon: _MessageTabIcon(icon: tab.icon),
        activeIcon: _MessageTabIcon(icon: tab.activeIcon),
        label: label,
      );
    }
    return BottomNavigationBarItem(
      icon: tab.icon,
      activeIcon: tab.activeIcon,
      label: label,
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
