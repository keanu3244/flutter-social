import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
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
class t2UcpAOB0Cfb {
  final String appName;
  final String packageName;
  final String version;
  final String buildNumber;
  final String buildSignature;
  final String? installerStore;

  const t2UcpAOB0Cfb({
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
class tm2S2sbUwwaG {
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

  const tm2S2sbUwwaG({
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
class t0ekPwbEWI60 {
  final String sysname;
  final String nodename;
  final String release;
  final String version;
  final String machine;

  const t0ekPwbEWI60({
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
class tOeynccFs95hb {
  final String name;
  final String systemName;
  final String systemVersion;
  final String model;
  final String localizedModel;
  final String? identifierForVendor;
  final bool isPhysicalDevice;
  final t0ekPwbEWI60 utsname;

  const tOeynccFs95hb({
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
class tgQPEKCmtVv {
  final String platform;
  final String udid;
  final t2UcpAOB0Cfb appInfo;
  final tm2S2sbUwwaG? androidInfo;
  final tOeynccFs95hb? iosInfo;
  final DateTime timestamp;

  const tgQPEKCmtVv({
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
      171,
      195,
      215,
      34,
      124,
      24,
      97,
      24,
      151,
      16,
      19,
      188
    ], <int>[
      95,
      134,
      248,
      12,
      245,
      217,
      166
    ], <int>[
      144,
      221,
      11,
      229,
      186,
      216,
      80,
      11,
      20,
      128,
      91,
      102,
      101,
      31,
      12,
      45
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
