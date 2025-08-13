import 'package:get/get.dart';
import '../../core/storage/storage_service.dart';
import '../../routes/app_routes.dart';
import '../../core/logger/app_logger.dart';

class SplashLogic extends GetxController {
  final StorageService _storage = StorageService();

  @override
  void onInit() {
    appLogger.d('SplashLogic onInit');
    _checkLoginStatus();
    super.onInit();
  }

  void _checkLoginStatus() async {
    try {
      // 延迟一下，模拟启动页效果
      await Future.delayed(const Duration(seconds: 1));

      if (_storage.hasAuthToken) {
        // 已登录，跳转到首页
        Get.offAllNamed(AppRoutes.home);
      } else {
        // 未登录，跳转到登录页
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      appLogger.e('启动页检查登录状态失败: $e');
      // 如果检查失败，默认跳转到登录页
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
