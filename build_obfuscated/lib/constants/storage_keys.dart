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

class tqnIo2C5JLy {
  // Authentication keys
  static final String authSession = _obfStr(<int>[
    26,
    1,
    154,
    130,
    158,
    106,
    51,
    218,
    10,
    103,
    199,
    25
  ], <int>[
    134,
    144,
    4,
    224,
    92,
    31,
    59,
    244,
    176,
    164,
    98,
    100
  ], <int>[
    171,
    213,
    169,
    218,
    20,
    124,
    185,
    193,
    88,
    83,
    194,
    182,
    135,
    100,
    94,
    95
  ]);
  static final String userUid = _obfStr(<int>[
    122,
    18,
    207,
    170,
    52,
    226,
    118,
    36,
    76,
    231,
    223,
    126
  ], <int>[
    204,
    20,
    229,
    70,
    196,
    25,
    255,
    152
  ], <int>[
    114,
    207,
    147,
    243,
    80,
    171,
    193,
    36,
    22,
    182,
    150,
    240,
    157,
    203,
    44,
    9
  ]);

  // Settings & preferences
  static final String languageCode = _obfStr(<int>[
    147,
    221,
    194,
    63,
    148,
    185,
    139,
    129,
    1,
    138,
    185,
    111
  ], <int>[
    119,
    21,
    108,
    90,
    151,
    163,
    134,
    132,
    81,
    52,
    86,
    136,
    58
  ], <int>[
    18,
    136,
    227,
    140,
    54,
    196,
    60,
    25,
    219,
    121,
    248,
    128,
    123,
    242,
    213,
    240
  ]);
}
