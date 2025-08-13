import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../../i18n/translation_service.dart';
import '../../storage/storage_service.dart';
import '../../utils/device_info/index.dart';
import '../../utils/encrypt/encrypt_utils.dart';

class AuthInterceptor extends Interceptor {
  final StorageService _storage = StorageService();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _storage.authToken;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    options.queryParameters['lca_lang'] = TranslationService.to.currentLanguage;
    options.queryParameters['lca_coun'] = TranslationService.to.currentCountry;
    options.queryParameters['cv'] = 'MOTOMEET1.1.00_Iphone';
    options.queryParameters['dev_name'] =
        DeviceInfoUtils.allDeviceInfo?.deviceModel;
    options.queryParameters['osversion'] =
        'ios_${DeviceInfoUtils.allDeviceInfo?.iosInfo?.systemVersion}';
    // options.queryParameters['uuid'] = DeviceInfoUtils.allDeviceInfo?.udid;
    options.queryParameters['ik_appid'] = 'aXBhcnR5Ok1PVE9NRUVU';
    // options.queryParameters['sid'] =
    //     '20aqIugW5HEXesdgyzOFlftj3cQ64Xi2HaG2vjh7JjrR8a7FfUi3';
    options.queryParameters['_t'] = DateTime.now().millisecondsSinceEpoch;
    options.queryParameters['cc'] = 'TG000009999';
    // options.queryParameters['uid'] = '403908';
    // options.queryParameters['id'] = '403908';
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
    _storage.removeAuthToken();

    Get.offAllNamed('/login');
  }
}
