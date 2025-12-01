import 'package:get/get.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:inke_1v1_demo/core/error/app_exceptions.dart';
import '../../core/http/request/index.dart';
import '../../core/utils/device_info/index.dart';
import '../../core/utils/encrypt/encrypt_utils.dart';
import '../../core/logger/app_logger.dart';
import '../../data/models/login_models.dart';
import '../../routes/app_routes.dart';
import '../../services/im_service.dart';
import '../../services/user_service.dart';
import '../../i18n/index.dart';

class LoginLogic extends GetxController {
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    appLogger.d('LoginLogic onInit');
    super.onInit();
  }

  Future<void> login() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading(msg: TranslationKeys.loginLoading.tr);

      final encrypt = encryptUtils.rsaUuid(
        DeviceInfoUtils.allDeviceInfo?.udid ?? '',
      );

      // 构建登录请求
      final request = LoginRequest(deviceId: encrypt);

      final loginData = await UserRequest.singleLogin(request);

      if (loginData.session.isNotEmpty) {
        await UserService.to.setAuth(
          uid: loginData.uid,
          session: loginData.session,
        );

        SmartDialog.showToast(TranslationKeys.loginSuccess.tr);

        // 登录成功后初始化 IM 数据
        try {
          await Future.wait([
            ImService.to.init(),
            UserService.to.init(),
            UserRequest.getUserInfoStatus(),
          ]);
        } catch (e) {
          appLogger.w('登录后初始化数据失败: $e');
        }

        // 跳转到首页
        AppRoute.home.offAllNamed();
      }
    } on ServerException catch (e) {
      appLogger.e('登录失败: $e');
      SmartDialog.showToast(e.message);
    } catch (e) {
      appLogger.e('登录失败: $e');
    } finally {
      isLoading.value = false;
      SmartDialog.dismiss();
    }
  }

  // 保留必要的登录逻辑，移除未使用的方法以通过静态检查
}
