import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    186,
    246,
    25,
    220,
    72,
    223,
    67,
    102,
    48,
    145,
    107,
    150,
    154,
    51,
    181,
    212
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}

/// 应用信息模型
class tAyFwv9o0cab {
  final String appName;
  final String packageName;
  final String version;
  final String buildNumber;
  final String buildSignature;
  final String? installerStore;

  const tAyFwv9o0cab({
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
class t7B6eubE4egkb {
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

  const t7B6eubE4egkb({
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
class tZ9DD9bou3iJ {
  final String sysname;
  final String nodename;
  final String release;
  final String version;
  final String machine;

  const tZ9DD9bou3iJ({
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
class t0ZT5Pbp2KKb {
  final String name;
  final String systemName;
  final String systemVersion;
  final String model;
  final String localizedModel;
  final String? identifierForVendor;
  final bool isPhysicalDevice;
  final tZ9DD9bou3iJ utsname;

  const t0ZT5Pbp2KKb({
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
class tyS7xDCIHyn {
  final String platform;
  final String udid;
  final tAyFwv9o0cab appInfo;
  final t7B6eubE4egkb? androidInfo;
  final t0ZT5Pbp2KKb? iosInfo;
  final DateTime timestamp;

  const tyS7xDCIHyn({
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
    return _obfStr(<int>[
      46,
      8,
      160,
      6,
      213,
      200,
      93,
      9,
      121,
      140,
      27,
      152
    ], <int>[
      93,
      224,
      2,
      235,
      97,
      99,
      27
    ], <int>[
      6,
      253,
      180,
      214,
      55,
      160,
      111,
      88,
      46,
      111,
      70,
      5,
      186,
      201,
      77,
      243
    ]);
  }

  bool get isPhysicalDevice {
    if (androidInfo != null) {
      return androidInfo!.isPhysicalDevice;
    } else if (iosInfo != null) {
      return iosInfo!.isPhysicalDevice;
    }
    return false;
  }
}
