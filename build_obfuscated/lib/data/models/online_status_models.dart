import 'status_models.dart';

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

/// 在线状态数据
class txraizbAJYxR {
  /// 用户ID
  final int uid;

  /// 在线状态
  final bool online;

  /// 当前是否在通话中
  final bool call;

  /// 最后一次心跳的时间戳
  final int onlineTs;

  /// 客户端展示状态
  final tSrXPsciX6q? clientShow;

  const txraizbAJYxR({
    required this.uid,
    required this.online,
    required this.call,
    required this.onlineTs,
    this.clientShow,
  });

  factory txraizbAJYxR.fromJson(Map<String, dynamic> plbVe9btfbcC) =>
      txraizbAJYxR(
        uid: (plbVe9btfbcC[_obfStr(<int>[
                  240,
                  48,
                  214,
                  165,
                  48,
                  16,
                  183,
                  3,
                  236,
                  221,
                  16,
                  208
                ], <int>[
                  99,
                  167,
                  146
                ], <int>[
                  124,
                  176,
                  179,
                  140,
                  208,
                  25,
                  33,
                  252,
                  15,
                  44,
                  134,
                  251,
                  42,
                  189,
                  10,
                  226
                ])] as num? ??
                0)
            .toInt(),
        online: (plbVe9btfbcC[_obfStr(<int>[
              182,
              69,
              195,
              137,
              185,
              152,
              101,
              238,
              252,
              155,
              197,
              86
            ], <int>[
              168,
              181,
              246,
              238,
              133,
              180
            ], <int>[
              87,
              231,
              83,
              143,
              98,
              62,
              235,
              151,
              183,
              54,
              70,
              240,
              233,
              111,
              235,
              38
            ])] ??
            false) as bool,
        call: (plbVe9btfbcC[_obfStr(<int>[
              24,
              250,
              162,
              21,
              130,
              149,
              70,
              204,
              13,
              186,
              65,
              93
            ], <int>[
              21,
              248,
              99,
              44
            ], <int>[
              99,
              28,
              132,
              89,
              234,
              107,
              108,
              32,
              117,
              110,
              92,
              119,
              43,
              106,
              228,
              129
            ])] ??
            false) as bool,
        onlineTs: (plbVe9btfbcC[_obfStr(<int>[
                  26,
                  78,
                  186,
                  198,
                  56,
                  161,
                  112,
                  202,
                  230,
                  180,
                  158,
                  40
                ], <int>[
                  221,
                  254,
                  49,
                  212,
                  109,
                  228,
                  42,
                  52,
                  28
                ], <int>[
                  129,
                  166,
                  47,
                  137,
                  179,
                  105,
                  116,
                  189,
                  238,
                  141,
                  13,
                  236,
                  197,
                  241,
                  86,
                  202
                ])] as num? ??
                0)
            .toInt(),
        clientShow: plbVe9btfbcC[_obfStr(<int>[
                  25,
                  156,
                  176,
                  41,
                  162,
                  22,
                  235,
                  71,
                  146,
                  60,
                  98,
                  86
                ], <int>[
                  135,
                  152,
                  6,
                  206,
                  17,
                  47,
                  122,
                  246,
                  158,
                  65,
                  148
                ], <int>[
                  228,
                  30,
                  203,
                  210,
                  201,
                  56,
                  79,
                  23,
                  135,
                  30,
                  33,
                  17,
                  145,
                  116,
                  45,
                  183
                ])] ==
                null
            ? null
            : tSrXPsciX6q.fromJson(plbVe9btfbcC[_obfStr(<int>[
                208,
                71,
                84,
                179,
                27,
                30,
                216,
                166,
                136,
                176,
                163,
                90
              ], <int>[
                169,
                240,
                219,
                71,
                89,
                21,
                190,
                0,
                173,
                231,
                20
              ], <int>[
                170,
                138,
                129,
                126,
                214,
                135,
                175,
                162,
                114,
                108,
                130,
                175,
                215,
                93,
                238,
                165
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
