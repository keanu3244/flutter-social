import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_native_timezone_updated_gradle/flutter_native_timezone.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:get/get.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../core/http/http_client.dart';
import '../../core/http/request/index.dart';
import '../../core/storage/storage_service.dart';
import '../../core/utils/device_info/index.dart';
import '../../core/utils/encrypt/encrypt_utils.dart';
import '../../core/logger/app_logger.dart';
import '../../data/models/login_models.dart';
import '../../routes/app_routes.dart';

class LoginLogic extends GetxController {
  final StorageService _storage = StorageService();

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    appLogger.d('LoginLogic onInit');
    UserRequest.getUserInfo(403908)
        .then((value) {
          appLogger.d('getUserInfo: $value');
        })
        .catchError((error) {
          appLogger.e('Error caught in LoginLogic: $error');
        });
    super.onInit();
  }

  Future<void> login() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading(msg: '登录中...');

      final timezone = await FlutterNativeTimezone.getLocalTimezone();

      // 构建登录请求
      final request = LoginRequest(
        deviceId: DeviceInfoUtils.allDeviceInfo?.udid ?? '',
        secret: encryptUtils.encryptWithRSA() ?? '',
        simCountry: "",
        simOper: "",
        timezone: timezone,
      );

      final apiResponse = await UserRequest.uuidLogin(request);

      if (apiResponse.isSuccess && apiResponse.data?.token != null) {
        // 保存token
        await _storage.setAuthToken(apiResponse.data!.token!);

        SmartDialog.showToast('登录成功');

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

  Future<Map<String, String>> _getDeviceInfo() async {
    try {
      final deviceInfo = DeviceInfoPlugin();
      final udid = await FlutterUdid.udid;

      if (Platform.isAndroid) {
        await deviceInfo.androidInfo;
        return {
          'device_id': udid,
          'sim_country': 'CN', // 可以通过其他方式获取SIM卡国家码
          'sim_oper': 'China Mobile', // 可以通过其他方式获取运营商信息
          'timezone': DateTime.now().timeZoneName,
        };
      } else if (Platform.isIOS) {
        await deviceInfo.iosInfo;
        return {
          'device_id': udid,
          'sim_country': 'CN',
          'sim_oper': 'China Mobile',
          'timezone': DateTime.now().timeZoneName,
        };
      } else {
        return {
          'device_id': udid,
          'sim_country': 'CN',
          'sim_oper': 'Unknown',
          'timezone': DateTime.now().timeZoneName,
        };
      }
    } catch (e) {
      appLogger.e('获取设备信息失败: $e');
      return {
        'device_id': 'unknown_device',
        'sim_country': 'CN',
        'sim_oper': 'Unknown',
        'timezone': 'Asia/Shanghai',
      };
    }
  }
}
