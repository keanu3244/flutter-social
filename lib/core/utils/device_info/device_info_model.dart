/// 应用信息模型
class AppInfo {
  final String appName;
  final String packageName;
  final String version;
  final String buildNumber;
  final String buildSignature;
  final String? installerStore;

  const AppInfo({
    required this.appName,
    required this.packageName,
    required this.version,
    required this.buildNumber,
    required this.buildSignature,
    this.installerStore,
  });

  String get fullVersion => '$version+$buildNumber';

  @override
  String toString() {
    return 'AppInfo(appName: $appName, packageName: $packageName, version: $version, buildNumber: $buildNumber)';
  }
}

/// Android设备信息模型
class AndroidDeviceInfo {
  final String brand;
  final String device;
  final String model;
  final String manufacturer;
  final String product;
  final String androidId;
  final String fingerprint;
  final String hardware;
  final String host;
  final String tags;
  final String type;
  final String board;
  final String bootloader;
  final String display;
  final String systemVersion;
  final int sdkInt;
  final String incremental;
  final String codename;
  final String? baseOS;
  final int? previewSdkInt;
  final String? securityPatch;
  final bool isPhysicalDevice;
  final List<String> systemFeatures;

  const AndroidDeviceInfo({
    required this.brand,
    required this.device,
    required this.model,
    required this.manufacturer,
    required this.product,
    required this.androidId,
    required this.fingerprint,
    required this.hardware,
    required this.host,
    required this.tags,
    required this.type,
    required this.board,
    required this.bootloader,
    required this.display,
    required this.systemVersion,
    required this.sdkInt,
    required this.incremental,
    required this.codename,
    required this.isPhysicalDevice,
    required this.systemFeatures,
    this.baseOS,
    this.previewSdkInt,
    this.securityPatch,
  });

  String get deviceModel => '$brand $model';
  String get fullSystemVersion => 'Android $systemVersion';

  @override
  String toString() {
    return 'AndroidDeviceInfo(brand: $brand, model: $model, systemVersion: $systemVersion)';
  }
}

/// iOS设备UTSName信息
class IOSUtsname {
  final String sysname;
  final String nodename;
  final String release;
  final String version;
  final String machine;

  const IOSUtsname({
    required this.sysname,
    required this.nodename,
    required this.release,
    required this.version,
    required this.machine,
  });

  @override
  String toString() {
    return 'IOSUtsname(machine: $machine, version: $version)';
  }
}

/// iOS设备信息模型
class IOSDeviceInfo {
  final String name;
  final String systemName;
  final String systemVersion;
  final String model;
  final String localizedModel;
  final String? identifierForVendor;
  final bool isPhysicalDevice;
  final IOSUtsname utsname;

  const IOSDeviceInfo({
    required this.name,
    required this.systemName,
    required this.systemVersion,
    required this.model,
    required this.localizedModel,
    required this.isPhysicalDevice,
    required this.utsname,
    this.identifierForVendor,
  });

  String get fullSystemVersion => '$systemName $systemVersion';

  @override
  String toString() {
    return 'IOSDeviceInfo(name: $name, model: $model, systemVersion: $systemVersion)';
  }
}

/// 完整设备信息模型
class DeviceInfo {
  final String platform;
  final String udid;
  final AppInfo appInfo;
  final AndroidDeviceInfo? androidInfo;
  final IOSDeviceInfo? iosInfo;
  final DateTime timestamp;

  const DeviceInfo({
    required this.platform,
    required this.udid,
    required this.appInfo,
    required this.timestamp,
    this.androidInfo,
    this.iosInfo,
  });

  String get deviceModel {
    if (androidInfo != null) {
      return androidInfo!.deviceModel;
    } else if (iosInfo != null) {
      return iosInfo!.model;
    }
    return 'Unknown';
  }

  String get systemVersion {
    if (androidInfo != null) {
      return androidInfo!.fullSystemVersion;
    } else if (iosInfo != null) {
      return iosInfo!.fullSystemVersion;
    }
    return 'Unknown';
  }

  bool get isPhysicalDevice {
    if (androidInfo != null) {
      return androidInfo!.isPhysicalDevice;
    } else if (iosInfo != null) {
      return iosInfo!.isPhysicalDevice;
    }
    return false;
  }

  @override
  String toString() {
    return 'DeviceInfo(platform: $platform, deviceModel: $deviceModel, systemVersion: $systemVersion, appVersion: ${appInfo.fullVersion})';
  }
}