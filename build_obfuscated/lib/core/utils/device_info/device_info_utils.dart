import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart' as device_info;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'device_info_model.dart';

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

class tCibgebdRx5cb {
  static final device_info.DeviceInfoPlugin _fLUOffbqaikw =
      device_info.DeviceInfoPlugin();

  /// 所有设备信息
  static tyS7xDCIHyn? allDeviceInfo;

  static Future<void> init() async {
    allDeviceInfo = await getAllDeviceInfo();
  }

  static Future<tyS7xDCIHyn> getAllDeviceInfo() async {
    try {
      final lAKoRecpVDAi = await FlutterUdid.udid;
      final lEmuolsVvqm = await PackageInfo.fromPlatform();
      final la4kYic0cw4o = _mbyEfub2cbkk(lEmuolsVvqm);

      if (Platform.isAndroid) {
        final lVU94QAMYlgb = await _fLUOffbqaikw.androidInfo;
        final lxNoRebRc3Yt = _mmTxmjGplzD(lVU94QAMYlgb);

        return tyS7xDCIHyn(
          platform: _obfStr(<int>[
            146,
            39,
            228,
            114,
            244,
            146,
            72,
            142,
            140,
            24,
            131,
            91
          ], <int>[
            197,
            92,
            74,
            118,
            42,
            64,
            84
          ], <int>[
            28,
            241,
            179,
            100,
            193,
            120,
            202,
            205,
            203,
            28,
            9,
            164,
            174,
            171,
            84,
            160
          ]),
          udid: lAKoRecpVDAi,
          appInfo: la4kYic0cw4o,
          androidInfo: lxNoRebRc3Yt,
          timestamp: DateTime.now(),
        );
      } else if (Platform.isIOS) {
        final lQ4j73Kb3bd = await _fLUOffbqaikw.iosInfo;
        final lE1FYGbYdh69 = _msujDyiAGVhb(lQ4j73Kb3bd);

        return tyS7xDCIHyn(
          platform: _obfStr(<int>[
            234,
            1,
            0,
            218,
            0,
            13,
            218,
            23,
            233,
            145,
            85,
            36
          ], <int>[
            44,
            181,
            142
          ], <int>[
            158,
            188,
            217,
            85,
            195,
            21,
            180,
            42,
            230,
            241,
            139,
            91,
            17,
            29,
            146,
            52
          ]),
          udid: lAKoRecpVDAi,
          appInfo: la4kYic0cw4o,
          iosInfo: lE1FYGbYdh69,
          timestamp: DateTime.now(),
        );
      } else {
        return tyS7xDCIHyn(
            platform: Platform.operatingSystem,
            udid: lAKoRecpVDAi,
            appInfo: la4kYic0cw4o,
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

  static Future<tAyFwv9o0cab> getAppInfo() async {
    try {
      final lOGuG2qidw = await PackageInfo.fromPlatform();
      return _mbyEfub2cbkk(lOGuG2qidw);
    } catch (e) {
      rethrow;
    }
  }

  static Future<t7B6eubE4egkb?> getAndroidDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final lLWLiNbNpg9o = await _fLUOffbqaikw.androidInfo;
        return _mmTxmjGplzD(lLWLiNbNpg9o);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static Future<t0ZT5Pbp2KKb?> getIOSDeviceInfo() async {
    try {
      if (Platform.isIOS) {
        final ld4fMUyunVs = await _fLUOffbqaikw.iosInfo;
        return _msujDyiAGVhb(ld4fMUyunVs);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static tAyFwv9o0cab _mbyEfub2cbkk(PackageInfo pyTM4bbJbp61) {
    return tAyFwv9o0cab(
      appName: pyTM4bbJbp61.appName,
      packageName: pyTM4bbJbp61.packageName,
      version: pyTM4bbJbp61.version,
      buildNumber: pyTM4bbJbp61.buildNumber,
      buildSignature: pyTM4bbJbp61.buildSignature,
      installerStore: pyTM4bbJbp61.installerStore,
    );
  }

  static t7B6eubE4egkb _mmTxmjGplzD(
      device_info.AndroidDeviceInfo p23QPlbgfg4U) {
    return t7B6eubE4egkb(
      brand: p23QPlbgfg4U.brand,
      device: p23QPlbgfg4U.device,
      model: p23QPlbgfg4U.model,
      manufacturer: p23QPlbgfg4U.manufacturer,
      product: p23QPlbgfg4U.product,
      androidId: p23QPlbgfg4U.id,
      fingerprint: p23QPlbgfg4U.fingerprint,
      hardware: p23QPlbgfg4U.hardware,
      host: p23QPlbgfg4U.host,
      tags: p23QPlbgfg4U.tags,
      type: p23QPlbgfg4U.type,
      board: p23QPlbgfg4U.board,
      bootloader: p23QPlbgfg4U.bootloader,
      display: p23QPlbgfg4U.display,
      systemVersion: p23QPlbgfg4U.version.release,
      sdkInt: p23QPlbgfg4U.version.sdkInt,
      incremental: p23QPlbgfg4U.version.incremental,
      codename: p23QPlbgfg4U.version.codename,
      baseOS: p23QPlbgfg4U.version.baseOS,
      previewSdkInt: p23QPlbgfg4U.version.previewSdkInt,
      securityPatch: p23QPlbgfg4U.version.securityPatch,
      isPhysicalDevice: p23QPlbgfg4U.isPhysicalDevice,
      systemFeatures: p23QPlbgfg4U.systemFeatures,
    );
  }

  static t0ZT5Pbp2KKb _msujDyiAGVhb(device_info.IosDeviceInfo pdaW4nbgDLjD) {
    final lSgfAZbzjYth = tZ9DD9bou3iJ(
      sysname: pdaW4nbgDLjD.utsname.sysname,
      nodename: pdaW4nbgDLjD.utsname.nodename,
      release: pdaW4nbgDLjD.utsname.release,
      version: pdaW4nbgDLjD.utsname.version,
      machine: pdaW4nbgDLjD.utsname.machine,
    );

    return t0ZT5Pbp2KKb(
      name: pdaW4nbgDLjD.name,
      systemName: pdaW4nbgDLjD.systemName,
      systemVersion: pdaW4nbgDLjD.systemVersion,
      model: pdaW4nbgDLjD.model,
      localizedModel: pdaW4nbgDLjD.localizedModel,
      identifierForVendor: pdaW4nbgDLjD.identifierForVendor,
      isPhysicalDevice: pdaW4nbgDLjD.isPhysicalDevice,
      utsname: lSgfAZbzjYth,
    );
  }
}
