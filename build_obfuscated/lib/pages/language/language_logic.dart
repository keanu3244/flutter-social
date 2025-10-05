import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/storage/storage_service.dart';
import '../../constants/storage_keys.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../i18n/translation_service.dart';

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

/// 语言页逻辑
class tMtAnyNZNJx extends GetxController {
  /// 选中的语言代码：'system' | 'en' | 'zh' | 'ar'
  final RxString selected = ''.obs;
  final tAfhtPb2fPeM _fVEpWybz7Fz3 = tAfhtPb2fPeM();

  @override
  void onInit() {
    super.onInit();
    // 优先读取持久化语言；否则使用当前语言；默认 en
    final saved = _fVEpWybz7Fz3.read<String>(toSJHbbxMjAu.languageCode);
    if (saved != null && saved.isNotEmpty) {
      selected.value = saved;
    } else {
      final current = t7cIxhwAGpZ.currentLanguage;
      selected.value = current.isNotEmpty
          ? current
          : _obfStr(<int>[
              75,
              172,
              127,
              88,
              187,
              56,
              79,
              35,
              184,
              101,
              178,
              42
            ], <int>[
              228,
              101
            ], <int>[
              18,
              111,
              190,
              197,
              17,
              242,
              188,
              118,
              162,
              179,
              156,
              49,
              89,
              116,
              86,
              175
            ]);
    }
  }

  void choose(String pjygO5bDDi0) {
    selected.value = pjygO5bDDi0;
    t7cIxhwAGpZ.changeLocale(pjygO5bDDi0);
    _fVEpWybz7Fz3.write(toSJHbbxMjAu.languageCode, pjygO5bDDi0);
  }
}
