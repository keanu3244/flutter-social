import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_logic.dart';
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
                  final TabController? tabController =
                      DefaultTabController.of(innerCtx);
                  tabController?.animateTo(index);
                },
                items: const <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    icon: Icon(Icons.videocam_outlined),
                    label: 'video',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.message_outlined),
                    label: 'message',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline),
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
