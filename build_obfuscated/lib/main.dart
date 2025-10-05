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
  await t68WxKk1z3K.init();
  await GetStorage.init();
  // EasyRefresh 全局 Header/Footer 文案（使用项目 i18n）
  EasyRefresh.defaultHeaderBuilder = () => ClassicHeader(
        dragText: t04d77UscPe.erHeaderDrag.tr,
        armedText: t04d77UscPe.erHeaderArmed.tr,
        readyText: t04d77UscPe.erHeaderReady.tr,
        processingText: t04d77UscPe.erHeaderProcessing.tr,
        processedText: t04d77UscPe.erHeaderProcessed.tr,
        failedText: t04d77UscPe.erHeaderFailed.tr,
        noMoreText: t04d77UscPe.erHeaderNoMore.tr,
        messageText: t04d77UscPe.erHeaderMessage.tr,
      );
  EasyRefresh.defaultFooterBuilder = () => ClassicFooter(
        dragText: t04d77UscPe.erFooterDrag.tr,
        armedText: t04d77UscPe.erFooterArmed.tr,
        readyText: t04d77UscPe.erFooterReady.tr,
        processingText: t04d77UscPe.erFooterProcessing.tr,
        processedText: t04d77UscPe.erFooterProcessed.tr,
        failedText: t04d77UscPe.erFooterFailed.tr,
        noMoreText: t04d77UscPe.erFooterNoMore.tr,
        messageText: t04d77UscPe.erFooterMessage.tr,
      );
  runApp(const tU6xHWH7r2y());
}

class tU6xHWH7r2y extends StatelessWidget {
  const tU6xHWH7r2y({super.key});

  @override
  Widget build(BuildContext context) {
    final savedLang = tVzoNlcSXj4Z().read<String>(tWBQUPs5X7j.languageCode);
    final Locale? initLocale = (savedLang != null && savedLang.isNotEmpty)
        ? Locale(savedLang)
        : Get.deviceLocale;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, __) => GetMaterialApp(
        title: t04d77UscPe.appName.tr,
        debugShowCheckedModeBanner: false,
        theme: tcVjpkc02qIib.light(),
        translations: tobnMsyxJtN(),
        locale: initLocale,
        // 使用语言码作为 Key，回退语言改为不含国家码
        fallbackLocale: const Locale('en'),
        initialBinding: t5wQOF12iHbb(),
        initialRoute: tSCXRu63Vob.splash,
        getPages: tGG44NiliNC.pages,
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
