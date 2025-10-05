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

/// 语言页逻辑
class ty8sRabpGbWF extends GetxController {
  /// 选中的语言代码：'system' | 'en' | 'zh' | 'ar'
  final RxString selected = ''.obs;
  final tVzoNlcSXj4Z _fEdpctcujudfb = tVzoNlcSXj4Z();

  @override
  void onInit() {
    super.onInit();
    // 优先读取持久化语言；否则使用当前语言；默认 en
    final saved = _fEdpctcujudfb.read<String>(tWBQUPs5X7j.languageCode);
    if (saved != null && saved.isNotEmpty) {
      selected.value = saved;
    } else {
      final current = tJbohJtRLM4.currentLanguage;
      selected.value = current.isNotEmpty
          ? current
          : _obfStr(<int>[
              138,
              142,
              174,
              247,
              145,
              98,
              125,
              186,
              129,
              154,
              82,
              206
            ], <int>[
              65,
              74
            ], <int>[
              133,
              99,
              11,
              171,
              53,
              154,
              154,
              235,
              114,
              199,
              181,
              223,
              17,
              221,
              125,
              238
            ]);
    }
  }

  void choose(String pfHkqNboIZSM) {
    selected.value = pfHkqNboIZSM;
    tJbohJtRLM4.changeLocale(pfHkqNboIZSM);
    _fEdpctcujudfb.write(tWBQUPs5X7j.languageCode, pfHkqNboIZSM);
  }
}
