import 'dart:collection';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screen_shot/flutter_screen_shot.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:permission_handler/permission_handler.dart' as app_settings;
import 'package:r_forbidshot/r_forbidshot.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../constants/app.dart';
import '../../core/logger/app_logger.dart';
import '../../core/utils/device_info/device_info_utils.dart';
import '../../services/app_config_service.dart';
import '../../services/apps_flyer_service.dart';
import '../../services/purchase_service/purchase_service.dart';
import '../../services/user_service.dart';
import 'controller_tag_manager.dart';
import 'state.dart';
import 'widgets/h5_half_popup_sheet.dart';

const String _flutterBridgeCustomHandlerName = 'customHandler';
const String _flutterBridgeDefaultHandlerName = 'executeClientScript';

class H5WebLogic extends GetxController {
  final H5WebState state = H5WebState();
  late InAppWebViewSettings webViewSettings;
  InAppWebViewController? webViewController;
  String? _normalizedEntryUrl;
  // 保留桥接实例以维持回调生命周期
  // ignore: unused_field
  InkeBridgeManager? bridgeManager;

  String get systemVersion =>
      DeviceInfoUtils.allDeviceInfo?.iosInfo?.systemVersion ?? '';

  String get uuid => DeviceInfoUtils.allDeviceInfo?.udid ?? '';

  /// 禁止截屏插件
  FlutterScreenShot noScreenshot = FlutterScreenShot.instance;

  void _hydrateInitialUrl() {
    final dynamic args = Get.arguments;
    String? resolvedUrl;
    bool appendOriginalParams = false;
    String? navTitle;
    int? showBar;

    if (args is String && args.isNotEmpty) {
      resolvedUrl = args;
    } else if (args is Map) {
      final Map<String, dynamic>? normalizedArgs = _normalizeArgumentMap(args);
      final dynamic url = normalizedArgs?['url'];
      if (url is String && url.isNotEmpty) {
        resolvedUrl = url;
        appendOriginalParams =
            normalizedArgs?['isAppendedOriginalParams'] == true;
        navTitle = _parseNavTitle(normalizedArgs);
        showBar = _parseShowBarFlag(normalizedArgs);
      }
    }

    // 记录 H5 传入的标题与导航栏展示偏好，便于后续事件重建 UI 状态
    state.preferredNavTitle.value = navTitle;
    state.pageTitle.value = navTitle ?? '';
    state.showBarPreference.value = showBar;
    if (showBar != null) {
      state.isNativeNavbarEnabled.value = showBar == 1;
    }

    if (resolvedUrl == null) {
      return;
    }

    if (appendOriginalParams) {
      resolvedUrl = _combineUrlWithOriginalParams(resolvedUrl);
    }

    state.initialUrl.value = resolvedUrl;
    state.currentUrl.value = resolvedUrl;
    state.isAppendedOriginalParams.value = appendOriginalParams;
  }

