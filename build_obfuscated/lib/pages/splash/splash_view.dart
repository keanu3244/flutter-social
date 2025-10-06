import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/logger/app_logger.dart';
import '../../routes/app_routes.dart';
import '../../services/user_service.dart';
import '../../services/im_service.dart';
import '../../i18n/index.dart';

class thkl0CngLkj extends StatefulWidget {
  const thkl0CngLkj({super.key});

  @override
  State<thkl0CngLkj> createState() => _tVxxgTjtJz2();
}

class _tVxxgTjtJz2 extends State<thkl0CngLkj> {
  @override
  void initState() {
    super.initState();
    _mTb5O2kQI0X();
  }

  void _mTb5O2kQI0X() async {
    try {
      // 延迟一下，模拟启动页效果
      await Future.delayed(const Duration(seconds: 1));

      final lZbyHocAGctj = Get.find<tM1PembQ6SFA>();
      if (lZbyHocAGctj.isLoggedIn) {
        // 已登录，初始化 IM 相关数据（会话列表 + 全局未读）
        try {
          await Future.wait([
            // 启动阶段同步刷新用户资料
            tM1PembQ6SFA.to.init(),
            tZDbEobVy2Cc.to.init(),
          ]);
        } catch (e) {
          vQN4V4bC0alI.w('IM 初始化失败，继续进入首页: $e');
        }
        // 跳转到首页
        Get.offAllNamed(tQay6fbMW8Oib.home);
      } else {
        // 未登录，跳转到登录页
        Get.offAllNamed(tQay6fbMW8Oib.login);
      }
    } catch (e) {
      vQN4V4bC0alI.e('启动页检查登录状态失败: $e');
      // 如果检查失败，默认跳转到登录页
      Get.offAllNamed(tQay6fbMW8Oib.login);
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
