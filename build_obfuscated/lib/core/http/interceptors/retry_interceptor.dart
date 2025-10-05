import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class tJ6Yw6bJYR5U extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  tJ6Yw6bJYR5U(
      {required this.dio,
      this.maxRetries = 3,
      this.retryDelay = const Duration(seconds: 1)});

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    if (_mcheTmeFols(err) &&
        err.requestOptions.extra[_obfStr(<int>[
              6,
              101,
              189,
              132,
              108,
              29,
              255,
              99,
              1,
              162,
              122,
              96
            ], <int>[
              254,
              204,
              154,
              206,
              160,
              158,
              234,
              47,
              85,
              221
            ], <int>[
              31,
              190,
              173,
              63,
              130,
              46,
              91,
              80,
              229,
              21,
              126,
              179,
              204,
              10,
              215,
              83
            ])] ==
            null) {
      err.requestOptions.extra[_obfStr(<int>[
        123,
        102,
        138,
        36,
        103,
        25,
        25,
        30,
        74,
        107,
        97,
        234
      ], <int>[
        141,
        159,
        18,
        129,
        23,
        56,
        123,
        116,
        193,
        17
      ], <int>[
        209,
        88,
        139,
        55,
        80,
        170,
        28,
        133,
        124,
        212,
        193,
        250,
        95,
        152,
        111,
        181
      ])] = 0;
    }

    final retryCount = err.requestOptions.extra[_obfStr(<int>[
          207,
          255,
          185,
          243,
          212,
          19,
          17,
          41,
          27,
          112,
          176,
          220
        ], <int>[
          100,
          29,
          212,
          152,
          72,
          233,
          58,
          136,
          24,
          47
        ], <int>[
          42,
          213,
          106,
          76,
          69,
          220,
          250,
          231,
          40,
          50,
          28,
          91,
          17,
          186,
          242,
          251
        ])] ??
        0;

    if (_mcheTmeFols(err) && retryCount < maxRetries) {
      err.requestOptions.extra[_obfStr(<int>[
        136,
        77,
        179,
        171,
        220,
        36,
        175,
        26,
        235,
        25,
        98,
        137
      ], <int>[
        181,
        252,
        110,
        174,
        176,
        87,
        167,
        185,
        107,
        23
      ], <int>[
        252,
        243,
        247,
        14,
        220,
        197,
        63,
        140,
        16,
        181,
        240,
        61,
        158,
        162,
        162,
        99
      ])] = retryCount + 1;

      vqdF1kc30Sokb.w(
          'Retrying request (${retryCount + 1}/$maxRetries): ${err.requestOptions.uri}');

      await Future.delayed(retryDelay * (retryCount + 1));

      try {
        // 使用同一个 Dio 实例重试，保留拦截器、headers 等上下文
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
        return;
      } catch (e) {
        vqdF1kc30Sokb.e('Retry failed: $e');
      }
    }

    super.onError(err, handler);
  }

  bool _mcheTmeFols(DioError pAZ9nhb2Cy6G) {
    return pAZ9nhb2Cy6G.type == DioErrorType.connectionTimeout ||
        pAZ9nhb2Cy6G.type == DioErrorType.receiveTimeout ||
        pAZ9nhb2Cy6G.type == DioErrorType.sendTimeout ||
        pAZ9nhb2Cy6G.type == DioErrorType.unknown ||
        (pAZ9nhb2Cy6G.response?.statusCode != null &&
            (pAZ9nhb2Cy6G.response!.statusCode! >= 500 ||
                pAZ9nhb2Cy6G.response!.statusCode == 408 ||
                pAZ9nhb2Cy6G.response!.statusCode == 429));
  }
}
