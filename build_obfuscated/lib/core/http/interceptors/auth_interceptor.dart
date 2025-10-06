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

class txSvrqchOHmZ extends Interceptor {
  final tqHDOpcEBrUD _fvk2nDTLIaA = tqHDOpcEBrUD();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final session = tM1PembQ6SFA.to.session;
    final isLoggedIn = tM1PembQ6SFA.to.isLoggedIn;
    if (isLoggedIn) {
      options.queryParameters[_obfStr(<int>[
        65,
        152,
        106,
        194,
        27,
        33,
        143,
        19,
        240,
        160,
        1,
        109
      ], <int>[
        232,
        223,
        47
      ], <int>[
        108,
        104,
        99,
        127,
        221,
        130,
        156,
        232,
        35,
        121,
        212,
        255,
        20,
        71,
        68,
        95
      ])] = session;
      options.queryParameters[_obfStr(<int>[
        56,
        69,
        72,
        128,
        10,
        202,
        225,
        107,
        228,
        247,
        136,
        143
      ], <int>[
        229,
        1,
        185
      ], <int>[
        228,
        118,
        109,
        226,
        102,
        20,
        234,
        133,
        4,
        231,
        165,
        62,
        124,
        120,
        203,
        216
      ])] = tM1PembQ6SFA.to.uid;
      options.queryParameters[_obfStr(<int>[
        1,
        59,
        130,
        212,
        165,
        198,
        114,
        193,
        252,
        162,
        114,
        253
      ], <int>[
        169,
        163
      ], <int>[
        87,
        226,
        120,
        120,
        42,
        149,
        83,
        121,
        251,
        102,
        32,
        60,
        65,
        72,
        37,
        37
      ])] = tM1PembQ6SFA.to.uid;
    }

    options.queryParameters[_obfStr(<int>[
      101,
      192,
      77,
      217,
      196,
      87,
      151,
      142,
      147,
      115,
      39,
      135
    ], <int>[
      64,
      30,
      10,
      34,
      190,
      115,
      156,
      78
    ], <int>[
      56,
      213,
      202,
      143,
      171,
      159,
      175,
      46,
      77,
      41,
      51,
      21,
      69,
      80,
      121,
      200
    ])] = _obfStr(<int>[
      5,
      41,
      238,
      81,
      223,
      148,
      24,
      68,
      131,
      230,
      5,
      47
    ], <int>[
      237,
      32
    ], <int>[
      118,
      185,
      114,
      42,
      24,
      49,
      87,
      215,
      50,
      237,
      67,
      88,
      182,
      166,
      252,
      29
    ]);
    options.queryParameters[_obfStr(<int>[
      255,
      28,
      157,
      66,
      181,
      248,
      26,
      23,
      243,
      2,
      146,
      195
    ], <int>[
      41,
      157,
      141,
      77,
      141,
      27,
      245,
      68
    ], <int>[
      50,
      249,
      119,
      168,
      136,
      107,
      0,
      189,
      139,
      81,
      16,
      123,
      48,
      134,
      171,
      253
    ])] = _obfStr(<int>[
      128,
      119,
      204,
      45,
      177,
      12,
      93,
      26,
      190,
      236,
      162,
      12
    ], <int>[
      164,
      203
    ], <int>[
      198,
      184,
      200,
      232,
      217,
      18,
      146,
      4,
      165,
      99,
      69,
      164,
      106,
      101,
      32,
      206
    ]);
    options.queryParameters[_obfStr(<int>[
      189,
      197,
      231,
      128,
      251,
      226,
      155,
      133,
      179,
      143,
      53,
      169
    ], <int>[
      43,
      211
    ], <int>[
      157,
      184,
      146,
      44,
      15,
      176,
      64,
      118,
      41,
      96,
      65,
      88,
      69,
      139,
      190,
      53
    ])] = _obfStr(<int>[
      21,
      121,
      38,
      0,
      86,
      90,
      145,
      108,
      231,
      3,
      221,
      248
    ], <int>[
      197,
      25,
      249,
      248,
      113,
      48,
      246,
      86,
      111,
      109,
      83,
      208,
      224,
      57,
      204,
      121,
      4,
      245,
      156,
      157,
      98
    ], <int>[
      219,
      56,
      160,
      202,
      106,
      148,
      164,
      59,
      51,
      88,
      10,
      104,
      202,
      253,
      190,
      151
    ]);
    options.queryParameters[_obfStr(<int>[
      179,
      223,
      71,
      59,
      175,
      62,
      143,
      85,
      251,
      23,
      59,
      91
    ], <int>[
      252,
      210,
      172,
      91,
      167,
      187,
      199,
      82
    ], <int>[
      61,
      96,
      54,
      127,
      1,
      5,
      150,
      90,
      222,
      229,
      158,
      93,
      129,
      148,
      38,
      124
    ])] = tRdQJ55qzsjb.allDeviceInfo?.deviceModel;
    options.queryParameters[_obfStr(<int>[
      66,
      72,
      244,
      179,
      250,
      33,
      111,
      78,
      190,
      154,
      167,
      18
    ], <int>[
      42,
      96,
      56,
      45,
      196,
      71,
      145,
      195,
      112
    ], <int>[
      224,
      90,
      59,
      51,
      23,
      190,
      105,
      240,
      207,
      196,
      125,
      239,
      7,
      99,
      222,
      16
    ])] = 'ios_${tRdQJ55qzsjb.allDeviceInfo?.iosInfo?.systemVersion}';
    options.queryParameters[_obfStr(<int>[
      243,
      239,
      174,
      134,
      235,
      60,
      144,
      97,
      120,
      238,
      183,
      253
    ], <int>[
      172,
      198,
      69,
      108
    ], <int>[
      76,
      163,
      226,
      197,
      42,
      8,
      141,
      15,
      226,
      35,
      104,
      23,
      8,
      201,
      169,
      159
    ])] = tRdQJ55qzsjb.allDeviceInfo?.udid;
    options.queryParameters[_obfStr(<int>[
      68,
      143,
      156,
      249,
      234,
      145,
      46,
      32,
      180,
      155,
      68,
      73
    ], <int>[
      166,
      246,
      156,
      227,
      243,
      23,
      166,
      209
    ], <int>[
      19,
      253,
      220,
      241,
      73,
      41,
      46,
      106,
      36,
      24,
      0,
      38,
      20,
      34,
      113,
      208
    ])] = _obfStr(<int>[
      101,
      128,
      192,
      84,
      227,
      49,
      153,
      22,
      238,
      138,
      209,
      73
    ], <int>[
      35,
      73,
      16,
      98,
      213,
      117,
      149,
      66,
      8,
      161,
      240,
      232,
      40,
      70,
      94,
      106,
      127,
      76,
      79,
      149
    ], <int>[
      79,
      252,
      57,
      242,
      232,
      98,
      238,
      142,
      39,
      90,
      224,
      191,
      139,
      174,
      27,
      126
    ]);

