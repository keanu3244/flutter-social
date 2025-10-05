import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class tKeKzWbAYMhP extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration retryDelay;

  tKeKzWbAYMhP(
      {required this.dio,
      this.maxRetries = 3,
      this.retryDelay = const Duration(seconds: 1)});

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    if (_mo1ji5a1oaib(err) &&
        err.requestOptions.extra[_obfStr(<int>[
              188,
              78,
              60,
              127,
              95,
              113,
              117,
              11,
              106,
              229,
              205,
              179
            ], <int>[
              16,
              230,
              179,
              125,
              71,
              18,
              78,
              154,
              63,
              84
            ], <int>[
              1,
              12,
              166,
              8,
              241,
              9,
              246,
              148,
              125,
              174,
              91,
              41,
              172,
              43,
              115,
              163
            ])] ==
            null) {
      err.requestOptions.extra[_obfStr(<int>[
        142,
        103,
        150,
        23,
        141,
        75,
        245,
        85,
        88,
        115,
        144,
        237
      ], <int>[
        91,
        223,
        28,
        232,
        54,
        87,
        145,
        116,
        189,
        117
      ], <int>[
        217,
        184,
        143,
        234,
        54,
        66,
        243,
        206,
        126,
        83,
        199,
        111,
        195,
        9,
        70,
        117
      ])] = 0;
    }

    final retryCount = err.requestOptions.extra[_obfStr(<int>[
          249,
          174,
          95,
          39,
          240,
          63,
          244,
          55,
          135,
          237,
          246,
          13
        ], <int>[
          97,
          49,
          133,
          79,
          63,
          202,
          4,
          247,
          222,
          26
        ], <int>[
          76,
          209,
          92,
          249,
          59,
          55,
          58,
          47,
          242,
          56,
          186,
          72,
          43,
          43,
          68,
          40
        ])] ??
        0;

    if (_mo1ji5a1oaib(err) && retryCount < maxRetries) {
      err.requestOptions.extra[_obfStr(<int>[
        33,
        41,
        115,
        83,
        206,
        110,
        100,
        4,
        68,
        159,
        100,
        148
      ], <int>[
        98,
        196,
        128,
        156,
        90,
        105,
        116,
        151,
        121,
        68
      ], <int>[
        237,
        84,
        188,
        229,
        36,
        13,
        35,
        213,
        75,
        205,
        25,
        189,
        233,
        252,
        162,
        169
      ])] = retryCount + 1;

      vSHuVqccsSzm.w(
          'Retrying request (${retryCount + 1}/$maxRetries): ${err.requestOptions.uri}');

      await Future.delayed(retryDelay * (retryCount + 1));

      try {
        // 使用同一个 Dio 实例重试，保留拦截器、headers 等上下文
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
        return;
      } catch (e) {
        vSHuVqccsSzm.e('Retry failed: $e');
      }
    }

    super.onError(err, handler);
  }

  bool _mo1ji5a1oaib(DioError ptl3dlvQgkb) {
    return ptl3dlvQgkb.type == DioErrorType.connectionTimeout ||
        ptl3dlvQgkb.type == DioErrorType.receiveTimeout ||
        ptl3dlvQgkb.type == DioErrorType.sendTimeout ||
        ptl3dlvQgkb.type == DioErrorType.unknown ||
        (ptl3dlvQgkb.response?.statusCode != null &&
            (ptl3dlvQgkb.response!.statusCode! >= 500 ||
                ptl3dlvQgkb.response!.statusCode == 408 ||
                ptl3dlvQgkb.response!.statusCode == 429));
  }
}
