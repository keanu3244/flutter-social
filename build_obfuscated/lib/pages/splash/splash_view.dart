import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/logger/app_logger.dart';
import '../../routes/app_routes.dart';
import '../../services/user_service.dart';
import '../../services/im_service.dart';
import '../../i18n/index.dart';

class t8RUppYwEwE extends StatefulWidget {
  const t8RUppYwEwE({super.key});

  @override
  State<t8RUppYwEwE> createState() => _t6sjfLpmC2eb();
}

class _t6sjfLpmC2eb extends State<t8RUppYwEwE> {
  @override
  void initState() {
    super.initState();
    _m4EIV8RBZIY();
  }

  void _m4EIV8RBZIY() async {
    try {
      // 延迟一下，模拟启动页效果
      await Future.delayed(const Duration(seconds: 1));

      final lMEmg5bOTjLK = Get.find<tbut8icXHKmL>();
      if (lMEmg5bOTjLK.isLoggedIn) {
        // 已登录，初始化 IM 相关数据（会话列表 + 全局未读）
        try {
          await Future.wait([
            // 启动阶段同步刷新用户资料
            tbut8icXHKmL.to.init(),
            tDblo4bvGYJib.to.init(),
          ]);
        } catch (e) {
          vnjXehcyxKuH.w('IM 初始化失败，继续进入首页: $e');
        }
        // 跳转到首页
        Get.offAllNamed(twwNknGA4Pt.home);
      } else {
        // 未登录，跳转到登录页
        Get.offAllNamed(twwNknGA4Pt.login);
      }
    } catch (e) {
      vnjXehcyxKuH.e('启动页检查登录状态失败: $e');
      // 如果检查失败，默认跳转到登录页
      Get.offAllNamed(twwNknGA4Pt.login);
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
