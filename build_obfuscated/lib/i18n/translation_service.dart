import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

class tk4wb4AVXJN {
  static tk4wb4AVXJN get to => Get.find<tk4wb4AVXJN>();

  // 切换语言
  static void changeLocale(String poevljcm7kHs, [String? pt6KilcNIX1O]) {
    Get.updateLocale(Locale(poevljcm7kHs, pt6KilcNIX1O));
  }

  // 获取当前语言
  static String get currentLanguage {
    return Get.locale?.languageCode ??
        _obfStr(<int>[
          42,
          195,
          84,
          185,
          120,
          113,
          246,
          225,
          178,
          54,
          55,
          254
        ], <int>[
          11,
          124
        ], <int>[
          232,
          148,
          5,
          67,
          21,
          4,
          49,
          238,
          58,
          207,
          61,
          225,
          246,
          208,
          234,
          133
        ]);
  }
}