    options.queryParameters[_obfStr(<int>[
      158,
      30,
      209,
      186,
      152,
      173,
      122,
      3,
      37,
      229,
      98,
      29
    ], <int>[
      82,
      38
    ], <int>[
      43,
      60,
      41,
      153,
      112,
      78,
      79,
      126,
      165,
      220,
      247,
      235,
      246,
      46,
      28,
      159
    ])] = DateTime.now().millisecondsSinceEpoch;
    options.queryParameters[_obfStr(<int>[
      151,
      52,
      85,
      219,
      117,
      119,
      229,
      244,
      101,
      145,
      115,
      217
    ], <int>[
      118,
      66
    ], <int>[
      87,
      100,
      64,
      12,
      194,
      151,
      89,
      252,
      18,
      23,
      86,
      37,
      178,
      100,
      178,
      239
    ])] = _obfStr(<int>[
      40,
      135,
      188,
      209,
      166,
      239,
      178,
      47,
      153,
      189,
      189,
      131
    ], <int>[
      57,
      17,
      166,
      229,
      239,
      122,
      172,
      239,
      1,
      171,
      208
    ], <int>[
      215,
      228,
      33,
      125,
      194,
      78,
      66,
      180,
      20,
      138,
      91,
      248,
      30,
      237,
      25,
      112
    ]);
    options.queryParameters[_obfStr(<int>[
      116,
      99,
      94,
      16,
      102,
      127,
      115,
      215,
      206,
      143,
      183,
      41
    ], <int>[
      221,
      216,
      147,
      225,
      103,
      214,
      165
    ], <int>[
      231,
      84,
      130,
      105,
      247,
      226,
      210,
      161,
      118,
      214,
      182,
      172,
      92,
      134,
      8,
      7
    ])] = '';

    // 添加Securitykey头，使用RSA加密AES密钥
    final securityKey = viwoQRvcpgc.encryptWithRSA();
    if (securityKey != null) {
      options.headers[_obfStr(<int>[
        216,
        78,
        187,
        230,
        144,
        210,
        225,
        242,
        25,
        239,
        15,
        207
      ], <int>[
        155,
        145,
        152,
        137,
        148,
        66,
        46,
        70,
        64,
        168,
        117
      ], <int>[
        196,
        167,
        10,
        75,
        57,
        217,
        79,
        95,
        220,
        159,
        90,
        117,
        77,
        3,
        221,
        249
      ])] = securityKey;
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _m17zrnLGJEU();
    }
    super.onError(err, handler);
  }

  void _m17zrnLGJEU() {
    if (Get.isRegistered<tM1PembQ6SFA>()) {
      Get.find<tM1PembQ6SFA>().clearAuth();
    } else {
      _fvk2nDTLIaA.remove(tqnIo2C5JLy.authSession);
    }

    Get.offAllNamed(_obfStr(<int>[
      107,
      74,
      240,
      69,
      127,
      34,
      92,
      97,
      240,
      116,
      37,
      128
    ], <int>[
      154,
      217,
      21,
      14,
      194,
      39
    ], <int>[
      13,
      137,
      214,
      235,
      184,
      241,
      202,
      1,
      86,
      226,
      190,
      197,
      25,
      198,
      221,
      126
    ]));
  }
}
