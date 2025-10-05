import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';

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

class tX3HEbbcJZQx implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  tX3HEbbcJZQx({required this.message, this.code, this.statusCode});

  @override
  String toString() => message;
}

class thTr56hlrIE extends tX3HEbbcJZQx {
  thTr56hlrIE({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class teo4bgcVVBbB extends tX3HEbbcJZQx {
  teo4bgcVVBbB({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class tJsWTub9Dgx5 extends tX3HEbbcJZQx {
  tJsWTub9Dgx5({String? message})
      : super(
            message: message ?? t6OiTSG7jKr.unauthorized.tr,
            code: _obfStr(<int>[
              232,
              241,
              83,
              248,
              5,
              192,
              55,
              219,
              233,
              100,
              40,
              12
            ], <int>[
              185,
              174,
              121,
              149,
              170,
              99,
              195,
              251,
              14,
              238,
              105,
              6
            ], <int>[
              105,
              89,
              181,
              115,
              249,
              87,
              86,
              244,
              1,
              242,
              96,
              242,
              14,
              250,
              33,
              155
            ]),
            statusCode: 401);
}

class t1GfdbcWkTFJ extends tX3HEbbcJZQx {
  t1GfdbcWkTFJ({String? message})
      : super(
            message: message ?? t6OiTSG7jKr.forbidden.tr,
            code: _obfStr(<int>[
              10,
              134,
              254,
              243,
              124,
              145,
              144,
              188,
              48,
              203,
              28,
              24
            ], <int>[
              178,
              31,
              142,
              189,
              101,
              49,
              210,
              134,
              33
            ], <int>[
              168,
              13,
              88,
              238,
              225,
              206,
              39,
              243,
              91,
              28,
              51,
              182,
              30,
              101,
              34,
              11
            ]),
            statusCode: 403);
}

class tlgKHU7zMKZ extends tX3HEbbcJZQx {
  tlgKHU7zMKZ({String? message})
      : super(
            message: message ?? t6OiTSG7jKr.notFound.tr,
            code: _obfStr(<int>[
              21,
              146,
              19,
              53,
              2,
              178,
              221,
              20,
              89,
              155,
              49,
              81
            ], <int>[
              233,
              70,
              231,
              239,
              18,
              128,
              78,
              178,
              195
            ], <int>[
              17,
              90,
              73,
              131,
              218,
              87,
              107,
              123,
              236,
              255,
              151,
              54,
              202,
              129,
              235,
              108
            ]),
            statusCode: 404);
}

class t8joOGbRREjeb {
  static tX3HEbbcJZQx handleError(dynamic pLxTl8bECnFw) {
    if (pLxTl8bECnFw is DioError) {
      return _mCN29K3YRl(pLxTl8bECnFw);
    }

    if (pLxTl8bECnFw is tX3HEbbcJZQx) {
      return pLxTl8bECnFw;
    }

    return tX3HEbbcJZQx(message: pLxTl8bECnFw.toString());
  }

  static tX3HEbbcJZQx _mCN29K3YRl(DioError p8fGxpbNBfKY) {
    switch (p8fGxpbNBfKY.type) {
      case DioErrorType.connectionTimeout:
        return thTr56hlrIE(
            message: t6OiTSG7jKr.httpConnectTimeout.tr,
            code: _obfStr(<int>[
              139,
              248,
              86,
              211,
              147,
              90,
              178,
              174,
              17,
              118,
              170,
              225
            ], <int>[
              173,
              140,
              240,
              67,
              100,
              12,
              184
            ], <int>[
              182,
              156,
              143,
              146,
              212,
              38,
              11,
              46,
              162,
              90,
              105,
              132,
              229,
              111,
              179,
              146
            ]));
      case DioErrorType.sendTimeout:
        return thTr56hlrIE(
            message: t6OiTSG7jKr.httpSendTimeout.tr,
            code: _obfStr(<int>[
              98,
              226,
              117,
              61,
              20,
              65,
              49,
              102,
              64,
              37,
              165,
              210
            ], <int>[
              117,
              208,
              83,
              40,
              169,
              39,
              75
            ], <int>[
              139,
              234,
              127,
              112,
              37,
              143,
              211,
              37,
              39,
              123,
              220,
              220,
              44,
              222,
              245,
              128
            ]));
      case DioErrorType.receiveTimeout:
        return thTr56hlrIE(
            message: t6OiTSG7jKr.httpReceiveTimeout.tr,
            code: _obfStr(<int>[
              185,
              21,
              113,
              23,
              167,
              107,
              232,
              140,
              60,
              213,
              66,
              145
            ], <int>[
              9,
              102,
              95,
              12,
              241,
              170,
              180
            ], <int>[
              233,
              112,
              0,
              26,
              167,
              253,
              248,
              10,
              31,
              1,
              144,
              61,
              130,
              147,
              42,
              104
            ]));

      case DioErrorType.unknown:
        return thTr56hlrIE(
            message: t6OiTSG7jKr.networkError.tr,
            code: _obfStr(<int>[
              7,
              173,
              4,
              76,
              129,
              217,
              188,
              112,
              24,
              230,
              180,
              165
            ], <int>[
              13,
              26,
              30,
              203,
              38,
              214,
              5,
              26,
              169,
              39,
              120,
              63,
              143
            ], <int>[
              119,
              26,
              104,
              222,
              153,
              156,
              154,
              234,
              209,
              196,
              97,
              4,
              240,
              4,
              63,
              23
            ]));

      case DioErrorType.cancel:
        return thTr56hlrIE(
            message: t6OiTSG7jKr.httpCancel.tr,
            code: _obfStr(<int>[
              226,
              168,
              81,
              30,
              157,
              226,
              244,
              164,
              243,
              16,
              19,
              165
            ], <int>[
              53,
              220,
              195,
              156,
              134,
              251,
              201,
              62,
              134
            ], <int>[
              244,
              51,
              103,
              89,
              247,
              149,
              161,
              23,
              240,
              225,
              197,
              22,
              200,
              57,
              137,
              204
            ]));

      case DioErrorType.badResponse:
        return _mOdth3bsbE2p(p8fGxpbNBfKY);

      default:
        return tX3HEbbcJZQx(message: t6OiTSG7jKr.systemError.tr);
    }
  }

  static tX3HEbbcJZQx _mOdth3bsbE2p(DioError pcORiO9Df9p) {
    final lu7iiU4k2bo = pcORiO9Df9p.response?.statusCode;
    final lITxjBfg1mfb = _mqiI3kbtMjmv(pcORiO9Df9p.response?.data);

    switch (lu7iiU4k2bo) {
      case 400:
        return teo4bgcVVBbB(
            message: lITxjBfg1mfb ?? t6OiTSG7jKr.requestFailed.tr,
            statusCode: lu7iiU4k2bo);

      case 401:
        return tJsWTub9Dgx5(message: lITxjBfg1mfb);

      case 403:
        return t1GfdbcWkTFJ(message: lITxjBfg1mfb);

      case 404:
        return tlgKHU7zMKZ(message: lITxjBfg1mfb);

      case 422:
        return teo4bgcVVBbB(
            message: lITxjBfg1mfb ?? t6OiTSG7jKr.requestFailed.tr,
            statusCode: lu7iiU4k2bo);

      case 500:
      case 502:
      case 503:
      case 504:
        return teo4bgcVVBbB(
            message: lITxjBfg1mfb ?? t6OiTSG7jKr.internalServerError.tr,
            statusCode: lu7iiU4k2bo);

      default:
        return teo4bgcVVBbB(
            message: lITxjBfg1mfb ?? t6OiTSG7jKr.systemError.tr,
            statusCode: lu7iiU4k2bo);
    }
  }

  static String? _mqiI3kbtMjmv(dynamic pkORnudzlSK) {
    if (pkORnudzlSK == null) return null;

    if (pkORnudzlSK is Map<String, dynamic>) {
      return pkORnudzlSK[_obfStr(<int>[
            82,
            122,
            176,
            113,
            249,
            253,
            83,
            33,
            77,
            184,
            166,
            14
          ], <int>[
            65,
            59,
            10,
            34,
            235,
            71,
            130
          ], <int>[
            73,
            78,
            245,
            233,
            45,
            83,
            24,
            27,
            93,
            104,
            224,
            91,
            139,
            193,
            91,
            112
          ])] ??
          pkORnudzlSK[_obfStr(<int>[
            220,
            207,
            177,
            15,
            100,
            251,
            40,
            78,
            150,
            67,
            159,
            76
          ], <int>[
            143,
            13,
            211,
            77,
            69
          ], <int>[
            95,
            225,
            37,
            96,
            151,
            238,
            62,
            136,
            148,
            209,
            107,
            144,
            155,
            6,
            189,
            47
          ])] ??
          pkORnudzlSK[_obfStr(<int>[
            81,
            235,
            175,
            233,
            251,
            246,
            188,
            34,
            80,
            25,
            92,
            187
          ], <int>[
            223,
            69,
            255
          ], <int>[
            0,
            116,
            54,
            185,
            105,
            144,
            61,
            8,
            144,
            156,
            255,
            78,
            72,
            144,
            214,
            104
          ])];
    }

    if (pkORnudzlSK is String) {
      return pkORnudzlSK;
    }

    return null;
  }
}