  Map<String, dynamic>? _normalizeArgumentMap(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      return raw;
    }
    if (raw is Map) {
      final Map<String, dynamic> mapped = <String, dynamic>{};
      raw.forEach((dynamic key, dynamic value) {
        if (key == null) {
          return;
        }
        mapped[key.toString()] = value;
      });
      return mapped;
    }
    return null;
  }

  String? _parseNavTitle(Map<String, dynamic>? data) {
    if (data == null) {
      return null;
    }
    final dynamic candidate =
        data['navTitle'] ?? data['nav_title'] ?? data['title'];
    if (candidate is String) {
      final String trimmed = candidate.trim();
      if (trimmed.isNotEmpty) {
        return trimmed;
      }
    }
    return null;
  }

  int? _parseShowBarFlag(Map<String, dynamic>? data) {
    if (data == null) {
      return null;
    }
    final dynamic raw = data['show_bar'] ?? data['showBar'] ?? data['showbar'];
    if (raw == null) {
      return null;
    }
    if (raw is int) {
      if (raw == 1) return 1;
      if (raw == 0) return 0;
      return null;
    }
    if (raw is bool) {
      return raw ? 1 : 0;
    }
    // 统一以字符串解析，兼容 “1/0/true/false” 等写法
    final String normalized = raw.toString().trim().toLowerCase();
    if (normalized == '1' || normalized == 'true') {
      return 1;
    }
    if (normalized == '0' || normalized == 'false') {
      return 0;
    }
    return null;
  }

  /// 标准化 URL，仅保留协议、主机、端口与路径，忽略 query 和 fragment。
  String? _normalizeUrl(String rawUrl) {
    final Uri? uri = Uri.tryParse(rawUrl);
    if (uri == null || uri.scheme.isEmpty || uri.host.isEmpty) {
      return null;
    }
    final String scheme = uri.scheme.toLowerCase();
    final String path = uri.path.isEmpty ? '/' : uri.path;
    final String sanitizedPath = path.length > 1 && path.endsWith('/')
        ? path.substring(0, path.length - 1)
        : path;
    final int port = _resolvePort(uri);
    final bool isDefaultPort =
        (scheme == 'http' && port == 80) || (scheme == 'https' && port == 443);
    final String portPart = port <= 0 || isDefaultPort ? '' : ':$port';
    return '$scheme://${uri.host}$portPart$sanitizedPath';
  }

  int _resolvePort(Uri uri) {
    if (uri.hasPort) {
      return uri.port;
    }
    switch (uri.scheme.toLowerCase()) {
      case 'http':
        return 80;
      case 'https':
        return 443;
      default:
        return -1;
    }
  }

  bool _shouldPlayLoadingVideoForUrl(WebUri? url) {
    final String? normalizedEntry = _normalizedEntryUrl;
    if (normalizedEntry == null) {
      return false;
    }
    final String? target =
        url?.toString() ?? state.currentUrl.value ?? state.initialUrl.value;
    if (target == null) {
      return false;
    }
    final String? normalizedTarget = _normalizeUrl(target);
    if (normalizedTarget == null) {
      return false;
    }
    return normalizedTarget == normalizedEntry;
  }

  void loadUrl(
    String url, {
    bool appendOriginalParams = false,
    Map<String, String?>? overrideParams,
  }) {
    String resolvedUrl = url;
    if (appendOriginalParams) {
      resolvedUrl = _combineUrlWithOriginalParams(
        url,
        overrideParams: overrideParams,
      );
    }

    state.initialUrl.value = resolvedUrl;
    state.currentUrl.value = resolvedUrl;
    state.isAppendedOriginalParams.value = appendOriginalParams;
  }

  String _combineUrlWithOriginalParams(
    String rawUrl, {
    Map<String, String?>? overrideParams,
  }) {
    // 将原始业务参数拼接到跳转链接，兼容已有 query 或 fragment。
    final Map<String, String> params = _buildOriginalParams(
      overrideParams: overrideParams,
    );
    if (params.isEmpty) {
      return rawUrl;
    }

    final int hashIndex = rawUrl.indexOf('#');
    if (hashIndex >= 0 && hashIndex < rawUrl.length - 1) {
      final String prefix = rawUrl.substring(0, hashIndex + 1);
      final String fragment = rawUrl.substring(hashIndex + 1);
      final String mergedFragment = _mergePathAndQuery(fragment, params);
      return '$prefix$mergedFragment';
    }

    return _mergePathAndQuery(rawUrl, params);
  }

  String _mergePathAndQuery(String target, Map<String, String> newParams) {
    // 合并已有 query 参数并优先使用新增参数覆盖旧值。
    final int questionIndex = target.indexOf('?');
    final String path = questionIndex >= 0
        ? target.substring(0, questionIndex)
        : target;
    final String existingQuery =
        questionIndex >= 0 && questionIndex < target.length - 1
        ? target.substring(questionIndex + 1)
        : '';

    final Map<String, String> merged = <String, String>{};
    if (existingQuery.isNotEmpty) {
      try {
        merged.addAll(Uri.splitQueryString(existingQuery));
      } catch (_) {
        for (final String pair in existingQuery.split('&')) {
          if (pair.isEmpty) continue;
          final int idx = pair.indexOf('=');
          if (idx <= 0) {
            merged[pair] = '';
          } else {
            final String key = Uri.decodeQueryComponent(pair.substring(0, idx));
            final String value = Uri.decodeQueryComponent(
              pair.substring(idx + 1),
            );
            merged[key] = value;
          }
        }
      }
    }

    merged.addAll(newParams);

    if (merged.isEmpty) {
      return path;
    }

    final String newQuery = merged.entries
        .map(
          (entry) =>
              '${Uri.encodeQueryComponent(entry.key)}=${Uri.encodeQueryComponent(entry.value)}',
        )
        .join('&');

    if (newQuery.isEmpty) {
      return path;
    }

    return '$path?$newQuery';
  }

  Map<String, String> _buildOriginalParams({
    Map<String, String?>? overrideParams,
  }) {
    // 汇总原始参数并过滤掉空值，避免拼接冗余键。
    final Map<String, String?> rawParams = <String, String?>{
      'lca_lang': Get.deviceLocale?.languageCode,
      'lca_coun': Get.deviceLocale?.countryCode,
      'cc': AppConstants.cc,
      'cv': AppConstants.cv,
      'dev_name': DeviceInfoUtils.allDeviceInfo?.deviceModel,
      'osversion': systemVersion,
      'ik_appid': AppConstants.ikAppId,
      'uuid': uuid,
      'sid': UserService.to.session,
      'uid': UserService.to.uid?.toString(),
      'afid': AppsFlyerService.to.afid,
    };

    if (overrideParams != null && overrideParams.isNotEmpty) {
      rawParams.addAll(overrideParams);
    }

    final Map<String, String> sanitized = <String, String>{};
    rawParams.forEach((String key, String? value) {
      if (value == null) {
        return;
      }
      final String trimmed = value.trim();
      if (trimmed.isEmpty) {
        return;
      }
      sanitized[key] = trimmed;
    });

    return sanitized;
  }

  @override
  void onInit() {
    super.onInit();
    _initWebViewSettings();
    _normalizedEntryUrl = _normalizeUrl(AppConstants.h5Url.toString());
    _hydrateInitialUrl();
  }

  /// 初始化 WebView 配置选项
  void _initWebViewSettings() {
    webViewSettings = _createDefaultWebViewSettings();
  }

  InAppWebViewSettings _createDefaultWebViewSettings() {
    return InAppWebViewSettings(
      mediaPlaybackRequiresUserGesture: false, // 允许媒体无需手势自动播放
      allowsInlineMediaPlayback: true, // 允许内联媒体播放
      javaScriptEnabled: true, // 启用 JavaScript
      supportZoom: true, // 支持缩放
      cacheEnabled: true, // 启用缓存
      useOnLoadResource: true, // 使用 onLoadResource 事件
      useShouldOverrideUrlLoading: true, // 拦截 URL 以便处理三方跳转
      useHybridComposition: true, // 使用混合组合
      mixedContentMode: MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW, // 允许混合内容
      useWideViewPort: true, // 使用宽视口
      loadWithOverviewMode: true, // 加载时使用概览模式
      allowsAirPlayForMediaPlayback: true, // 允许 AirPlay
      allowsBackForwardNavigationGestures: true, // 允许后退前进导航手势
      allowBackgroundAudioPlaying: true, // 允许后台播放音频
      disableInputAccessoryView: true, // 禁用输入框的 accessory view
      iframeAllow:
          'microphone *; camera *; geolocation *;', // 允许 iframe 使用麦克风和摄像头
    );
  }

  void _updateCurrentUrl(WebUri? url) {
    state.currentUrl.value = url?.toString();
  }

  UnmodifiableListView<UserScript>
  get initialUserScripts => UnmodifiableListView([
    UserScript(
      source:
          'window.__UNI_FLUTTER_BRIDGE_HANDLER__ = "$_flutterBridgeCustomHandlerName";',
      injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
    ),
  ]);

  /// WebView 创建完成回调
  void onWebViewCreated(InAppWebViewController controller) {
    webViewController = controller;
    bridgeManager = InkeBridgeManager(
      context: Get.context!,
      controller: controller,
      onSetTitle: _handleSetTitle,
      onToggleActionBar: _handleToggleActionBar,
      onLogout: _handleLogout,
      onOpenInternalBrowser: _handleOpenInternalBrowser,
      onOpenNoQueryBrowser: _handleOpenNoQueryBrowser,
      onToggleScreenShot: _handleToggleScreenShot,
      onToggleScreenRecord: _handleToggleScreenRecord,
      onToggleKeepScreenOn: _handleToggleKeepScreenOn,
      onToggleGestureBack: _handleToggleGestureBack,
      onInviteUser: _handleInviteUser,
      onRequestStatusBarHeight: _handleRequestStatusBarHeight,
      onPurchase: _handleIap,
      onRequestAppInfo: _handleRequestAppInfo,
      onRequestPermission: _handleRequestPermission,
      onRequestNotificationPermission: _handleNotificationPermission,
      onOpenSystemSetting: _handleOpenSystemSetting,
      onRequestChooseCountry: _handleRequestChooseCountry,
      onQuitPage: _handleQuitPage,
      onOpenHalfPopup: _handleOpenHalfPopup,
    );
  }

  /// 页面开始加载
  void onLoadStart(InAppWebViewController controller, WebUri? url) {
    state.shouldPlayLoadingVideo.value = _shouldPlayLoadingVideoForUrl(url);
    state.isLoading.value = true;
    state.progress.value = 0;
    _updateCurrentUrl(url);
  }

  /// 页面加载完成
  void onLoadStop(InAppWebViewController controller, WebUri? url) {
    state.shouldPlayLoadingVideo.value = _shouldPlayLoadingVideoForUrl(url);
    state.isLoading.value = false;
    state.progress.value = 100;
    _updateCurrentUrl(url);
  }

  /// 加载进度变化
  void onProgressChanged(InAppWebViewController controller, int progress) {
    state.progress.value = progress;
    if (progress >= 100) {
      state.isLoading.value = false;
    }
  }

  void onUpdateVisitedHistory(
    InAppWebViewController controller,
    WebUri? url,
    bool? androidIsReload,
  ) {
    appLogger.logger.d('onUpdateVisitedHistory----: ${url?.toString()}');
    _updateCurrentUrl(url);

    // 如果url存在third_party_payment_jump且存在orderId则关闭webview
    final Uri? currentUri = Uri.tryParse(url?.toString() ?? '');
    final String? orderId = currentUri?.queryParameters['orderId'];
    final String? status = currentUri?.queryParameters['status'];
    if (currentUri?.toString().contains('third_party_payment_jump') == true &&
        orderId != null &&
        status != null) {
      final Iterable<String> logicTags = ControllerTagManager.to
          .getTags<H5WebLogic>();
      for (final String tag in logicTags) {
        if (!Get.isRegistered<H5WebLogic>(tag: tag)) {
          continue;
        }
        final H5WebLogic controller = Get.find<H5WebLogic>(tag: tag);
        controller.bridgeManager?.sendEvent(
          action: 'notification_h5_serach_order',
          data: {'orderId': orderId, 'status': status},
        );
      }
      // 给所有h5端发送通知
      Get.back();
    }
  }

  Future<NavigationActionPolicy> shouldOverrideUrlLoading(
    InAppWebViewController controller,
    NavigationAction action,
  ) async {
    final WebUri? target = action.request.url;
    if (target == null) {
      return NavigationActionPolicy.ALLOW;
    }

    final String scheme = target.scheme.toLowerCase();
    const Set<String> safeSchemes = {'http', 'https', 'file', 'about', 'data'};

    if (scheme.isEmpty || safeSchemes.contains(scheme)) {
      return NavigationActionPolicy.ALLOW;
    }

    final String url = target.toString();
    try {
      final bool success = await launchUrlString(
        url,
        mode: LaunchMode.externalApplication,
      );
      if (!success) {
        appLogger.logger.w('外部应用打开失败: $url');
      }
    } catch (e) {
      appLogger.logger.e('尝试打开外部应用异常: $e');
    }

    return NavigationActionPolicy.CANCEL;
  }

  /// 刷新 WebView
  void refreshWebView() {
    webViewController?.reload();
  }

  @override
  void onClose() {
    webViewController?.dispose();
    super.onClose();
  }

  Future<void> _handleSetTitle(String title) async {
    final trimmed = title.trim();
    final String fallback = state.preferredNavTitle.value ?? '';
    final String effectiveTitle = trimmed.isNotEmpty ? trimmed : fallback;

    state.pageTitle.value = effectiveTitle;

    // 当 H5 主动更新标题时，同步刷新存储的首选标题，便于后续回退使用
    if (trimmed.isNotEmpty) {
      state.preferredNavTitle.value = trimmed;
      // 标题更新时自动启用导航栏，确保用户可见
      state.isNativeNavbarEnabled.value = true;
      state.showBarPreference.value = 1;
    }

    if (effectiveTitle.isEmpty) {
      return;
    }
    try {
      await SystemChrome.setApplicationSwitcherDescription(
        ApplicationSwitcherDescription(label: effectiveTitle),
      );
    } catch (e) {
      debugPrint('更新任务栏标题失败: $e');
    }
  }

  Future<void> _handleToggleActionBar(bool enabled) async {
    state.isNativeNavbarEnabled.value = enabled;
    // 同步记录交互产生的展示偏好，避免状态回流时丢失
    state.showBarPreference.value = enabled ? 1 : 0;
    debugPrint('设置原生导航栏显示: $enabled');
  }

  // qiao
  Future<void> _handleLogout() async {
    debugPrint('执行登出逻辑');
    UserService.to.clearAuth();
    Get.offAllNamed('/login');
  }

  Future<void> _handleOpenInternalBrowser(
    String url,
    Map<String, dynamic>? data,
  ) async {
    debugPrint('内部浏览器打开: $url, data=$data');
    final String? navTitle = _parseNavTitle(data);
    final int? showBar = _parseShowBarFlag(data);
    Get.toNamed(
      '/web-h5',
      arguments: <String, dynamic>{
        'url': url,
        'isAppendedOriginalParams': true,
        if (navTitle != null) 'navTitle': navTitle,
        if (showBar != null) 'show_bar': showBar.toString(),
      },
      preventDuplicates: false,
    );
  }

  Future<void> _handleOpenNoQueryBrowser(
    String url,
    Map<String, dynamic>? data,
  ) async {
    debugPrint('内部浏览器(无原子参数)打开: $url, data=$data');
    final String? navTitle = _parseNavTitle(data);
    final int? showBar = _parseShowBarFlag(data);
    Get.toNamed(
      '/web-h5',
      arguments: <String, dynamic>{
        'url': url,
        'isAppendedOriginalParams': false,
        if (navTitle != null) 'navTitle': navTitle,
        if (showBar != null) 'show_bar': showBar.toString(),
      },
      preventDuplicates: false,
    );
  }

  Future<void> _handleOpenHalfPopup(Map<String, dynamic>? data) async {
    final String? rawUrl = data?['url'] as String?;
    if (rawUrl == null || rawUrl.isEmpty) {
      appLogger.logger.w('打开半弹失败: url 为空');
      return;
    }

    final bool needQuery = data?['need_query'] == true;
    final String? requestedLang = (data?['lca_lang'] as String?)?.trim();

    final Map<String, String?> overrides = <String, String?>{};
    if (requestedLang != null && requestedLang.isNotEmpty) {
      overrides['lca_lang'] = requestedLang;
    }

    try {
      await Get.bottomSheet(
        H5HalfPopupSheet(
          initialUrl: rawUrl,
          appendOriginalParams: needQuery,
          overrideParams: overrides.isEmpty ? null : overrides,
        ),
        isScrollControlled: true,
        enableDrag: false,
        ignoreSafeArea: false,
        backgroundColor: Colors.transparent,
      );
    } catch (e) {
      appLogger.logger.e('打开半弹异常', error: e);
    }
  }

  Future<void> _handleToggleScreenShot(bool enabled) async {
    appLogger.logger.d('设置禁止截屏: $enabled');
    if (enabled) {
      // 开启禁止截屏
      noScreenshot.screenshotOff();
    } else {
      noScreenshot.screenshotOn();
    }
  }

  Future<void> _handleToggleScreenRecord(bool enabled) async {
    appLogger.logger.d('设置禁止录屏: $enabled');
    if (enabled) {
      // 开启禁止录屏
      RForbidshot.startForbidshot();
      noScreenshot.screenshotOff();
    } else {
      // 关闭禁止录屏
      RForbidshot.stopForbidshot();
      noScreenshot.screenshotOn();
    }
  }

  Future<void> _handleToggleKeepScreenOn(bool enabled) async {
    appLogger.logger.d('设置屏幕常亮: $enabled');
    if (enabled) {
      // 保持屏幕常亮
      WakelockPlus.enable();
    } else {
      // 关闭屏幕常亮
      WakelockPlus.disable();
    }
  }

  Future<void> _handleToggleGestureBack(bool enabled) async {
    appLogger.logger.d('设置禁止手势返回: $enabled');
    if (enabled) {
      webViewController?.setSettings(
        settings: InAppWebViewSettings(
          allowsBackForwardNavigationGestures: false,
        ),
      );
    } else {
      webViewController?.setSettings(
        settings: InAppWebViewSettings(
          allowsBackForwardNavigationGestures: true,
        ),
      );
    }
  }

  Future<void> _handleInviteUser(Map<String, dynamic>? data) async {
    debugPrint('收到邀请用户指令: $data');
    // TODO: 集成分享/邀请业务
  }

  Future<double> _handleRequestStatusBarHeight() async {
    final context = Get.context;
    if (context == null) {
      return 0;
    }
    final padding = MediaQuery.of(context).padding;
    // h5的宽度是以750为基准，所以这里需要转换一下
    return padding.top * 750 / Get.width;
  }

  Future<Map<String, dynamic>?> _handleIap(Map<String, dynamic>? data) async {
    debugPrint('发起内购: $data');
    try {
      final purchaseResult = await PurchaseService.to.launchPay(
        data?['product_id'],
        data?['pay_source'] ?? '',
      );
      final response = <String, dynamic>{
        'order_id': purchaseResult.orderId ?? data?['order_id'],
        'status': purchaseResult.status.name,
        'code': purchaseResult.status.value,
      };
      return response;
    } catch (e) {
      debugPrint('内购流程异常: $e');
      return {
        'order_id': data?['order_id'],
        'code': RechargeStatus.unknownException.value,
      };
    }
  }

  Future<Map<String, dynamic>> _handleRequestAppInfo() async {
    debugPrint('H5 请求 APP 信息');
    try {
      final deviceInfo =
          DeviceInfoUtils.allDeviceInfo ??
          await DeviceInfoUtils.getAllDeviceInfo();
      final appInfo = deviceInfo.appInfo;

      return {
        'app_logo_url': AppConfigService.to.appConfig?.officialPortrait ?? '',
        'app_version': appInfo.version,
        'app_name': appInfo.appName,
        'platform': deviceInfo.platform,
        'device_id': deviceInfo.udid,
      };
    } catch (e) {
      debugPrint('获取设备信息失败: $e');
      return {'version': '', 'platform': '', 'device_id': ''};
    }
  }

  Future<int> _handleRequestPermission(String type) async {
    debugPrint('申请权限: $type');
    Permission? target;
    switch (type) {
      case 'camera':
        target = Permission.camera;
        break;
      case 'microphone':
        target = Permission.microphone;
        break;
      case 'photos':
        target = Permission.photos;
        break;
      // 通知
      case 'notification':
        target = Permission.notification;
        break;
    }
    if (target == null) return 0;

    final status = await target.request();
    if (status.isGranted) return 2;
    if (status.isLimited) return 1;
    if (status.isPermanentlyDenied) return 0;
    return 0;
  }

  Future<int> _handleNotificationPermission() async {
    Permission target = Permission.notification;

    final status = await target.request();
    // 0: 永久拒绝 1: 部份权限 2: 已授权
    if (status.isGranted || status.isLimited) return 1;
    if (status.isPermanentlyDenied) return 0;
    return 0;
  }

  Future<void> _handleOpenSystemSetting() async {
    debugPrint('打开系统设置');
    await app_settings.openAppSettings();
  }

  Future<Map<String, dynamic>> _handleRequestChooseCountry() async {
    final locale = Get.deviceLocale;
    debugPrint('H5 请求选择国家，使用当前设备信息: $locale');
    return {};
  }

  Future<void> _handleQuitPage() async {
    debugPrint('关闭当前页面');
    Get.back();
  }
}

