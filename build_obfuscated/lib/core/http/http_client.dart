import 'package:dio/dio.dart';
import '../../data/models/api_response.dart';
import 'api_response_ext.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/retry_interceptor.dart';
import 'interceptors/log_interceptor.dart';
import 'interceptors/encrypt_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/curl_interceptor.dart';
import '../utils/encrypt/encrypt_utils.dart';
import '../logger/app_logger.dart';

export 'package:dio/dio.dart';
export 'api_response_ext.dart';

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

class tYUoGCb9bUFp {
  static final tYUoGCb9bUFp _fjQkZxbeslQO = tYUoGCb9bUFp._();
  factory tYUoGCb9bUFp() => _fjQkZxbeslQO;

  late final Dio dio;

  tYUoGCb9bUFp._() {
    // 初始化加密工具
    vZCcvZxc7R1.init();

    dio = Dio(
      BaseOptions(
        baseUrl: const String.fromEnvironment('BASE_URL',
            defaultValue: 'https://testservice.mottomeet.com'),
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
        responseType: ResponseType.json,
        followRedirects: true,
      ),
    );

    _mno9cIbnfUTz();
  }

  void _mno9cIbnfUTz() {
    dio.interceptors.addAll([
      tTZM6e0ivcr(),
      t4VCLKbLdo5c(),
      tJ6Yw6bJYR5U(dio: dio),
      tE2GWN5m31I(),
      if (const bool.fromEnvironment('DEBUG', defaultValue: true)) ...[
        tRmluAbRlgPn(printCurl: true),
        tvyCzfcTd0PG(logger: vqdF1kc30Sokb.logger),
      ],
    ]);
  }

