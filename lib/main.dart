import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'services/route_visibility_service.dart';
import 'routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/pip/global_pip_host.dart';
import 'features/pip/overlay/call_overlay_nav_observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 强制竖屏模式
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await Future.wait([
    AppInfoUtils.init(),
    DeviceInfoUtils.init(),
    GetStorage.init(),
  ]);
  // EasyRefresh 全局 Header/Footer 文案（使用项目 i18n）
  EasyRefresh.defaultHeaderBuilder = () => ClassicHeader(
    dragText: TranslationKeys.erHeaderDrag.tr,
    armedText: TranslationKeys.erHeaderArmed.tr,
    readyText: TranslationKeys.erHeaderReady.tr,
    processingText: TranslationKeys.erHeaderProcessing.tr,
    processedText: TranslationKeys.erHeaderProcessed.tr,
    failedText: TranslationKeys.erHeaderFailed.tr,
    noMoreText: TranslationKeys.erHeaderNoMore.tr,
    messageText: TranslationKeys.erHeaderMessage.tr,
  );
  EasyRefresh.defaultFooterBuilder = () => ClassicFooter(
    dragText: TranslationKeys.erFooterDrag.tr,
    armedText: TranslationKeys.erFooterArmed.tr,
    readyText: TranslationKeys.erFooterReady.tr,
    processingText: TranslationKeys.erFooterProcessing.tr,
    processedText: TranslationKeys.erFooterProcessed.tr,
    failedText: TranslationKeys.erFooterFailed.tr,
    noMoreText: TranslationKeys.erFooterNoMore.tr,
    messageText: TranslationKeys.erFooterMessage.tr,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final savedLang = StorageService().read<String>(StorageKey.languageCode);
    final Locale? initLocale = (savedLang != null && savedLang.isNotEmpty)
        ? Locale(savedLang)
        : Get.deviceLocale;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) => GetMaterialApp(
        title: AppInfoUtils.cachedAppInfo?.appName ?? '',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        translations: AppTranslations(),
        locale: initLocale,
        // 使用语言码作为 Key，回退语言改为不含国家码
        fallbackLocale: const Locale('en'),
        initialBinding: InitialBinding(),
        initialRoute: AppRoute.splash.path,
        getPages: AppPages.pages,
        builder: (context, navigatorChild) {
          final smart = FlutterSmartDialog.init();
          // 先构建通话全局浮层，再交给 SmartDialog 包裹，确保业务弹窗在最上层
          final pipHost = GlobalPipHost(
            child: navigatorChild ?? const SizedBox.shrink(),
          );
          return smart(context, pipHost);
        },
        navigatorObservers: [
          FlutterSmartDialog.observer,
          CallOverlayNavObserver.instance,
        ],
        // 通过 routingCallback 感知路由变更，更新路由可见性服务
        routingCallback: (routing) {
          // 加强健壮性：确保服务已注册，否则现场注册
          RouteVisibilityService? svc;
          if (Get.isRegistered<RouteVisibilityService>()) {
            svc = Get.find<RouteVisibilityService>();
          } else {
            try {
              svc = Get.put<RouteVisibilityService>(
                RouteVisibilityService(),
                permanent: true,
              );
            } catch (_) {
              // 在非常早期阶段（理论上不会发生）允许忽略
            }
          }
          svc?.onRouteChanged(routing?.current);
        },
        defaultTransition: Transition.cupertino,
        navigatorKey: Get.key,
        localizationsDelegates: const [
          GlobalWidgetsLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocales.supported,
      ),
    );
  }
}
