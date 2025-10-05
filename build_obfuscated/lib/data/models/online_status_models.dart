import 'status_models.dart';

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

/// 在线状态数据
class tEoriubLK6AS {
  /// 用户ID
  final int uid;

  /// 在线状态
  final bool online;

  /// 当前是否在通话中
  final bool call;

  /// 最后一次心跳的时间戳
  final int onlineTs;

  /// 客户端展示状态
  final tRX9qOgNg6q? clientShow;

  const tEoriubLK6AS({
    required this.uid,
    required this.online,
    required this.call,
    required this.onlineTs,
    this.clientShow,
  });

  factory tEoriubLK6AS.fromJson(Map<String, dynamic> pYb3IocoZz6D) =>
      tEoriubLK6AS(
        uid: (pYb3IocoZz6D[_obfStr(<int>[
                  68,
                  77,
                  89,
                  140,
                  106,
                  173,
                  133,
                  34,
                  131,
                  153,
                  125,
                  66
                ], <int>[
                  124,
                  96,
                  64
                ], <int>[
                  137,
                  100,
                  95,
                  24,
                  124,
                  237,
                  251,
                  198,
                  72,
                  184,
                  191,
                  57,
                  110,
                  23,
                  86,
                  240
                ])] as num? ??
                0)
            .toInt(),
        online: (pYb3IocoZz6D[_obfStr(<int>[
              239,
              22,
              155,
              159,
              109,
              218,
              216,
              80,
              255,
              86,
              234,
              149
            ], <int>[
              132,
              168,
              5,
              157,
              109,
              80
            ], <int>[
              204,
              40,
              252,
              22,
              104,
              13,
              50,
              109,
              229,
              13,
              47,
              17,
              238,
              83,
              155,
              203
            ])] ??
            false) as bool,
        call: (pYb3IocoZz6D[_obfStr(<int>[
              1,
              229,
              99,
              244,
              156,
              43,
              248,
              105,
              224,
              221,
              20,
              189
            ], <int>[
              97,
              39,
              80,
              232
            ], <int>[
              79,
              145,
              123,
              175,
              221,
              166,
              52,
              171,
              19,
              192,
              188,
              223,
              225,
              68,
              36,
              44
            ])] ??
            false) as bool,
        onlineTs: (pYb3IocoZz6D[_obfStr(<int>[
                  49,
                  215,
                  143,
                  223,
                  55,
                  185,
                  176,
                  216,
                  137,
                  125,
                  88,
                  162
                ], <int>[
                  122,
                  82,
                  66,
                  216,
                  14,
                  132,
                  31,
                  88,
                  130
                ], <int>[
                  124,
                  234,
                  194,
                  94,
                  39,
                  158,
                  115,
                  24,
                  176,
                  237,
                  179,
                  246,
                  95,
                  44,
                  200,
                  203
                ])] as num? ??
                0)
            .toInt(),
        clientShow: pYb3IocoZz6D[_obfStr(<int>[
                  141,
                  243,
                  91,
                  200,
                  157,
                  104,
                  136,
                  234,
                  159,
                  91,
                  55,
                  92
                ], <int>[
                  168,
                  121,
                  62,
                  237,
                  5,
                  226,
                  109,
                  250,
                  150,
                  67,
                  117
                ], <int>[
                  40,
                  182,
                  232,
                  177,
                  55,
                  172,
                  157,
                  201,
                  80,
                  22,
                  198,
                  117,
                  221,
                  176,
                  239,
                  164
                ])] ==
                null
            ? null
            : tRX9qOgNg6q.fromJson(pYb3IocoZz6D[_obfStr(<int>[
                190,
                164,
                203,
                148,
                226,
                174,
                173,
                165,
                186,
                238,
                198,
                172
              ], <int>[
                38,
                148,
                22,
                145,
                213,
                243,
                45,
                115,
                199,
                191,
                209
              ], <int>[
                29,
                182,
                202,
                129,
                205,
                122,
                148,
                145,
                111,
                22,
                114,
                3,
                237,
                152,
                156,
                21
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
