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

/// 语言页逻辑
class tPnFTBc73Efb extends GetxController {
  /// 选中的语言代码：'system' | 'en' | 'zh' | 'ar'
  final RxString selected = ''.obs;
  final tB9o9qb6xlnZ _fKUVQocXFBiV = tB9o9qb6xlnZ();

  @override
  void onInit() {
    super.onInit();
    // 优先读取持久化语言；否则使用当前语言；默认 en
    final saved = _fKUVQocXFBiV.read<String>(tvlLLhbu0qMS.languageCode);
    if (saved != null && saved.isNotEmpty) {
      selected.value = saved;
    } else {
      final current = txzhULU2syw.currentLanguage;
      selected.value = current.isNotEmpty
          ? current
          : _obfStr(<int>[
              149,
              215,
              142,
              243,
              57,
              191,
              11,
              231,
              237,
              89,
              111,
              154
            ], <int>[
              108,
              185
            ], <int>[
              26,
              63,
              65,
              13,
              153,
              70,
              147,
              104,
              49,
              255,
              177,
              202,
              225,
              226,
              208,
              95
            ]);
    }
  }

  void choose(String pOwtQpb9nxTN) {
    selected.value = pOwtQpb9nxTN;
    txzhULU2syw.changeLocale(pOwtQpb9nxTN);
    _fKUVQocXFBiV.write(tvlLLhbu0qMS.languageCode, pOwtQpb9nxTN);
  }
}