/// 统一封装 Flutter <-> UniApp 桥接逻辑
class InkeBridgeManager {
  InkeBridgeManager({
    required this.context,
    required this.controller,
    required Future<void> Function(String title) onSetTitle,
    required Future<void> Function(bool enabled) onToggleActionBar,
    required Future<void> Function() onLogout,
    required Future<void> Function(String url, Map<String, dynamic>? data)
    onOpenInternalBrowser,
    required Future<void> Function(String url, Map<String, dynamic>? data)
    onOpenNoQueryBrowser,
    required Future<void> Function(bool enabled) onToggleScreenShot,
    required Future<void> Function(bool enabled) onToggleScreenRecord,
    required Future<void> Function(bool enabled) onToggleKeepScreenOn,
    required Future<void> Function(bool enabled) onToggleGestureBack,
    required Future<void> Function(Map<String, dynamic>? data) onInviteUser,
    required Future<double> Function() onRequestStatusBarHeight,
    required Future<Map<String, dynamic>?> Function(Map<String, dynamic>? data)
    onPurchase,
    required Future<Map<String, dynamic>> Function() onRequestAppInfo,
    required Future<int> Function(String type) onRequestPermission,
    required Future<int> Function() onRequestNotificationPermission,
    required Future<void> Function() onOpenSystemSetting,
    required Future<Map<String, dynamic>> Function() onRequestChooseCountry,
    required Future<void> Function() onQuitPage,
    required Future<void> Function(Map<String, dynamic>? data) onOpenHalfPopup,
  }) : _onSetTitle = onSetTitle,
       _onToggleActionBar = onToggleActionBar,
       _onLogout = onLogout,
       _onOpenInternalBrowser = onOpenInternalBrowser,
       _onOpenNoQueryBrowser = onOpenNoQueryBrowser,
       _onToggleScreenShot = onToggleScreenShot,
       _onToggleScreenRecord = onToggleScreenRecord,
       _onToggleKeepScreenOn = onToggleKeepScreenOn,
       _onToggleGestureBack = onToggleGestureBack,
       _onInviteUser = onInviteUser,
       _onRequestStatusBarHeight = onRequestStatusBarHeight,
       _onPurchase = onPurchase,
       _onRequestAppInfo = onRequestAppInfo,
       _onRequestPermission = onRequestPermission,
       _onRequestNotificationPermission = onRequestNotificationPermission,
       _onOpenSystemSetting = onOpenSystemSetting,
       _onRequestChooseCountry = onRequestChooseCountry,
       _onQuitPage = onQuitPage,
       _onOpenHalfPopup = onOpenHalfPopup {
    _registerHandler();
  }