  // 统一封装：直接获取 ApiResponse，并按需解析 data
  Future<t9XHmlyAZg4<R>> getApi<R>(
    String pbPBkTZaO5K, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lCtluacsxc71 = await dio.request<Map<String, dynamic>>(
      pbPBkTZaO5K,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        143,
        223,
        107,
        75,
        16,
        161,
        131,
        88,
        132,
        151,
        231,
        192
      ], <int>[
        218,
        24,
        231
      ], <int>[
        31,
        54,
        81,
        132,
        217,
        51,
        199,
        69,
        229,
        51,
        28,
        120,
        239,
        40,
        208,
        149
      ])),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    return t9XHmlyAZg4.fromJson(
        lCtluacsxc71.data ?? <String, dynamic>{}, fromJson);
  }

  Future<t9XHmlyAZg4<R>> postApi<R>(
    String p3foWXF12ibb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final l5vdBe6iIO8 = await dio.request<Map<String, dynamic>>(
      p3foWXF12ibb,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        92,
        239,
        245,
        237,
        113,
        118,
        188,
        121,
        155,
        249,
        12,
        90
      ], <int>[
        11,
        235,
        217,
        83
      ], <int>[
        26,
        244,
        219,
        55,
        24,
        22,
        184,
        184,
        138,
        200,
        66,
        33,
        218,
        7,
        250,
        132
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return t9XHmlyAZg4.fromJson(
        l5vdBe6iIO8.data ?? <String, dynamic>{}, fromJson);
  }

  // Convenience: directly return parsed data or throw on business error
  Future<R> getDataOrThrow<R>(
    String pJI2l0bb3So6, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lp7QUUbxER3E = await getApi<R>(
      pJI2l0bb3So6,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lp7QUUbxER3E.requireData();
  }

  Future<R> postDataOrThrow<R>(
    String pRa8RTbPMR1n, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lIP8Q6bsgLVJ = await postApi<R>(
      pRa8RTbPMR1n,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lIP8Q6bsgLVJ.requireData();
  }

  Future<R> putDataOrThrow<R>(
    String p8SjVNbzhEky, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lMLgdFeydqr = await putApi<R>(
      p8SjVNbzhEky,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lMLgdFeydqr.requireData();
  }

  Future<R> deleteDataOrThrow<R>(
    String pIqjahFmYqz, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final lJ1NUjcgJLc = await deleteApi<R>(
      pIqjahFmYqz,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      fromJson: fromJson,
    );
    return lJ1NUjcgJLc.requireData();
  }

  Future<t9XHmlyAZg4<R>> putApi<R>(
    String p81nml8TZVy, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lg3KAVbnazUA = await dio.request<Map<String, dynamic>>(
      p81nml8TZVy,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        174,
        126,
        254,
        168,
        251,
        239,
        69,
        83,
        204,
        42,
        225,
        231
      ], <int>[
        139,
        44,
        246
      ], <int>[
        242,
        9,
        21,
        218,
        115,
        239,
        81,
        218,
        193,
        137,
        236,
        73,
        122,
        176,
        51,
        234
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return t9XHmlyAZg4.fromJson(
        lg3KAVbnazUA.data ?? <String, dynamic>{}, fromJson);
  }

  Future<t9XHmlyAZg4<R>> deleteApi<R>(
    String pIRTyccOncyE, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final l9gbNWbqvq5F = await dio.request<Map<String, dynamic>>(
      pIRTyccOncyE,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        58,
        244,
        1,
        195,
        44,
        45,
        99,
        184,
        51,
        238,
        225,
        206
      ], <int>[
        201,
        139,
        92,
        157,
        187,
        59
      ], <int>[
        184,
        192,
        166,
        189,
        20,
        219,
        19,
        84,
        108,
        212,
        99,
        35,
        157,
        85,
        219,
        129
      ])),
      cancelToken: cancelToken,
    );
    return t9XHmlyAZg4.fromJson(
        l9gbNWbqvq5F.data ?? <String, dynamic>{}, fromJson);
  }

  Future<Response<T>> get<T>(
    String pWTtp8JH69v, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.get<T>(
        pWTtp8JH69v,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vqdF1kc30Sokb.e('GET request failed: $pWTtp8JH69v - $e');
      rethrow;
    }
  }

  Future<Response<T>> post<T>(
    String pEJ8vAbUtOnh, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.post<T>(
        pEJ8vAbUtOnh,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vqdF1kc30Sokb.e('POST request failed: $pEJ8vAbUtOnh - $e');
      rethrow;
    }
  }

  Future<Response<T>> put<T>(
    String p3ULGcbNI8udb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.put<T>(
        p3ULGcbNI8udb,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vqdF1kc30Sokb.e('PUT request failed: $p3ULGcbNI8udb - $e');
      rethrow;
    }
  }

  Future<Response<T>> delete<T>(
    String p4k4PibDWlSH, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await dio.delete<T>(
        p4k4PibDWlSH,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      vqdF1kc30Sokb.e('DELETE request failed: $p4k4PibDWlSH - $e');
      rethrow;
    }
  }

  Future<Response> download(
    String pvSwPVbJuQZY,
    dynamic pfmvRfc5BawI, {
    ProgressCallback? onReceiveProgress,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    bool deleteOnError = true,
    String lengthHeader = Headers.contentLengthHeader,
    Object? data,
    Options? options,
  }) async {
    try {
      return await dio.download(
        pvSwPVbJuQZY,
        pfmvRfc5BawI,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        deleteOnError: deleteOnError,
        lengthHeader: lengthHeader,
        data: data,
        options: options,
      );
    } catch (e) {
      vqdF1kc30Sokb.e('Download failed: $pvSwPVbJuQZY - $e');
      rethrow;
    }
  }

  void cancelRequests([CancelToken? pclouiunCW9]) {
    if (pclouiunCW9 != null) {
      pclouiunCW9.cancel(_obfStr(<int>[
        79,
        176,
        35,
        10,
        30,
        95,
        50,
        192,
        3,
        81,
        15,
        249
      ], <int>[
        193,
        107,
        199,
        160,
        240,
        76,
        247,
        233,
        193,
        51,
        118,
        100,
        224,
        164,
        34,
        229,
        169
      ], <int>[
        190,
        228,
        222,
        191,
        173,
        137,
        12,
        79,
        119,
        8,
        27,
        163,
        234,
        149,
        211,
        142
      ]));
    } else {
      dio.close(force: true);
    }
  }

  void updateBaseUrl(String pQhKeE0f04t) {
    dio.options.baseUrl = pQhKeE0f04t;
  }

  void updateHeaders(Map<String, dynamic> prV2hnbDxEb2) {
    dio.options.headers.addAll(prV2hnbDxEb2);
  }

  /// 生成curl命令字符串
  String getCurlCommand(
    String pA2fmHbPuuWn,
    String p3ZfCxXRyEjb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) {
    final lFsPo140F11 = RequestOptions(
      method: pA2fmHbPuuWn,
      path: p3ZfCxXRyEjb,
      baseUrl: dio.options.baseUrl,
      data: data,
      queryParameters: queryParameters ?? {},
      headers: {...dio.options.headers, ...(headers ?? {})},
    );

    return tRmluAbRlgPn.getCurlCommand(lFsPo140F11);
  }
}
