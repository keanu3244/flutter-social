import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/logger/app_logger.dart';
import '../../routes/app_routes.dart';
import '../../services/user_service.dart';
import '../../services/im_service.dart';
import '../../i18n/index.dart';

class tb5HiHFJpAm extends StatefulWidget {
  const tb5HiHFJpAm({super.key});

  @override
  State<tb5HiHFJpAm> createState() => _tnbmKS3Tv8B();
}

class _tnbmKS3Tv8B extends State<tb5HiHFJpAm> {
  @override
  void initState() {
    super.initState();
    _mqpVjXje3yO();
  }

  void _mqpVjXje3yO() async {
    try {
      // 延迟一下，模拟启动页效果
      await Future.delayed(const Duration(seconds: 1));

      final lVhO6ecQYdFx = Get.find<tL4btwbgMsml>();
      if (lVhO6ecQYdFx.isLoggedIn) {
        // 已登录，初始化 IM 相关数据（会话列表 + 全局未读）
        try {
          await Future.wait([
            // 启动阶段同步刷新用户资料
            tL4btwbgMsml.to.init(),
            tW7wmzbIf5vu.to.init(),
          ]);
        } catch (e) {
          vv2M49bh76Ol.w('IM 初始化失败，继续进入首页: $e');
        }
        // 跳转到首页
        Get.offAllNamed(tVRCK5yxjD0.home);
      } else {
        // 未登录，跳转到登录页
        Get.offAllNamed(tVRCK5yxjD0.login);
      }
    } catch (e) {
      vv2M49bh76Ol.e('启动页检查登录状态失败: $e');
      // 如果检查失败，默认跳转到登录页
      Get.offAllNamed(tVRCK5yxjD0.login);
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
