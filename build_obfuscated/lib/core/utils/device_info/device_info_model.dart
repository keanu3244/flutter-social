import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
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
class tNG6LesSTrB {
  final String appName;
  final String packageName;
  final String version;
  final String buildNumber;
  final String buildSignature;
  final String? installerStore;

  const tNG6LesSTrB({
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
class tmxRHDb3tLXab {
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

  const tmxRHDb3tLXab({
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
class toMGvGbtbRpp {
  final String sysname;
  final String nodename;
  final String release;
  final String version;
  final String machine;

  const toMGvGbtbRpp({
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
class tdxnsyb2j7Ef {
  final String name;
  final String systemName;
  final String systemVersion;
  final String model;
  final String localizedModel;
  final String? identifierForVendor;
  final bool isPhysicalDevice;
  final toMGvGbtbRpp utsname;

  const tdxnsyb2j7Ef({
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
class txfBFpcrxBn {
  final String platform;
  final String udid;
  final tNG6LesSTrB appInfo;
  final tmxRHDb3tLXab? androidInfo;
  final tdxnsyb2j7Ef? iosInfo;
  final DateTime timestamp;

  const txfBFpcrxBn({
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
      90,
      204,
      26,
      173,
      222,
      42,
      37,
      73,
      217,
      69,
      146,
      140
    ], <int>[
      72,
      201,
      87,
      92,
      204,
      99,
      8
    ], <int>[
      219,
      84,
      174,
      45,
      12,
      173,
      190,
      132,
      195,
      102,
      232,
      29,
      55,
      196,
      238,
      166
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
