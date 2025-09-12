import 'package:flutter/material.dart';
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
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: const TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: <Widget>[
            KeepAliveWrapper(child: VideoTabView()),
            KeepAliveWrapper(child: MessageTabView()),
            KeepAliveWrapper(child: MeTabView()),
          ],
        ),
        bottomNavigationBar: Builder(
          builder: (BuildContext innerCtx) {
            return Obx(
              () => BottomNavigationBar(
                currentIndex: controller.selectedTabIndex.value,
                onTap: (int index) {
                  controller.onTabSelected(index);
                  final TabController? tabController = DefaultTabController.of(
                    innerCtx,
                  );
                  tabController?.animateTo(index);
                },
                unselectedLabelStyle: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textColorText6,
                ),
                selectedLabelStyle: const TextStyle(
                  fontSize: 12,
                  color: AppColors.primaryColorPrimary,
                ),
                selectedItemColor: AppColors.primaryColorPrimary,
                unselectedItemColor: AppColors.textColorText6,
                type: BottomNavigationBarType.fixed,
                items: <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    icon: Assets.images.tabbarVideo.image(
                      width: 40,
                      height: 40,
                      matchTextDirection: true,
                    ),
                    activeIcon: Assets.images.tabbarVideoActive.image(
                      width: 40,
                      height: 40,
                      matchTextDirection: true,
                    ),
                    label: TranslationKeys.tabVideo.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: _MessageTabIcon(
                      icon: Assets.images.tabbarMessage.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    activeIcon: _MessageTabIcon(
                      icon: Assets.images.tabbarMessageActive.image(
                        width: 40,
                        height: 40,
                        matchTextDirection: true,
                      ),
                    ),
                    label: TranslationKeys.tabMessage.tr,
                  ),
                  BottomNavigationBarItem(
                    icon: Assets.images.tabbarMe.image(
                      width: 40,
                      height: 40,
                      matchTextDirection: true,
                    ),
                    activeIcon: Assets.images.tabbarMeActive.image(
                      width: 40,
                      height: 40,
                      matchTextDirection: true,
                    ),
                    label: TranslationKeys.tabMe.tr,
                  ),
                ],
              ),
            );
          },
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
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  unread > 99 ? '99+' : '$unread',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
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
