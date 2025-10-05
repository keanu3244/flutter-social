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

class tSCXRu63Vob {
  tSCXRu63Vob._();

  static final String splash = _obfStr(<int>[
    168,
    2,
    190,
    159,
    128,
    239,
    219,
    207,
    231,
    74,
    192,
    170
  ], <int>[
    68,
    88,
    241,
    224,
    244,
    190,
    114
  ], <int>[
    2,
    250,
    95,
    6,
    66,
    254,
    48,
    175,
    55,
    199,
    33,
    217,
    235,
    167,
    190,
    33
  ]);
  static final String login = _obfStr(<int>[
    14,
    22,
    247,
    143,
    237,
    143,
    172,
    204,
    221,
    245,
    241,
    153
  ], <int>[
    196,
    240,
    36,
    56,
    207,
    116
  ], <int>[
    170,
    213,
    1,
    241,
    26,
    51,
    236,
    237,
    123,
    28,
    156,
    9,
    16,
    157,
    53,
    136
  ]);
  static final String home = _obfStr(<int>[
    125,
    40,
    75,
    76,
    156,
    183,
    116,
    243,
    26,
    197,
    224,
    171
  ], <int>[
    212,
    54,
    160,
    106,
    160
  ], <int>[
    24,
    113,
    115,
    94,
    178,
    196,
    3,
    87,
    120,
    197,
    152,
    138,
    107,
    118,
    37,
    125
  ]);
  static final String detail = _obfStr(<int>[
    145,
    183,
    176,
    75,
    104,
    223,
    202,
    243,
    231,
    57,
    176,
    134
  ], <int>[
    80,
    55,
    83,
    68,
    171,
    11,
    103
  ], <int>[
    23,
    86,
    27,
    254,
    137,
    123,
    26,
    38,
    19,
    55,
    3,
    40,
    69,
    201,
    75,
    190
  ]);
  static final String userProfile = _obfStr(<int>[
    132,
    60,
    27,
    17,
    97,
    59,
    24,
    68,
    20,
    31,
    51,
    78
  ], <int>[
    141,
    33,
    33,
    107,
    15,
    228,
    125,
    124,
    174,
    210,
    135,
    243,
    184
  ], <int>[
    249,
    194,
    229,
    208,
    24,
    231,
    87,
    127,
    179,
    28,
    4,
    163,
    108,
    184,
    228,
    225
  ]);
  static final String videoCall = _obfStr(<int>[
    214,
    123,
    133,
    164,
    101,
    22,
    251,
    181,
    172,
    90,
    76,
    134
  ], <int>[
    225,
    226,
    216,
    77,
    168,
    67,
    181,
    59,
    191,
    183,
    16
  ], <int>[
    206,
    143,
    190,
    148,
    232,
    3,
    218,
    135,
    13,
    95,
    13,
    230,
    159,
    25,
    97,
    51
  ]);
  static final String h5B = _obfStr(<int>[
    105,
    71,
    233,
    30,
    215,
    22,
    234,
    123,
    212,
    183,
    60,
    222
  ], <int>[
    204,
    118,
    73,
    155,
    116
  ], <int>[
    92,
    200,
    186,
    52,
    8,
    193,
    146,
    118,
    104,
    102,
    220,
    226,
    46,
    12,
    8,
    27
  ]);
  static final String settings = _obfStr(<int>[
    174,
    133,
    64,
    196,
    193,
    55,
    146,
    22,
    138,
    185,
    226,
    152
  ], <int>[
    222,
    192,
    98,
    36,
    234,
    31,
    220,
    84,
    27
  ], <int>[
    33,
    208,
    168,
    26,
    248,
    5,
    129,
    243,
    89,
    176,
    179,
    119,
    97,
    120,
    211,
    40
  ]);
  static final String language = _obfStr(<int>[
    135,
    189,
    48,
    237,
    90,
    178,
    77,
    144,
    109,
    196,
    108,
    225
  ], <int>[
    123,
    15,
    54,
    67,
    53,
    20,
    35,
    70,
    152
  ], <int>[
    153,
    75,
    19,
    168,
    132,
    142,
    146,
    128,
    237,
    127,
    227,
    43,
    17,
    186,
    146,
    169
  ]);
}
