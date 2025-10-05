import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

import 'user_profile_logic.dart';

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

class tsZxLlcRyjLh extends Bindings {
  @override
  void dependencies() {
    // 为可重复打开的资料页创建带 tag 的独立 Logic 实例
    final args = Get.arguments;
    String tag;
    if (args is Map) {
      final dynamic uid = args[_obfStr(<int>[
        2,
        219,
        30,
        40,
        14,
        108,
        122,
        166,
        14,
        97,
        197,
        216
      ], <int>[
        244,
        58,
        178
      ], <int>[
        200,
        63,
        130,
        105,
        126,
        117,
        159,
        27,
        145,
        137,
        254,
        231,
        29,
        147,
        66,
        118
      ])];
      // 优先使用 uid 作为 tag，保证同一用户页面共用同一个 Logic
      if (uid != null) {
        tag = uid.toString();
      } else {
        tag = (args[_obfStr(<int>[
                  43,
                  59,
                  153,
                  168,
                  192,
                  80,
                  163,
                  92,
                  188,
                  230,
                  189,
                  78
                ], <int>[
                  112,
                  9,
                  95
                ], <int>[
                  68,
                  215,
                  97,
                  39,
                  62,
                  176,
                  159,
                  216,
                  138,
                  9,
                  246,
                  191,
                  120,
                  71,
                  41,
                  159
                ])] !=
                null)
            ? args[_obfStr(<int>[
                248,
                55,
                64,
                222,
                173,
                47,
                127,
                233,
                249,
                246,
                30,
                254
              ], <int>[
                193,
                116,
                142
              ], <int>[
                4,
                183,
                112,
                50,
                167,
                91,
                13,
                46,
                179,
                163,
                27,
                165,
                193,
                185,
                36,
                44
              ])]
                .toString()
            : UniqueKey().toString();
      }
      // 回写 tag 供页面读取
      args[_obfStr(<int>[
        157,
        39,
        198,
        105,
        53,
        238,
        82,
        217,
        206,
        175,
        2,
        32
      ], <int>[
        100,
        254,
        10
      ], <int>[
        243,
        158,
        198,
        217,
        46,
        14,
        219,
        89,
        214,
        66,
        32,
        3,
        5,
        0,
        55,
        95
      ])] = tag;
    } else {
      tag = UniqueKey().toString();
    }
    Get.put<t7Zt5EfMHqW>(t7Zt5EfMHqW(), tag: tag);
  }
}