  final BuildContext context;
  final InAppWebViewController controller;

  final Future<void> Function(String title) _onSetTitle;
  final Future<void> Function(bool enabled) _onToggleActionBar;
  final Future<void> Function() _onLogout;
  final Future<void> Function(String url, Map<String, dynamic>? data)
  _onOpenInternalBrowser;
  final Future<void> Function(String url, Map<String, dynamic>? data)
  _onOpenNoQueryBrowser;
  final Future<void> Function(bool enabled) _onToggleScreenShot;
  final Future<void> Function(bool enabled) _onToggleScreenRecord;
  final Future<void> Function(bool enabled) _onToggleKeepScreenOn;
  final Future<void> Function(bool enabled) _onToggleGestureBack;
  final Future<void> Function(Map<String, dynamic>? data) _onInviteUser;
  final Future<double> Function() _onRequestStatusBarHeight;
  final Future<Map<String, dynamic>?> Function(Map<String, dynamic>? data)
  _onPurchase;
  final Future<Map<String, dynamic>> Function() _onRequestAppInfo;
  final Future<int> Function(String type) _onRequestPermission;
  final Future<int> Function() _onRequestNotificationPermission;
  final Future<void> Function() _onOpenSystemSetting;
  final Future<Map<String, dynamic>> Function() _onRequestChooseCountry;
  final Future<void> Function() _onQuitPage;
  final Future<void> Function(Map<String, dynamic>? data) _onOpenHalfPopup;

