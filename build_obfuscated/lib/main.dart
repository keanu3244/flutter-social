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
  await twTDeWYUmZ1.init();
  await GetStorage.init();
  // EasyRefresh 全局 Header/Footer 文案（使用项目 i18n）
  EasyRefresh.defaultHeaderBuilder = () => ClassicHeader(
        dragText: t6OiTSG7jKr.erHeaderDrag.tr,
        armedText: t6OiTSG7jKr.erHeaderArmed.tr,
        readyText: t6OiTSG7jKr.erHeaderReady.tr,
        processingText: t6OiTSG7jKr.erHeaderProcessing.tr,
        processedText: t6OiTSG7jKr.erHeaderProcessed.tr,
        failedText: t6OiTSG7jKr.erHeaderFailed.tr,
        noMoreText: t6OiTSG7jKr.erHeaderNoMore.tr,
        messageText: t6OiTSG7jKr.erHeaderMessage.tr,
      );
  EasyRefresh.defaultFooterBuilder = () => ClassicFooter(
        dragText: t6OiTSG7jKr.erFooterDrag.tr,
        armedText: t6OiTSG7jKr.erFooterArmed.tr,
        readyText: t6OiTSG7jKr.erFooterReady.tr,
        processingText: t6OiTSG7jKr.erFooterProcessing.tr,
        processedText: t6OiTSG7jKr.erFooterProcessed.tr,
        failedText: t6OiTSG7jKr.erFooterFailed.tr,
        noMoreText: t6OiTSG7jKr.erFooterNoMore.tr,
        messageText: t6OiTSG7jKr.erFooterMessage.tr,
      );
  runApp(const ty9hXcbshHM7());
}

class ty9hXcbshHM7 extends StatelessWidget {
  const ty9hXcbshHM7({super.key});

  @override
  Widget build(BuildContext context) {
    final savedLang = tB9o9qb6xlnZ().read<String>(tvlLLhbu0qMS.languageCode);
    final Locale? initLocale = (savedLang != null && savedLang.isNotEmpty)
        ? Locale(savedLang)
        : Get.deviceLocale;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, __) => GetMaterialApp(
        title: t6OiTSG7jKr.appName.tr,
        debugShowCheckedModeBanner: false,
        theme: tIKZ7Vboofku.light(),
        translations: tCoC46TsMCQ(),
        locale: initLocale,
        // 使用语言码作为 Key，回退语言改为不含国家码
        fallbackLocale: const Locale('en'),
        initialBinding: tGdbqLmQR2O(),
        initialRoute: twwNknGA4Pt.splash,
        getPages: tRYiAVhM7Tu.pages,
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
