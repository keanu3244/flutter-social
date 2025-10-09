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

/// 语言页逻辑
class tpP5NHaGtzk extends GetxController {
  /// 选中的语言代码：'system' | 'en' | 'zh' | 'ar'
  final RxString selected = ''.obs;
  final tqHDOpcEBrUD _fU2HEPbf0JFhb = tqHDOpcEBrUD();

  @override
  void onInit() {
    super.onInit();
    // 优先读取持久化语言；否则使用当前语言；默认 en
    final saved = _fU2HEPbf0JFhb.read<String>(tqnIo2C5JLy.languageCode);
    if (saved != null && saved.isNotEmpty) {
      selected.value = saved;
    } else {
      final current = t8d4EVnyAY1.currentLanguage;
      selected.value = current.isNotEmpty
          ? current
          : _obfStr(<int>[
              167,
              127,
              45,
              110,
              212,
              254,
              220,
              202,
              118,
              10,
              106,
              126
            ], <int>[
              255,
              68
            ], <int>[
              233,
              26,
              30,
              41,
              114,
              39,
              133,
              248,
              139,
              114,
              191,
              239,
              255,
              186,
              192,
              119
            ]);
    }
  }

  void choose(String pPaJsJbwcZPy) {
    selected.value = pPaJsJbwcZPy;
    t8d4EVnyAY1.changeLocale(pPaJsJbwcZPy);
    _fU2HEPbf0JFhb.write(tqnIo2C5JLy.languageCode, pPaJsJbwcZPy);
  }
}
