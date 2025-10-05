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

class tds3NNb3bOm7 extends Interceptor {
  final tVzoNlcSXj4Z _frcCnPC6jsS = tVzoNlcSXj4Z();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final session = tGzFj3bvSc8k.to.session;
    final isLoggedIn = tGzFj3bvSc8k.to.isLoggedIn;
    if (isLoggedIn) {
      options.queryParameters[_obfStr(<int>[
        241,
        160,
        152,
        43,
        83,
        92,
        90,
        58,
        175,
        104,
        195,
        204
      ], <int>[
        123,
        120,
        18
      ], <int>[
        51,
        44,
        229,
        144,
        149,
        56,
        23,
        107,
        69,
        51,
        172,
        164,
        52,
        195,
        200,
        79
      ])] = session;
      options.queryParameters[_obfStr(<int>[
        195,
        22,
        14,
        178,
        46,
        65,
        79,
        14,
        216,
        125,
        110,
        77
      ], <int>[
        50,
        163,
        185
      ], <int>[
        185,
        26,
        175,
        102,
        26,
        182,
        30,
        152,
        205,
        209,
        39,
        10,
        189,
        241,
        76,
        47
      ])] = tGzFj3bvSc8k.to.uid;
      options.queryParameters[_obfStr(<int>[
        37,
        182,
        50,
        1,
        156,
        57,
        83,
        235,
        233,
        250,
        240,
        74
      ], <int>[
        37,
        124
      ], <int>[
        50,
        66,
        209,
        103,
        32,
        15,
        26,
        225,
        165,
        104,
        104,
        30,
        214,
        86,
        54,
        141
      ])] = tGzFj3bvSc8k.to.uid;
    }

    options.queryParameters[_obfStr(<int>[
      217,
      35,
      232,
      98,
      176,
      184,
      255,
      223,
      141,
      245,
      239,
      29
    ], <int>[
      188,
      62,
      250,
      180,
      197,
      126,
      25,
      65
    ], <int>[
      58,
      197,
      216,
      17,
      159,
      44,
      93,
      237,
      212,
      116,
      112,
      45,
      237,
      132,
      254,
      3
    ])] = _obfStr(<int>[
      142,
      175,
      20,
      185,
      133,
      67,
      7,
      151,
      168,
      40,
      239,
      167
    ], <int>[
      244,
      30
    ], <int>[
      55,
      153,
      26,
      74,
      23,
      178,
      228,
      28,
      49,
      254,
      197,
      134,
      37,
      219,
      98,
      221
    ]);
    options.queryParameters[_obfStr(<int>[
      175,
      23,
      136,
      68,
      153,
      41,
      215,
      76,
      205,
      131,
      76,
      53
    ], <int>[
      121,
      134,
      240,
      121,
      155,
      68,
      240,
      71
    ], <int>[
      230,
      195,
      106,
      158,
      127,
      242,
      29,
      247,
      208,
      205,
      16,
      154,
      185,
      49,
      134,
      108
    ])] = _obfStr(<int>[
      176,
      53,
      251,
      221,
      44,
      3,
      115,
      223,
      23,
      165,
      210,
      75
    ], <int>[
      124,
      17
    ], <int>[
      59,
      161,
      101,
      72,
      75,
      135,
      177,
      92,
      95,
      53,
      5,
      217,
      46,
      168,
      65,
      19
    ]);
    options.queryParameters[_obfStr(<int>[
      92,
      235,
      203,
      94,
      69,
      249,
      43,
      235,
      244,
      223,
      54,
      217
    ], <int>[
      5,
      123
    ], <int>[
      191,
      86,
      85,
      14,
      194,
      155,
      174,
      42,
      227,
      203,
      79,
      52,
      180,
      25,
      240,
      152
    ])] = _obfStr(<int>[
      173,
      62,
      66,
      255,
      130,
      44,
      170,
      245,
      127,
      249,
      163,
      49
    ], <int>[
      192,
      183,
      56,
      82,
      205,
      116,
      95,
      235,
      140,
      222,
      156,
      139,
      181,
      93,
      196,
      79,
      161,
      35,
      250,
      98,
      217
    ], <int>[
      130,
      198,
      223,
      206,
      188,
      38,
      77,
      174,
      108,
      24,
      237,
      3,
      3,
      241,
      119,
      125
    ]);
    options.queryParameters[_obfStr(<int>[
      254,
      179,
      27,
      188,
      192,
      58,
      184,
      142,
      129,
      115,
      79,
      37
    ], <int>[
      215,
      26,
      99,
      177,
      113,
      243,
      122,
      55
    ], <int>[
      40,
      69,
      103,
      155,
      142,
      0,
      103,
      242,
      2,
      29,
      164,
      235,
      6,
      249,
      144,
      216
    ])] = t68WxKk1z3K.allDeviceInfo?.deviceModel;
    options.queryParameters[_obfStr(<int>[
      25,
      43,
      203,
      205,
      201,
      115,
      155,
      113,
      215,
      36,
      150,
      26
    ], <int>[
      175,
      81,
      246,
      201,
      29,
      44,
      174,
      234,
      87
    ], <int>[
      148,
      140,
      5,
      104,
      47,
      176,
      119,
      87,
      163,
      57,
      200,
      27,
      134,
      39,
      47,
      136
    ])] = 'ios_${t68WxKk1z3K.allDeviceInfo?.iosInfo?.systemVersion}';
    options.queryParameters[_obfStr(<int>[
      232,
      187,
      75,
      153,
      145,
      243,
      87,
      201,
      197,
      178,
      129,
      189
    ], <int>[
      206,
      206,
      44,
      118
    ], <int>[
      145,
      96,
      81,
      173,
      230,
      10,
      170,
      106,
      109,
      20,
      250,
      157,
      87,
      131,
      125,
      144
    ])] = t68WxKk1z3K.allDeviceInfo?.udid;
    options.queryParameters[_obfStr(<int>[
      96,
      73,
      216,
      60,
      23,
      43,
      22,
      204,
      78,
      10,
      115,
      105
    ], <int>[
      155,
      223,
      59,
      90,
      235,
      167,
      142,
      99
    ], <int>[
      113,
      173,
      213,
      58,
      53,
      18,
      143,
      134,
      148,
      29,
      198,
      106,
      13,
      127,
      142,
      149
    ])] = _obfStr(<int>[
      239,
      17,
      218,
      227,
      13,
      51,
      208,
      191,
      103,
      53,
      51,
      157
    ], <int>[
      53,
      203,
      240,
      130,
      69,
      168,
      199,
      230,
      32,
      219,
      115,
      67,
      83,
      85,
      224,
      73,
      210,
      244,
      50,
      41
    ], <int>[
      240,
      174,
      180,
      120,
      7,
      62,
      150,
      122,
      80,
      170,
      221,
      219,
      238,
      5,
      218,
      108
    ]);

