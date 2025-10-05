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

class t4VCLKbLdo5c extends Interceptor {
  final tAfhtPb2fPeM _fI3fhFLsJ8K = tAfhtPb2fPeM();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final session = tBx8KGbOZXjG.to.session;
    final isLoggedIn = tBx8KGbOZXjG.to.isLoggedIn;
    if (isLoggedIn) {
      options.queryParameters[_obfStr(<int>[
        223,
        226,
        139,
        109,
        54,
        7,
        226,
        214,
        182,
        160,
        143,
        173
      ], <int>[
        41,
        242,
        178
      ], <int>[
        223,
        58,
        25,
        165,
        91,
        244,
        112,
        179,
        24,
        51,
        6,
        47,
        148,
        115,
        234,
        103
      ])] = session;
      options.queryParameters[_obfStr(<int>[
        190,
        233,
        21,
        109,
        232,
        27,
        62,
        147,
        158,
        246,
        173,
        141
      ], <int>[
        216,
        45,
        5
      ], <int>[
        121,
        60,
        123,
        129,
        9,
        39,
        48,
        230,
        133,
        167,
        108,
        178,
        60,
        0,
        150,
        135
      ])] = tBx8KGbOZXjG.to.uid;
      options.queryParameters[_obfStr(<int>[
        135,
        55,
        193,
        30,
        233,
        229,
        46,
        61,
        53,
        65,
        62,
        156
      ], <int>[
        138,
        7
      ], <int>[
        3,
        35,
        44,
        154,
        126,
        234,
        112,
        54,
        200,
        84,
        231,
        222,
        243,
        91,
        169,
        163
      ])] = tBx8KGbOZXjG.to.uid;
    }

    options.queryParameters[_obfStr(<int>[
      153,
      9,
      250,
      204,
      124,
      249,
      161,
      74,
      52,
      212,
      204,
      53
    ], <int>[
      171,
      226,
      233,
      17,
      105,
      57,
      157,
      46
    ], <int>[
      77,
      146,
      9,
      210,
      74,
      5,
      59,
      79,
      65,
      52,
      102,
      248,
      249,
      214,
      206,
      84
    ])] = _obfStr(<int>[
      10,
      196,
      152,
      206,
      179,
      8,
      190,
      112,
      247,
      132,
      181,
      249
    ], <int>[
      231,
      16
    ], <int>[
      43,
      222,
      56,
      163,
      154,
      149,
      83,
      66,
      78,
      169,
      245,
      169,
      199,
      56,
      224,
      164
    ]);
    options.queryParameters[_obfStr(<int>[
      58,
      248,
      69,
      250,
      108,
      32,
      171,
      151,
      27,
      167,
      4,
      123
    ], <int>[
      10,
      248,
      12,
      1,
      5,
      17,
      26,
      25
    ], <int>[
      67,
      35,
      132,
      179,
      6,
      166,
      6,
      160,
      148,
      169,
      170,
      216,
      12,
      182,
      83,
      92
    ])] = _obfStr(<int>[
      53,
      215,
      217,
      155,
      146,
      7,
      60,
      212,
      218,
      45,
      61,
      226
    ], <int>[
      244,
      24
    ], <int>[
      219,
      194,
      161,
      201,
      196,
      69,
      169,
      60,
      78,
      114,
      242,
      34,
      47,
      133,
      55,
      96
    ]);
    options.queryParameters[_obfStr(<int>[
      157,
      177,
      225,
      8,
      188,
      242,
      200,
      255,
      32,
      174,
      13,
      90
    ], <int>[
      177,
      235
    ], <int>[
      87,
      45,
      8,
      231,
      153,
      149,
      252,
      192,
      226,
      65,
      21,
      183,
      44,
      194,
      145,
      117
    ])] = _obfStr(<int>[
      11,
      21,
      173,
      151,
      57,
      161,
      166,
      168,
      168,
      216,
      1,
      176
    ], <int>[
      98,
      191,
      63,
      95,
      170,
      68,
      164,
      63,
      71,
      185,
      178,
      92,
      73,
      226,
      234,
      221,
      97,
      198,
      223,
      22,
      53
    ], <int>[
      198,
      223,
      177,
      139,
      65,
      17,
      139,
      198,
      200,
      84,
      217,
      129,
      240,
      98,
      189,
      231
    ]);
    options.queryParameters[_obfStr(<int>[
      222,
      21,
      204,
      157,
      215,
      86,
      122,
      68,
      236,
      39,
      46,
      209
    ], <int>[
      171,
      114,
      36,
      66,
      218,
      112,
      93,
      230
    ], <int>[
      89,
      218,
      225,
      157,
      153,
      171,
      51,
      119,
      128,
      69,
      70,
      46,
      241,
      45,
      107,
      169
    ])] = tCibgebdRx5cb.allDeviceInfo?.deviceModel;
    options.queryParameters[_obfStr(<int>[
      243,
      45,
      59,
      21,
      237,
      250,
      2,
      174,
      245,
      243,
      119,
      34
    ], <int>[
      208,
      184,
      145,
      80,
      243,
      121,
      229,
      39,
      118
    ], <int>[
      58,
      245,
      208,
      244,
      173,
      54,
      97,
      55,
      67,
      177,
      172,
      52,
      111,
      236,
      159,
      246
    ])] = 'ios_${tCibgebdRx5cb.allDeviceInfo?.iosInfo?.systemVersion}';
    options.queryParameters[_obfStr(<int>[
      146,
      126,
      50,
      59,
      98,
      3,
      176,
      240,
      172,
      31,
      114,
      65
    ], <int>[
      171,
      220,
      31,
      218
    ], <int>[
      31,
      141,
      209,
      214,
      21,
      174,
      98,
      110,
      138,
      129,
      205,
      163,
      187,
      81,
      10,
      44
    ])] = tCibgebdRx5cb.allDeviceInfo?.udid;
    options.queryParameters[_obfStr(<int>[
      132,
      108,
      111,
      11,
      133,
      54,
      63,
      110,
      39,
      155,
      62,
      76
    ], <int>[
      158,
      28,
      185,
      35,
      248,
      55,
      57,
      192
    ], <int>[
      196,
      68,
      124,
      175,
      212,
      197,
      179,
      238,
      49,
      98,
      236,
      232,
      215,
      215,
      189,
      114
    ])] = _obfStr(<int>[
      75,
      164,
      11,
      193,
      97,
      96,
      184,
      95,
      111,
      42,
      65,
      68
    ], <int>[
      153,
      192,
      121,
      246,
      101,
      123,
      195,
      140,
      98,
      45,
      154,
      127,
      133,
      25,
      190,
      228,
      157,
      99,
      198,
      252
    ], <int>[
      114,
      29,
      189,
      150,
      233,
      110,
      222,
      28,
      167,
      109,
      243,
      107,
      38,
      93,
      251,
      26
    ]);

