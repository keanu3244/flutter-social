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

class tWBQUPs5X7j {
  // Authentication keys
  static final String authSession = _obfStr(<int>[
    120,
    82,
    38,
    217,
    103,
    232,
    57,
    46,
    241,
    219,
    231,
    61
  ], <int>[
    199,
    247,
    22,
    146,
    173,
    213,
    30,
    174,
    84,
    159,
    0,
    27
  ], <int>[
    73,
    57,
    211,
    22,
    157,
    246,
    155,
    112,
    24,
    27,
    35,
    179,
    252,
    23,
    132,
    248
  ]);
  static final String userUid = _obfStr(<int>[
    15,
    252,
    155,
    255,
    135,
    142,
    186,
    224,
    130,
    235,
    126,
    193
  ], <int>[
    91,
    152,
    126,
    110,
    37,
    32,
    13,
    176
  ], <int>[
    239,
    205,
    108,
    235,
    6,
    151,
    150,
    103,
    49,
    18,
    24,
    16,
    238,
    13,
    95,
    203
  ]);

  // Settings & preferences
  static final String languageCode = _obfStr(<int>[
    246,
    184,
    51,
    216,
    12,
    93,
    125,
    40,
    8,
    238,
    215,
    62
  ], <int>[
    254,
    234,
    255,
    210,
    56,
    217,
    255,
    34,
    49,
    74,
    125,
    115,
    140
  ], <int>[
    14,
    168,
    66,
    132,
    93,
    52,
    21,
    44,
    108,
    168,
    153,
    223,
    137,
    175,
    122,
    153
  ]);
}
