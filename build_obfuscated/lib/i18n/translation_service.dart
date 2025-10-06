import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

class t8d4EVnyAY1 {
  static t8d4EVnyAY1 get to => Get.find<t8d4EVnyAY1>();

  // 切换语言
  static void changeLocale(String pxZbl4bd95K1, [String? p82pPMbqOtSP]) {
    Get.updateLocale(Locale(pxZbl4bd95K1, p82pPMbqOtSP));
  }

  // 获取当前语言
  static String get currentLanguage {
    return Get.locale?.languageCode ??
        _obfStr(<int>[
          48,
          33,
          241,
          143,
          51,
          194,
          47,
          70,
          97,
          136,
          70,
          200
        ], <int>[
          221,
          157
        ], <int>[
          95,
          204,
          145,
          99,
          170,
          20,
          221,
          149,
          138,
          166,
          188,
          134,
          213,
          88,
          48,
          139
        ]);
  }
}
