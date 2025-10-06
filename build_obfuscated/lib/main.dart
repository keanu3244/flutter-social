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
  await tRdQJ55qzsjb.init();
  await GetStorage.init();
  // EasyRefresh 全局 Header/Footer 文案（使用项目 i18n）
  EasyRefresh.defaultHeaderBuilder = () => ClassicHeader(
        dragText: tmECPabagQRf.erHeaderDrag.tr,
        armedText: tmECPabagQRf.erHeaderArmed.tr,
        readyText: tmECPabagQRf.erHeaderReady.tr,
        processingText: tmECPabagQRf.erHeaderProcessing.tr,
        processedText: tmECPabagQRf.erHeaderProcessed.tr,
        failedText: tmECPabagQRf.erHeaderFailed.tr,
        noMoreText: tmECPabagQRf.erHeaderNoMore.tr,
        messageText: tmECPabagQRf.erHeaderMessage.tr,
      );
  EasyRefresh.defaultFooterBuilder = () => ClassicFooter(
        dragText: tmECPabagQRf.erFooterDrag.tr,
        armedText: tmECPabagQRf.erFooterArmed.tr,
        readyText: tmECPabagQRf.erFooterReady.tr,
        processingText: tmECPabagQRf.erFooterProcessing.tr,
        processedText: tmECPabagQRf.erFooterProcessed.tr,
        failedText: tmECPabagQRf.erFooterFailed.tr,
        noMoreText: tmECPabagQRf.erFooterNoMore.tr,
        messageText: tmECPabagQRf.erFooterMessage.tr,
      );
  runApp(const tWT6Ze5ins());
}

class tWT6Ze5ins extends StatelessWidget {
  const tWT6Ze5ins({super.key});

  @override
  Widget build(BuildContext context) {
    final savedLang = tqHDOpcEBrUD().read<String>(tqnIo2C5JLy.languageCode);
    final Locale? initLocale = (savedLang != null && savedLang.isNotEmpty)
        ? Locale(savedLang)
        : Get.deviceLocale;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, __) => GetMaterialApp(
        title: tmECPabagQRf.appName.tr,
        debugShowCheckedModeBanner: false,
        theme: thss57blbAwA.light(),
        translations: tVuzYCM4mbr(),
        locale: initLocale,
        // 使用语言码作为 Key，回退语言改为不含国家码
        fallbackLocale: const Locale('en'),
        initialBinding: tT1iUPSmyHz(),
        initialRoute: tQay6fbMW8Oib.splash,
        getPages: tsas5dbL0Uhy.pages,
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
