import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// easy_refresh: 全局无需包装配置，按页面使用即可
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'bindings/initial_binding.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/device_info/index.dart';
import 'features/pip/global_pip_host.dart';
import 'features/pip/overlay/call_overlay_nav_observer.dart';
import 'i18n/index.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'services/encrypted_asset_loader.dart';
import 'services/route_visibility_service.dart';

/// 设置 EasyRefresh 全局默认 Header/Footer
///
/// 关键：在 builder 闭包内部调用 .tr，确保每次构建时动态获取当前语言的翻译，
/// 而不是在 main() 执行时就固化翻译文本。这样语言切换后文本会自动更新。
void _setupEasyRefreshDefaultBuilders() {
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
}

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
  // EasyRefresh 全局 Header/Footer
  // 注意：不在这里使用 .tr，而是传入 TranslationKeys 常量
  // 让 ClassicHeader/ClassicFooter 在每次构建时动态获取翻译
  _setupEasyRefreshDefaultBuilders();
  // 在进入应用前预热加密资源包，避免业务侧感知解密与解压过程。
  // 使用当前应用版本号作为资源版本标识。
  final bundleVersion = AppInfoUtils.cachedAppInfo?.version;
  await EncryptedAssetLoader.instance.preload(bundleVersion: bundleVersion);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) => GetMaterialApp(
          title: AppInfoUtils.cachedAppInfo?.appName ?? '',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          translations: AppTranslations(),
          // 应用语言完全由 TranslationService 中的持久化配置决定，
          // 不直接依赖 Get.deviceLocale，避免系统语言变化时自动跟随。
          locale: TranslationService.getSavedLocale(),
          onInit: TranslationService.applyInitialLocale,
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
