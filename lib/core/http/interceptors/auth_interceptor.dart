import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../../constants/storage_keys.dart';
import '../../storage/storage_service.dart';
import '../../utils/device_info/index.dart';
import '../../utils/encrypt/encrypt_utils.dart';
import '../../../services/user_service.dart';

class AuthInterceptor extends Interceptor {
  final StorageService _storage = StorageService();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final session = UserService.to.session;
    final isLoggedIn = UserService.to.isLoggedIn;
    if (isLoggedIn) {
      options.queryParameters['sid'] = session;
      options.queryParameters['uid'] = UserService.to.uid;
      options.queryParameters['id'] = UserService.to.uid;
    }

    options.queryParameters['lca_lang'] = 'en';
    options.queryParameters['lca_coun'] = 'US';
    options.queryParameters['cv'] = 'MOTOMEET1.1.00_Iphone';
    options.queryParameters['dev_name'] =
        DeviceInfoUtils.allDeviceInfo?.deviceModel;
    options.queryParameters['osversion'] =
        'ios_${DeviceInfoUtils.allDeviceInfo?.iosInfo?.systemVersion}';
    options.queryParameters['uuid'] = DeviceInfoUtils.allDeviceInfo?.udid;
    options.queryParameters['ik_appid'] = 'aXBhcnR5Ok1PVE9NRUVU';

    options.queryParameters['_t'] = DateTime.now().millisecondsSinceEpoch;
    options.queryParameters['cc'] = 'TG000009999';
    options.queryParameters['_search'] = '';

    // 添加Securitykey头，使用RSA加密AES密钥
    final securityKey = encryptUtils.encryptWithRSA();
    if (securityKey != null) {
      options.headers['Securitykey'] = securityKey;
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _handleUnauthorized();
    }
    super.onError(err, handler);
  }

  void _handleUnauthorized() {
    if (Get.isRegistered<UserService>()) {
      Get.find<UserService>().clearAuth();
    } else {
      _storage.remove(StorageKeys.authSession);
    }

    Get.offAllNamed('/login');
  }
}
