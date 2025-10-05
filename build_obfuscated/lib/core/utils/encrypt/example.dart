// 加密工具使用示例
// 此文件演示如何使用加密工具，对应JavaScript版本的功能

import 'index.dart';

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

/// 演示加密工具的使用
void demonstrateEncryptUtils() {
  // 初始化加密工具
  vZCcvZxc7R1.init();

  // 1. 生成AES密钥并用RSA加密
  final lxxFoH2hEvC = encryptWithRSA();
  print('RSA加密的AES密钥: $lxxFoH2hEvC');

  // 2. AES加密文本
  final l7gyhWbaw6ms = _obfStr(<int>[
    68,
    83,
    253,
    12,
    136,
    209,
    172,
    58,
    197,
    63,
    60,
    233
  ], <int>[
    66,
    38,
    111,
    230,
    58,
    249,
    74,
    89,
    34,
    80,
    34,
    233,
    17
  ], <int>[
    216,
    100,
    202,
    80,
    174,
    104,
    84,
    243,
    119,
    33,
    231,
    135,
    186,
    177,
    5,
    66
  ]);
  final lEWAPTexw5 = aesEncrypt(l7gyhWbaw6ms);
  print('AES加密后: $lEWAPTexw5');

  // 3. AES解密
  final lq0m6acrUSsw = aesDecrypt(lEWAPTexw5);
  print('AES解密后: $lq0m6acrUSsw');
  print('解密是否正确: ${l7gyhWbaw6ms == lq0m6acrUSsw}');

  // 4. AES加密JSON数据
  final letrRjyUDpp = {
    'userId': 12345,
    'username': _obfStr(<int>[
      199,
      0,
      143,
      89,
      155,
      178,
      176,
      72,
      134,
      248,
      9,
      98
    ], <int>[
      76,
      106,
      95,
      89,
      133,
      69,
      84,
      220
    ], <int>[
      117,
      8,
      56,
      185,
      59,
      187,
      217,
      66,
      149,
      20,
      53,
      207,
      175,
      163,
      45,
      244
    ]),
    'timestamp': DateTime.now().millisecondsSinceEpoch
  };
  final lYltkJbRKtlF = aesEncrypt(letrRjyUDpp);
  print('JSON加密后: $lYltkJbRKtlF');

  // 5. 金融RSA加密
  final lzs4hVbroeO8 = _obfStr(<int>[
    102,
    218,
    228,
    29,
    41,
    191,
    129,
    48,
    224,
    13,
    245,
    89
  ], <int>[
    136,
    212,
    75,
    52,
    53,
    68,
    255,
    19,
    49,
    176,
    206,
    145,
    245,
    116,
    95,
    14,
    174,
    0,
    111,
    207,
    180,
    71,
    14,
    179
  ], <int>[
    233,
    246,
    81,
    213,
    44,
    131,
    85,
    6,
    59,
    166,
    239,
    76,
    97,
    0,
    254,
    97
  ]);
  final lsAAKhbqNEoJ = encryptDataWithRSA(lzs4hVbroeO8);
  print('金融RSA加密后: $lsAAKhbqNEoJ');

  // 6. Base64编码
  final leJD73bgISSN = _obfStr(<int>[
    64,
    74,
    161,
    29,
    139,
    98,
    85,
    33,
    133,
    203,
    181,
    220
  ], <int>[
    132,
    136,
    201,
    30,
    142,
    156,
    162
  ], <int>[
    163,
    161,
    13,
    7,
    238,
    129,
    128,
    29,
    161,
    222,
    53,
    102,
    160,
    125,
    37,
    91
  ]);
  final lKO98JbqBM9f = toBase64Encode(leJD73bgISSN);
  print('Base64编码: $lKO98JbqBM9f');

  // 7. 大数字JSON处理示例
  final lXgnmXPZEmW = BigInt.parse(_obfStr(<int>[
    191,
    111,
    142,
    80,
    140,
    235,
    252,
    254,
    52,
    112,
    103,
    248
  ], <int>[
    114,
    38,
    80,
    35,
    127,
    251,
    53,
    196,
    73,
    60,
    151,
    205,
    138,
    142,
    222,
    162,
    215,
    27,
    87,
    145,
    10,
    103,
    62,
    238,
    175,
    2,
    22,
    90,
    236,
    39
  ], <int>[
    199,
    170,
    84,
    34,
    168,
    71,
    132,
    104,
    95,
    255,
    16,
    12,
    95,
    75,
    37,
    104
  ]));
  final lhzj9KwIv2K = {
    'bigNumber': lXgnmXPZEmW,
    'name': _obfStr(<int>[
      66,
      80,
      164,
      127,
      156,
      37,
      87,
      60,
      157,
      205,
      209,
      240
    ], <int>[
      65,
      164,
      71,
      10
    ], <int>[
      15,
      72,
      247,
      59,
      17,
      126,
      210,
      138,
      254,
      91,
      129,
      9,
      136,
      212,
      149,
      164
    ])
  };
  // final bigIntJson = encryptUtils.jsonBigStringify(jsonWithBigInt);
  // print('大数字JSON: $bigIntJson');
}
