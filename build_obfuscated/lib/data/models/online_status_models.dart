import 'status_models.dart';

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

/// 在线状态数据
class tYWlzvbHb9J7 {
  /// 用户ID
  final int uid;

  /// 在线状态
  final bool online;

  /// 当前是否在通话中
  final bool call;

  /// 最后一次心跳的时间戳
  final int onlineTs;

  /// 客户端展示状态
  final t7OO7ibCaNMQ? clientShow;

  const tYWlzvbHb9J7({
    required this.uid,
    required this.online,
    required this.call,
    required this.onlineTs,
    this.clientShow,
  });

  factory tYWlzvbHb9J7.fromJson(Map<String, dynamic> p5swwlbKuEn8) =>
      tYWlzvbHb9J7(
        uid: (p5swwlbKuEn8[_obfStr(<int>[
                  95,
                  121,
                  125,
                  162,
                  155,
                  140,
                  49,
                  48,
                  219,
                  51,
                  128,
                  121
                ], <int>[
                  115,
                  31,
                  174
                ], <int>[
                  198,
                  8,
                  239,
                  226,
                  0,
                  179,
                  65,
                  172,
                  221,
                  137,
                  225,
                  88,
                  134,
                  189,
                  204,
                  80
                ])] as num? ??
                0)
            .toInt(),
        online: (p5swwlbKuEn8[_obfStr(<int>[
              149,
              147,
              192,
              174,
              198,
              9,
              35,
              200,
              35,
              199,
              199,
              49
            ], <int>[
              70,
              74,
              130,
              232,
              246,
              115
            ], <int>[
              167,
              206,
              144,
              28,
              71,
              147,
              115,
              26,
              201,
              139,
              151,
              168,
              14,
              229,
              185,
              114
            ])] ??
            false) as bool,
        call: (p5swwlbKuEn8[_obfStr(<int>[
              91,
              193,
              254,
              165,
              161,
              211,
              16,
              62,
              6,
              13,
              217,
              187
            ], <int>[
              80,
              168,
              193,
              52
            ], <int>[
              25,
              236,
              214,
              20,
              254,
              109,
              152,
              3,
              71,
              67,
              212,
              191,
              244,
              195,
              229,
              195
            ])] ??
            false) as bool,
        onlineTs: (p5swwlbKuEn8[_obfStr(<int>[
                  20,
                  162,
                  250,
                  45,
                  206,
                  49,
                  177,
                  11,
                  107,
                  146,
                  16,
                  17
                ], <int>[
                  241,
                  164,
                  233,
                  255,
                  32,
                  167,
                  193,
                  196,
                  134
                ], <int>[
                  204,
                  52,
                  25,
                  5,
                  20,
                  0,
                  231,
                  29,
                  126,
                  255,
                  86,
                  243,
                  52,
                  105,
                  252,
                  171
                ])] as num? ??
                0)
            .toInt(),
        clientShow: p5swwlbKuEn8[_obfStr(<int>[
                  82,
                  6,
                  61,
                  193,
                  242,
                  108,
                  246,
                  225,
                  65,
                  14,
                  160,
                  10
                ], <int>[
                  151,
                  119,
                  244,
                  212,
                  91,
                  178,
                  22,
                  92,
                  72,
                  114,
                  81
                ], <int>[
                  228,
                  7,
                  5,
                  160,
                  173,
                  94,
                  103,
                  113,
                  77,
                  69,
                  168,
                  8,
                  19,
                  4,
                  49,
                  101
                ])] ==
                null
            ? null
            : t7OO7ibCaNMQ.fromJson(p5swwlbKuEn8[_obfStr(<int>[
                251,
                127,
                122,
                117,
                97,
                34,
                126,
                232,
                191,
                56,
                244,
                219
              ], <int>[
                92,
                76,
                144,
                0,
                26,
                248,
                191,
                42,
                87,
                52,
                203
              ], <int>[
                5,
                26,
                121,
                253,
                234,
                182,
                125,
                66,
                218,
                63,
                66,
                68,
                198,
                36,
                59,
                67
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'online': online,
        'call': call,
        'online_ts': onlineTs,
        'client_show': clientShow?.toJson(),
      };
}
