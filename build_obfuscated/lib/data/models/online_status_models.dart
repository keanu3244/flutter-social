import 'status_models.dart';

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

/// 在线状态数据
class twHGGBbxLhFK {
  /// 用户ID
  final int uid;

  /// 在线状态
  final bool online;

  /// 当前是否在通话中
  final bool call;

  /// 最后一次心跳的时间戳
  final int onlineTs;

  /// 客户端展示状态
  final tFM17NAxU96? clientShow;

  const twHGGBbxLhFK({
    required this.uid,
    required this.online,
    required this.call,
    required this.onlineTs,
    this.clientShow,
  });

  factory twHGGBbxLhFK.fromJson(Map<String, dynamic> paRDZKbX4fE3) =>
      twHGGBbxLhFK(
        uid: (paRDZKbX4fE3[_obfStr(<int>[
                  17,
                  232,
                  247,
                  171,
                  12,
                  69,
                  135,
                  115,
                  242,
                  101,
                  117,
                  80
                ], <int>[
                  73,
                  119,
                  89
                ], <int>[
                  189,
                  215,
                  230,
                  134,
                  193,
                  159,
                  229,
                  138,
                  25,
                  234,
                  246,
                  201,
                  210,
                  169,
                  132,
                  223
                ])] as num? ??
                0)
            .toInt(),
        online: (paRDZKbX4fE3[_obfStr(<int>[
              223,
              24,
              43,
              82,
              248,
              115,
              12,
              178,
              79,
              102,
              232,
              65
            ], <int>[
              63,
              221,
              97,
              174,
              15,
              55
            ], <int>[
              2,
              100,
              61,
              132,
              10,
              160,
              79,
              233,
              43,
              136,
              97,
              64,
              161,
              202,
              181,
              210
            ])] ??
            false) as bool,
        call: (paRDZKbX4fE3[_obfStr(<int>[
              21,
              22,
              53,
              242,
              133,
              255,
              211,
              34,
              250,
              224,
              79,
              177
            ], <int>[
              10,
              59,
              73,
              149
            ], <int>[
              120,
              145,
              225,
              188,
              23,
              80,
              158,
              136,
              13,
              86,
              171,
              173,
              109,
              225,
              22,
              113
            ])] ??
            false) as bool,
        onlineTs: (paRDZKbX4fE3[_obfStr(<int>[
                  5,
                  100,
                  17,
                  111,
                  171,
                  117,
                  68,
                  46,
                  96,
                  162,
                  117,
                  239
                ], <int>[
                  151,
                  68,
                  52,
                  173,
                  178,
                  4,
                  176,
                  130,
                  203
                ], <int>[
                  81,
                  237,
                  115,
                  208,
                  13,
                  38,
                  183,
                  180,
                  216,
                  199,
                  246,
                  221,
                  204,
                  179,
                  31,
                  60
                ])] as num? ??
                0)
            .toInt(),
        clientShow: paRDZKbX4fE3[_obfStr(<int>[
                  75,
                  140,
                  42,
                  241,
                  96,
                  130,
                  151,
                  115,
                  216,
                  117,
                  129,
                  108
                ], <int>[
                  42,
                  172,
                  66,
                  154,
                  50,
                  75,
                  221,
                  249,
                  145,
                  103,
                  80
                ], <int>[
                  83,
                  250,
                  206,
                  242,
                  28,
                  198,
                  250,
                  41,
                  68,
                  19,
                  122,
                  22,
                  103,
                  62,
                  22,
                  114
                ])] ==
                null
            ? null
            : tFM17NAxU96.fromJson(paRDZKbX4fE3[_obfStr(<int>[
                146,
                209,
                232,
                40,
                131,
                21,
                93,
                167,
                204,
                115,
                70,
                57
              ], <int>[
                118,
                192,
                133,
                220,
                190,
                248,
                142,
                189,
                44,
                208,
                168
              ], <int>[
                203,
                145,
                205,
                136,
                226,
                221,
                24,
                36,
                113,
                15,
                196,
                51,
                7,
                138,
                57,
                239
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
