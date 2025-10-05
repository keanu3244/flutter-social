import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';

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

class tk5wtWtVf4S implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  tk5wtWtVf4S({required this.message, this.code, this.statusCode});

  @override
  String toString() => message;
}

class tEnJRBoF2zs extends tk5wtWtVf4S {
  tEnJRBoF2zs({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class tyEgUecYLByj extends tk5wtWtVf4S {
  tyEgUecYLByj({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class thTd9Hbktzhs extends tk5wtWtVf4S {
  thTd9Hbktzhs({String? message})
      : super(
            message: message ?? tfuIwebYMTlw.unauthorized.tr,
            code: _obfStr(<int>[
              239,
              69,
              12,
              22,
              31,
              53,
              17,
              241,
              0,
              74,
              169,
              206
            ], <int>[
              36,
              92,
              238,
              232,
              197,
              206,
              151,
              140,
              237,
              132,
              156,
              175
            ], <int>[
              47,
              189,
              136,
              129,
              89,
              118,
              238,
              56,
              31,
              101,
              0,
              0,
              142,
              58,
              123,
              75
            ]),
            statusCode: 401);
}

class t75VV1bsmL0db extends tk5wtWtVf4S {
  t75VV1bsmL0db({String? message})
      : super(
            message: message ?? tfuIwebYMTlw.forbidden.tr,
            code: _obfStr(<int>[
              255,
              69,
              14,
              194,
              171,
              47,
              15,
              67,
              180,
              179,
              70,
              250
            ], <int>[
              250,
              198,
              214,
              61,
              129,
              146,
              158,
              238,
              0
            ], <int>[
              30,
              80,
              88,
              105,
              70,
              5,
              9,
              12,
              136,
              216,
              58,
              75,
              223,
              144,
              78,
              121
            ]),
            statusCode: 403);
}

class tYIjXebegeRx extends tk5wtWtVf4S {
  tYIjXebegeRx({String? message})
      : super(
            message: message ?? tfuIwebYMTlw.notFound.tr,
            code: _obfStr(<int>[
              249,
              98,
              213,
              97,
              115,
              58,
              178,
              79,
              90,
              7,
              21,
              47
            ], <int>[
              243,
              59,
              167,
              236,
              63,
              207,
              37,
              60,
              24
            ], <int>[
              0,
              53,
              46,
              233,
              147,
              124,
              250,
              136,
              217,
              170,
              162,
              201,
              124,
              237,
              27,
              229
            ]),
            statusCode: 404);
}

class tVcVjdcOOt6jb {
  static tk5wtWtVf4S handleError(dynamic pQYsTacPzyAn) {
    if (pQYsTacPzyAn is DioError) {
      return _mdVqqFWqjjS(pQYsTacPzyAn);
    }

    if (pQYsTacPzyAn is tk5wtWtVf4S) {
      return pQYsTacPzyAn;
    }

    return tk5wtWtVf4S(message: pQYsTacPzyAn.toString());
  }

  static tk5wtWtVf4S _mdVqqFWqjjS(DioError pk4zSVbqsKyb) {
    switch (pk4zSVbqsKyb.type) {
      case DioErrorType.connectionTimeout:
        return tEnJRBoF2zs(
            message: tfuIwebYMTlw.httpConnectTimeout.tr,
            code: _obfStr(<int>[
              215,
              70,
              189,
              104,
              208,
              167,
              32,
              7,
              82,
              16,
              8,
              136
            ], <int>[
              216,
              57,
              106,
              244,
              32,
              125,
              169
            ], <int>[
              100,
              46,
              5,
              144,
              191,
              124,
              97,
              178,
              248,
              101,
              90,
              169,
              184,
              13,
              229,
              125
            ]));
      case DioErrorType.sendTimeout:
        return tEnJRBoF2zs(
            message: tfuIwebYMTlw.httpSendTimeout.tr,
            code: _obfStr(<int>[
              224,
              173,
              86,
              70,
              208,
              169,
              255,
              16,
              72,
              154,
              153,
              120
            ], <int>[
              214,
              132,
              26,
              35,
              63,
              34,
              251
            ], <int>[
              16,
              130,
              84,
              233,
              41,
              63,
              75,
              244,
              82,
              229,
              138,
              134,
              246,
              94,
              8,
              175
            ]));
      case DioErrorType.receiveTimeout:
        return tEnJRBoF2zs(
            message: tfuIwebYMTlw.httpReceiveTimeout.tr,
            code: _obfStr(<int>[
              45,
              168,
              227,
              28,
              86,
              233,
              98,
              18,
              218,
              79,
              125,
              17
            ], <int>[
              22,
              72,
              43,
              158,
              244,
              26,
              35
            ], <int>[
              120,
              163,
              51,
              125,
              154,
              217,
              13,
              137,
              75,
              254,
              21,
              107,
              240,
              15,
              177,
              58
            ]));

      case DioErrorType.unknown:
        return tEnJRBoF2zs(
            message: tfuIwebYMTlw.networkError.tr,
            code: _obfStr(<int>[
              123,
              88,
              238,
              58,
              56,
              81,
              98,
              84,
              204,
              229,
              134,
              157
            ], <int>[
              192,
              35,
              73,
              2,
              142,
              243,
              38,
              94,
              183,
              149,
              233,
              186,
              213
            ], <int>[
              142,
              171,
              228,
              242,
              66,
              53,
              85,
              161,
              133,
              158,
              129,
              81,
              142,
              76,
              222,
              208
            ]));

      case DioErrorType.cancel:
        return tEnJRBoF2zs(
            message: tfuIwebYMTlw.httpCancel.tr,
            code: _obfStr(<int>[
              13,
              247,
              104,
              184,
              96,
              169,
              126,
              250,
              93,
              129,
              185,
              228
            ], <int>[
              32,
              92,
              76,
              82,
              249,
              192,
              220,
              85,
              3
            ], <int>[
              251,
              45,
              237,
              130,
              22,
              234,
              226,
              173,
              76,
              26,
              137,
              133,
              64,
              35,
              175,
              92
            ]));

      case DioErrorType.badResponse:
        return _mBuu1qbw78Kp(pk4zSVbqsKyb);

      default:
        return tk5wtWtVf4S(message: tfuIwebYMTlw.systemError.tr);
    }
  }

  static tk5wtWtVf4S _mBuu1qbw78Kp(DioError puwURFkCLTU) {
    final lKEDNl8G78U = puwURFkCLTU.response?.statusCode;
    final lvR5VVKfKsib = _mTb31mbHPWi6(puwURFkCLTU.response?.data);

    switch (lKEDNl8G78U) {
      case 400:
        return tyEgUecYLByj(
            message: lvR5VVKfKsib ?? tfuIwebYMTlw.requestFailed.tr,
            statusCode: lKEDNl8G78U);

      case 401:
        return thTd9Hbktzhs(message: lvR5VVKfKsib);

      case 403:
        return t75VV1bsmL0db(message: lvR5VVKfKsib);

      case 404:
        return tYIjXebegeRx(message: lvR5VVKfKsib);

      case 422:
        return tyEgUecYLByj(
            message: lvR5VVKfKsib ?? tfuIwebYMTlw.requestFailed.tr,
            statusCode: lKEDNl8G78U);

      case 500:
      case 502:
      case 503:
      case 504:
        return tyEgUecYLByj(
            message: lvR5VVKfKsib ?? tfuIwebYMTlw.internalServerError.tr,
            statusCode: lKEDNl8G78U);

      default:
        return tyEgUecYLByj(
            message: lvR5VVKfKsib ?? tfuIwebYMTlw.systemError.tr,
            statusCode: lKEDNl8G78U);
    }
  }

  static String? _mTb31mbHPWi6(dynamic p842VfbmjIJA) {
    if (p842VfbmjIJA == null) return null;

    if (p842VfbmjIJA is Map<String, dynamic>) {
      return p842VfbmjIJA[_obfStr(<int>[
            52,
            195,
            54,
            27,
            223,
            144,
            181,
            245,
            4,
            218,
            206,
            167
          ], <int>[
            7,
            37,
            183,
            14,
            144,
            51,
            192
          ], <int>[
            38,
            67,
            155,
            159,
            171,
            114,
            121,
            123,
            239,
            48,
            205,
            55,
            99,
            113,
            113,
            215
          ])] ??
          p842VfbmjIJA[_obfStr(<int>[
            255,
            137,
            81,
            246,
            195,
            10,
            120,
            254,
            0,
            169,
            11,
            76
          ], <int>[
            69,
            89,
            146,
            169,
            82
          ], <int>[
            135,
            85,
            132,
            251,
            61,
            216,
            189,
            22,
            42,
            46,
            21,
            18,
            170,
            249,
            107,
            132
          ])] ??
          p842VfbmjIJA[_obfStr(<int>[
            134,
            18,
            64,
            223,
            75,
            176,
            89,
            164,
            66,
            154,
            127,
            127
          ], <int>[
            59,
            217,
            212
          ], <int>[
            171,
            90,
            101,
            195,
            106,
            4,
            242,
            139,
            244,
            66,
            232,
            188,
            116,
            86,
            50,
            104
          ])];
    }

    if (p842VfbmjIJA is String) {
      return p842VfbmjIJA;
    }

    return null;
  }
}
