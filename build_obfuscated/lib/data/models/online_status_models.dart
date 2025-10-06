import 'status_models.dart';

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

/// 在线状态数据
class t7r84tcQon3ib {
  /// 用户ID
  final int uid;

  /// 在线状态
  final bool online;

  /// 当前是否在通话中
  final bool call;

  /// 最后一次心跳的时间戳
  final int onlineTs;

  /// 客户端展示状态
  final tP6OoRapTt4? clientShow;

  const t7r84tcQon3ib({
    required this.uid,
    required this.online,
    required this.call,
    required this.onlineTs,
    this.clientShow,
  });

  factory t7r84tcQon3ib.fromJson(Map<String, dynamic> pchpVjcboTgJ) =>
      t7r84tcQon3ib(
        uid: (pchpVjcboTgJ[_obfStr(<int>[
                  26,
                  199,
                  177,
                  160,
                  134,
                  165,
                  34,
                  65,
                  246,
                  13,
                  15,
                  93
                ], <int>[
                  17,
                  24,
                  96
                ], <int>[
                  238,
                  21,
                  28,
                  196,
                  88,
                  205,
                  106,
                  47,
                  77,
                  106,
                  15,
                  74,
                  231,
                  228,
                  9,
                  49
                ])] as num? ??
                0)
            .toInt(),
        online: (pchpVjcboTgJ[_obfStr(<int>[
              168,
              245,
              36,
              59,
              166,
              94,
              50,
              225,
              83,
              100,
              43,
              62
            ], <int>[
              3,
              162,
              210,
              225,
              209,
              183
            ], <int>[
              172,
              84,
              146,
              97,
              30,
              245,
              98,
              46,
              3,
              215,
              0,
              130,
              15,
              120,
              6,
              7
            ])] ??
            false) as bool,
        call: (pchpVjcboTgJ[_obfStr(<int>[
              106,
              212,
              142,
              4,
              150,
              195,
              75,
              157,
              138,
              7,
              28,
              24
            ], <int>[
              78,
              16,
              108,
              35
            ], <int>[
              9,
              138,
              160,
              168,
              201,
              155,
              67,
              58,
              148,
              10,
              73,
              167,
              22,
              94,
              228,
              134
            ])] ??
            false) as bool,
        onlineTs: (pchpVjcboTgJ[_obfStr(<int>[
                  239,
                  149,
                  16,
                  107,
                  80,
                  130,
                  239,
                  139,
                  137,
                  67,
                  49,
                  94
                ], <int>[
                  5,
                  84,
                  190,
                  89,
                  251,
                  96,
                  145,
                  4,
                  177
                ], <int>[
                  194,
                  148,
                  232,
                  149,
                  45,
                  71,
                  110,
                  59,
                  186,
                  57,
                  211,
                  21,
                  42,
                  221,
                  228,
                  22
                ])] as num? ??
                0)
            .toInt(),
        clientShow: pchpVjcboTgJ[_obfStr(<int>[
                  226,
                  116,
                  182,
                  55,
                  106,
                  6,
                  224,
                  119,
                  103,
                  26,
                  68,
                  130
                ], <int>[
                  164,
                  174,
                  95,
                  78,
                  39,
                  184,
                  101,
                  117,
                  44,
                  155,
                  143
                ], <int>[
                  23,
                  88,
                  210,
                  155,
                  90,
                  174,
                  182,
                  14,
                  197,
                  15,
                  118,
                  248,
                  103,
                  138,
                  99,
                  234
                ])] ==
                null
            ? null
            : tP6OoRapTt4.fromJson(pchpVjcboTgJ[_obfStr(<int>[
                127,
                31,
                200,
                210,
                112,
                237,
                6,
                55,
                248,
                92,
                189,
                154
              ], <int>[
                108,
                142,
                32,
                207,
                55,
                81,
                55,
                230,
                255,
                245,
                228
              ], <int>[
                183,
                125,
                101,
                174,
                114,
                11,
                111,
                40,
                37,
                95,
                254,
                143,
                196,
                149,
                250,
                57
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
