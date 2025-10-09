import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';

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

class tgMPhOBeVm2 implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  tgMPhOBeVm2({required this.message, this.code, this.statusCode});

  @override
  String toString() => message;
}

class t3wIImkK4go extends tgMPhOBeVm2 {
  t3wIImkK4go({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class tIkhMocjTS7n extends tgMPhOBeVm2 {
  tIkhMocjTS7n({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class t88MikctsmLD extends tgMPhOBeVm2 {
  t88MikctsmLD({String? message})
      : super(
            message: message ?? tmECPabagQRf.unauthorized.tr,
            code: _obfStr(<int>[
              184,
              35,
              206,
              23,
              222,
              128,
              144,
              77,
              113,
              144,
              167,
              206
            ], <int>[
              94,
              231,
              226,
              247,
              231,
              136,
              69,
              169,
              188,
              16,
              200,
              180
            ], <int>[
              97,
              253,
              204,
              169,
              36,
              227,
              26,
              7,
              236,
              49,
              188,
              34,
              26,
              37,
              40,
              69
            ]),
            statusCode: 401);
}

class tvxOk2brgKr3 extends tgMPhOBeVm2 {
  tvxOk2brgKr3({String? message})
      : super(
            message: message ?? tmECPabagQRf.forbidden.tr,
            code: _obfStr(<int>[
              216,
              169,
              96,
              191,
              55,
              34,
              43,
              125,
              186,
              155,
              12,
              187
            ], <int>[
              104,
              245,
              216,
              87,
              255,
              16,
              12,
              202,
              155
            ], <int>[
              16,
              27,
              58,
              234,
              239,
              92,
              53,
              98,
              126,
              166,
              116,
              52,
              86,
              253,
              225,
              77
            ]),
            statusCode: 403);
}

class tDUTYhKYVD5 extends tgMPhOBeVm2 {
  tDUTYhKYVD5({String? message})
      : super(
            message: message ?? tmECPabagQRf.notFound.tr,
            code: _obfStr(<int>[
              104,
              230,
              221,
              112,
              104,
              97,
              96,
              107,
              20,
              21,
              134,
              93
            ], <int>[
              9,
              85,
              28,
              51,
              70,
              104,
              151,
              38,
              230
            ], <int>[
              95,
              141,
              186,
              76,
              215,
              114,
              60,
              129,
              244,
              200,
              133,
              15,
              17,
              14,
              77,
              78
            ]),
            statusCode: 404);
}

class t3Hdcmc00FoS {
  static tgMPhOBeVm2 handleError(dynamic pgbwkcc3YrQN) {
    if (pgbwkcc3YrQN is DioError) {
      return _mz9poEAlcsh(pgbwkcc3YrQN);
    }

    if (pgbwkcc3YrQN is tgMPhOBeVm2) {
      return pgbwkcc3YrQN;
    }

    return tgMPhOBeVm2(message: pgbwkcc3YrQN.toString());
  }

  static tgMPhOBeVm2 _mz9poEAlcsh(DioError pbeYzPbKKC5b) {
    switch (pbeYzPbKKC5b.type) {
      case DioErrorType.connectionTimeout:
        return t3wIImkK4go(
            message: tmECPabagQRf.httpConnectTimeout.tr,
            code: _obfStr(<int>[
              42,
              121,
              194,
              129,
              230,
              30,
              92,
              90,
              186,
              14,
              75,
              30
            ], <int>[
              189,
              136,
              172,
              194,
              180,
              197,
              88
            ], <int>[
              44,
              210,
              72,
              92,
              246,
              64,
              46,
              3,
              195,
              211,
              75,
              133,
              113,
              19,
              96,
              208
            ]));
      case DioErrorType.sendTimeout:
        return t3wIImkK4go(
            message: tmECPabagQRf.httpSendTimeout.tr,
            code: _obfStr(<int>[
              10,
              56,
              31,
              132,
              240,
              244,
              46,
              138,
              90,
              195,
              155,
              30
            ], <int>[
              165,
              72,
              135,
              79,
              78,
              93,
              159
            ], <int>[
              51,
              173,
              246,
              24,
              3,
              239,
              86,
              182,
              27,
              160,
              191,
              251,
              167,
              2,
              220,
              70
            ]));
      case DioErrorType.receiveTimeout:
        return t3wIImkK4go(
            message: tmECPabagQRf.httpReceiveTimeout.tr,
            code: _obfStr(<int>[
              148,
              27,
              54,
              210,
              180,
              97,
              67,
              143,
              171,
              56,
              3,
              119
            ], <int>[
              177,
              22,
              112,
              116,
              167,
              147,
              127
            ], <int>[
              14,
              36,
              194,
              182,
              22,
              244,
              132,
              127,
              201,
              209,
              52,
              37,
              220,
              93,
              227,
              255
            ]));

      case DioErrorType.unknown:
        return t3wIImkK4go(
            message: tmECPabagQRf.networkError.tr,
            code: _obfStr(<int>[
              118,
              109,
              158,
              180,
              19,
              143,
              216,
              69,
              54,
              171,
              225,
              247
            ], <int>[
              166,
              235,
              79,
              113,
              226,
              7,
              153,
              246,
              121,
              45,
              173,
              225,
              70
            ], <int>[
              9,
              121,
              76,
              244,
              245,
              61,
              224,
              59,
              46,
              205,
              188,
              251,
              86,
              137,
              113,
              96
            ]));

      case DioErrorType.cancel:
        return t3wIImkK4go(
            message: tmECPabagQRf.httpCancel.tr,
            code: _obfStr(<int>[
              142,
              233,
              12,
              95,
              34,
              174,
              139,
              249,
              72,
              126,
              11,
              13
            ], <int>[
              179,
              248,
              215,
              124,
              212,
              204,
              55,
              239,
              41
            ], <int>[
              50,
              25,
              80,
              49,
              101,
              200,
              135,
              43,
              217,
              69,
              87,
              78,
              160,
              139,
              157,
              96
            ]));

      case DioErrorType.badResponse:
        return _m7IYCYbcspZs(pbeYzPbKKC5b);

      default:
        return tgMPhOBeVm2(message: tmECPabagQRf.systemError.tr);
    }
  }

  static tgMPhOBeVm2 _m7IYCYbcspZs(DioError pQoHX7eNfPS) {
    final lWSTlmHftC3 = pQoHX7eNfPS.response?.statusCode;
    final l2W7rcbcPLPd = _mfCVQYb30xNn(pQoHX7eNfPS.response?.data);

    switch (lWSTlmHftC3) {
      case 400:
        return tIkhMocjTS7n(
            message: l2W7rcbcPLPd ?? tmECPabagQRf.requestFailed.tr,
            statusCode: lWSTlmHftC3);

      case 401:
        return t88MikctsmLD(message: l2W7rcbcPLPd);

      case 403:
        return tvxOk2brgKr3(message: l2W7rcbcPLPd);

      case 404:
        return tDUTYhKYVD5(message: l2W7rcbcPLPd);

      case 422:
        return tIkhMocjTS7n(
            message: l2W7rcbcPLPd ?? tmECPabagQRf.requestFailed.tr,
            statusCode: lWSTlmHftC3);

      case 500:
      case 502:
      case 503:
      case 504:
        return tIkhMocjTS7n(
            message: l2W7rcbcPLPd ?? tmECPabagQRf.internalServerError.tr,
            statusCode: lWSTlmHftC3);

      default:
        return tIkhMocjTS7n(
            message: l2W7rcbcPLPd ?? tmECPabagQRf.systemError.tr,
            statusCode: lWSTlmHftC3);
    }
  }

  static String? _mfCVQYb30xNn(dynamic pGmTwk26IDc) {
    if (pGmTwk26IDc == null) return null;

    if (pGmTwk26IDc is Map<String, dynamic>) {
      return pGmTwk26IDc[_obfStr(<int>[
            243,
            163,
            183,
            227,
            96,
            152,
            153,
            133,
            28,
            231,
            76,
            98
          ], <int>[
            161,
            39,
            18,
            128,
            162,
            112,
            57
          ], <int>[
            106,
            54,
            69,
            149,
            39,
            144,
            68,
            202,
            30,
            128,
            182,
            32,
            242,
            171,
            175,
            12
          ])] ??
          pGmTwk26IDc[_obfStr(<int>[
            165,
            243,
            48,
            134,
            225,
            230,
            199,
            18,
            210,
            199,
            155,
            229
          ], <int>[
            172,
            191,
            87,
            81,
            77
          ], <int>[
            44,
            55,
            230,
            19,
            202,
            111,
            58,
            223,
            18,
            144,
            122,
            189,
            242,
            28,
            235,
            222
          ])] ??
          pGmTwk26IDc[_obfStr(<int>[
            159,
            37,
            20,
            2,
            40,
            139,
            162,
            60,
            62,
            102,
            14,
            40
          ], <int>[
            163,
            43,
            54
          ], <int>[
            180,
            161,
            218,
            64,
            33,
            18,
            171,
            197,
            102,
            195,
            128,
            166,
            57,
            209,
            58,
            245
          ])];
    }

    if (pGmTwk26IDc is String) {
      return pGmTwk26IDc;
    }

    return null;
  }
}
