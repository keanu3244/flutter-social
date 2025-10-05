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

class tNUMuxbKhx3G extends Interceptor {
  final tNZ1y4b8xraI _fAIsDS7Ky1c = tNZ1y4b8xraI();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final session = tL4btwbgMsml.to.session;
    final isLoggedIn = tL4btwbgMsml.to.isLoggedIn;
    if (isLoggedIn) {
      options.queryParameters[_obfStr(<int>[
        4,
        85,
        35,
        73,
        236,
        150,
        159,
        74,
        48,
        33,
        219,
        0
      ], <int>[
        152,
        105,
        24
      ], <int>[
        130,
        199,
        193,
        39,
        242,
        33,
        152,
        133,
        131,
        5,
        223,
        190,
        155,
        49,
        218,
        88
      ])] = session;
      options.queryParameters[_obfStr(<int>[
        104,
        239,
        61,
        223,
        21,
        127,
        74,
        174,
        17,
        58,
        75,
        49
      ], <int>[
        176,
        2,
        102
      ], <int>[
        153,
        130,
        208,
        145,
        19,
        196,
        206,
        62,
        13,
        255,
        235,
        64,
        213,
        178,
        8,
        230
      ])] = tL4btwbgMsml.to.uid;
      options.queryParameters[_obfStr(<int>[
        221,
        104,
        226,
        57,
        28,
        196,
        141,
        250,
        200,
        74,
        233,
        238
      ], <int>[
        159,
        183
      ], <int>[
        187,
        186,
        180,
        137,
        176,
        155,
        166,
        143,
        176,
        166,
        180,
        145,
        206,
        57,
        198,
        64
      ])] = tL4btwbgMsml.to.uid;
    }

    options.queryParameters[_obfStr(<int>[
      145,
      168,
      217,
      37,
      41,
      202,
      95,
      0,
      250,
      18,
      39,
      200
    ], <int>[
      228,
      151,
      116,
      228,
      169,
      155,
      208,
      112
    ], <int>[
      11,
      96,
      107,
      243,
      108,
      138,
      249,
      216,
      63,
      147,
      167,
      146,
      207,
      202,
      212,
      53
    ])] = _obfStr(<int>[
      186,
      4,
      15,
      175,
      158,
      57,
      253,
      70,
      100,
      53,
      41,
      164
    ], <int>[
      84,
      113
    ], <int>[
      39,
      102,
      87,
      227,
      38,
      176,
      233,
      137,
      248,
      18,
      63,
      84,
      215,
      200,
      16,
      165
    ]);
    options.queryParameters[_obfStr(<int>[
      17,
      206,
      92,
      56,
      124,
      155,
      190,
      75,
      203,
      252,
      194,
      118
    ], <int>[
      100,
      220,
      39,
      213,
      204,
      238,
      118,
      61
    ], <int>[
      100,
      53,
      88,
      253,
      210,
      120,
      230,
      58,
      225,
      33,
      121,
      43,
      16,
      149,
      165,
      191
    ])] = _obfStr(<int>[
      183,
      80,
      185,
      254,
      49,
      38,
      208,
      222,
      89,
      53,
      171,
      95
    ], <int>[
      184,
      253
    ], <int>[
      0,
      119,
      61,
      224,
      208,
      129,
      132,
      195,
      135,
      39,
      180,
      249,
      65,
      88,
      13,
      103
    ]);
    options.queryParameters[_obfStr(<int>[
      214,
      147,
      219,
      115,
      195,
      26,
      52,
      124,
      42,
      172,
      201,
      38
    ], <int>[
      250,
      175
    ], <int>[
      215,
      88,
      7,
      17,
      216,
      60,
      218,
      121,
      63,
      123,
      99,
      94,
      90,
      52,
      145,
      8
    ])] = _obfStr(<int>[
      81,
      84,
      254,
      17,
      5,
      103,
      20,
      125,
      194,
      221,
      138,
      137
    ], <int>[
      35,
      198,
      148,
      243,
      92,
      7,
      210,
      46,
      120,
      165,
      211,
      226,
      66,
      163,
      40,
      40,
      227,
      121,
      159,
      203,
      36
    ], <int>[
      97,
      82,
      48,
      55,
      239,
      212,
      35,
      84,
      79,
      125,
      15,
      101,
      45,
      202,
      68,
      94
    ]);
    options.queryParameters[_obfStr(<int>[
      10,
      168,
      140,
      106,
      34,
      43,
      17,
      35,
      198,
      136,
      175,
      152
    ], <int>[
      40,
      217,
      207,
      209,
      12,
      195,
      129,
      68
    ], <int>[
      93,
      66,
      201,
      139,
      255,
      230,
      108,
      66,
      7,
      32,
      74,
      72,
      174,
      222,
      109,
      54
    ])] = t18R1jbOQRX.allDeviceInfo?.deviceModel;
    options.queryParameters[_obfStr(<int>[
      34,
      59,
      123,
      151,
      120,
      52,
      22,
      160,
      60,
      42,
      38,
      157
    ], <int>[
      96,
      98,
      43,
      205,
      35,
      59,
      216,
      168,
      196
    ], <int>[
      164,
      191,
      176,
      144,
      172,
      28,
      249,
      235,
      175,
      145,
      2,
      101,
      23,
      161,
      97,
      147
    ])] = 'ios_${t18R1jbOQRX.allDeviceInfo?.iosInfo?.systemVersion}';
    options.queryParameters[_obfStr(<int>[
      120,
      73,
      132,
      51,
      20,
      139,
      242,
      48,
      187,
      147,
      189,
      4
    ], <int>[
      25,
      22,
      124,
      119
    ], <int>[
      252,
      61,
      46,
      49,
      117,
      11,
      181,
      227,
      82,
      84,
      80,
      72,
      143,
      23,
      122,
      61
    ])] = t18R1jbOQRX.allDeviceInfo?.udid;
    options.queryParameters[_obfStr(<int>[
      235,
      190,
      11,
      237,
      1,
      130,
      131,
      224,
      189,
      38,
      148,
      231
    ], <int>[
      70,
      130,
      223,
      246,
      169,
      21,
      139,
      71
    ], <int>[
      149,
      139,
      45,
      66,
      250,
      142,
      24,
      82,
      119,
      55,
      131,
      15,
      201,
      140,
      43,
      74
    ])] = _obfStr(<int>[
      213,
      209,
      239,
      230,
      7,
      245,
      155,
      233,
      118,
      151,
      99,
      152
    ], <int>[
      139,
      119,
      205,
      43,
      8,
      69,
      141,
      63,
      204,
      254,
      20,
      67,
      57,
      185,
      64,
      107,
      138,
      201,
      222,
      24
    ], <int>[
      178,
      149,
      73,
      214,
      51,
      51,
      241,
      141,
      96,
      2,
      136,
      164,
      241,
      0,
      212,
      220
    ]);

