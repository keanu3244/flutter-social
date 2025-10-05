import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

import 'user_profile_logic.dart';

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

class tvoTDmcCmXwX extends Bindings {
  @override
  void dependencies() {
    // 为可重复打开的资料页创建带 tag 的独立 Logic 实例
    final args = Get.arguments;
    String tag;
    if (args is Map) {
      final dynamic uid = args[_obfStr(<int>[
        146,
        0,
        128,
        0,
        217,
        62,
        216,
        4,
        251,
        159,
        93,
        224
      ], <int>[
        82,
        127,
        245
      ], <int>[
        181,
        230,
        39,
        224,
        105,
        251,
        42,
        13,
        246,
        81,
        91,
        154,
        239,
        212,
        164,
        49
      ])];
      // 优先使用 uid 作为 tag，保证同一用户页面共用同一个 Logic
      if (uid != null) {
        tag = uid.toString();
      } else {
        tag =
            (args[_obfStr(<int>[
                      64,
                      155,
                      94,
                      89,
                      11,
                      221,
                      50,
                      243,
                      179,
                      228,
                      123,
                      26
                    ], <int>[
                      164,
                      242,
                      27
                    ], <int>[
                      195,
                      46,
                      229,
                      220,
                      11,
                      131,
                      122,
                      209,
                      168,
                      44,
                      187,
                      78,
                      168,
                      155,
                      100,
                      9
                    ])] !=
                    null)
                ? args[_obfStr(<int>[
                    50,
                    196,
                    173,
                    113,
                    4,
                    61,
                    186,
                    238,
                    3,
                    71,
                    128,
                    88
                  ], <int>[
                    60,
                    77,
                    252
                  ], <int>[
                    218,
                    153,
                    196,
                    24,
                    83,
                    232,
                    233,
                    86,
                    146,
                    97,
                    238,
                    111,
                    241,
                    128,
                    216,
                    105
                  ])]
                    .toString()
                : UniqueKey().toString();
      }
      // 回写 tag 供页面读取
      args[_obfStr(<int>[
        109,
        63,
        154,
        224,
        15,
        34,
        255,
        5,
        126,
        186,
        92,
        223
      ], <int>[
        81,
        15,
        22
      ], <int>[
        189,
        141,
        141,
        190,
        150,
        136,
        79,
        66,
        105,
        47,
        115,
        252,
        81,
        89,
        53,
        148
      ])] = tag;
    } else {
      tag = UniqueKey().toString();
    }
    Get.put<t52jqRFVha7>(t52jqRFVha7(), tag: tag);
  }
}
