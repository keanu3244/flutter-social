import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// easy_refresh: 全局无需包装配置，按页面使用即可
import 'package:flutter_localizations/flutter_localizations.dart';

import 'bindings/initial_binding.dart';
import 'core/storage/storage_service.dart';
import 'constants/storage_keys.dart';
import 'core/utils/device_info/index.dart';
import 'i18n/index.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DeviceInfoUtils.init();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final savedLang = StorageService().read<String>(StorageKeys.languageCode);
    final Locale? initLocale =
        (savedLang != null && savedLang.isNotEmpty) ? Locale(savedLang) : Get.deviceLocale;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, __) => GetMaterialApp(
        title: TranslationKeys.appName.tr,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        translations: AppTranslations(),
        locale: initLocale,
        // 使用语言码作为 Key，回退语言改为不含国家码
        fallbackLocale: const Locale('en'),
        initialBinding: InitialBinding(),
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,
        builder: FlutterSmartDialog.init(),
        navigatorObservers: [FlutterSmartDialog.observer],
        defaultTransition: Transition.cupertino,
        navigatorKey: Get.key,
        localizationsDelegates: const [
          GlobalWidgetsLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
        ],
      ),
    );
  }
}
