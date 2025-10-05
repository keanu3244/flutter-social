import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

import 'user_profile_logic.dart';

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

class tIHzXucHVG3ab extends Bindings {
  @override
  void dependencies() {
    // 为可重复打开的资料页创建带 tag 的独立 Logic 实例
    final args = Get.arguments;
    String tag;
    if (args is Map) {
      final dynamic uid = args[_obfStr(<int>[
        135,
        219,
        161,
        168,
        12,
        187,
        46,
        137,
        186,
        0,
        21,
        226
      ], <int>[
        9,
        150,
        52
      ], <int>[
        149,
        162,
        104,
        65,
        24,
        224,
        195,
        105,
        113,
        7,
        192,
        207,
        184,
        120,
        47,
        12
      ])];
      // 优先使用 uid 作为 tag，保证同一用户页面共用同一个 Logic
      if (uid != null) {
        tag = uid.toString();
      } else {
        tag = (args[_obfStr(<int>[
                  38,
                  202,
                  47,
                  19,
                  33,
                  24,
                  170,
                  150,
                  240,
                  4,
                  249,
                  83
                ], <int>[
                  90,
                  249,
                  250
                ], <int>[
                  44,
                  76,
                  78,
                  50,
                  191,
                  69,
                  107,
                  124,
                  91,
                  31,
                  9,
                  194,
                  167,
                  67,
                  186,
                  237
                ])] !=
                null)
            ? args[_obfStr(<int>[
                230,
                80,
                5,
                247,
                154,
                140,
                144,
                113,
                109,
                72,
                27,
                56
              ], <int>[
                225,
                46,
                75
              ], <int>[
                57,
                178,
                228,
                242,
                56,
                223,
                112,
                88,
                111,
                242,
                14,
                142,
                8,
                92,
                131,
                73
              ])]
                .toString()
            : UniqueKey().toString();
      }
      // 回写 tag 供页面读取
      args[_obfStr(<int>[
        182,
        1,
        245,
        134,
        38,
        176,
        6,
        159,
        197,
        117,
        94,
        232
      ], <int>[
        108,
        164,
        18
      ], <int>[
        114,
        202,
        13,
        207,
        137,
        16,
        13,
        90,
        45,
        188,
        57,
        159,
        160,
        226,
        225,
        10
      ])] = tag;
    } else {
      tag = UniqueKey().toString();
    }
    Get.put<tBkBzHmboCD>(tBkBzHmboCD(), tag: tag);
  }
}
