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

class tvlLLhbu0qMS {
  // Authentication keys
  static final String authSession = _obfStr(<int>[
    110,
    107,
    154,
    4,
    237,
    127,
    140,
    64,
    225,
    162,
    183,
    12
  ], <int>[
    212,
    120,
    164,
    157,
    160,
    76,
    224,
    151,
    43,
    209,
    214,
    199
  ], <int>[
    59,
    45,
    224,
    225,
    19,
    172,
    202,
    41,
    185,
    22,
    77,
    215,
    47,
    78,
    239,
    4
  ]);
  static final String userUid = _obfStr(<int>[
    244,
    121,
    200,
    247,
    86,
    163,
    55,
    200,
    53,
    189,
    160,
    174
  ], <int>[
    189,
    5,
    31,
    33,
    64,
    211,
    141,
    207
  ], <int>[
    237,
    25,
    224,
    78,
    22,
    37,
    212,
    114,
    25,
    50,
    243,
    86,
    73,
    92,
    56,
    115
  ]);

  // Settings & preferences
  static final String languageCode = _obfStr(<int>[
    181,
    47,
    148,
    44,
    132,
    193,
    80,
    188,
    150,
    216,
    14,
    112
  ], <int>[
    166,
    130,
    115,
    175,
    143,
    106,
    87,
    30,
    140,
    212,
    228,
    208,
    216
  ], <int>[
    64,
    36,
    236,
    86,
    140,
    218,
    111,
    235,
    7,
    38,
    255,
    249,
    98,
    14,
    121,
    190
  ]);
}
