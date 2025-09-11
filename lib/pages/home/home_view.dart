import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import 'home_logic.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import '../../widgets/keep_alive_wrapper.dart';
import 'tab_view/video_tab/video_tab_view.dart';
import 'tab_view/message_tab/message_tab_view.dart';
import 'tab_view/me_tab/me_tab_view.dart';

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
                    ),
                    activeIcon: Assets.images.tabbarVideoActive.image(
                      width: 40,
                      height: 40,
                    ),
                    label: 'video',
                  ),
                  BottomNavigationBarItem(
                    icon: Assets.images.tabbarMessage.image(
                      width: 40,
                      height: 40,
                    ),
                    activeIcon: Assets.images.tabbarMessageActive.image(
                      width: 40,
                      height: 40,
                    ),
                    label: 'message',
                  ),
                  BottomNavigationBarItem(
                    icon: Assets.images.tabbarMe.image(width: 40, height: 40),
                    activeIcon: Assets.images.tabbarMeActive.image(
                      width: 40,
                      height: 40,
                    ),
                    label: 'me',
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
