// 加密工具使用示例
// 此文件演示如何使用加密工具，对应JavaScript版本的功能

import 'index.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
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
  viwoQRvcpgc.init();

  // 1. 生成AES密钥并用RSA加密
  final lERfqZhC1Vh = encryptWithRSA();
  print('RSA加密的AES密钥: $lERfqZhC1Vh');

  // 2. AES加密文本
  final lMKxdXbtgBJhb = _obfStr(<int>[
    243,
    148,
    139,
    69,
    175,
    19,
    70,
    230,
    110,
    161,
    77,
    107
  ], <int>[
    188,
    79,
    4,
    24,
    77,
    75,
    46,
    69,
    0,
    121,
    179,
    167,
    48
  ], <int>[
    186,
    227,
    30,
    228,
    117,
    246,
    142,
    61,
    135,
    228,
    119,
    207,
    200,
    196,
    134,
    107
  ]);
  final ly16B90BM1M = aesEncrypt(lMKxdXbtgBJhb);
  print('AES加密后: $ly16B90BM1M');

  // 3. AES解密
  final lZeQfucWzYRb = aesDecrypt(ly16B90BM1M);
  print('AES解密后: $lZeQfucWzYRb');
  print('解密是否正确: ${lMKxdXbtgBJhb == lZeQfucWzYRb}');

  // 4. AES加密JSON数据
  final lEH4kRAfaQdb = {
    'userId': 12345,
    'username': _obfStr(<int>[
      240,
      192,
      245,
      230,
      169,
      94,
      182,
      133,
      121,
      90,
      190,
      131
    ], <int>[
      34,
      252,
      234,
      87,
      150,
      170,
      70,
      129
    ], <int>[
      114,
      222,
      40,
      97,
      25,
      66,
      134,
      55,
      174,
      51,
      71,
      187,
      176,
      117,
      132,
      152
    ]),
    'timestamp': DateTime.now().millisecondsSinceEpoch
  };
  final loxEhubAme6R = aesEncrypt(lEH4kRAfaQdb);
  print('JSON加密后: $loxEhubAme6R');

  // 5. 金融RSA加密
  final lDVz9pcVfXaq = _obfStr(<int>[
    51,
    152,
    126,
    134,
    208,
    95,
    128,
    97,
    84,
    19,
    140,
    120
  ], <int>[
    126,
    70,
    112,
    95,
    215,
    194,
    96,
    33,
    97,
    216,
    100,
    224,
    0,
    50,
    68,
    169,
    10,
    32,
    39,
    154,
    237,
    22,
    249,
    155
  ], <int>[
    212,
    221,
    219,
    222,
    83,
    126,
    161,
    75,
    196,
    215,
    66,
    160,
    166,
    191,
    18,
    95
  ]);
  final l8twEC5TPsk = encryptDataWithRSA(lDVz9pcVfXaq);
  print('金融RSA加密后: $l8twEC5TPsk');

  // 6. Base64编码
  final lcB1wtcOWESK = _obfStr(<int>[
    118,
    73,
    2,
    68,
    81,
    239,
    156,
    108,
    196,
    212,
    79,
    26
  ], <int>[
    89,
    192,
    245,
    177,
    11,
    62,
    41
  ], <int>[
    134,
    117,
    204,
    96,
    101,
    68,
    58,
    49,
    154,
    26,
    141,
    53,
    40,
    82,
    186,
    23
  ]);
  final l7SMsEbPoBVS = toBase64Encode(lcB1wtcOWESK);
  print('Base64编码: $l7SMsEbPoBVS');

  // 7. 大数字JSON处理示例
  final lz2a1NnH8qbb = BigInt.parse(_obfStr(<int>[
    177,
    211,
    32,
    247,
    123,
    203,
    92,
    28,
    75,
    228,
    228,
    213
  ], <int>[
    171,
    27,
    133,
    131,
    223,
    239,
    3,
    228,
    74,
    192,
    236,
    254,
    200,
    0,
    248,
    85,
    175,
    247,
    113,
    73,
    88,
    171,
    251,
    59,
    50,
    93,
    155,
    26,
    116,
    55
  ], <int>[
    138,
    108,
    196,
    243,
    49,
    76,
    70,
    88,
    111,
    121,
    54,
    187,
    148,
    173,
    228,
    96
  ]));
  final lE8gC94jdCk = {
    'bigNumber': lz2a1NnH8qbb,
    'name': _obfStr(<int>[
      203,
      27,
      166,
      166,
      244,
      48,
      111,
      59,
      160,
      150,
      98,
      154
    ], <int>[
      212,
      117,
      242,
      186
    ], <int>[
      225,
      146,
      84,
      138,
      40,
      50,
      143,
      225,
      170,
      0,
      100,
      154,
      10,
      128,
      250,
      136
    ])
  };
  // final bigIntJson = encryptUtils.jsonBigStringify(jsonWithBigInt);
  // print('大数字JSON: $bigIntJson');
}
