import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/services/user_service.dart';

import '../../routes/app_routes.dart';
import '../../core/utils/device_info/device_info_example.dart';
import 'home_logic.dart';

class HomeView extends GetView<HomeLogic> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Obx(() => Text(UserService.to.uid.toString())),
            const SizedBox(height: 12),
            Obx(() => Text('Anchors: \\${controller.anchors.length}')),
            const SizedBox(height: 12),
            Obx(
              () => Text(
                'Counter: ${controller.counter.value}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 12),
            Obx(() => controller.loading.value
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () => controller.fetchRecommendList(page: 0),
                    child: const Text('加载推荐列表'),
                  )),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: controller.increment,
              child: const Text('Increment'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.toNamed(
                AppRoutes.detail,
                arguments: {'id': controller.counter.value},
              ),
              child: const Text('Go to Detail'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Get.to(() => DeviceInfoWidget());
              },
              child: const Text('Get Device Info'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.toNamed(AppRoutes.videoCall),
              child: const Text('视频通话'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Get.toNamed(AppRoutes.h5B),
              child: const Text('H5 页面'),
            ),
          ],
        ),
      ),
    );
  }
}
