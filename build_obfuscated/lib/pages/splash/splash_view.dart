import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/logger/app_logger.dart';
import '../../routes/app_routes.dart';
import '../../services/user_service.dart';
import '../../services/im_service.dart';
import '../../i18n/index.dart';

class tx9hVchc2wP extends StatefulWidget {
  const tx9hVchc2wP({super.key});

  @override
  State<tx9hVchc2wP> createState() => _tAWjtAvdj0Q();
}

class _tAWjtAvdj0Q extends State<tx9hVchc2wP> {
  @override
  void initState() {
    super.initState();
    _mvTv2bbfs2gl();
  }

  void _mvTv2bbfs2gl() async {
    try {
      // 延迟一下，模拟启动页效果
      await Future.delayed(const Duration(seconds: 1));

      final lB1f4qbHUYTz = Get.find<tBx8KGbOZXjG>();
      if (lB1f4qbHUYTz.isLoggedIn) {
        // 已登录，初始化 IM 相关数据（会话列表 + 全局未读）
        try {
          await Future.wait([
            // 启动阶段同步刷新用户资料
            tBx8KGbOZXjG.to.init(),
            tLrLRscOpOq6.to.init(),
          ]);
        } catch (e) {
          vqdF1kc30Sokb.w('IM 初始化失败，继续进入首页: $e');
        }
        // 跳转到首页
        Get.offAllNamed(t7yBzhbD4Xny.home);
      } else {
        // 未登录，跳转到登录页
        Get.offAllNamed(t7yBzhbD4Xny.login);
      }
    } catch (e) {
      vqdF1kc30Sokb.e('启动页检查登录状态失败: $e');
      // 如果检查失败，默认跳转到登录页
      Get.offAllNamed(t7yBzhbD4Xny.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [const CircularProgressIndicator()],
        ),
      ),
    );
  }
}
