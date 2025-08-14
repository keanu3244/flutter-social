import 'package:dio/dio.dart';
import 'package:flutter_native_timezone_updated_gradle/flutter_native_timezone.dart';
import 'package:get/get.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../core/http/request/im.dart';
import '../../core/http/request/index.dart';
import '../../core/utils/device_info/index.dart';
import '../../core/utils/encrypt/encrypt_utils.dart';
import '../../core/logger/app_logger.dart';
import '../../data/models/login_models.dart';
import '../../routes/app_routes.dart';
import '../../services/user_service.dart';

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
      SmartDialog.showLoading(msg: '登录中...');

      final encrypt = encryptUtils.rsaUuid(
        DeviceInfoUtils.allDeviceInfo?.udid ?? '',
      );

      // 构建登录请求
      final request = LoginRequest(deviceId: encrypt);

      final apiResponse = await UserRequest.singleLogin(request);

      if (apiResponse.isSuccess && apiResponse.data?.session != null) {
        await UserService.to.setAuth(
          uid: apiResponse.data!.uid,
          session: apiResponse.data!.session,
        );

        SmartDialog.showToast('登录成功');

        ImRequest.contactFetch(size: 100, versionId: 0, lastBusType: null)
            .then((value) {
              appLogger.d('会话列表: $value');
            })
            .catchError((error) {
              appLogger.e('Error caught in LoginLogic: $error');
            });

        // 跳转到首页
        Get.offAllNamed(AppRoutes.home);
      } else {
        SmartDialog.showToast(
          apiResponse.errorMsg.isNotEmpty ? apiResponse.errorMsg : '登录失败',
        );
      }
    } catch (e) {
      appLogger.e('登录失败: $e');
      String errorMsg = '登录失败';

      if (e is DioError) {
        switch (e.type) {
          case DioErrorType.connectionTimeout:
          case DioErrorType.receiveTimeout:
          case DioErrorType.sendTimeout:
            errorMsg = '网络超时，请重试';
            break;
          case DioErrorType.badResponse:
            if (e.response?.statusCode == 401) {
              errorMsg = '认证失败';
            } else if (e.response?.statusCode == 500) {
              errorMsg = '服务器错误';
            } else {
              errorMsg = '请求失败';
            }
            break;
          case DioErrorType.cancel:
            errorMsg = '请求已取消';
            break;
          default:
            errorMsg = '网络连接失败';
            break;
        }
      }

      SmartDialog.showToast(errorMsg);
    } finally {
      isLoading.value = false;
      SmartDialog.dismiss();
    }
  }

  // 保留必要的登录逻辑，移除未使用的方法以通过静态检查
}
