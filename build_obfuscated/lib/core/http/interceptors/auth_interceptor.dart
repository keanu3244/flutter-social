import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../../constants/storage_keys.dart';
import '../../storage/storage_service.dart';
import '../../utils/device_info/index.dart';
import '../../utils/encrypt/encrypt_utils.dart';
import '../../../services/user_service.dart';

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

class tWIQspcyukigb extends Interceptor {
  final tB9o9qb6xlnZ _fC93fJz2YL9 = tB9o9qb6xlnZ();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final session = tbut8icXHKmL.to.session;
    final isLoggedIn = tbut8icXHKmL.to.isLoggedIn;
    if (isLoggedIn) {
      options.queryParameters[_obfStr(<int>[
        146,
        88,
        19,
        66,
        190,
        53,
        23,
        43,
        132,
        48,
        221,
        120
      ], <int>[
        49,
        213,
        145
      ], <int>[
        148,
        116,
        198,
        232,
        144,
        159,
        238,
        14,
        2,
        2,
        114,
        129,
        227,
        89,
        229,
        78
      ])] = session;
      options.queryParameters[_obfStr(<int>[
        179,
        137,
        82,
        87,
        121,
        165,
        38,
        243,
        58,
        170,
        98,
        3
      ], <int>[
        52,
        252,
        183
      ], <int>[
        246,
        86,
        146,
        202,
        145,
        133,
        114,
        90,
        123,
        254,
        216,
        18,
        113,
        237,
        49,
        54
      ])] = tbut8icXHKmL.to.uid;
      options.queryParameters[_obfStr(<int>[
        228,
        83,
        41,
        25,
        156,
        129,
        205,
        177,
        15,
        23,
        252,
        68
      ], <int>[
        242,
        7
      ], <int>[
        198,
        116,
        217,
        255,
        51,
        206,
        154,
        91,
        234,
        64,
        129,
        154,
        214,
        24,
        4,
        26
      ])] = tbut8icXHKmL.to.uid;
    }

    options.queryParameters[_obfStr(<int>[
      233,
      215,
      61,
      70,
      201,
      188,
      254,
      185,
      201,
      57,
      137,
      222
    ], <int>[
      96,
      230,
      226,
      54,
      78,
      3,
      64,
      125
    ], <int>[
      43,
      49,
      174,
      180,
      35,
      247,
      67,
      96,
      37,
      244,
      155,
      40,
      188,
      103,
      111,
      18
    ])] = _obfStr(<int>[
      11,
      7,
      115,
      250,
      72,
      37,
      153,
      190,
      168,
      87,
      202,
      185
    ], <int>[
      255,
      135
    ], <int>[
      53,
      51,
      82,
      37,
      152,
      183,
      80,
      156,
      61,
      77,
      142,
      63,
      158,
      103,
      226,
      32
    ]);
    options.queryParameters[_obfStr(<int>[
      223,
      19,
      119,
      255,
      55,
      108,
      207,
      35,
      80,
      124,
      123,
      175
    ], <int>[
      211,
      152,
      60,
      191,
      87,
      55,
      194,
      142
    ], <int>[
      96,
      23,
      68,
      173,
      39,
      199,
      43,
      116,
      186,
      218,
      6,
      136,
      86,
      93,
      216,
      163
    ])] = _obfStr(<int>[
      194,
      132,
      41,
      33,
      111,
      254,
      148,
      94,
      162,
      3,
      132,
      157
    ], <int>[
      183,
      200
    ], <int>[
      189,
      163,
      245,
      46,
      75,
      64,
      120,
      89,
      51,
      210,
      89,
      23,
      169,
      248,
      15,
      47
    ]);
    options.queryParameters[_obfStr(<int>[
      200,
      47,
      110,
      21,
      161,
      11,
      66,
      75,
      113,
      168,
      51,
      4
    ], <int>[
      156,
      17
    ], <int>[
      45,
      202,
      26,
      207,
      144,
      208,
      96,
      158,
      233,
      233,
      123,
      24,
      18,
      109,
      38,
      221
    ])] = _obfStr(<int>[
      65,
      105,
      53,
      189,
      214,
      31,
      177,
      134,
      228,
      85,
      152,
      102
    ], <int>[
      104,
      1,
      230,
      161,
      44,
      219,
      125,
      67,
      80,
      14,
      177,
      99,
      64,
      67,
      60,
      128,
      238,
      20,
      39,
      60,
      190
    ], <int>[
      63,
      224,
      76,
      21,
      18,
      67,
      227,
      115,
      84,
      207,
      132,
      102,
      55,
      57,
      250,
      46
    ]);
    options.queryParameters[_obfStr(<int>[
      43,
      211,
      141,
      218,
      124,
      18,
      31,
      136,
      178,
      86,
      14,
      73
    ], <int>[
      53,
      178,
      151,
      71,
      137,
      138,
      74,
      157
    ], <int>[
      174,
      82,
      80,
      65,
      60,
      227,
      100,
      43,
      89,
      180,
      210,
      94,
      176,
      18,
      189,
      52
    ])] = twTDeWYUmZ1.allDeviceInfo?.deviceModel;
    options.queryParameters[_obfStr(<int>[
      165,
      1,
      153,
      81,
      81,
      24,
      159,
      249,
      149,
      217,
      33,
      242
    ], <int>[
      240,
      103,
      154,
      200,
      106,
      66,
      59,
      67,
      39
    ], <int>[
      4,
      32,
      103,
      242,
      90,
      242,
      82,
      208,
      215,
      165,
      161,
      244,
      49,
      101,
      46,
      138
    ])] = 'ios_${twTDeWYUmZ1.allDeviceInfo?.iosInfo?.systemVersion}';
    options.queryParameters[_obfStr(<int>[
      162,
      6,
      10,
      1,
      181,
      12,
      51,
      157,
      39,
      110,
      138,
      200
    ], <int>[
      203,
      226,
      19,
      97
    ], <int>[
      56,
      123,
      33,
      207,
      252,
      53,
      173,
      224,
      157,
      48,
      78,
      236,
      31,
      100,
      207,
      22
    ])] = twTDeWYUmZ1.allDeviceInfo?.udid;
    options.queryParameters[_obfStr(<int>[
      204,
      131,
      158,
      199,
      135,
      31,
      196,
      20,
      17,
      222,
      102,
      50
    ], <int>[
      165,
      20,
      20,
      148,
      0,
      165,
      114,
      121
    ], <int>[
      72,
      169,
      110,
      22,
      90,
      223,
      49,
      206,
      99,
      52,
      15,
      25,
      7,
      113,
      143,
      32
    ])] = _obfStr(<int>[
      9,
      212,
      177,
      135,
      110,
      246,
      208,
      179,
      52,
      17,
      143,
      44
    ], <int>[
      24,
      0,
      161,
      210,
      33,
      51,
      210,
      243,
      153,
      203,
      150,
      132,
      83,
      192,
      73,
      55,
      96,
      67,
      83,
      61
    ], <int>[
      195,
      108,
      205,
      23,
      182,
      173,
      61,
      233,
      140,
      188,
      84,
      181,
      255,
      175,
      135,
      132
    ]);

