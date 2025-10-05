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

/// 语言页逻辑
class tmjIrgbv3OjX extends GetxController {
  /// 选中的语言代码：'system' | 'en' | 'zh' | 'ar'
  final RxString selected = ''.obs;
  final tNZ1y4b8xraI _fSDVvPbZ3Fq0 = tNZ1y4b8xraI();

  @override
  void onInit() {
    super.onInit();
    // 优先读取持久化语言；否则使用当前语言；默认 en
    final saved = _fSDVvPbZ3Fq0.read<String>(tCs6ozaUm2k.languageCode);
    if (saved != null && saved.isNotEmpty) {
      selected.value = saved;
    } else {
      final current = tk4wb4AVXJN.currentLanguage;
      selected.value = current.isNotEmpty
          ? current
          : _obfStr(<int>[
              58,
              196,
              47,
              91,
              211,
              113,
              182,
              31,
              48,
              230,
              35,
              141
            ], <int>[
              131,
              49
            ], <int>[
              49,
              174,
              51,
              12,
              189,
              48,
              112,
              212,
              155,
              14,
              205,
              147,
              231,
              181,
              176,
              123
            ]);
    }
  }

  void choose(String pvSb97bdH5Qt) {
    selected.value = pvSb97bdH5Qt;
    tk4wb4AVXJN.changeLocale(pvSb97bdH5Qt);
    _fSDVvPbZ3Fq0.write(tCs6ozaUm2k.languageCode, pvSb97bdH5Qt);
  }
}
