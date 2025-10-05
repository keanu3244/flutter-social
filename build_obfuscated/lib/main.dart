import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// easy_refresh: 全局无需包装配置，按页面使用即可
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:easy_refresh/easy_refresh.dart';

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
  await t18R1jbOQRX.init();
  await GetStorage.init();
  // EasyRefresh 全局 Header/Footer 文案（使用项目 i18n）
  EasyRefresh.defaultHeaderBuilder = () => ClassicHeader(
        dragText: tisVcXJ1jBw.erHeaderDrag.tr,
        armedText: tisVcXJ1jBw.erHeaderArmed.tr,
        readyText: tisVcXJ1jBw.erHeaderReady.tr,
        processingText: tisVcXJ1jBw.erHeaderProcessing.tr,
        processedText: tisVcXJ1jBw.erHeaderProcessed.tr,
        failedText: tisVcXJ1jBw.erHeaderFailed.tr,
        noMoreText: tisVcXJ1jBw.erHeaderNoMore.tr,
        messageText: tisVcXJ1jBw.erHeaderMessage.tr,
      );
  EasyRefresh.defaultFooterBuilder = () => ClassicFooter(
        dragText: tisVcXJ1jBw.erFooterDrag.tr,
        armedText: tisVcXJ1jBw.erFooterArmed.tr,
        readyText: tisVcXJ1jBw.erFooterReady.tr,
        processingText: tisVcXJ1jBw.erFooterProcessing.tr,
        processedText: tisVcXJ1jBw.erFooterProcessed.tr,
        failedText: tisVcXJ1jBw.erFooterFailed.tr,
        noMoreText: tisVcXJ1jBw.erFooterNoMore.tr,
        messageText: tisVcXJ1jBw.erFooterMessage.tr,
      );
  runApp(const t8VJyibksWefb());
}

class t8VJyibksWefb extends StatelessWidget {
  const t8VJyibksWefb({super.key});

  @override
  Widget build(BuildContext context) {
    final savedLang = tNZ1y4b8xraI().read<String>(tCs6ozaUm2k.languageCode);
    final Locale? initLocale = (savedLang != null && savedLang.isNotEmpty)
        ? Locale(savedLang)
        : Get.deviceLocale;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, __) => GetMaterialApp(
        title: tisVcXJ1jBw.appName.tr,
        debugShowCheckedModeBanner: false,
        theme: tIXQ1VbUvCS.light(),
        translations: tM08hW6CPJs(),
        locale: initLocale,
        // 使用语言码作为 Key，回退语言改为不含国家码
        fallbackLocale: const Locale('en'),
        initialBinding: tDivYN4u5xX(),
        initialRoute: tVRCK5yxjD0.splash,
        getPages: twdItkiwuF5.pages,
        builder: FlutterSmartDialog.init(),
        navigatorObservers: [FlutterSmartDialog.observer],
        defaultTransition: Transition.cupertino,
        navigatorKey: Get.key,
        localizationsDelegates: const [
          GlobalWidgetsLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('zh'),
          Locale('ar'),
        ],
      ),
    );
  }
}