    options.queryParameters[_obfStr(<int>[
      167,
      232,
      206,
      180,
      55,
      250,
      189,
      126,
      67,
      247,
      203,
      49
    ], <int>[
      252,
      209
    ], <int>[
      142,
      136,
      19,
      180,
      79,
      198,
      103,
      108,
      226,
      174,
      165,
      220,
      195,
      66,
      92,
      142
    ])] = DateTime.now().millisecondsSinceEpoch;
    options.queryParameters[_obfStr(<int>[
      229,
      230,
      148,
      139,
      37,
      176,
      198,
      127,
      147,
      63,
      34,
      217
    ], <int>[
      57,
      84
    ], <int>[
      210,
      124,
      151,
      119,
      109,
      230,
      61,
      36,
      137,
      30,
      224,
      239,
      127,
      156,
      135,
      213
    ])] = _obfStr(<int>[
      217,
      193,
      144,
      255,
      208,
      125,
      173,
      238,
      42,
      198,
      220,
      132
    ], <int>[
      239,
      176,
      143,
      63,
      228,
      149,
      28,
      212,
      213,
      126,
      130
    ], <int>[
      129,
      127,
      215,
      30,
      24,
      194,
      203,
      146,
      53,
      138,
      203,
      154,
      225,
      102,
      177,
      9
    ]);
    options.queryParameters[_obfStr(<int>[
      207,
      191,
      251,
      103,
      234,
      24,
      220,
      19,
      250,
      145,
      197,
      14
    ], <int>[
      138,
      89,
      223,
      91,
      152,
      40,
      130
    ], <int>[
      141,
      72,
      4,
      178,
      10,
      60,
      141,
      0,
      72,
      177,
      150,
      54,
      72,
      74,
      95,
      105
    ])] = '';

    // 添加Securitykey头，使用RSA加密AES密钥
    final securityKey = v1qkjQoAeSr.encryptWithRSA();
    if (securityKey != null) {
      options.headers[_obfStr(<int>[
        57,
        115,
        221,
        25,
        21,
        208,
        170,
        141,
        19,
        207,
        177,
        222
      ], <int>[
        193,
        158,
        125,
        251,
        31,
        59,
        234,
        69,
        212,
        103,
        75
      ], <int>[
        78,
        121,
        84,
        171,
        99,
        15,
        93,
        185,
        235,
        132,
        155,
        60,
        76,
        159,
        13,
        158
      ])] = securityKey;
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _m9VSnCJzSAI();
    }
    super.onError(err, handler);
  }

  void _m9VSnCJzSAI() {
    if (Get.isRegistered<tbut8icXHKmL>()) {
      Get.find<tbut8icXHKmL>().clearAuth();
    } else {
      _fC93fJz2YL9.remove(tvlLLhbu0qMS.authSession);
    }

    Get.offAllNamed(_obfStr(<int>[
      158,
      36,
      79,
      138,
      19,
      247,
      134,
      248,
      47,
      38,
      202,
      43
    ], <int>[
      133,
      236,
      150,
      94,
      196,
      71
    ], <int>[
      218,
      87,
      45,
      151,
      23,
      44,
      187,
      62,
      227,
      111,
      134,
      70,
      137,
      161,
      236,
      202
    ]));
  }
}
