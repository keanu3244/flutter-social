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

class tVRCK5yxjD0 {
  tVRCK5yxjD0._();

  static final String splash = _obfStr(<int>[
    247,
    231,
    22,
    44,
    190,
    36,
    32,
    118,
    140,
    91,
    220,
    180
  ], <int>[
    48,
    127,
    105,
    209,
    66,
    95,
    187
  ], <int>[
    82,
    218,
    91,
    39,
    82,
    167,
    45,
    41,
    185,
    70,
    149,
    207,
    189,
    125,
    200,
    189
  ]);
  static final String login = _obfStr(<int>[
    195,
    241,
    213,
    164,
    159,
    205,
    3,
    208,
    225,
    9,
    66,
    124
  ], <int>[
    1,
    88,
    181,
    147,
    1,
    222
  ], <int>[
    124,
    43,
    27,
    206,
    18,
    138,
    117,
    245,
    230,
    197,
    50,
    85,
    176,
    120,
    203,
    119
  ]);
  static final String home = _obfStr(<int>[
    139,
    191,
    174,
    39,
    158,
    146,
    92,
    181,
    14,
    234,
    129,
    245
  ], <int>[
    45,
    246,
    98,
    204,
    31
  ], <int>[
    30,
    218,
    212,
    170,
    107,
    54,
    101,
    78,
    111,
    40,
    118,
    32,
    153,
    206,
    73,
    2
  ]);
  static final String detail = _obfStr(<int>[
    89,
    57,
    234,
    159,
    92,
    38,
    134,
    49,
    117,
    239,
    60,
    46
  ], <int>[
    67,
    193,
    177,
    1,
    118,
    159,
    170
  ], <int>[
    181,
    165,
    19,
    227,
    145,
    81,
    238,
    72,
    186,
    161,
    0,
    99,
    165,
    160,
    208,
    189
  ]);
  static final String userProfile = _obfStr(<int>[
    134,
    43,
    81,
    126,
    164,
    76,
    84,
    47,
    60,
    168,
    1,
    141
  ], <int>[
    227,
    54,
    206,
    86,
    237,
    86,
    1,
    208,
    107,
    223,
    45,
    47,
    70
  ], <int>[
    206,
    112,
    222,
    227,
    208,
    234,
    210,
    87,
    241,
    165,
    48,
    94,
    90,
    246,
    152,
    185
  ]);
  static final String videoCall = _obfStr(<int>[
    57,
    14,
    185,
    140,
    149,
    49,
    242,
    42,
    42,
    107,
    28,
    214
  ], <int>[
    107,
    150,
    10,
    20,
    83,
    82,
    153,
    143,
    95,
    12,
    200
  ], <int>[
    247,
    98,
    20,
    85,
    98,
    102,
    233,
    51,
    225,
    203,
    134,
    110,
    244,
    25,
    109,
    142
  ]);
  static final String h5B = _obfStr(<int>[
    41,
    197,
    6,
    126,
    158,
    42,
    19,
    88,
    117,
    56,
    54,
    31
  ], <int>[
    10,
    24,
    130,
    105,
    222
  ], <int>[
    212,
    32,
    173,
    72,
    144,
    157,
    94,
    197,
    109,
    198,
    47,
    101,
    126,
    195,
    203,
    151
  ]);
  static final String settings = _obfStr(<int>[
    86,
    246,
    222,
    183,
    205,
    185,
    113,
    32,
    58,
    82,
    139,
    42
  ], <int>[
    177,
    73,
    61,
    181,
    13,
    101,
    254,
    234,
    223
  ], <int>[
    127,
    30,
    250,
    97,
    124,
    67,
    13,
    3,
    191,
    132,
    144,
    38,
    68,
    254,
    135,
    87
  ]);
  static final String language = _obfStr(<int>[
    176,
    232,
    189,
    56,
    241,
    106,
    245,
    124,
    207,
    149,
    82,
    39
  ], <int>[
    9,
    96,
    195,
    61,
    249,
    59,
    238,
    214,
    115
  ], <int>[
    84,
    70,
    16,
    55,
    21,
    202,
    237,
    49,
    83,
    97,
    24,
    140,
    184,
    180,
    10,
    33
  ]);
}
