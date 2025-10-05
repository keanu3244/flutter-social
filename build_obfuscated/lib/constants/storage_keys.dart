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

class toSJHbbxMjAu {
  // Authentication keys
  static final String authSession = _obfStr(<int>[
    143,
    154,
    159,
    222,
    122,
    122,
    168,
    77,
    46,
    120,
    120,
    65
  ], <int>[
    10,
    181,
    60,
    142,
    75,
    243,
    82,
    130,
    91,
    2,
    194,
    230
  ], <int>[
    143,
    95,
    152,
    104,
    254,
    34,
    220,
    201,
    84,
    251,
    202,
    254,
    21,
    181,
    158,
    255
  ]);
  static final String userUid = _obfStr(<int>[
    230,
    120,
    196,
    90,
    207,
    217,
    39,
    28,
    216,
    181,
    130,
    130
  ], <int>[
    14,
    235,
    69,
    28,
    221,
    52,
    9,
    15
  ], <int>[
    110,
    22,
    120,
    143,
    143,
    221,
    157,
    110,
    108,
    172,
    81,
    195,
    238,
    152,
    147,
    122
  ]);

  // Settings & preferences
  static final String languageCode = _obfStr(<int>[
    215,
    130,
    137,
    145,
    249,
    181,
    63,
    144,
    96,
    109,
    153,
    212
  ], <int>[
    70,
    153,
    91,
    122,
    73,
    137,
    130,
    97,
    159,
    131,
    253,
    81,
    23
  ], <int>[
    133,
    133,
    65,
    178,
    198,
    105,
    27,
    208,
    41,
    209,
    62,
    226,
    83,
    56,
    29,
    47
  ]);
}
