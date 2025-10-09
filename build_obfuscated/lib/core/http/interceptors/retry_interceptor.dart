import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class tSwIArcTG3If extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  tSwIArcTG3If(
      {required this.dio,
      this.maxRetries = 3,
      this.retryDelay = const Duration(seconds: 1)});

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    if (_m2YcBfso3ucb(err) &&
        err.requestOptions.extra[_obfStr(<int>[
              123,
              9,
              54,
              56,
              211,
              232,
              108,
              132,
              239,
              112,
              248,
              123
            ], <int>[
              81,
              86,
              192,
              46,
              28,
              1,
              90,
              85,
              75,
              154
            ], <int>[
              240,
              203,
              220,
              162,
              211,
              179,
              117,
              95,
              168,
              9,
              11,
              222,
              239,
              159,
              240,
              211
            ])] ==
            null) {
      err.requestOptions.extra[_obfStr(<int>[
        246,
        151,
        230,
        79,
        59,
        55,
        138,
        160,
        51,
        217,
        160,
        219
      ], <int>[
        107,
        71,
        83,
        100,
        219,
        168,
        114,
        6,
        160,
        252
      ], <int>[
        59,
        144,
        89,
        133,
        252,
        164,
        213,
        158,
        185,
        18,
        83,
        81,
        213,
        180,
        189,
        216
      ])] = 0;
    }

    final retryCount = err.requestOptions.extra[_obfStr(<int>[
          129,
          104,
          110,
          99,
          241,
          133,
          142,
          181,
          156,
          213,
          28,
          144
        ], <int>[
          84,
          141,
          3,
          248,
          136,
          201,
          50,
          18,
          178,
          168
        ], <int>[
          78,
          36,
          120,
          12,
          76,
          87,
          98,
          190,
          39,
          45,
          133,
          12,
          181,
          163,
          83,
          154
        ])] ??
        0;

    if (_m2YcBfso3ucb(err) && retryCount < maxRetries) {
      err.requestOptions.extra[_obfStr(<int>[
        70,
        94,
        79,
        196,
        47,
        116,
        84,
        111,
        129,
        82,
        140,
        105
      ], <int>[
        16,
        167,
        142,
        113,
        111,
        233,
        49,
        4,
        73,
        247
      ], <int>[
        46,
        143,
        44,
        152,
        7,
        199,
        91,
        170,
        208,
        64,
        120,
        189,
        176,
        69,
        179,
        167
      ])] = retryCount + 1;

      vQN4V4bC0alI.w(
          'Retrying request (${retryCount + 1}/$maxRetries): ${err.requestOptions.uri}');

      await Future.delayed(retryDelay * (retryCount + 1));

      try {
        // 使用同一个 Dio 实例重试，保留拦截器、headers 等上下文
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
        return;
      } catch (e) {
        vQN4V4bC0alI.e('Retry failed: $e');
      }
    }

    super.onError(err, handler);
  }

  bool _m2YcBfso3ucb(DioError pe7Z0M9ZCHr) {
    return pe7Z0M9ZCHr.type == DioErrorType.connectionTimeout ||
        pe7Z0M9ZCHr.type == DioErrorType.receiveTimeout ||
        pe7Z0M9ZCHr.type == DioErrorType.sendTimeout ||
        pe7Z0M9ZCHr.type == DioErrorType.unknown ||
        (pe7Z0M9ZCHr.response?.statusCode != null &&
            (pe7Z0M9ZCHr.response!.statusCode! >= 500 ||
                pe7Z0M9ZCHr.response!.statusCode == 408 ||
                pe7Z0M9ZCHr.response!.statusCode == 429));
  }
}
