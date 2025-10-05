// 加密工具使用示例
// 此文件演示如何使用加密工具，对应JavaScript版本的功能

import 'index.dart';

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

/// 演示加密工具的使用
void demonstrateEncryptUtils() {
  // 初始化加密工具
  vF6cXTlJoXcb.init();

  // 1. 生成AES密钥并用RSA加密
  final lZnPloiO6Vh = encryptWithRSA();
  print('RSA加密的AES密钥: $lZnPloiO6Vh');

  // 2. AES加密文本
  final lTB84TbdKwMA = _obfStr(<int>[
    103,
    40,
    255,
    247,
    154,
    36,
    152,
    104,
    194,
    212,
    53,
    230
  ], <int>[
    32,
    157,
    69,
    100,
    27,
    65,
    166,
    212,
    92,
    175,
    136,
    100,
    247
  ], <int>[
    251,
    133,
    6,
    234,
    188,
    96,
    64,
    31,
    49,
    188,
    180,
    214,
    81,
    180,
    50,
    59
  ]);
  final lB2VbNUFKWm = aesEncrypt(lTB84TbdKwMA);
  print('AES加密后: $lB2VbNUFKWm');

  // 3. AES解密
  final ltAlnscBezf7 = aesDecrypt(lB2VbNUFKWm);
  print('AES解密后: $ltAlnscBezf7');
  print('解密是否正确: ${lTB84TbdKwMA == ltAlnscBezf7}');

  // 4. AES加密JSON数据
  final lBHDo5q1W61 = {
    'userId': 12345,
    'username': _obfStr(<int>[
      161,
      103,
      176,
      90,
      16,
      49,
      85,
      49,
      126,
      213,
      60,
      238
    ], <int>[
      162,
      191,
      11,
      141,
      157,
      166,
      149,
      239
    ], <int>[
      158,
      245,
      185,
      188,
      137,
      142,
      4,
      120,
      95,
      47,
      121,
      208,
      27,
      241,
      13,
      215
    ]),
    'timestamp': DateTime.now().millisecondsSinceEpoch
  };
  final l1BSJKbNwOzh = aesEncrypt(lBHDo5q1W61);
  print('JSON加密后: $l1BSJKbNwOzh');

  // 5. 金融RSA加密
  final lyXOCTbjGAEA = _obfStr(<int>[
    226,
    76,
    221,
    82,
    220,
    78,
    90,
    167,
    91,
    214,
    99,
    82
  ], <int>[
    135,
    204,
    171,
    231,
    161,
    173,
    80,
    254,
    14,
    3,
    217,
    174,
    46,
    91,
    50,
    65,
    16,
    79,
    219,
    220,
    164,
    218,
    167,
    244
  ], <int>[
    212,
    106,
    254,
    251,
    30,
    47,
    165,
    89,
    3,
    103,
    197,
    97,
    30,
    217,
    10,
    10
  ]);
  final lTSE9E1RGFP = encryptDataWithRSA(lyXOCTbjGAEA);
  print('金融RSA加密后: $lTSE9E1RGFP');

  // 6. Base64编码
  final ltoFjJb5ppaj = _obfStr(<int>[
    148,
    122,
    52,
    178,
    201,
    246,
    75,
    81,
    131,
    66,
    230,
    6
  ], <int>[
    63,
    1,
    77,
    85,
    216,
    31,
    6
  ], <int>[
    188,
    84,
    154,
    107,
    120,
    15,
    255,
    123,
    78,
    34,
    122,
    86,
    148,
    66,
    177,
    21
  ]);
  final l4EeiCb5y90V = toBase64Encode(ltoFjJb5ppaj);
  print('Base64编码: $l4EeiCb5y90V');

  // 7. 大数字JSON处理示例
  final ldflXNPWpci = BigInt.parse(_obfStr(<int>[
    27,
    239,
    251,
    185,
    238,
    235,
    82,
    14,
    4,
    98,
    214,
    246
  ], <int>[
    145,
    117,
    85,
    15,
    169,
    250,
    46,
    136,
    80,
    180,
    83,
    84,
    109,
    98,
    194,
    143,
    181,
    171,
    192,
    95,
    255,
    154,
    251,
    32,
    159,
    47,
    81,
    168,
    229,
    100
  ], <int>[
    134,
    137,
    134,
    100,
    16,
    113,
    144,
    238,
    106,
    54,
    62,
    75,
    125,
    215,
    56,
    48
  ]));
  final lywjh1zTn07 = {
    'bigNumber': ldflXNPWpci,
    'name': _obfStr(<int>[
      233,
      5,
      23,
      55,
      202,
      145,
      19,
      181,
      145,
      233,
      221,
      31
    ], <int>[
      45,
      62,
      70,
      243
    ], <int>[
      227,
      106,
      118,
      71,
      128,
      251,
      131,
      79,
      135,
      83,
      148,
      82,
      174,
      138,
      208,
      182
    ])
  };
  // final bigIntJson = encryptUtils.jsonBigStringify(jsonWithBigInt);
  // print('大数字JSON: $bigIntJson');
}