    options.queryParameters[_obfStr(<int>[
      241,
      78,
      93,
      10,
      51,
      151,
      255,
      222,
      101,
      9,
      101,
      214
    ], <int>[
      183,
      44
    ], <int>[
      43,
      206,
      23,
      49,
      217,
      1,
      102,
      214,
      41,
      100,
      9,
      37,
      91,
      11,
      0,
      172
    ])] = DateTime.now().millisecondsSinceEpoch;
    options.queryParameters[_obfStr(<int>[
      172,
      230,
      42,
      29,
      218,
      173,
      183,
      71,
      83,
      234,
      1,
      25
    ], <int>[
      250,
      144
    ], <int>[
      5,
      147,
      55,
      125,
      221,
      12,
      111,
      97,
      75,
      38,
      158,
      163,
      233,
      7,
      174,
      131
    ])] = _obfStr(<int>[
      132,
      5,
      44,
      8,
      118,
      117,
      141,
      218,
      129,
      125,
      228,
      65
    ], <int>[
      9,
      56,
      5,
      156,
      1,
      131,
      35,
      201,
      117,
      231,
      232
    ], <int>[
      16,
      111,
      18,
      4,
      58,
      201,
      75,
      146,
      160,
      39,
      160,
      84,
      191,
      59,
      95,
      8
    ]);
    options.queryParameters[_obfStr(<int>[
      169,
      39,
      59,
      171,
      202,
      53,
      70,
      220,
      120,
      204,
      160,
      99
    ], <int>[
      108,
      242,
      167,
      235,
      42,
      20,
      48
    ], <int>[
      24,
      148,
      24,
      185,
      100,
      216,
      106,
      84,
      251,
      95,
      12,
      170,
      109,
      93,
      168,
      207
    ])] = '';

    // 添加Securitykey头，使用RSA加密AES密钥
    final securityKey = vAaZAAlurxI.encryptWithRSA();
    if (securityKey != null) {
      options.headers[_obfStr(<int>[
        73,
        231,
        146,
        236,
        236,
        170,
        225,
        75,
        78,
        92,
        67,
        242
      ], <int>[
        73,
        180,
        227,
        244,
        176,
        24,
        114,
        157,
        34,
        150,
        55
      ], <int>[
        69,
        165,
        114,
        38,
        153,
        196,
        165,
        142,
        133,
        159,
        206,
        203,
        154,
        168,
        221,
        192
      ])] = securityKey;
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _mcJL07x5oDM();
    }
    super.onError(err, handler);
  }

  void _mcJL07x5oDM() {
    if (Get.isRegistered<tL4btwbgMsml>()) {
      Get.find<tL4btwbgMsml>().clearAuth();
    } else {
      _fAIsDS7Ky1c.remove(tCs6ozaUm2k.authSession);
    }

    Get.offAllNamed(_obfStr(<int>[
      71,
      105,
      202,
      50,
      121,
      149,
      63,
      38,
      103,
      199,
      115,
      185
    ], <int>[
      21,
      100,
      34,
      21,
      193,
      242
    ], <int>[
      42,
      205,
      236,
      21,
      3,
      34,
      139,
      225,
      95,
      59,
      214,
      20,
      27,
      165,
      164,
      60
    ]));
  }
}
