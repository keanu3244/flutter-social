import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';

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

class tN44cEsJXJz implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  tN44cEsJXJz({required this.message, this.code, this.statusCode});

  @override
  String toString() => message;
}

class tcW2U59RqdC extends tN44cEsJXJz {
  tcW2U59RqdC({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class tLioZPbuebYjb extends tN44cEsJXJz {
  tLioZPbuebYjb({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class trl9btcfhVr extends tN44cEsJXJz {
  trl9btcfhVr({String? message})
      : super(
            message: message ?? t04d77UscPe.unauthorized.tr,
            code: _obfStr(<int>[
              178,
              71,
              24,
              5,
              131,
              121,
              155,
              129,
              38,
              244,
              196,
              40
            ], <int>[
              67,
              210,
              173,
              243,
              187,
              134,
              108,
              145,
              84,
              199,
              181,
              126
            ], <int>[
              230,
              114,
              178,
              206,
              223,
              207,
              123,
              35,
              215,
              1,
              105,
              97,
              83,
              114,
              131,
              61
            ]),
            statusCode: 401);
}

class t1m6d9b2qRcbb extends tN44cEsJXJz {
  t1m6d9b2qRcbb({String? message})
      : super(
            message: message ?? t04d77UscPe.forbidden.tr,
            code: _obfStr(<int>[
              66,
              155,
              130,
              59,
              31,
              136,
              66,
              92,
              44,
              131,
              181,
              75
            ], <int>[
              215,
              134,
              170,
              100,
              118,
              175,
              180,
              213,
              119
            ], <int>[
              40,
              61,
              104,
              21,
              11,
              246,
              58,
              48,
              7,
              40,
              166,
              27,
              249,
              23,
              139,
              185
            ]),
            statusCode: 403);
}

class tiP7bJakhHq extends tN44cEsJXJz {
  tiP7bJakhHq({String? message})
      : super(
            message: message ?? t04d77UscPe.notFound.tr,
            code: _obfStr(<int>[
              142,
              1,
              120,
              242,
              227,
              85,
              42,
              235,
              70,
              199,
              206,
              56
            ], <int>[
              150,
              69,
              219,
              80,
              9,
              220,
              178,
              125,
              229
            ], <int>[
              194,
              65,
              113,
              34,
              209,
              239,
              17,
              151,
              204,
              225,
              98,
              152,
              152,
              196,
              195,
              208
            ]),
            statusCode: 404);
}

class tjORbkcwWB34 {
  static tN44cEsJXJz handleError(dynamic pjhTSZbzoWPK) {
    if (pjhTSZbzoWPK is DioError) {
      return _m0LUWMQvtc(pjhTSZbzoWPK);
    }

    if (pjhTSZbzoWPK is tN44cEsJXJz) {
      return pjhTSZbzoWPK;
    }

    return tN44cEsJXJz(message: pjhTSZbzoWPK.toString());
  }

  static tN44cEsJXJz _m0LUWMQvtc(DioError pirJIzbJQh3c) {
    switch (pirJIzbJQh3c.type) {
      case DioErrorType.connectionTimeout:
        return tcW2U59RqdC(
            message: t04d77UscPe.httpConnectTimeout.tr,
            code: _obfStr(<int>[
              149,
              22,
              236,
              85,
              222,
              50,
              58,
              23,
              248,
              212,
              204,
              134
            ], <int>[
              203,
              194,
              176,
              5,
              23,
              143,
              138
            ], <int>[
              189,
              136,
              130,
              145,
              201,
              29,
              160,
              85,
              185,
              69,
              41,
              102,
              166,
              163,
              40,
              241
            ]));
      case DioErrorType.sendTimeout:
        return tcW2U59RqdC(
            message: t04d77UscPe.httpSendTimeout.tr,
            code: _obfStr(<int>[
              85,
              88,
              255,
              70,
              179,
              95,
              43,
              137,
              172,
              77,
              83,
              247
            ], <int>[
              249,
              168,
              68,
              90,
              222,
              213,
              244
            ], <int>[
              188,
              48,
              2,
              27,
              196,
              156,
              38,
              157,
              28,
              45,
              231,
              42,
              141,
              191,
              143,
              47
            ]));
      case DioErrorType.receiveTimeout:
        return tcW2U59RqdC(
            message: t04d77UscPe.httpReceiveTimeout.tr,
            code: _obfStr(<int>[
              218,
              109,
              151,
              70,
              125,
              155,
              248,
              207,
              26,
              24,
              2,
              83
            ], <int>[
              192,
              113,
              230,
              173,
              27,
              178,
              12
            ], <int>[
              20,
              81,
              9,
              128,
              99,
              169,
              35,
              74,
              150,
              33,
              60,
              5,
              188,
              104,
              217,
              123
            ]));

      case DioErrorType.unknown:
        return tcW2U59RqdC(
            message: t04d77UscPe.networkError.tr,
            code: _obfStr(<int>[
              222,
              49,
              226,
              11,
              177,
              13,
              147,
              149,
              145,
              84,
              120,
              57
            ], <int>[
              85,
              136,
              65,
              100,
              164,
              140,
              223,
              77,
              208,
              180,
              40,
              96,
              163
            ], <int>[
              83,
              13,
              142,
              155,
              27,
              135,
              58,
              241,
              65,
              236,
              252,
              155,
              217,
              89,
              67,
              133
            ]));

      case DioErrorType.cancel:
        return tcW2U59RqdC(
            message: t04d77UscPe.httpCancel.tr,
            code: _obfStr(<int>[
              216,
              234,
              214,
              27,
              191,
              72,
              219,
              231,
              130,
              198,
              148,
              179
            ], <int>[
              65,
              0,
              39,
              241,
              121,
              175,
              240,
              191,
              177
            ], <int>[
              150,
              10,
              63,
              166,
              111,
              20,
              26,
              143,
              151,
              114,
              122,
              21,
              39,
              126,
              184,
              218
            ]));

      case DioErrorType.badResponse:
        return _m3N7BicclnF9(pirJIzbJQh3c);

      default:
        return tN44cEsJXJz(message: t04d77UscPe.systemError.tr);
    }
  }

  static tN44cEsJXJz _m3N7BicclnF9(DioError prdc94wb8KB) {
    final lGv8Kfbgdm4P = prdc94wb8KB.response?.statusCode;
    final lNJW70w1mVV = _mE5xZqcscJZq(prdc94wb8KB.response?.data);

    switch (lGv8Kfbgdm4P) {
      case 400:
        return tLioZPbuebYjb(
            message: lNJW70w1mVV ?? t04d77UscPe.requestFailed.tr,
            statusCode: lGv8Kfbgdm4P);

      case 401:
        return trl9btcfhVr(message: lNJW70w1mVV);

      case 403:
        return t1m6d9b2qRcbb(message: lNJW70w1mVV);

      case 404:
        return tiP7bJakhHq(message: lNJW70w1mVV);

      case 422:
        return tLioZPbuebYjb(
            message: lNJW70w1mVV ?? t04d77UscPe.requestFailed.tr,
            statusCode: lGv8Kfbgdm4P);

      case 500:
      case 502:
      case 503:
      case 504:
        return tLioZPbuebYjb(
            message: lNJW70w1mVV ?? t04d77UscPe.internalServerError.tr,
            statusCode: lGv8Kfbgdm4P);

      default:
        return tLioZPbuebYjb(
            message: lNJW70w1mVV ?? t04d77UscPe.systemError.tr,
            statusCode: lGv8Kfbgdm4P);
    }
  }

  static String? _mE5xZqcscJZq(dynamic po09iuZtlpK) {
    if (po09iuZtlpK == null) return null;

    if (po09iuZtlpK is Map<String, dynamic>) {
      return po09iuZtlpK[_obfStr(<int>[
            110,
            49,
            210,
            43,
            27,
            252,
            204,
            212,
            18,
            243,
            7,
            61
          ], <int>[
            23,
            219,
            50,
            212,
            36,
            92,
            65
          ], <int>[
            202,
            190,
            43,
            198,
            211,
            149,
            188,
            131,
            229,
            218,
            2,
            59,
            117,
            31,
            122,
            191
          ])] ??
          po09iuZtlpK[_obfStr(<int>[
            81,
            173,
            151,
            54,
            47,
            250,
            245,
            134,
            203,
            23,
            210,
            68
          ], <int>[
            26,
            240,
            6,
            51,
            14
          ], <int>[
            135,
            19,
            145,
            4,
            19,
            139,
            19,
            202,
            105,
            49,
            30,
            34,
            9,
            217,
            41,
            149
          ])] ??
          po09iuZtlpK[_obfStr(<int>[
            119,
            162,
            140,
            120,
            64,
            69,
            238,
            190,
            103,
            161,
            114,
            202
          ], <int>[
            41,
            219,
            232
          ], <int>[
            184,
            153,
            103,
            108,
            90,
            74,
            223,
            4,
            48,
            124,
            142,
            67,
            232,
            5,
            157,
            127
          ])];
    }

    if (po09iuZtlpK is String) {
      return po09iuZtlpK;
    }

    return null;
  }
}