  void _registerHandler() {
    final handlerNames = {
      _flutterBridgeCustomHandlerName,
      _flutterBridgeDefaultHandlerName,
    };
    for (final name in handlerNames) {
      controller.addJavaScriptHandler(
        handlerName: name,
        callback: _handleBridgeMessage,
      );
    }
  }

  Future<dynamic> _handleBridgeMessage(List<dynamic> args) async {
    appLogger.logger.d('收到 H5 消息: $args');
    final payload = _normalizePayload(args);
    if (payload == null) return {'status': 'invalid_payload'};

    final action = payload['action'] as String?;
    final data = payload['data'] as Map<String, dynamic>?;

    if (action == null) return {'status': 'missing_action'};

    switch (action) {
      case 'setTitle':
        final title = data?['title']?.toString() ?? '';
        await _onSetTitle(title);
        return {'status': 'ok'};
      case 'js_toggle_action_bar':
        final bool enabled = data?['is_enable'] == true;
        await _onToggleActionBar(enabled);
        return {'status': 'ok'};
      case 'js_open_system_browser':
      case 'open_system_browser':
        await _handleOpenSystemBrowser(data);
        return {'status': 'ok'};
      case 'js_invite_user':
        await _onInviteUser(data);
        return {'status': 'ok'};
      case 'logout':
        await _onLogout();
        return {'status': 'ok'};
      case 'in_app_purchases':
        final result = await _onPurchase(data);
        if (result != null) {
          await sendEvent(action: 'in_app_purchases', data: result);
        }
        return {'status': 'ok'};
      case 'open_internal_browser':
        final url = data?['url'] as String?;
        if (url != null) {
          await _onOpenInternalBrowser(url, data);
        }
        return {'status': 'ok'};
      case 'open_no_query_internal_browser':
        final url = data?['url'] as String?;
        if (url != null) {
          await _onOpenNoQueryBrowser(url, data);
        }
        return {'status': 'ok'};
      case 'no_screenshots_allowed':
        await _onToggleScreenShot((data?['switch_setting'] ?? 0) == 1);
        return {'status': 'ok'};
      case 'no_screen_recording':
        await _onToggleScreenRecord((data?['switch_setting'] ?? 0) == 1);
        return {'status': 'ok'};
      case 'screen_brightness':
        await _onToggleKeepScreenOn((data?['switch_setting'] ?? 0) == 1);
        return {'status': 'ok'};
      case 'no_gesture_back':
        await _onToggleGestureBack((data?['switch_setting'] ?? 0) == 1);
        return {'status': 'ok'};
      case 'open_system_setting':
        await _onOpenSystemSetting();
        return {'status': 'ok'};
      case 'js_request_app_info':
        final info = await _onRequestAppInfo();
        await sendEvent(action: 'get_app_info', data: info);
        return {'status': 'ok'};
      case 'js_request_status_bar_height':
        final height = await _onRequestStatusBarHeight();
        await sendEvent(
          action: 'client_response_status_bar_height',
          data: {'height': height},
        );
        return {'status': 'ok'};
      case 'request_permission':
        final String type = data?['type'] as String? ?? '';
        final status = await _onRequestPermission(type);
        await sendEvent(action: 'get_permission', data: {'status': status});
        return {'status': 'ok'};
      case 'js_get_notification_auth':
        final status = await _onRequestNotificationPermission();
        await sendEvent(
          action: 'js_get_notification_auth',
          data: {'status': status},
        );
        return {'status': 'ok'};
      case 'js_request_choose_country':
        final result = await _onRequestChooseCountry();
        await sendEvent(action: 'client_response_choose_country', data: result);
        return {'status': 'ok'};
      case 'js_save_image':
      case 'js_quit_page':
        await _onQuitPage();
        return {'status': 'ok'};
      case 'open_half_popup':
        await _onOpenHalfPopup(data);
        return {'status': 'ok'};
      default:
        debugPrint('未处理的 action: $action');
        return {'status': 'unknown_action'};
    }
  }

  Map<String, dynamic>? _normalizePayload(List<dynamic> args) {
    if (args.isEmpty) return null;
    final raw = args.first;
    if (raw is Map<String, dynamic>) return raw;
    if (raw is String && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) return decoded;
      } catch (e) {
        debugPrint('解析 JS 消息失败: $e');
      }
    }
    return null;
  }

  Future<void> _handleOpenSystemBrowser(Map<String, dynamic>? data) async {
    final url = data?['url'] as String?;
    if (url == null) return;
    final success = await launchUrlString(
      url,
      mode: LaunchMode.externalApplication,
    );
    if (!success) {
      debugPrint('外部浏览器打开失败: $url');
    }
  }

  Future<void> sendEvent({
    required String action,
    Map<String, dynamic>? data,
  }) async {
    final payload = jsonEncode({'action': action, 'data': data ?? {}});
    await controller.evaluateJavascript(
      source: 'window.__uniAppFlutterBridge__($payload);',
    );
  }
}
