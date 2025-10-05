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

class twwNknGA4Pt {
  twwNknGA4Pt._();

  static final String splash = _obfStr(<int>[
    245,
    240,
    106,
    80,
    142,
    28,
    156,
    101,
    9,
    83,
    85,
    217
  ], <int>[
    79,
    136,
    45,
    100,
    230,
    227,
    235
  ], <int>[
    121,
    213,
    107,
    251,
    94,
    166,
    210,
    41,
    33,
    114,
    143,
    245,
    70,
    182,
    70,
    208
  ]);
  static final String login = _obfStr(<int>[
    189,
    141,
    120,
    169,
    139,
    170,
    182,
    222,
    253,
    45,
    98,
    153
  ], <int>[
    155,
    215,
    180,
    60,
    145,
    215
  ], <int>[
    120,
    251,
    174,
    64,
    68,
    199,
    54,
    28,
    253,
    87,
    33,
    162,
    109,
    210,
    135,
    6
  ]);
  static final String home = _obfStr(<int>[
    6,
    192,
    98,
    198,
    117,
    40,
    204,
    58,
    23,
    7,
    119,
    229
  ], <int>[
    147,
    144,
    217,
    145,
    233
  ], <int>[
    193,
    133,
    180,
    243,
    196,
    208,
    58,
    172,
    81,
    183,
    245,
    179,
    211,
    119,
    7,
    5
  ]);
  static final String detail = _obfStr(<int>[
    0,
    38,
    208,
    14,
    112,
    114,
    32,
    254,
    224,
    122,
    101,
    109
  ], <int>[
    232,
    204,
    46,
    25,
    178,
    181,
    245
  ], <int>[
    197,
    80,
    206,
    170,
    185,
    128,
    81,
    193,
    218,
    153,
    225,
    80,
    114,
    178,
    8,
    179
  ]);
  static final String userProfile = _obfStr(<int>[
    170,
    204,
    7,
    238,
    196,
    211,
    199,
    126,
    165,
    139,
    9,
    208
  ], <int>[
    192,
    9,
    141,
    251,
    72,
    93,
    65,
    20,
    9,
    35,
    146,
    41,
    79
  ], <int>[
    195,
    183,
    132,
    250,
    84,
    236,
    137,
    45,
    9,
    201,
    49,
    40,
    217,
    239,
    122,
    220
  ]);
  static final String videoCall = _obfStr(<int>[
    23,
    101,
    238,
    35,
    172,
    245,
    142,
    16,
    68,
    125,
    154,
    133
  ], <int>[
    90,
    199,
    10,
    51,
    18,
    96,
    170,
    252,
    71,
    4,
    236
  ], <int>[
    157,
    122,
    42,
    83,
    243,
    33,
    26,
    207,
    61,
    75,
    207,
    196,
    170,
    226,
    84,
    0
  ]);
  static final String h5B = _obfStr(<int>[
    182,
    85,
    248,
    195,
    200,
    208,
    246,
    57,
    218,
    206,
    137,
    44
  ], <int>[
    251,
    92,
    49,
    92,
    171
  ], <int>[
    31,
    240,
    197,
    232,
    146,
    109,
    245,
    13,
    164,
    76,
    12,
    217,
    225,
    7,
    229,
    76
  ]);
  static final String settings = _obfStr(<int>[
    205,
    94,
    189,
    107,
    170,
    171,
    224,
    21,
    115,
    148,
    18,
    34
  ], <int>[
    248,
    171,
    139,
    38,
    68,
    175,
    95,
    3,
    116
  ], <int>[
    114,
    210,
    172,
    140,
    126,
    194,
    181,
    152,
    55,
    169,
    108,
    200,
    59,
    173,
    239,
    8
  ]);
  static final String language = _obfStr(<int>[
    225,
    62,
    244,
    94,
    92,
    9,
    110,
    207,
    37,
    113,
    185,
    7
  ], <int>[
    99,
    118,
    92,
    248,
    142,
    229,
    83,
    173,
    176
  ], <int>[
    244,
    236,
    40,
    125,
    187,
    155,
    56,
    203,
    46,
    91,
    147,
    134,
    79,
    118,
    212,
    205
  ]);
}
