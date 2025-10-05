import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class twkvslbWzG4x extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  twkvslbWzG4x(
      {required this.dio,
      this.maxRetries = 3,
      this.retryDelay = const Duration(seconds: 1)});

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    if (_mocUsE6adOm(err) &&
        err.requestOptions.extra[_obfStr(<int>[
              239,
              195,
              30,
              39,
              155,
              0,
              236,
              241,
              160,
              17,
              185,
              86
            ], <int>[
              36,
              28,
              111,
              192,
              87,
              124,
              190,
              83,
              191,
              69
            ], <int>[
              0,
              112,
              211,
              45,
              173,
              195,
              3,
              184,
              18,
              122,
              133,
              208,
              7,
              151,
              11,
              233
            ])] ==
            null) {
      err.requestOptions.extra[_obfStr(<int>[
        16,
        241,
        49,
        152,
        27,
        234,
        160,
        45,
        69,
        75,
        73,
        12
      ], <int>[
        183,
        28,
        112,
        251,
        46,
        222,
        75,
        211,
        148,
        28
      ], <int>[
        224,
        122,
        17,
        249,
        194,
        99,
        232,
        209,
        234,
        99,
        235,
        210,
        4,
        127,
        100,
        31
      ])] = 0;
    }

    final retryCount = err.requestOptions.extra[_obfStr(<int>[
          14,
          68,
          150,
          95,
          122,
          254,
          208,
          115,
          83,
          50,
          131,
          82
        ], <int>[
          175,
          172,
          205,
          27,
          171,
          145,
          75,
          156,
          87,
          55
        ], <int>[
          3,
          199,
          136,
          157,
          214,
          15,
          193,
          219,
          193,
          166,
          19,
          74,
          186,
          52,
          163,
          204
        ])] ??
        0;

    if (_mocUsE6adOm(err) && retryCount < maxRetries) {
      err.requestOptions.extra[_obfStr(<int>[
        125,
        149,
        155,
        37,
        12,
        230,
        146,
        24,
        59,
        34,
        48,
        251
      ], <int>[
        74,
        122,
        80,
        62,
        80,
        31,
        224,
        149,
        240,
        88
      ], <int>[
        116,
        194,
        98,
        248,
        228,
        209,
        89,
        135,
        0,
        110,
        190,
        192,
        183,
        102,
        14,
        72
      ])] = retryCount + 1;

      vv2M49bh76Ol.w(
          'Retrying request (${retryCount + 1}/$maxRetries): ${err.requestOptions.uri}');

      await Future.delayed(retryDelay * (retryCount + 1));

      try {
        // 使用同一个 Dio 实例重试，保留拦截器、headers 等上下文
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
        return;
      } catch (e) {
        vv2M49bh76Ol.e('Retry failed: $e');
      }
    }

    super.onError(err, handler);
  }

  bool _mocUsE6adOm(DioError pweMC8iw1hY) {
    return pweMC8iw1hY.type == DioErrorType.connectionTimeout ||
        pweMC8iw1hY.type == DioErrorType.receiveTimeout ||
        pweMC8iw1hY.type == DioErrorType.sendTimeout ||
        pweMC8iw1hY.type == DioErrorType.unknown ||
        (pweMC8iw1hY.response?.statusCode != null &&
            (pweMC8iw1hY.response!.statusCode! >= 500 ||
                pweMC8iw1hY.response!.statusCode == 408 ||
                pweMC8iw1hY.response!.statusCode == 429));
  }
}
