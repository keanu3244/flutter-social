import 'package:package_info_plus/package_info_plus.dart';

import 'device_info_model.dart';

/// 应用信息工具类
class AppInfoUtils {
  const AppInfoUtils._();

  static AppInfo? _cachedAppInfo;
  static Future<AppInfo>? _pending;

  /// 已缓存的应用信息（可能为 null）
  static AppInfo? get cachedAppInfo => _cachedAppInfo;

  /// 在应用启动阶段调用，提前异步初始化应用信息
  static Future<void> init() async {
    await refresh();
  }

  /// 获取最新的应用信息，同时刷新缓存
  static Future<AppInfo> getAppInfo() async {
    return refresh();
  }

  /// 主动刷新应用信息
  static Future<AppInfo> refresh() async {
    _pending ??= _loadAppInfo();

    try {
      final appInfo = await _pending!;
      _cachedAppInfo = appInfo;
      return appInfo;
    } finally {
      _pending = null;
    }
  }

  /// 将 PackageInfo 转换为 AppInfo
  static AppInfo fromPackageInfo(PackageInfo packageInfo) {
    return AppInfo(
      appName: packageInfo.appName,
      packageName: packageInfo.packageName,
      version: packageInfo.version,
      buildNumber: packageInfo.buildNumber,
      buildSignature: packageInfo.buildSignature,
      installerStore: packageInfo.installerStore,
    );
  }

  static Future<AppInfo> _loadAppInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return fromPackageInfo(packageInfo);
  }
}
