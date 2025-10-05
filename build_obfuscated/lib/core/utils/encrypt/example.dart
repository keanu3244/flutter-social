// 加密工具使用示例
// 此文件演示如何使用加密工具，对应JavaScript版本的功能

import 'index.dart';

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

/// 演示加密工具的使用
void demonstrateEncryptUtils() {
  // 初始化加密工具
  v1qkjQoAeSr.init();

  // 1. 生成AES密钥并用RSA加密
  final l8RDjKpRfD7 = encryptWithRSA();
  print('RSA加密的AES密钥: $l8RDjKpRfD7');

  // 2. AES加密文本
  final lPCzIIbWFCxe = _obfStr(<int>[
    190,
    52,
    6,
    30,
    242,
    129,
    63,
    161,
    180,
    58,
    157,
    41
  ], <int>[
    223,
    74,
    3,
    217,
    142,
    116,
    29,
    225,
    130,
    43,
    109,
    243,
    131
  ], <int>[
    115,
    202,
    47,
    125,
    107,
    118,
    243,
    133,
    27,
    59,
    112,
    237,
    188,
    24,
    230,
    43
  ]);
  final lHbMHcbWKEsM = aesEncrypt(lPCzIIbWFCxe);
  print('AES加密后: $lHbMHcbWKEsM');

  // 3. AES解密
  final lNUNMAbMMzLU = aesDecrypt(lHbMHcbWKEsM);
  print('AES解密后: $lNUNMAbMMzLU');
  print('解密是否正确: ${lPCzIIbWFCxe == lNUNMAbMMzLU}');

  // 4. AES加密JSON数据
  final l86RAnUq68z = {
    'userId': 12345,
    'username': _obfStr(<int>[
      177,
      36,
      207,
      38,
      186,
      62,
      39,
      162,
      17,
      109,
      252,
      76
    ], <int>[
      7,
      214,
      105,
      244,
      122,
      175,
      86,
      143
    ], <int>[
      206,
      162,
      245,
      69,
      149,
      234,
      137,
      140,
      217,
      101,
      168,
      0,
      179,
      51,
      138,
      134
    ]),
    'timestamp': DateTime.now().millisecondsSinceEpoch
  };
  final lIPn4GbGJShc = aesEncrypt(l86RAnUq68z);
  print('JSON加密后: $lIPn4GbGJShc');

  // 5. 金融RSA加密
  final l3ALkRbnluaM = _obfStr(<int>[
    246,
    138,
    46,
    178,
    159,
    253,
    1,
    193,
    62,
    187,
    223,
    173
  ], <int>[
    2,
    106,
    72,
    39,
    247,
    7,
    67,
    208,
    82,
    165,
    55,
    196,
    171,
    92,
    167,
    73,
    191,
    6,
    186,
    206,
    15,
    19,
    195,
    234
  ], <int>[
    95,
    97,
    250,
    52,
    155,
    123,
    225,
    172,
    128,
    39,
    90,
    160,
    59,
    254,
    87,
    185
  ]);
  final lSl7ayKAdFE = encryptDataWithRSA(l3ALkRbnluaM);
  print('金融RSA加密后: $lSl7ayKAdFE');

  // 6. Base64编码
  final l3grz5b0n3GP = _obfStr(<int>[
    141,
    205,
    247,
    120,
    15,
    25,
    240,
    121,
    194,
    195,
    115,
    216
  ], <int>[
    49,
    171,
    98,
    76,
    150,
    169,
    205
  ], <int>[
    190,
    170,
    183,
    129,
    5,
    216,
    158,
    54,
    34,
    42,
    112,
    217,
    15,
    156,
    181,
    185
  ]);
  final lPW5UlbaNq1e = toBase64Encode(l3grz5b0n3GP);
  print('Base64编码: $lPW5UlbaNq1e');

  // 7. 大数字JSON处理示例
  final lI9S001moC5 = BigInt.parse(_obfStr(<int>[
    184,
    245,
    186,
    44,
    214,
    3,
    30,
    66,
    120,
    226,
    12,
    235
  ], <int>[
    1,
    232,
    117,
    233,
    228,
    218,
    102,
    26,
    245,
    124,
    208,
    68,
    59,
    25,
    216,
    232,
    168,
    90,
    26,
    181,
    85,
    198,
    137,
    119,
    130,
    45,
    139,
    5,
    119,
    223
  ], <int>[
    160,
    34,
    161,
    255,
    108,
    163,
    6,
    170,
    90,
    101,
    87,
    44,
    39,
    186,
    70,
    203
  ]));
  final lw72vEaIVEp = {
    'bigNumber': lI9S001moC5,
    'name': _obfStr(<int>[
      123,
      213,
      94,
      48,
      200,
      162,
      45,
      106,
      104,
      173,
      120,
      31
    ], <int>[
      47,
      18,
      129,
      199
    ], <int>[
      60,
      11,
      171,
      15,
      228,
      153,
      70,
      20,
      192,
      152,
      77,
      159,
      209,
      101,
      25,
      38
    ])
  };
  // final bigIntJson = encryptUtils.jsonBigStringify(jsonWithBigInt);
  // print('大数字JSON: $bigIntJson');
}
