import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

class tJbohJtRLM4 {
  static tJbohJtRLM4 get to => Get.find<tJbohJtRLM4>();

  // 切换语言
  static void changeLocale(String pJRrOccle4ydb, [String? psAx4CbRn4Kf]) {
    Get.updateLocale(Locale(pJRrOccle4ydb, psAx4CbRn4Kf));
  }

  // 获取当前语言
  static String get currentLanguage {
    return Get.locale?.languageCode ??
        _obfStr(<int>[
          204,
          247,
          207,
          237,
          11,
          3,
          160,
          205,
          203,
          235,
          116,
          15
        ], <int>[
          165,
          239
        ], <int>[
          157,
          35,
          160,
          218,
          44,
          115,
          53,
          182,
          69,
          153,
          43,
          108,
          22,
          253,
          39,
          54
        ]);
  }
}