    options.queryParameters[_obfStr(<int>[
      147,
      69,
      207,
      10,
      191,
      207,
      20,
      100,
      220,
      160,
      142,
      112
    ], <int>[
      186,
      219
    ], <int>[
      187,
      162,
      214,
      148,
      133,
      169,
      59,
      233,
      234,
      234,
      41,
      104,
      19,
      164,
      43,
      136
    ])] = DateTime.now().millisecondsSinceEpoch;
    options.queryParameters[_obfStr(<int>[
      59,
      54,
      58,
      100,
      139,
      238,
      152,
      128,
      54,
      19,
      184,
      37
    ], <int>[
      75,
      18
    ], <int>[
      12,
      197,
      118,
      81,
      1,
      66,
      225,
      27,
      3,
      12,
      144,
      152,
      208,
      99,
      194,
      99
    ])] = _obfStr(<int>[
      191,
      219,
      109,
      176,
      246,
      213,
      104,
      70,
      238,
      189,
      83,
      45
    ], <int>[
      196,
      44,
      205,
      228,
      31,
      195,
      105,
      146,
      162,
      4,
      159
    ], <int>[
      28,
      156,
      4,
      254,
      32,
      180,
      106,
      11,
      87,
      114,
      144,
      207,
      174,
      155,
      208,
      221
    ]);
    options.queryParameters[_obfStr(<int>[
      213,
      210,
      116,
      69,
      20,
      194,
      18,
      219,
      144,
      56,
      208,
      179
    ], <int>[
      116,
      176,
      143,
      173,
      18,
      119,
      250
    ], <int>[
      176,
      49,
      132,
      38,
      166,
      245,
      138,
      252,
      103,
      192,
      60,
      254,
      23,
      91,
      129,
      116
    ])] = '';

    // 添加Securitykey头，使用RSA加密AES密钥
    final securityKey = vZCcvZxc7R1.encryptWithRSA();
    if (securityKey != null) {
      options.headers[_obfStr(<int>[
        123,
        199,
        126,
        191,
        77,
        158,
        213,
        238,
        173,
        151,
        178,
        252
      ], <int>[
        144,
        38,
        15,
        143,
        79,
        79,
        141,
        152,
        79,
        227,
        26
      ], <int>[
        200,
        7,
        7,
        144,
        23,
        177,
        9,
        201,
        245,
        218,
        45,
        179,
        45,
        200,
        216,
        49
      ])] = securityKey;
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _mHXczWJjagu();
    }
    super.onError(err, handler);
  }

  void _mHXczWJjagu() {
    if (Get.isRegistered<tBx8KGbOZXjG>()) {
      Get.find<tBx8KGbOZXjG>().clearAuth();
    } else {
      _fI3fhFLsJ8K.remove(toSJHbbxMjAu.authSession);
    }

    Get.offAllNamed(_obfStr(<int>[
      185,
      35,
      141,
      172,
      10,
      143,
      195,
      226,
      215,
      92,
      18,
      111
    ], <int>[
      112,
      198,
      67,
      120,
      97,
      36
    ], <int>[
      144,
      9,
      195,
      52,
      138,
      161,
      115,
      86,
      237,
      7,
      227,
      116,
      111,
      239,
      18,
      194
    ]));
  }
}
