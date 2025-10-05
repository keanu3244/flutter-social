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

class t7yBzhbD4Xny {
  t7yBzhbD4Xny._();

  static final String splash = _obfStr(<int>[
    227,
    114,
    41,
    153,
    241,
    123,
    55,
    104,
    144,
    69,
    216,
    180
  ], <int>[
    206,
    60,
    220,
    90,
    247,
    107,
    233
  ], <int>[
    193,
    120,
    56,
    158,
    195,
    66,
    56,
    81,
    115,
    244,
    236,
    126,
    77,
    170,
    61,
    79
  ]);
  static final String login = _obfStr(<int>[
    16,
    214,
    107,
    108,
    150,
    35,
    89,
    203,
    182,
    137,
    10,
    107
  ], <int>[
    114,
    20,
    157,
    184,
    107,
    72
  ], <int>[
    19,
    18,
    56,
    105,
    109,
    167,
    114,
    12,
    139,
    119,
    114,
    98,
    18,
    230,
    190,
    172
  ]);
  static final String home = _obfStr(<int>[
    251,
    86,
    241,
    108,
    31,
    252,
    190,
    237,
    150,
    17,
    143,
    133
  ], <int>[
    98,
    177,
    62,
    205,
    170
  ], <int>[
    68,
    78,
    226,
    95,
    144,
    76,
    219,
    51,
    112,
    129,
    84,
    246,
    23,
    120,
    95,
    226
  ]);
  static final String detail = _obfStr(<int>[
    15,
    194,
    210,
    11,
    4,
    127,
    98,
    153,
    89,
    54,
    68,
    101
  ], <int>[
    165,
    119,
    77,
    97,
    61,
    78,
    229
  ], <int>[
    193,
    242,
    69,
    165,
    122,
    5,
    192,
    50,
    104,
    92,
    193,
    106,
    9,
    22,
    220,
    166
  ]);
  static final String userProfile = _obfStr(<int>[
    18,
    32,
    43,
    196,
    156,
    0,
    108,
    45,
    219,
    9,
    35,
    41
  ], <int>[
    112,
    208,
    53,
    171,
    175,
    1,
    178,
    8,
    239,
    5,
    220,
    160,
    236
  ], <int>[
    247,
    48,
    135,
    66,
    253,
    161,
    140,
    206,
    205,
    134,
    188,
    103,
    202,
    31,
    207,
    141
  ]);
  static final String videoCall = _obfStr(<int>[
    77,
    31,
    60,
    101,
    49,
    48,
    80,
    41,
    47,
    234,
    89,
    3
  ], <int>[
    22,
    115,
    213,
    14,
    67,
    71,
    80,
    200,
    75,
    35,
    127
  ], <int>[
    177,
    197,
    180,
    162,
    39,
    36,
    212,
    79,
    211,
    251,
    1,
    204,
    180,
    161,
    154,
    85
  ]);
  static final String h5B = _obfStr(<int>[
    241,
    171,
    40,
    222,
    211,
    60,
    43,
    173,
    222,
    123,
    188,
    80
  ], <int>[
    253,
    138,
    116,
    145,
    52
  ], <int>[
    10,
    148,
    232,
    43,
    19,
    251,
    184,
    247,
    171,
    73,
    164,
    240,
    24,
    2,
    114,
    254
  ]);
  static final String settings = _obfStr(<int>[
    72,
    212,
    58,
    227,
    167,
    222,
    151,
    224,
    241,
    147,
    54,
    134
  ], <int>[
    54,
    151,
    8,
    171,
    37,
    245,
    41,
    219,
    228
  ], <int>[
    218,
    215,
    5,
    255,
    45,
    131,
    231,
    131,
    176,
    177,
    160,
    219,
    154,
    176,
    249,
    69
  ]);
  static final String language = _obfStr(
      <int>[54, 233, 170, 107, 7, 255, 79, 78, 11, 236, 46, 112],
      <int>[135, 193, 170, 59, 205, 112, 142, 199, 174],
      <int>[69, 140, 34, 94, 80, 4, 5, 131, 12, 14, 54, 178, 119, 27, 128, 47]);
}