    options.queryParameters[_obfStr(<int>[
      126,
      147,
      66,
      146,
      242,
      52,
      96,
      93,
      122,
      194,
      72,
      41
    ], <int>[
      49,
      66
    ], <int>[
      151,
      70,
      92,
      67,
      180,
      22,
      226,
      29,
      118,
      236,
      14,
      81,
      189,
      161,
      10,
      110
    ])] = DateTime.now().millisecondsSinceEpoch;
    options.queryParameters[_obfStr(<int>[
      128,
      246,
      255,
      176,
      15,
      208,
      28,
      241,
      79,
      107,
      244,
      63
    ], <int>[
      140,
      93
    ], <int>[
      10,
      174,
      221,
      107,
      75,
      235,
      4,
      233,
      27,
      179,
      222,
      199,
      80,
      8,
      84,
      2
    ])] = _obfStr(<int>[
      127,
      66,
      47,
      158,
      161,
      60,
      154,
      249,
      186,
      84,
      76,
      1
    ], <int>[
      190,
      70,
      199,
      132,
      69,
      80,
      173,
      181,
      228,
      178,
      64
    ], <int>[
      118,
      150,
      172,
      23,
      123,
      200,
      139,
      60,
      183,
      167,
      177,
      151,
      144,
      108,
      122,
      6
    ]);
    options.queryParameters[_obfStr(<int>[
      89,
      255,
      232,
      232,
      104,
      190,
      69,
      18,
      41,
      228,
      37,
      171
    ], <int>[
      142,
      69,
      115,
      29,
      197,
      120,
      166
    ], <int>[
      72,
      64,
      210,
      139,
      77,
      113,
      104,
      14,
      13,
      75,
      251,
      170,
      105,
      42,
      164,
      153
    ])] = '';

    // 添加Securitykey头，使用RSA加密AES密钥
    final securityKey = vF6cXTlJoXcb.encryptWithRSA();
    if (securityKey != null) {
      options.headers[_obfStr(<int>[
        109,
        235,
        90,
        231,
        177,
        43,
        9,
        19,
        19,
        79,
        62,
        129
      ], <int>[
        140,
        187,
        224,
        47,
        129,
        28,
        206,
        113,
        205,
        236,
        56
      ], <int>[
        161,
        100,
        239,
        93,
        233,
        211,
        231,
        61,
        99,
        153,
        188,
        205,
        103,
        179,
        156,
        46
      ])] = securityKey;
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _m1dUQoyTCtM();
    }
    super.onError(err, handler);
  }

  void _m1dUQoyTCtM() {
    if (Get.isRegistered<tGzFj3bvSc8k>()) {
      Get.find<tGzFj3bvSc8k>().clearAuth();
    } else {
      _frcCnPC6jsS.remove(tWBQUPs5X7j.authSession);
    }

    Get.offAllNamed(_obfStr(<int>[
      191,
      78,
      94,
      14,
      178,
      164,
      38,
      107,
      74,
      0,
      116,
      69
    ], <int>[
      21,
      172,
      80,
      190,
      151,
      243
    ], <int>[
      111,
      175,
      118,
      80,
      74,
      102,
      162,
      40,
      89,
      139,
      41,
      169,
      33,
      209,
      60,
      176
    ]));
  }
}
