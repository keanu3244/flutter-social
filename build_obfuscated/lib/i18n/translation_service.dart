import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

class txzhULU2syw {
  static txzhULU2syw get to => Get.find<txzhULU2syw>();

  // 切换语言
  static void changeLocale(String pPzuNobAaqOf, [String? pqeiHecr0f4j]) {
    Get.updateLocale(Locale(pPzuNobAaqOf, pqeiHecr0f4j));
  }

  // 获取当前语言
  static String get currentLanguage {
    return Get.locale?.languageCode ??
        _obfStr(<int>[
          188,
          13,
          27,
          50,
          52,
          85,
          59,
          40,
          217,
          244,
          105,
          251
        ], <int>[
          152,
          16
        ], <int>[
          80,
          0,
          126,
          38,
          171,
          127,
          242,
          155,
          67,
          50,
          128,
          199,
          18,
          248,
          8,
          21
        ]);
  }
}
