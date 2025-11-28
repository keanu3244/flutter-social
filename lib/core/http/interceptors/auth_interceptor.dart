import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../../constants/app.dart';
import '../../../constants/storage_keys.dart';
import '../../../i18n/translation_service.dart';
import '../../storage/storage_service.dart';
import '../../utils/device_info/index.dart';
import '../../../services/user_service.dart';
import '../../../routes/app_routes.dart';

class AuthInterceptor extends Interceptor {
  final StorageService _storage = StorageService();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final session = UserService.to.session;
    final isLoggedIn = UserService.to.isLoggedIn.value;
    if (isLoggedIn) {
      options.queryParameters['sid'] = session;
      options.queryParameters['uid'] = UserService.to.uid;
      options.queryParameters['id'] = UserService.to.uid;
    }

    options.queryParameters['lca_lang'] = TranslationService.to.currentLanguage;
    options.queryParameters['lca_coun'] = Get.deviceLocale?.countryCode;
    options.queryParameters['cv'] = AppConstants.cv;
    options.queryParameters['dev_name'] =
        DeviceInfoUtils.allDeviceInfo?.deviceModel;
    options.queryParameters['osversion'] =
        '${DeviceInfoUtils.platformLowerCase}_${DeviceInfoUtils.systemVersion}';
    options.queryParameters['uuid'] = DeviceInfoUtils.allDeviceInfo?.udid;
    options.queryParameters['ik_appid'] = AppConstants.ikAppId;
    options.queryParameters['cc'] = AppConstants.cc;

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _handleUnauthorized();
    }
    super.onError(err, handler);
  }

  void _handleUnauthorized() {
    if (Get.isRegistered<UserService>()) {
      Get.find<UserService>().clearAuth();
    } else {
      _storage.remove(StorageKey.authSession);
    }

    AppRoute.login.offAllNamed();
  }
}
