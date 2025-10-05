import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';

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

class tn65MENMyDfb implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  tn65MENMyDfb({required this.message, this.code, this.statusCode});

  @override
  String toString() => message;
}

class tm2EkTbuwyR extends tn65MENMyDfb {
  tm2EkTbuwyR({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class tnUW4xbqwcdQ extends tn65MENMyDfb {
  tnUW4xbqwcdQ({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class tauhb9bd75Nj extends tn65MENMyDfb {
  tauhb9bd75Nj({String? message})
      : super(
            message: message ?? tisVcXJ1jBw.unauthorized.tr,
            code: _obfStr(<int>[
              75,
              36,
              9,
              188,
              68,
              96,
              250,
              44,
              103,
              225,
              161,
              40
            ], <int>[
              117,
              224,
              114,
              95,
              170,
              82,
              220,
              73,
              41,
              227,
              40,
              10
            ], <int>[
              224,
              25,
              222,
              81,
              217,
              33,
              141,
              101,
              184,
              169,
              32,
              173,
              158,
              53,
              120,
              133
            ]),
            statusCode: 401);
}

class t9jxv9bihxtL extends tn65MENMyDfb {
  t9jxv9bihxtL({String? message})
      : super(
            message: message ?? tisVcXJ1jBw.forbidden.tr,
            code: _obfStr(<int>[
              163,
              156,
              49,
              33,
              249,
              148,
              224,
              46,
              21,
              48,
              16,
              101
            ], <int>[
              248,
              239,
              133,
              229,
              5,
              210,
              119,
              34,
              95
            ], <int>[
              146,
              250,
              126,
              154,
              238,
              16,
              148,
              188,
              109,
              218,
              184,
              150,
              118,
              196,
              203,
              89
            ]),
            statusCode: 403);
}

class t4NZcmIkp0S extends tn65MENMyDfb {
  t4NZcmIkp0S({String? message})
      : super(
            message: message ?? tisVcXJ1jBw.notFound.tr,
            code: _obfStr(<int>[
              109,
              47,
              135,
              173,
              119,
              4,
              122,
              155,
              19,
              91,
              204,
              88
            ], <int>[
              241,
              246,
              44,
              3,
              147,
              214,
              7,
              189,
              42
            ], <int>[
              235,
              185,
              0,
              111,
              20,
              61,
              109,
              103,
              26,
              183,
              217,
              211,
              11,
              197,
              140,
              18
            ]),
            statusCode: 404);
}

class tKrnuecOVwTo {
  static tn65MENMyDfb handleError(dynamic pcM0zhch4IEE) {
    if (pcM0zhch4IEE is DioError) {
      return _mYWlCSXjNdX(pcM0zhch4IEE);
    }

    if (pcM0zhch4IEE is tn65MENMyDfb) {
      return pcM0zhch4IEE;
    }

    return tn65MENMyDfb(message: pcM0zhch4IEE.toString());
  }

  static tn65MENMyDfb _mYWlCSXjNdX(DioError p0U1nCbQUaIc) {
    switch (p0U1nCbQUaIc.type) {
      case DioErrorType.connectionTimeout:
        return tm2EkTbuwyR(
            message: tisVcXJ1jBw.httpConnectTimeout.tr,
            code: _obfStr(<int>[
              66,
              234,
              119,
              64,
              134,
              246,
              176,
              104,
              201,
              97,
              112,
              1
            ], <int>[
              186,
              200,
              65,
              108,
              228,
              151,
              226
            ], <int>[
              116,
              34,
              39,
              51,
              136,
              159,
              171,
              201,
              154,
              219,
              155,
              155,
              170,
              131,
              212,
              134
            ]));
      case DioErrorType.sendTimeout:
        return tm2EkTbuwyR(
            message: tisVcXJ1jBw.httpSendTimeout.tr,
            code: _obfStr(<int>[
              81,
              201,
              55,
              49,
              225,
              250,
              109,
              107,
              107,
              57,
              58,
              221
            ], <int>[
              4,
              184,
              140,
              37,
              129,
              20,
              255
            ], <int>[
              201,
              40,
              254,
              120,
              205,
              220,
              207,
              134,
              117,
              166,
              152,
              160,
              80,
              199,
              72,
              156
            ]));
      case DioErrorType.receiveTimeout:
        return tm2EkTbuwyR(
            message: tisVcXJ1jBw.httpReceiveTimeout.tr,
            code: _obfStr(<int>[
              181,
              254,
              245,
              22,
              99,
              158,
              80,
              57,
              41,
              82,
              15,
              169
            ], <int>[
              67,
              199,
              224,
              28,
              85,
              80,
              42
            ], <int>[
              246,
              82,
              100,
              94,
              105,
              217,
              135,
              123,
              19,
              87,
              122,
              129,
              220,
              7,
              233,
              46
            ]));

      case DioErrorType.unknown:
        return tm2EkTbuwyR(
            message: tisVcXJ1jBw.networkError.tr,
            code: _obfStr(<int>[
              81,
              21,
              26,
              96,
              224,
              211,
              59,
              68,
              43,
              222,
              182,
              157
            ], <int>[
              207,
              169,
              7,
              37,
              194,
              202,
              136,
              83,
              168,
              229,
              172,
              175,
              157
            ], <int>[
              7,
              114,
              110,
              201,
              90,
              46,
              193,
              172,
              170,
              204,
              193,
              99,
              112,
              48,
              25,
              97
            ]));

      case DioErrorType.cancel:
        return tm2EkTbuwyR(
            message: tisVcXJ1jBw.httpCancel.tr,
            code: _obfStr(<int>[
              8,
              157,
              207,
              9,
              207,
              6,
              223,
              8,
              10,
              196,
              122,
              150
            ], <int>[
              196,
              228,
              47,
              13,
              38,
              123,
              198,
              44,
              221
            ], <int>[
              118,
              244,
              130,
              158,
              127,
              26,
              99,
              210,
              58,
              130,
              25,
              67,
              133,
              137,
              105,
              44
            ]));

      case DioErrorType.badResponse:
        return _msFvjgcdo9Teb(p0U1nCbQUaIc);

      default:
        return tn65MENMyDfb(message: tisVcXJ1jBw.systemError.tr);
    }
  }

  static tn65MENMyDfb _msFvjgcdo9Teb(DioError p3n6tQO1EJy) {
    final ls4yshC4Wcg = p3n6tQO1EJy.response?.statusCode;
    final lvfnPyUxraab = _mnS0bgcmzWicb(p3n6tQO1EJy.response?.data);

    switch (ls4yshC4Wcg) {
      case 400:
        return tnUW4xbqwcdQ(
            message: lvfnPyUxraab ?? tisVcXJ1jBw.requestFailed.tr,
            statusCode: ls4yshC4Wcg);

      case 401:
        return tauhb9bd75Nj(message: lvfnPyUxraab);

      case 403:
        return t9jxv9bihxtL(message: lvfnPyUxraab);

      case 404:
        return t4NZcmIkp0S(message: lvfnPyUxraab);

      case 422:
        return tnUW4xbqwcdQ(
            message: lvfnPyUxraab ?? tisVcXJ1jBw.requestFailed.tr,
            statusCode: ls4yshC4Wcg);

      case 500:
      case 502:
      case 503:
      case 504:
        return tnUW4xbqwcdQ(
            message: lvfnPyUxraab ?? tisVcXJ1jBw.internalServerError.tr,
            statusCode: ls4yshC4Wcg);

      default:
        return tnUW4xbqwcdQ(
            message: lvfnPyUxraab ?? tisVcXJ1jBw.systemError.tr,
            statusCode: ls4yshC4Wcg);
    }
  }

  static String? _mnS0bgcmzWicb(dynamic pEGTeIpZyIgb) {
    if (pEGTeIpZyIgb == null) return null;

    if (pEGTeIpZyIgb is Map<String, dynamic>) {
      return pEGTeIpZyIgb[_obfStr(<int>[
            18,
            248,
            219,
            214,
            182,
            218,
            75,
            97,
            126,
            76,
            237,
            42
          ], <int>[
            210,
            8,
            190,
            176,
            124,
            30,
            146
          ], <int>[
            87,
            93,
            201,
            96,
            105,
            247,
            140,
            121,
            18,
            128,
            202,
            245,
            160,
            185,
            118,
            48
          ])] ??
          pEGTeIpZyIgb[_obfStr(<int>[
            79,
            189,
            95,
            146,
            214,
            169,
            70,
            80,
            60,
            134,
            128,
            255
          ], <int>[
            7,
            180,
            26,
            26,
            189
          ], <int>[
            129,
            108,
            74,
            242,
            140,
            152,
            221,
            131,
            45,
            100,
            7,
            71,
            160,
            111,
            175,
            224
          ])] ??
          pEGTeIpZyIgb[_obfStr(<int>[
            2,
            173,
            110,
            40,
            83,
            36,
            221,
            153,
            175,
            180,
            166,
            173
          ], <int>[
            194,
            71,
            157
          ], <int>[
            137,
            234,
            38,
            61,
            169,
            255,
            45,
            200,
            52,
            1,
            85,
            106,
            101,
            239,
            222,
            106
          ])];
    }

    if (pEGTeIpZyIgb is String) {
      return pEGTeIpZyIgb;
    }

    return null;
  }
}
