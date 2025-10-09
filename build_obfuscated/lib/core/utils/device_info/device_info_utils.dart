import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart' as device_info;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'device_info_model.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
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

class tRdQJ55qzsjb {
  static final device_info.DeviceInfoPlugin _fVHNEuDOUCK =
      device_info.DeviceInfoPlugin();

  /// 所有设备信息
  static tOIf3CD4jWV? allDeviceInfo;

  static Future<void> init() async {
    allDeviceInfo = await getAllDeviceInfo();
  }

  static Future<tOIf3CD4jWV> getAllDeviceInfo() async {
    try {
      final lOfHbkcBIS7db = await FlutterUdid.udid;
      final lfjPEjbLZHYgb = await PackageInfo.fromPlatform();
      final l1ZxLpbRMd6f = _mzB1aacLoHIo(lfjPEjbLZHYgb);

      if (Platform.isAndroid) {
        final lVyFKPavjxb = await _fVHNEuDOUCK.androidInfo;
        final lPo7igbmSJIE = _mrjd8XdYfsP(lVyFKPavjxb);

        return tOIf3CD4jWV(
          platform: _obfStr(<int>[
            80,
            181,
            164,
            61,
            222,
            123,
            81,
            90,
            224,
            95,
            226,
            232
          ], <int>[
            69,
            209,
            91,
            76,
            101,
            240,
            72
          ], <int>[
            166,
            77,
            3,
            246,
            169,
            240,
            84,
            141,
            189,
            236,
            77,
            197,
            170,
            109,
            37,
            249
          ]),
          udid: lOfHbkcBIS7db,
          appInfo: l1ZxLpbRMd6f,
          androidInfo: lPo7igbmSJIE,
          timestamp: DateTime.now(),
        );
      } else if (Platform.isIOS) {
        final ldsPD14wP7e = await _fVHNEuDOUCK.iosInfo;
        final ltVHqTbyxpEc = _mXz13kGMKKv(ldsPD14wP7e);

        return tOIf3CD4jWV(
          platform: _obfStr(<int>[
            176,
            195,
            54,
            199,
            89,
            190,
            63,
            180,
            19,
            59,
            3,
            216
          ], <int>[
            43,
            5,
            102
          ], <int>[
            97,
            10,
            183,
            108,
            166,
            79,
            11,
            51,
            59,
            49,
            127,
            139,
            180,
            140,
            193,
            21
          ]),
          udid: lOfHbkcBIS7db,
          appInfo: l1ZxLpbRMd6f,
          iosInfo: ltVHqTbyxpEc,
          timestamp: DateTime.now(),
        );
      } else {
        return tOIf3CD4jWV(
            platform: Platform.operatingSystem,
            udid: lOfHbkcBIS7db,
            appInfo: l1ZxLpbRMd6f,
            timestamp: DateTime.now());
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

  static Future<tjHzxjbEjyDE> getAppInfo() async {
    try {
      final lLcowWYJFnhb = await PackageInfo.fromPlatform();
      return _mzB1aacLoHIo(lLcowWYJFnhb);
    } catch (e) {
      rethrow;
    }
  }

  static Future<t7i1PwbhAHmx?> getAndroidDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final lKQWEAb0oOD7 = await _fVHNEuDOUCK.androidInfo;
        return _mrjd8XdYfsP(lKQWEAb0oOD7);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static Future<tWHuTxbfAmgt?> getIOSDeviceInfo() async {
    try {
      if (Platform.isIOS) {
        final lz8UCnGSoKgb = await _fVHNEuDOUCK.iosInfo;
        return _mXz13kGMKKv(lz8UCnGSoKgb);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static tjHzxjbEjyDE _mzB1aacLoHIo(PackageInfo pvQenSZXi7q) {
    return tjHzxjbEjyDE(
      appName: pvQenSZXi7q.appName,
      packageName: pvQenSZXi7q.packageName,
      version: pvQenSZXi7q.version,
      buildNumber: pvQenSZXi7q.buildNumber,
      buildSignature: pvQenSZXi7q.buildSignature,
      installerStore: pvQenSZXi7q.installerStore,
    );
  }

  static t7i1PwbhAHmx _mrjd8XdYfsP(device_info.AndroidDeviceInfo pjrBeObHCiTu) {
    return t7i1PwbhAHmx(
      brand: pjrBeObHCiTu.brand,
      device: pjrBeObHCiTu.device,
      model: pjrBeObHCiTu.model,
      manufacturer: pjrBeObHCiTu.manufacturer,
      product: pjrBeObHCiTu.product,
      androidId: pjrBeObHCiTu.id,
      fingerprint: pjrBeObHCiTu.fingerprint,
      hardware: pjrBeObHCiTu.hardware,
      host: pjrBeObHCiTu.host,
      tags: pjrBeObHCiTu.tags,
      type: pjrBeObHCiTu.type,
      board: pjrBeObHCiTu.board,
      bootloader: pjrBeObHCiTu.bootloader,
      display: pjrBeObHCiTu.display,
      systemVersion: pjrBeObHCiTu.version.release,
      sdkInt: pjrBeObHCiTu.version.sdkInt,
      incremental: pjrBeObHCiTu.version.incremental,
      codename: pjrBeObHCiTu.version.codename,
      baseOS: pjrBeObHCiTu.version.baseOS,
      previewSdkInt: pjrBeObHCiTu.version.previewSdkInt,
      securityPatch: pjrBeObHCiTu.version.securityPatch,
      isPhysicalDevice: pjrBeObHCiTu.isPhysicalDevice,
      systemFeatures: pjrBeObHCiTu.systemFeatures,
    );
  }

  static tWHuTxbfAmgt _mXz13kGMKKv(device_info.IosDeviceInfo pz6vlubdes1H) {
    final lmHkUtbmWU9i = tW0PLhcWjQwfb(
      sysname: pz6vlubdes1H.utsname.sysname,
      nodename: pz6vlubdes1H.utsname.nodename,
      release: pz6vlubdes1H.utsname.release,
      version: pz6vlubdes1H.utsname.version,
      machine: pz6vlubdes1H.utsname.machine,
    );

    return tWHuTxbfAmgt(
      name: pz6vlubdes1H.name,
      systemName: pz6vlubdes1H.systemName,
      systemVersion: pz6vlubdes1H.systemVersion,
      model: pz6vlubdes1H.model,
      localizedModel: pz6vlubdes1H.localizedModel,
      identifierForVendor: pz6vlubdes1H.identifierForVendor,
      isPhysicalDevice: pz6vlubdes1H.isPhysicalDevice,
      utsname: lmHkUtbmWU9i,
    );
  }
}
