import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/logger/app_logger.dart';
import '../../gen/assets.gen.dart';
import '../../routes/app_routes.dart';
import '../../services/im_service.dart';
import '../../services/user_service.dart';
import '../../widgets/app_image.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    // 使用 addPostFrameCallback 确保在首帧渲染完成后再执行导航，避免 build 阶段调用 setState
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkLoginStatus());
  }

  void _checkLoginStatus() async {
    try {
      final userService = Get.find<UserService>();
      if (userService.isLoggedIn.value) {
        // 已登录，初始化 IM 相关数据（会话列表 + 全局未读）
        try {
          await Future.wait([
            // 启动阶段同步刷新用户资料
            UserService.to.init(),
            ImService.to.init(),
          ]);
        } catch (e) {
          appLogger.logger.w('IM 初始化失败，继续进入首页: $e');
        }
        // 跳转到首页
        AppRoute.home.offAllNamed();
      } else {
        // 未登录，跳转到登录页
        AppRoute.login.offAllNamed();
      }
    } catch (e) {
      appLogger.logger.e('启动页检查登录状态失败: $e');
      // 如果检查失败，默认跳转到登录页
      AppRoute.login.offAllNamed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AppImage.asset(
        name: Assets.images.splashApp.path,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}
