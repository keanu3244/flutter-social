import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:inke_1v1_demo/services/user_service.dart';

import '../../core/permissions/permission_manager.dart';
import '../../core/utils/device_info/device_info_utils.dart';

class H5BLogic extends GetxController {
  final RxBool isLoading = false.obs;
  final RxInt progress = 0.obs;

  String get systemVersion =>
      DeviceInfoUtils.allDeviceInfo?.iosInfo?.systemVersion ?? '';

  String get uuid => DeviceInfoUtils.allDeviceInfo?.udid ?? '';

  String get baseUrl => 'https://192.168.152.146:5173/#/';

  // 固定 URL
  String get fixedUrl =>
      '$baseUrl?id=${UserService.to.uid}&cc=TG000009999&cv=MOTOMEET1.1.00_Iphone&dev_name=iPhone&osversion=$systemVersion&ik_appid=aXBhcnR5Ok1PVE9NRUVU&uuid=$uuid&sid=${UserService.to.session}&uid=${UserService.to.uid}&is_flutter=1';

  late final String initialUrl;
  late InAppWebViewSettings webViewSettings;
  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    _initInitialUrl();
    _initWebViewSettings();
    _requestPermissions();
  }

  void _initInitialUrl() {
    final dynamic raw = Get.arguments;
    if (raw is String && raw.isNotEmpty) {
      initialUrl = raw;
    } else if (raw is Uri) {
      initialUrl = raw.toString();
    } else if (raw is Map && raw['url'] is String) {
      initialUrl = raw['url'] as String;
    } else {
      initialUrl = fixedUrl;
    }
  }

  /// 初始化 WebView 配置选项
  void _initWebViewSettings() {
    webViewSettings = InAppWebViewSettings(
      mediaPlaybackRequiresUserGesture: false, // 允许自动播放
      allowsInlineMediaPlayback: true, // 允许内联媒体播放
      javaScriptEnabled: true, // 启用 JavaScript
      supportZoom: true, // 支持缩放
      cacheEnabled: true, // 启用缓存
      useOnLoadResource: true, // 使用 onLoadResource 事件
      useHybridComposition: true, // 使用混合组合
      mixedContentMode: MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW, // 允许混合内容
      useWideViewPort: true, // 使用宽视口
      loadWithOverviewMode: true, // 加载时使用概览模式
      allowsAirPlayForMediaPlayback: true, // 允许 AirPlay
      allowsBackForwardNavigationGestures: true, // 允许后退前进导航手势
    );
  }

  /// 请求必要权限
  Future<void> _requestPermissions() async {
    final bool granted = await PermissionManager.ensureUsages(
      usages: [
        PermissionUsage.camera,
        PermissionUsage.microphone,
        PermissionUsage.mediaLibrary,
      ],
    );

    if (!granted) {
      appLogger.w('必要权限未完全授权');
    }
  }

  /// WebView 创建完成回调
  void onWebViewCreated(InAppWebViewController controller) {
    webViewController = controller;
    controller.addJavaScriptHandler(
      handlerName: 'getPermission',
      callback: (data) async {
        appLogger.d('getPermission data: $data');
        final List<PermissionUsage> usages = _usagesFromDynamicList(data);
        if (usages.isEmpty) {
          return 1;
        }

        final bool granted = await PermissionManager.ensureUsages(
          usages: usages,
        );
        return granted ? 1 : 0;
      },
    );
  }

  /// 页面开始加载
  void onLoadStart(InAppWebViewController controller, Uri? url) {
    isLoading.value = true;
    progress.value = 0;
  }

  /// 页面加载完成
  void onLoadStop(InAppWebViewController controller, Uri? url) {
    isLoading.value = false;
    progress.value = 100;
  }

  /// 加载进度变化
  void onProgressChanged(InAppWebViewController controller, int progress) {
    this.progress.value = progress;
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

  List<PermissionUsage> _usagesFromDynamicList(dynamic data) {
    if (data is! List) return const <PermissionUsage>[];
    final Set<PermissionUsage> usages = <PermissionUsage>{};
    for (final dynamic item in data) {
      if (item == 'camera') {
        usages.add(PermissionUsage.camera);
      } else if (item == 'microphone') {
        usages.add(PermissionUsage.microphone);
      } else if (item == 'storage' || item == 'photos') {
        usages.add(PermissionUsage.mediaLibrary);
      }
    }
    return usages.toList(growable: false);
  }
}
