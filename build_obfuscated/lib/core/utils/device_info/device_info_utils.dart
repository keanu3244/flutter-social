import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart' as device_info;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'device_info_model.dart';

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

class twTDeWYUmZ1 {
  static final device_info.DeviceInfoPlugin _fXOtlunZqPfb =
      device_info.DeviceInfoPlugin();

  /// 所有设备信息
  static txfBFpcrxBn? allDeviceInfo;

  static Future<void> init() async {
    allDeviceInfo = await getAllDeviceInfo();
  }

  static Future<txfBFpcrxBn> getAllDeviceInfo() async {
    try {
      final lm46Jpchst4o = await FlutterUdid.udid;
      final l4D1vlNiz0t = await PackageInfo.fromPlatform();
      final ldIb07bHcsNW = _mKABSvbFZhgw(l4D1vlNiz0t);

      if (Platform.isAndroid) {
        final lVYqLfwKCS = await _fXOtlunZqPfb.androidInfo;
        final lUUQpQQyZQib = _mLR03vgUs3W(lVYqLfwKCS);

        return txfBFpcrxBn(
          platform: _obfStr(<int>[
            33,
            112,
            172,
            65,
            219,
            84,
            57,
            157,
            65,
            200,
            192,
            184
          ], <int>[
            99,
            172,
            171,
            116,
            92,
            144,
            143
          ], <int>[
            163,
            91,
            209,
            141,
            91,
            100,
            27,
            138,
            190,
            95,
            210,
            20,
            180,
            64,
            143,
            81
          ]),
          udid: lm46Jpchst4o,
          appInfo: ldIb07bHcsNW,
          androidInfo: lUUQpQQyZQib,
          timestamp: DateTime.now(),
        );
      } else if (Platform.isIOS) {
        final lBoKRc3eM1j = await _fXOtlunZqPfb.iosInfo;
        final lGvEHtcaluckb = _mXAx7W9rM2z(lBoKRc3eM1j);

        return txfBFpcrxBn(
          platform: _obfStr(<int>[
            228,
            213,
            188,
            195,
            146,
            15,
            219,
            212,
            27,
            109,
            245,
            211
          ], <int>[
            132,
            252,
            28
          ], <int>[
            119,
            2,
            134,
            10,
            237,
            248,
            187,
            34,
            201,
            71,
            25,
            153,
            83,
            187,
            124,
            224
          ]),
          udid: lm46Jpchst4o,
          appInfo: ldIb07bHcsNW,
          iosInfo: lGvEHtcaluckb,
          timestamp: DateTime.now(),
        );
      } else {
        return txfBFpcrxBn(
            platform: Platform.operatingSystem,
            udid: lm46Jpchst4o,
            appInfo: ldIb07bHcsNW,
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

  static Future<tNG6LesSTrB> getAppInfo() async {
    try {
      final ljosMabTacNM = await PackageInfo.fromPlatform();
      return _mKABSvbFZhgw(ljosMabTacNM);
    } catch (e) {
      rethrow;
    }
  }

  static Future<tmxRHDb3tLXab?> getAndroidDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final lZB8Trb2dKPk = await _fXOtlunZqPfb.androidInfo;
        return _mLR03vgUs3W(lZB8Trb2dKPk);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static Future<tdxnsyb2j7Ef?> getIOSDeviceInfo() async {
    try {
      if (Platform.isIOS) {
        final lPnkCI0OPFib = await _fXOtlunZqPfb.iosInfo;
        return _mXAx7W9rM2z(lPnkCI0OPFib);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static tNG6LesSTrB _mKABSvbFZhgw(PackageInfo p0CJ60BcGuQ) {
    return tNG6LesSTrB(
      appName: p0CJ60BcGuQ.appName,
      packageName: p0CJ60BcGuQ.packageName,
      version: p0CJ60BcGuQ.version,
      buildNumber: p0CJ60BcGuQ.buildNumber,
      buildSignature: p0CJ60BcGuQ.buildSignature,
      installerStore: p0CJ60BcGuQ.installerStore,
    );
  }

  static tmxRHDb3tLXab _mLR03vgUs3W(
      device_info.AndroidDeviceInfo pCF3lfcH8XKH) {
    return tmxRHDb3tLXab(
      brand: pCF3lfcH8XKH.brand,
      device: pCF3lfcH8XKH.device,
      model: pCF3lfcH8XKH.model,
      manufacturer: pCF3lfcH8XKH.manufacturer,
      product: pCF3lfcH8XKH.product,
      androidId: pCF3lfcH8XKH.id,
      fingerprint: pCF3lfcH8XKH.fingerprint,
      hardware: pCF3lfcH8XKH.hardware,
      host: pCF3lfcH8XKH.host,
      tags: pCF3lfcH8XKH.tags,
      type: pCF3lfcH8XKH.type,
      board: pCF3lfcH8XKH.board,
      bootloader: pCF3lfcH8XKH.bootloader,
      display: pCF3lfcH8XKH.display,
      systemVersion: pCF3lfcH8XKH.version.release,
      sdkInt: pCF3lfcH8XKH.version.sdkInt,
      incremental: pCF3lfcH8XKH.version.incremental,
      codename: pCF3lfcH8XKH.version.codename,
      baseOS: pCF3lfcH8XKH.version.baseOS,
      previewSdkInt: pCF3lfcH8XKH.version.previewSdkInt,
      securityPatch: pCF3lfcH8XKH.version.securityPatch,
      isPhysicalDevice: pCF3lfcH8XKH.isPhysicalDevice,
      systemFeatures: pCF3lfcH8XKH.systemFeatures,
    );
  }

  static tdxnsyb2j7Ef _mXAx7W9rM2z(device_info.IosDeviceInfo pbdBorbRPkEx) {
    final l2G626bKVU1db = toMGvGbtbRpp(
      sysname: pbdBorbRPkEx.utsname.sysname,
      nodename: pbdBorbRPkEx.utsname.nodename,
      release: pbdBorbRPkEx.utsname.release,
      version: pbdBorbRPkEx.utsname.version,
      machine: pbdBorbRPkEx.utsname.machine,
    );

    return tdxnsyb2j7Ef(
      name: pbdBorbRPkEx.name,
      systemName: pbdBorbRPkEx.systemName,
      systemVersion: pbdBorbRPkEx.systemVersion,
      model: pbdBorbRPkEx.model,
      localizedModel: pbdBorbRPkEx.localizedModel,
      identifierForVendor: pbdBorbRPkEx.identifierForVendor,
      isPhysicalDevice: pbdBorbRPkEx.isPhysicalDevice,
      utsname: l2G626bKVU1db,
    );
  }
}
