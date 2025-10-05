import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/logger/app_logger.dart';
import '../../routes/app_routes.dart';
import '../../services/user_service.dart';
import '../../services/im_service.dart';
import '../../i18n/index.dart';

class tG6zj4aDlR extends StatefulWidget {
  const tG6zj4aDlR({super.key});

  @override
  State<tG6zj4aDlR> createState() => _t7gkehKezqN();
}

class _t7gkehKezqN extends State<tG6zj4aDlR> {
  @override
  void initState() {
    super.initState();
    _mVguiW3Z4W3();
  }

  void _mVguiW3Z4W3() async {
    try {
      // 延迟一下，模拟启动页效果
      await Future.delayed(const Duration(seconds: 1));

      final lYAl9xb3P6rF = Get.find<tGzFj3bvSc8k>();
      if (lYAl9xb3P6rF.isLoggedIn) {
        // 已登录，初始化 IM 相关数据（会话列表 + 全局未读）
        try {
          await Future.wait([
            // 启动阶段同步刷新用户资料
            tGzFj3bvSc8k.to.init(),
            twkcqicHgzGk.to.init(),
          ]);
        } catch (e) {
          vSHuVqccsSzm.w('IM 初始化失败，继续进入首页: $e');
        }
        // 跳转到首页
        Get.offAllNamed(tSCXRu63Vob.home);
      } else {
        // 未登录，跳转到登录页
        Get.offAllNamed(tSCXRu63Vob.login);
      }
    } catch (e) {
      vSHuVqccsSzm.e('启动页检查登录状态失败: $e');
      // 如果检查失败，默认跳转到登录页
      Get.offAllNamed(tSCXRu63Vob.login);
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
