import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart' as device_info;
import 'package:flutter_udid/flutter_udid.dart';
import 'app_info_utils.dart';
import 'device_info_model.dart';

class DeviceInfoUtils {
  static final device_info.DeviceInfoPlugin _deviceInfo =
      device_info.DeviceInfoPlugin();

  /// 所有设备信息
  static DeviceInfo? allDeviceInfo;

  static Future<void> init() async {
    await AppInfoUtils.init();
    allDeviceInfo = await getAllDeviceInfo();
  }

  /// 获取 systemVersion
  static String? get systemVersion {
    if (allDeviceInfo == null) return null;
    if (allDeviceInfo!.platform == 'iOS') {
      return allDeviceInfo!.iosInfo?.systemVersion;
    } else if (allDeviceInfo!.platform == 'Android') {
      return allDeviceInfo!.androidInfo?.systemVersion;
    }
    return null;
  }

  /// 获取平台信息（全小写）
  static String? get platformLowerCase {
    if (allDeviceInfo == null) return null;
    return allDeviceInfo!.platform.toLowerCase();
  }

  /// 清理 udid 中的特殊字符（如 - _ 等）
  static String _sanitizeUdid(String udid) {
    return udid.replaceAll(RegExp(r'[-_]'), '');
  }

  static Future<DeviceInfo> getAllDeviceInfo() async {
    try {
      final rawUdid = await FlutterUdid.udid;
      final udid = _sanitizeUdid(rawUdid);
      final appInfo = await AppInfoUtils.getAppInfo();

      if (Platform.isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;
        final androidDeviceInfo = _buildAndroidInfo(androidInfo);

        return DeviceInfo(
          platform: 'Android',
          udid: udid,
          appInfo: appInfo,
          androidInfo: androidDeviceInfo,
          timestamp: DateTime.now(),
        );
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;
        final iosDeviceInfo = _buildIOSInfo(iosInfo);

        return DeviceInfo(
          platform: 'iOS',
          udid: udid,
          appInfo: appInfo,
          iosInfo: iosDeviceInfo,
          timestamp: DateTime.now(),
        );
      } else {
        return DeviceInfo(
          platform: Platform.operatingSystem,
          udid: udid,
          appInfo: appInfo,
          timestamp: DateTime.now(),
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<String> getDeviceId() async {
    try {
      final rawUdid = await FlutterUdid.udid;
      return _sanitizeUdid(rawUdid);
    } catch (e) {
      return '';
    }
  }

  static Future<AppInfo> getAppInfo() async {
    try {
      return await AppInfoUtils.getAppInfo();
    } catch (e) {
      rethrow;
    }
  }

  static Future<AndroidDeviceInfo?> getAndroidDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;
        return _buildAndroidInfo(androidInfo);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static Future<IOSDeviceInfo?> getIOSDeviceInfo() async {
    try {
      if (Platform.isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;
        return _buildIOSInfo(iosInfo);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static AndroidDeviceInfo _buildAndroidInfo(
    device_info.AndroidDeviceInfo android,
  ) {
    return AndroidDeviceInfo(
      brand: android.brand,
      device: android.device,
      model: android.model,
      manufacturer: android.manufacturer,
      product: android.product,
      androidId: android.id,
      fingerprint: android.fingerprint,
      hardware: android.hardware,
      host: android.host,
      tags: android.tags,
      type: android.type,
      board: android.board,
      bootloader: android.bootloader,
      display: android.display,
      systemVersion: android.version.release,
      sdkInt: android.version.sdkInt,
      incremental: android.version.incremental,
      codename: android.version.codename,
      baseOS: android.version.baseOS,
      previewSdkInt: android.version.previewSdkInt,
      securityPatch: android.version.securityPatch,
      isPhysicalDevice: android.isPhysicalDevice,
      systemFeatures: android.systemFeatures,
    );
  }

  static IOSDeviceInfo _buildIOSInfo(device_info.IosDeviceInfo ios) {
    final utsname = IOSUtsname(
      sysname: ios.utsname.sysname,
      nodename: ios.utsname.nodename,
      release: ios.utsname.release,
      version: ios.utsname.version,
      machine: ios.utsname.machine,
    );

    return IOSDeviceInfo(
      name: ios.name,
      systemName: ios.systemName,
      systemVersion: ios.systemVersion,
      model: ios.model,
      localizedModel: ios.localizedModel,
      identifierForVendor: ios.identifierForVendor,
      isPhysicalDevice: ios.isPhysicalDevice,
      utsname: utsname,
    );
  }
}
