import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

import 'user_profile_logic.dart';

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

class thO7wsbKxb3H extends Bindings {
  @override
  void dependencies() {
    // 为可重复打开的资料页创建带 tag 的独立 Logic 实例
    final args = Get.arguments;
    String tag;
    if (args is Map) {
      final dynamic uid = args[_obfStr(<int>[
        79,
        247,
        78,
        10,
        105,
        133,
        26,
        249,
        209,
        45,
        124,
        168
      ], <int>[
        250,
        209,
        42
      ], <int>[
        166,
        125,
        112,
        141,
        213,
        45,
        134,
        129,
        73,
        214,
        204,
        214,
        191,
        238,
        232,
        160
      ])];
      // 优先使用 uid 作为 tag，保证同一用户页面共用同一个 Logic
      if (uid != null) {
        tag = uid.toString();
      } else {
        tag =
            (args[_obfStr(<int>[
                      201,
                      213,
                      113,
                      65,
                      215,
                      35,
                      219,
                      242,
                      246,
                      164,
                      66,
                      190
                    ], <int>[
                      125,
                      39,
                      30
                    ], <int>[
                      13,
                      110,
                      192,
                      199,
                      173,
                      99,
                      39,
                      11,
                      145,
                      80,
                      44,
                      171,
                      167,
                      154,
                      45,
                      32
                    ])] !=
                    null)
                ? args[_obfStr(<int>[
                    100,
                    199,
                    225,
                    223,
                    23,
                    115,
                    137,
                    198,
                    62,
                    27,
                    239,
                    250
                  ], <int>[
                    74,
                    127,
                    30
                  ], <int>[
                    179,
                    22,
                    64,
                    250,
                    4,
                    53,
                    123,
                    139,
                    31,
                    12,
                    74,
                    47,
                    143,
                    197,
                    178,
                    193
                  ])]
                    .toString()
                : UniqueKey().toString();
      }
      // 回写 tag 供页面读取
      args[_obfStr(<int>[
        181,
        108,
        20,
        79,
        136,
        111,
        94,
        80,
        112,
        24,
        226,
        245
      ], <int>[
        225,
        122,
        48
      ], <int>[
        191,
        140,
        157,
        22,
        222,
        57,
        56,
        130,
        216,
        158,
        12,
        249,
        20,
        169,
        82,
        128
      ])] = tag;
    } else {
      tag = UniqueKey().toString();
    }
    Get.put<tBtyr3f8cUo>(tBtyr3f8cUo(), tag: tag);
  }
}
