import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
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
class t25s2kP3l6z {
  final String appName;
  final String packageName;
  final String version;
  final String buildNumber;
  final String buildSignature;
  final String? installerStore;

  const t25s2kP3l6z({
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
class t9WuOTbTF7Zc {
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

  const t9WuOTbTF7Zc({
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
class tb56h9bUvNAe {
  final String sysname;
  final String nodename;
  final String release;
  final String version;
  final String machine;

  const tb56h9bUvNAe({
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
class twEo7ncUn6tib {
  final String name;
  final String systemName;
  final String systemVersion;
  final String model;
  final String localizedModel;
  final String? identifierForVendor;
  final bool isPhysicalDevice;
  final tb56h9bUvNAe utsname;

  const twEo7ncUn6tib({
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
class tXbEhHSIBUS {
  final String platform;
  final String udid;
  final t25s2kP3l6z appInfo;
  final t9WuOTbTF7Zc? androidInfo;
  final twEo7ncUn6tib? iosInfo;
  final DateTime timestamp;

  const tXbEhHSIBUS({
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
      220,
      60,
      71,
      149,
      166,
      237,
      15,
      193,
      133,
      74,
      1
    ], <int>[
      160,
      253,
      113,
      172,
      243,
      23,
      73
    ], <int>[
      181,
      21,
      125,
      90,
      227,
      74,
      107,
      178,
      252,
      210,
      48,
      105,
      54,
      109,
      152,
      140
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
