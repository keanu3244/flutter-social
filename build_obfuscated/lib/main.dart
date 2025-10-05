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
  await tCibgebdRx5cb.init();
  await GetStorage.init();
  // EasyRefresh 全局 Header/Footer 文案（使用项目 i18n）
  EasyRefresh.defaultHeaderBuilder = () => ClassicHeader(
        dragText: tfuIwebYMTlw.erHeaderDrag.tr,
        armedText: tfuIwebYMTlw.erHeaderArmed.tr,
        readyText: tfuIwebYMTlw.erHeaderReady.tr,
        processingText: tfuIwebYMTlw.erHeaderProcessing.tr,
        processedText: tfuIwebYMTlw.erHeaderProcessed.tr,
        failedText: tfuIwebYMTlw.erHeaderFailed.tr,
        noMoreText: tfuIwebYMTlw.erHeaderNoMore.tr,
        messageText: tfuIwebYMTlw.erHeaderMessage.tr,
      );
  EasyRefresh.defaultFooterBuilder = () => ClassicFooter(
        dragText: tfuIwebYMTlw.erFooterDrag.tr,
        armedText: tfuIwebYMTlw.erFooterArmed.tr,
        readyText: tfuIwebYMTlw.erFooterReady.tr,
        processingText: tfuIwebYMTlw.erFooterProcessing.tr,
        processedText: tfuIwebYMTlw.erFooterProcessed.tr,
        failedText: tfuIwebYMTlw.erFooterFailed.tr,
        noMoreText: tfuIwebYMTlw.erFooterNoMore.tr,
        messageText: tfuIwebYMTlw.erFooterMessage.tr,
      );
  runApp(const tEw8NMYp7Ar());
}

class tEw8NMYp7Ar extends StatelessWidget {
  const tEw8NMYp7Ar({super.key});

  @override
  Widget build(BuildContext context) {
    final savedLang = tAfhtPb2fPeM().read<String>(toSJHbbxMjAu.languageCode);
    final Locale? initLocale = (savedLang != null && savedLang.isNotEmpty)
        ? Locale(savedLang)
        : Get.deviceLocale;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, __) => GetMaterialApp(
        title: tfuIwebYMTlw.appName.tr,
        debugShowCheckedModeBanner: false,
        theme: tzXSgOby92PO.light(),
        translations: tTlaOXzi6s1(),
        locale: initLocale,
        // 使用语言码作为 Key，回退语言改为不含国家码
        fallbackLocale: const Locale('en'),
        initialBinding: taZKWhb4lN3t(),
        initialRoute: t7yBzhbD4Xny.splash,
        getPages: tHcRZHiHdZy.pages,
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
