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

class tQay6fbMW8Oib {
  tQay6fbMW8Oib._();

  static final String splash = _obfStr(<int>[
    167,
    129,
    187,
    167,
    194,
    83,
    165,
    186,
    160,
    202,
    74,
    13
  ], <int>[
    135,
    4,
    72,
    120,
    23,
    157,
    143
  ], <int>[
    7,
    105,
    86,
    30,
    112,
    234,
    167,
    71,
    243,
    180,
    56,
    196,
    64,
    237,
    189,
    159
  ]);
  static final String login = _obfStr(<int>[
    24,
    99,
    134,
    92,
    248,
    45,
    233,
    210,
    139,
    253,
    187,
    189
  ], <int>[
    224,
    164,
    68,
    131,
    157,
    117
  ], <int>[
    138,
    71,
    240,
    79,
    174,
    46,
    179,
    60,
    18,
    43,
    49,
    122,
    235,
    192,
    162,
    193
  ]);
  static final String home = _obfStr(<int>[
    218,
    152,
    255,
    111,
    58,
    30,
    243,
    191,
    109,
    252,
    219,
    170
  ], <int>[
    179,
    105,
    120,
    206,
    13
  ], <int>[
    229,
    200,
    253,
    78,
    133,
    34,
    31,
    157,
    70,
    203,
    167,
    80,
    126,
    114,
    173,
    44
  ]);
  static final String detail = _obfStr(<int>[
    179,
    172,
    150,
    122,
    11,
    213,
    93,
    147,
    55,
    229,
    17,
    184
  ], <int>[
    161,
    103,
    159,
    122,
    92,
    249,
    241
  ], <int>[
    142,
    255,
    81,
    9,
    155,
    250,
    62,
    17,
    101,
    38,
    39,
    123,
    3,
    161,
    19,
    95
  ]);
  static final String userProfile = _obfStr(<int>[
    185,
    249,
    149,
    129,
    175,
    131,
    33,
    42,
    64,
    236,
    224,
    18
  ], <int>[
    199,
    62,
    35,
    173,
    135,
    251,
    106,
    124,
    59,
    203,
    77,
    142,
    98
  ], <int>[
    28,
    186,
    101,
    243,
    246,
    44,
    126,
    219,
    203,
    166,
    146,
    54,
    169,
    4,
    139,
    101
  ]);
  static final String videoCall = _obfStr(<int>[
    232,
    200,
    205,
    149,
    232,
    86,
    17,
    203,
    235,
    14,
    203,
    2
  ], <int>[
    88,
    235,
    173,
    32,
    47,
    174,
    220,
    209,
    150,
    175,
    99
  ], <int>[
    28,
    72,
    22,
    117,
    100,
    149,
    78,
    243,
    246,
    253,
    80,
    31,
    12,
    204,
    170,
    8
  ]);
  static final String h5B = _obfStr(<int>[
    243,
    187,
    203,
    3,
    39,
    34,
    112,
    250,
    238,
    39,
    66,
    135
  ], <int>[
    213,
    142,
    57,
    107,
    143
  ], <int>[
    86,
    136,
    32,
    83,
    153,
    140,
    26,
    45,
    39,
    217,
    210,
    180,
    237,
    122,
    217,
    68
  ]);
  static final String settings = _obfStr(<int>[
    43,
    103,
    210,
    0,
    130,
    135,
    115,
    2,
    113,
    220,
    150,
    244
  ], <int>[
    13,
    21,
    129,
    208,
    102,
    127,
    3,
    55,
    31
  ], <int>[
    207,
    131,
    174,
    121,
    188,
    221,
    171,
    110,
    213,
    179,
    174,
    38,
    163,
    252,
    24,
    46
  ]);
  static final String language = _obfStr(<int>[
    195,
    65,
    133,
    248,
    75,
    239,
    71,
    6,
    67,
    173,
    247,
    90
  ], <int>[
    254,
    62,
    53,
    27,
    246,
    95,
    3,
    89,
    10
  ], <int>[
    141,
    217,
    103,
    127,
    63,
    11,
    217,
    121,
    210,
    237,
    155,
    25,
    72,
    240,
    92,
    165
  ]);
}
