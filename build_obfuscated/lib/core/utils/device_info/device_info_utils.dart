import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart' as device_info;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'device_info_model.dart';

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

class t18R1jbOQRX {
  static final device_info.DeviceInfoPlugin _fNrstHMZjlh =
      device_info.DeviceInfoPlugin();

  /// 所有设备信息
  static tXbEhHSIBUS? allDeviceInfo;

  static Future<void> init() async {
    allDeviceInfo = await getAllDeviceInfo();
  }

  static Future<tXbEhHSIBUS> getAllDeviceInfo() async {
    try {
      final l3zHnfc1zGyF = await FlutterUdid.udid;
      final lPhpcdblr6nbb = await PackageInfo.fromPlatform();
      final l6ZYPMbJtbPs = _mrKnibcUEpaN(lPhpcdblr6nbb);

      if (Platform.isAndroid) {
        final lkY7NOT1um2 = await _fNrstHMZjlh.androidInfo;
        final lQHMWBxV0sE = _malEYedUR4m(lkY7NOT1um2);

        return tXbEhHSIBUS(
          platform: _obfStr(<int>[
            127,
            52,
            184,
            166,
            19,
            162,
            68,
            106,
            40,
            128,
            90,
            16
          ], <int>[
            235,
            48,
            145,
            90,
            27,
            8,
            151
          ], <int>[
            118,
            133,
            111,
            126,
            22,
            6,
            187,
            146,
            206,
            20,
            8,
            17,
            213,
            131,
            237,
            235
          ]),
          udid: l3zHnfc1zGyF,
          appInfo: l6ZYPMbJtbPs,
          androidInfo: lQHMWBxV0sE,
          timestamp: DateTime.now(),
        );
      } else if (Platform.isIOS) {
        final lrIfnqatUxk = await _fNrstHMZjlh.iosInfo;
        final lcNy1Jbt9cYx = _mLUZt5WwY9h(lrIfnqatUxk);

        return tXbEhHSIBUS(
          platform: _obfStr(<int>[
            203,
            200,
            239,
            51,
            66,
            58,
            208,
            184,
            240,
            77,
            173,
            247
          ], <int>[
            32,
            135,
            104
          ], <int>[
            40,
            249,
            108,
            212,
            210,
            145,
            193,
            214,
            109,
            209,
            124,
            151,
            100,
            99,
            157,
            137
          ]),
          udid: l3zHnfc1zGyF,
          appInfo: l6ZYPMbJtbPs,
          iosInfo: lcNy1Jbt9cYx,
          timestamp: DateTime.now(),
        );
      } else {
        return tXbEhHSIBUS(
            platform: Platform.operatingSystem,
            udid: l3zHnfc1zGyF,
            appInfo: l6ZYPMbJtbPs,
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

  static Future<t25s2kP3l6z> getAppInfo() async {
    try {
      final lcI4oW1YV0g = await PackageInfo.fromPlatform();
      return _mrKnibcUEpaN(lcI4oW1YV0g);
    } catch (e) {
      rethrow;
    }
  }

  static Future<t9WuOTbTF7Zc?> getAndroidDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final lbIQA9bYiUfX = await _fNrstHMZjlh.androidInfo;
        return _malEYedUR4m(lbIQA9bYiUfX);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static Future<twEo7ncUn6tib?> getIOSDeviceInfo() async {
    try {
      if (Platform.isIOS) {
        final ldK9rhT8skR = await _fNrstHMZjlh.iosInfo;
        return _mLUZt5WwY9h(ldK9rhT8skR);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static t25s2kP3l6z _mrKnibcUEpaN(PackageInfo pxyxdZkX8wE) {
    return t25s2kP3l6z(
      appName: pxyxdZkX8wE.appName,
      packageName: pxyxdZkX8wE.packageName,
      version: pxyxdZkX8wE.version,
      buildNumber: pxyxdZkX8wE.buildNumber,
      buildSignature: pxyxdZkX8wE.buildSignature,
      installerStore: pxyxdZkX8wE.installerStore,
    );
  }

  static t9WuOTbTF7Zc _malEYedUR4m(device_info.AndroidDeviceInfo p01lKgc9cAbL) {
    return t9WuOTbTF7Zc(
      brand: p01lKgc9cAbL.brand,
      device: p01lKgc9cAbL.device,
      model: p01lKgc9cAbL.model,
      manufacturer: p01lKgc9cAbL.manufacturer,
      product: p01lKgc9cAbL.product,
      androidId: p01lKgc9cAbL.id,
      fingerprint: p01lKgc9cAbL.fingerprint,
      hardware: p01lKgc9cAbL.hardware,
      host: p01lKgc9cAbL.host,
      tags: p01lKgc9cAbL.tags,
      type: p01lKgc9cAbL.type,
      board: p01lKgc9cAbL.board,
      bootloader: p01lKgc9cAbL.bootloader,
      display: p01lKgc9cAbL.display,
      systemVersion: p01lKgc9cAbL.version.release,
      sdkInt: p01lKgc9cAbL.version.sdkInt,
      incremental: p01lKgc9cAbL.version.incremental,
      codename: p01lKgc9cAbL.version.codename,
      baseOS: p01lKgc9cAbL.version.baseOS,
      previewSdkInt: p01lKgc9cAbL.version.previewSdkInt,
      securityPatch: p01lKgc9cAbL.version.securityPatch,
      isPhysicalDevice: p01lKgc9cAbL.isPhysicalDevice,
      systemFeatures: p01lKgc9cAbL.systemFeatures,
    );
  }

  static twEo7ncUn6tib _mLUZt5WwY9h(device_info.IosDeviceInfo pbdGrNbw2pCH) {
    final lFR8vdcSNn7g = tb56h9bUvNAe(
      sysname: pbdGrNbw2pCH.utsname.sysname,
      nodename: pbdGrNbw2pCH.utsname.nodename,
      release: pbdGrNbw2pCH.utsname.release,
      version: pbdGrNbw2pCH.utsname.version,
      machine: pbdGrNbw2pCH.utsname.machine,
    );

    return twEo7ncUn6tib(
      name: pbdGrNbw2pCH.name,
      systemName: pbdGrNbw2pCH.systemName,
      systemVersion: pbdGrNbw2pCH.systemVersion,
      model: pbdGrNbw2pCH.model,
      localizedModel: pbdGrNbw2pCH.localizedModel,
      identifierForVendor: pbdGrNbw2pCH.identifierForVendor,
      isPhysicalDevice: pbdGrNbw2pCH.isPhysicalDevice,
      utsname: lFR8vdcSNn7g,
    );
  }
}
