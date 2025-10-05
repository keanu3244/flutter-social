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

class tCs6ozaUm2k {
  // Authentication keys
  static final String authSession = _obfStr(<int>[
    33,
    169,
    195,
    225,
    39,
    16,
    146,
    151,
    208,
    87,
    164,
    230
  ], <int>[
    222,
    194,
    110,
    172,
    53,
    173,
    13,
    61,
    179,
    175,
    76,
    103
  ], <int>[
    85,
    209,
    191,
    35,
    79,
    128,
    208,
    205,
    213,
    47,
    32,
    168,
    250,
    108,
    196,
    53
  ]);
  static final String userUid = _obfStr(<int>[
    74,
    222,
    102,
    253,
    140,
    217,
    129,
    165,
    131,
    113,
    255,
    11
  ], <int>[
    22,
    167,
    38,
    189,
    69,
    49,
    159,
    36
  ], <int>[
    1,
    134,
    226,
    45,
    27,
    100,
    5,
    251,
    247,
    35,
    244,
    105,
    249,
    38,
    39,
    48
  ]);

  // Settings & preferences
  static final String languageCode = _obfStr(<int>[
    19,
    100,
    179,
    106,
    110,
    5,
    143,
    0,
    198,
    25,
    104,
    76
  ], <int>[
    81,
    225,
    54,
    130,
    190,
    159,
    48,
    209,
    131,
    94,
    255,
    101,
    31
  ], <int>[
    33,
    150,
    236,
    14,
    230,
    208,
    4,
    115,
    16,
    205,
    118,
    161,
    236,
    215,
    144,
    0
  ]);
}
