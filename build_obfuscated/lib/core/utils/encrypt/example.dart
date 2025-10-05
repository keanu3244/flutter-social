// 加密工具使用示例
// 此文件演示如何使用加密工具，对应JavaScript版本的功能

import 'index.dart';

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

/// 演示加密工具的使用
void demonstrateEncryptUtils() {
  // 初始化加密工具
  vAaZAAlurxI.init();

  // 1. 生成AES密钥并用RSA加密
  final lT5Ln79HBBw = encryptWithRSA();
  print('RSA加密的AES密钥: $lT5Ln79HBBw');

  // 2. AES加密文本
  final l3pjS3bMYT06 = _obfStr(<int>[
    87,
    14,
    199,
    250,
    163,
    181,
    201,
    232,
    38,
    8,
    62,
    198
  ], <int>[
    104,
    59,
    247,
    26,
    182,
    36,
    4,
    40,
    25,
    132,
    2,
    231,
    66
  ], <int>[
    244,
    251,
    34,
    46,
    40,
    183,
    128,
    164,
    91,
    187,
    215,
    51,
    247,
    148,
    239,
    92
  ]);
  final luPEemWKISC = aesEncrypt(l3pjS3bMYT06);
  print('AES加密后: $luPEemWKISC');

  // 3. AES解密
  final lkV3tIb9pBCo = aesDecrypt(luPEemWKISC);
  print('AES解密后: $lkV3tIb9pBCo');
  print('解密是否正确: ${l3pjS3bMYT06 == lkV3tIb9pBCo}');

  // 4. AES加密JSON数据
  final ld2huPZUWiz = {
    'userId': 12345,
    'username': _obfStr(<int>[
      42,
      198,
      31,
      92,
      36,
      18,
      92,
      125,
      12,
      88,
      55,
      194
    ], <int>[
      7,
      199,
      18,
      180,
      197,
      215,
      202,
      95
    ], <int>[
      32,
      16,
      147,
      152,
      157,
      164,
      228,
      109,
      85,
      124,
      151,
      212,
      69,
      177,
      116,
      207
    ]),
    'timestamp': DateTime.now().millisecondsSinceEpoch
  };
  final lDAdjrb7QtKO = aesEncrypt(ld2huPZUWiz);
  print('JSON加密后: $lDAdjrb7QtKO');

  // 5. 金融RSA加密
  final lWUZobcbTglJ = _obfStr(<int>[
    169,
    133,
    63,
    222,
    245,
    156,
    224,
    221,
    71,
    32,
    46,
    54
  ], <int>[
    187,
    128,
    76,
    100,
    220,
    244,
    239,
    150,
    180,
    227,
    16,
    169,
    171,
    118,
    77,
    102,
    200,
    36,
    249,
    133,
    61,
    11,
    149,
    119
  ], <int>[
    239,
    149,
    13,
    161,
    206,
    29,
    170,
    149,
    97,
    103,
    95,
    4,
    17,
    90,
    46,
    190
  ]);
  final lNMZUhbJXJI5 = encryptDataWithRSA(lWUZobcbTglJ);
  print('金融RSA加密后: $lNMZUhbJXJI5');

  // 6. Base64编码
  final lqXurLbFmgxK = _obfStr(<int>[
    129,
    169,
    109,
    46,
    102,
    100,
    159,
    176,
    22,
    90,
    180,
    23
  ], <int>[
    164,
    137,
    229,
    250,
    101,
    97,
    84
  ], <int>[
    198,
    121,
    22,
    163,
    170,
    109,
    87,
    120,
    176,
    89,
    176,
    224,
    166,
    15,
    92,
    44
  ]);
  final ljdXyYbm8SI = toBase64Encode(lqXurLbFmgxK);
  print('Base64编码: $ljdXyYbm8SI');

  // 7. 大数字JSON处理示例
  final lqc3fX5tOTI = BigInt.parse(_obfStr(<int>[
    15,
    245,
    230,
    88,
    205,
    96,
    10,
    75,
    21,
    19,
    53,
    249
  ], <int>[
    250,
    78,
    241,
    176,
    141,
    20,
    57,
    7,
    65,
    125,
    242,
    37,
    42,
    80,
    135,
    180,
    86,
    195,
    195,
    186,
    243,
    229,
    214,
    224,
    205,
    132,
    216,
    246,
    32,
    230
  ], <int>[
    99,
    94,
    253,
    184,
    40,
    10,
    178,
    228,
    98,
    204,
    68,
    181,
    11,
    235,
    195,
    102
  ]));
  final lBc5ps0L2rv = {
    'bigNumber': lqc3fX5tOTI,
    'name': _obfStr(<int>[
      83,
      30,
      231,
      195,
      234,
      170,
      102,
      199,
      74,
      192,
      96,
      111
    ], <int>[
      144,
      176,
      107,
      155
    ], <int>[
      72,
      78,
      233,
      148,
      137,
      74,
      2,
      254,
      204,
      230,
      11,
      134,
      128,
      111,
      87,
      52
    ])
  };
  // final bigIntJson = encryptUtils.jsonBigStringify(jsonWithBigInt);
  // print('大数字JSON: $bigIntJson');
}
