import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart' as device_info;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'device_info_model.dart';

class DeviceInfoUtils {
  static final device_info.DeviceInfoPlugin _deviceInfo =
      device_info.DeviceInfoPlugin();

  /// 所有设备信息
  static DeviceInfo? allDeviceInfo;

  static Future<void> init() async {
    allDeviceInfo = await getAllDeviceInfo();
  }

  static Future<DeviceInfo> getAllDeviceInfo() async {
    try {
      final udid = await FlutterUdid.udid;
      final packageInfo = await PackageInfo.fromPlatform();
      final appInfo = _buildAppInfo(packageInfo);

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
      return await FlutterUdid.udid;
    } catch (e) {
      return '';
    }
  }

  static Future<AppInfo> getAppInfo() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      return _buildAppInfo(packageInfo);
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

  static AppInfo _buildAppInfo(PackageInfo packageInfo) {
    return AppInfo(
      appName: packageInfo.appName,
      packageName: packageInfo.packageName,
      version: packageInfo.version,
      buildNumber: packageInfo.buildNumber,
      buildSignature: packageInfo.buildSignature,
      installerStore: packageInfo.installerStore,
    );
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
