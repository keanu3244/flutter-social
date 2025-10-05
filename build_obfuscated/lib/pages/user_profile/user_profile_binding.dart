import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

import 'user_profile_logic.dart';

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

class t80hglbr5URN extends Bindings {
  @override
  void dependencies() {
    // 为可重复打开的资料页创建带 tag 的独立 Logic 实例
    final args = Get.arguments;
    String tag;
    if (args is Map) {
      final dynamic uid = args[_obfStr(<int>[
        188,
        225,
        74,
        15,
        56,
        8,
        188,
        194,
        206,
        231,
        185,
        216
      ], <int>[
        31,
        164,
        1
      ], <int>[
        107,
        83,
        157,
        164,
        114,
        212,
        147,
        78,
        35,
        200,
        231,
        181,
        37,
        172,
        103,
        70
      ])];
      // 优先使用 uid 作为 tag，保证同一用户页面共用同一个 Logic
      if (uid != null) {
        tag = uid.toString();
      } else {
        tag = (args[_obfStr(<int>[
                  6,
                  188,
                  210,
                  243,
                  191,
                  170,
                  6,
                  210,
                  180,
                  103,
                  135,
                  230
                ], <int>[
                  8,
                  70,
                  205
                ], <int>[
                  153,
                  231,
                  188,
                  129,
                  107,
                  46,
                  55,
                  150,
                  237,
                  11,
                  120,
                  209,
                  170,
                  161,
                  226,
                  255
                ])] !=
                null)
            ? args[_obfStr(<int>[
                222,
                157,
                50,
                195,
                125,
                9,
                196,
                117,
                70,
                8,
                5,
                103
              ], <int>[
                176,
                226,
                145
              ], <int>[
                65,
                0,
                171,
                255,
                189,
                147,
                124,
                169,
                96,
                149,
                167,
                227,
                7,
                69,
                125,
                91
              ])]
                .toString()
            : UniqueKey().toString();
      }
      // 回写 tag 供页面读取
      args[_obfStr(<int>[
        255,
        232,
        195,
        6,
        40,
        139,
        157,
        223,
        99,
        47,
        120,
        200
      ], <int>[
        96,
        175,
        166
      ], <int>[
        77,
        250,
        165,
        2,
        245,
        35,
        168,
        164,
        171,
        233,
        89,
        218,
        166,
        236,
        175,
        88
      ])] = tag;
    } else {
      tag = UniqueKey().toString();
    }
    Get.put<tZnyncDUD1N>(tZnyncDUD1N(), tag: tag);
  }
}
