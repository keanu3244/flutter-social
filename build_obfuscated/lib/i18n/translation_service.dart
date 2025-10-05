import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

class t7cIxhwAGpZ {
  static t7cIxhwAGpZ get to => Get.find<t7cIxhwAGpZ>();

  // 切换语言
  static void changeLocale(String pTbTs9bZ86T4, [String? pDj4VTbsIRlH]) {
    Get.updateLocale(Locale(pTbTs9bZ86T4, pDj4VTbsIRlH));
  }

  // 获取当前语言
  static String get currentLanguage {
    return Get.locale?.languageCode ??
        _obfStr(<int>[
          40,
          70,
          129,
          24,
          5,
          185,
          0,
          155,
          227,
          122,
          218,
          70
        ], <int>[
          227,
          231
        ], <int>[
          77,
          237,
          103,
          32,
          62,
          211,
          207,
          152,
          65,
          141,
          104,
          78,
          93,
          203,
          50,
          34
        ]);
  }
}
