import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class tnXk6Wb485rB extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  tnXk6Wb485rB(
      {required this.dio,
      this.maxRetries = 3,
      this.retryDelay = const Duration(seconds: 1)});

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    if (_mbDPQpEmuX6(err) &&
        err.requestOptions.extra[_obfStr(<int>[
              74,
              2,
              112,
              59,
              138,
              84,
              23,
              205,
              9,
              157,
              252,
              60
            ], <int>[
              101,
              179,
              92,
              66,
              223,
              130,
              217,
              237,
              173,
              68
            ], <int>[
              20,
              109,
              30,
              108,
              152,
              233,
              130,
              193,
              20,
              189,
              188,
              92,
              164,
              218,
              31,
              158
            ])] ==
            null) {
      err.requestOptions.extra[_obfStr(<int>[
        80,
        91,
        20,
        193,
        171,
        33,
        235,
        231,
        102,
        179,
        32,
        8
      ], <int>[
        7,
        114,
        26,
        63,
        150,
        113,
        36,
        179,
        233,
        114
      ], <int>[
        94,
        33,
        2,
        47,
        112,
        211,
        201,
        78,
        159,
        178,
        119,
        48,
        45,
        167,
        248,
        218
      ])] = 0;
    }

    final retryCount = err.requestOptions.extra[_obfStr(<int>[
          124,
          116,
          71,
          88,
          53,
          100,
          236,
          115,
          107,
          248,
          9,
          122
        ], <int>[
          68,
          54,
          44,
          22,
          30,
          75,
          120,
          39,
          36,
          27
        ], <int>[
          193,
          40,
          150,
          95,
          61,
          142,
          194,
          156,
          142,
          201,
          1,
          207,
          163,
          253,
          226,
          222
        ])] ??
        0;

    if (_mbDPQpEmuX6(err) && retryCount < maxRetries) {
      err.requestOptions.extra[_obfStr(<int>[
        228,
        34,
        32,
        106,
        13,
        52,
        136,
        228,
        112,
        1,
        42,
        5
      ], <int>[
        198,
        248,
        196,
        2,
        97,
        70,
        213,
        35,
        108,
        96
      ], <int>[
        64,
        27,
        216,
        121,
        221,
        123,
        194,
        42,
        168,
        207,
        68,
        41,
        247,
        167,
        191,
        121
      ])] = retryCount + 1;

      vnjXehcyxKuH.w(
          'Retrying request (${retryCount + 1}/$maxRetries): ${err.requestOptions.uri}');

      await Future.delayed(retryDelay * (retryCount + 1));

      try {
        // 使用同一个 Dio 实例重试，保留拦截器、headers 等上下文
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
        return;
      } catch (e) {
        vnjXehcyxKuH.e('Retry failed: $e');
      }
    }

    super.onError(err, handler);
  }

  bool _mbDPQpEmuX6(DioError pY6OrkjvEzeb) {
    return pY6OrkjvEzeb.type == DioErrorType.connectionTimeout ||
        pY6OrkjvEzeb.type == DioErrorType.receiveTimeout ||
        pY6OrkjvEzeb.type == DioErrorType.sendTimeout ||
        pY6OrkjvEzeb.type == DioErrorType.unknown ||
        (pY6OrkjvEzeb.response?.statusCode != null &&
            (pY6OrkjvEzeb.response!.statusCode! >= 500 ||
                pY6OrkjvEzeb.response!.statusCode == 408 ||
                pY6OrkjvEzeb.response!.statusCode == 429));
  }
}
