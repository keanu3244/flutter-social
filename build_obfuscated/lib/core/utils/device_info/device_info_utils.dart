import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart' as device_info;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'device_info_model.dart';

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

class t68WxKk1z3K {
  static final device_info.DeviceInfoPlugin _fhhTLkbqhwUg =
      device_info.DeviceInfoPlugin();

  /// 所有设备信息
  static tgQPEKCmtVv? allDeviceInfo;

  static Future<void> init() async {
    allDeviceInfo = await getAllDeviceInfo();
  }

  static Future<tgQPEKCmtVv> getAllDeviceInfo() async {
    try {
      final lZ5XLPbMwYGk = await FlutterUdid.udid;
      final l2i3vebwBN5h = await PackageInfo.fromPlatform();
      final lCYTgpcIAah1 = _m0KvlIbulDDY(l2i3vebwBN5h);

      if (Platform.isAndroid) {
        final lve7GabrlAG8 = await _fhhTLkbqhwUg.androidInfo;
        final lXmmBk71tP6 = _mWVxCuPdenu(lve7GabrlAG8);

        return tgQPEKCmtVv(
          platform: _obfStr(<int>[
            166,
            83,
            29,
            215,
            230,
            165,
            124,
            117,
            129,
            15,
            128,
            147
          ], <int>[
            97,
            178,
            17,
            130,
            117,
            7,
            58
          ], <int>[
            89,
            22,
            179,
            252,
            120,
            19,
            162,
            118,
            89,
            134,
            246,
            56,
            188,
            212,
            82,
            69
          ]),
          udid: lZ5XLPbMwYGk,
          appInfo: lCYTgpcIAah1,
          androidInfo: lXmmBk71tP6,
          timestamp: DateTime.now(),
        );
      } else if (Platform.isIOS) {
        final lLAMH6waEm9 = await _fhhTLkbqhwUg.iosInfo;
        final l5LPEfcUnAn9 = _mbhwvMZZxxg(lLAMH6waEm9);

        return tgQPEKCmtVv(
          platform: _obfStr(<int>[
            98,
            75,
            143,
            86,
            99,
            19,
            28,
            113,
            201,
            181,
            25,
            185
          ], <int>[
            27,
            247,
            108
          ], <int>[
            214,
            156,
            79,
            221,
            48,
            78,
            46,
            202,
            231,
            140,
            199,
            189,
            151,
            1,
            2,
            163
          ]),
          udid: lZ5XLPbMwYGk,
          appInfo: lCYTgpcIAah1,
          iosInfo: l5LPEfcUnAn9,
          timestamp: DateTime.now(),
        );
      } else {
        return tgQPEKCmtVv(
            platform: Platform.operatingSystem,
            udid: lZ5XLPbMwYGk,
            appInfo: lCYTgpcIAah1,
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

  static Future<t2UcpAOB0Cfb> getAppInfo() async {
    try {
      final l2GVVebUoweU = await PackageInfo.fromPlatform();
      return _m0KvlIbulDDY(l2GVVebUoweU);
    } catch (e) {
      rethrow;
    }
  }

  static Future<tm2S2sbUwwaG?> getAndroidDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final lzpVWSbLvOny = await _fhhTLkbqhwUg.androidInfo;
        return _mWVxCuPdenu(lzpVWSbLvOny);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static Future<tOeynccFs95hb?> getIOSDeviceInfo() async {
    try {
      if (Platform.isIOS) {
        final lJELgAvTEsL = await _fhhTLkbqhwUg.iosInfo;
        return _mbhwvMZZxxg(lJELgAvTEsL);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  static t2UcpAOB0Cfb _m0KvlIbulDDY(PackageInfo pSMuLbcXgbF) {
    return t2UcpAOB0Cfb(
      appName: pSMuLbcXgbF.appName,
      packageName: pSMuLbcXgbF.packageName,
      version: pSMuLbcXgbF.version,
      buildNumber: pSMuLbcXgbF.buildNumber,
      buildSignature: pSMuLbcXgbF.buildSignature,
      installerStore: pSMuLbcXgbF.installerStore,
    );
  }

  static tm2S2sbUwwaG _mWVxCuPdenu(
      device_info.AndroidDeviceInfo pmJbmSbkbL5jb) {
    return tm2S2sbUwwaG(
      brand: pmJbmSbkbL5jb.brand,
      device: pmJbmSbkbL5jb.device,
      model: pmJbmSbkbL5jb.model,
      manufacturer: pmJbmSbkbL5jb.manufacturer,
      product: pmJbmSbkbL5jb.product,
      androidId: pmJbmSbkbL5jb.id,
      fingerprint: pmJbmSbkbL5jb.fingerprint,
      hardware: pmJbmSbkbL5jb.hardware,
      host: pmJbmSbkbL5jb.host,
      tags: pmJbmSbkbL5jb.tags,
      type: pmJbmSbkbL5jb.type,
      board: pmJbmSbkbL5jb.board,
      bootloader: pmJbmSbkbL5jb.bootloader,
      display: pmJbmSbkbL5jb.display,
      systemVersion: pmJbmSbkbL5jb.version.release,
      sdkInt: pmJbmSbkbL5jb.version.sdkInt,
      incremental: pmJbmSbkbL5jb.version.incremental,
      codename: pmJbmSbkbL5jb.version.codename,
      baseOS: pmJbmSbkbL5jb.version.baseOS,
      previewSdkInt: pmJbmSbkbL5jb.version.previewSdkInt,
      securityPatch: pmJbmSbkbL5jb.version.securityPatch,
      isPhysicalDevice: pmJbmSbkbL5jb.isPhysicalDevice,
      systemFeatures: pmJbmSbkbL5jb.systemFeatures,
    );
  }

  static tOeynccFs95hb _mbhwvMZZxxg(device_info.IosDeviceInfo pYeudsceW9Qk) {
    final lplWirbiX6Hp = t0ekPwbEWI60(
      sysname: pYeudsceW9Qk.utsname.sysname,
      nodename: pYeudsceW9Qk.utsname.nodename,
      release: pYeudsceW9Qk.utsname.release,
      version: pYeudsceW9Qk.utsname.version,
      machine: pYeudsceW9Qk.utsname.machine,
    );

    return tOeynccFs95hb(
      name: pYeudsceW9Qk.name,
      systemName: pYeudsceW9Qk.systemName,
      systemVersion: pYeudsceW9Qk.systemVersion,
      model: pYeudsceW9Qk.model,
      localizedModel: pYeudsceW9Qk.localizedModel,
      identifierForVendor: pYeudsceW9Qk.identifierForVendor,
      isPhysicalDevice: pYeudsceW9Qk.isPhysicalDevice,
      utsname: lplWirbiX6Hp,
    );
  }
}
