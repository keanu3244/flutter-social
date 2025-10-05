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

class tOesmscLzKxgb {
  static final tOesmscLzKxgb _fDxFqWbitjBK = tOesmscLzKxgb._();
  factory tOesmscLzKxgb() => _fDxFqWbitjBK;

  late final Dio dio;

  tOesmscLzKxgb._() {
    // 初始化加密工具
    vAaZAAlurxI.init();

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

    _mmjyoQb6hWAS();
  }

  void _mmjyoQb6hWAS() {
    dio.interceptors.addAll([
      t0wEKyWtM8c(),
      tNUMuxbKhx3G(),
      twkvslbWzG4x(dio: dio),
      tcRAq9QSH6E(),
      if (const bool.fromEnvironment('DEBUG', defaultValue: true)) ...[
        tdhc4lcOVxWb(printCurl: true),
        tQh6m9bY54ld(logger: vv2M49bh76Ol.logger),
      ],
    ]);
  }

  // 统一封装：直接获取 ApiResponse，并按需解析 data
  Future<tadK8nl0ykk<R>> getApi<R>(
    String pxXSO1M8FMt, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final l3SfM6b79GhJ = await dio.request<Map<String, dynamic>>(
      pxXSO1M8FMt,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        172,
        128,
        249,
        185,
        41,
        194,
        215,
        180,
        41,
        226,
        214,
        12
      ], <int>[
        190,
        34,
        116
      ], <int>[
        216,
        177,
        48,
        172,
        99,
        114,
        142,
        158,
        233,
        125,
        230,
        62,
        145,
        234,
        27,
        25
      ])),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    return tadK8nl0ykk.fromJson(
        l3SfM6b79GhJ.data ?? <String, dynamic>{}, fromJson);
  }

  Future<tadK8nl0ykk<R>> postApi<R>(
    String piiFHNVClEdb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lukZ9HuEqeeb = await dio.request<Map<String, dynamic>>(
      piiFHNVClEdb,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        221,
        14,
        20,
        122,
        35,
        208,
        110,
        117,
        133,
        17,
        25,
        63
      ], <int>[
        21,
        69,
        220,
        50
      ], <int>[
        51,
        155,
        244,
        28,
        3,
        102,
        84,
        68,
        107,
        57,
        44,
        95,
        35,
        162,
        89,
        36
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return tadK8nl0ykk.fromJson(
        lukZ9HuEqeeb.data ?? <String, dynamic>{}, fromJson);
  }

  // Convenience: directly return parsed data or throw on business error
  Future<R> getDataOrThrow<R>(
    String poJP6ObctUeL, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lGaE0kczF7yH = await getApi<R>(
      poJP6ObctUeL,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lGaE0kczF7yH.requireData();
  }

  Future<R> postDataOrThrow<R>(
    String p36gV2bRMV3n, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lcfqNLb3Uk5p = await postApi<R>(
      p36gV2bRMV3n,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lcfqNLb3Uk5p.requireData();
  }

  Future<R> putDataOrThrow<R>(
    String pqTZLJbREDay, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lsreZQ7r8Kz = await putApi<R>(
      pqTZLJbREDay,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lsreZQ7r8Kz.requireData();
  }

  Future<R> deleteDataOrThrow<R>(
    String piHUvyoo3dL, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final lBTzKVs2gs = await deleteApi<R>(
      piHUvyoo3dL,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      fromJson: fromJson,
    );
    return lBTzKVs2gs.requireData();
  }

  Future<tadK8nl0ykk<R>> putApi<R>(
    String pAct32eqfdX, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final l9akXObwN88g = await dio.request<Map<String, dynamic>>(
      pAct32eqfdX,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        108,
        56,
        170,
        120,
        196,
        254,
        121,
        218,
        161,
        99,
        190,
        235
      ], <int>[
        89,
        80,
        52
      ], <int>[
        18,
        73,
        100,
        126,
        210,
        170,
        75,
        243,
        125,
        104,
        161,
        47,
        141,
        0,
        121,
        68
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return tadK8nl0ykk.fromJson(
        l9akXObwN88g.data ?? <String, dynamic>{}, fromJson);
  }

  Future<tadK8nl0ykk<R>> deleteApi<R>(
    String pGwhp8b85v1Q, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final lc4yKscYdQPc = await dio.request<Map<String, dynamic>>(
      pGwhp8b85v1Q,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        175,
        43,
        43,
        63,
        93,
        189,
        131,
        109,
        52,
        153,
        228,
        6
      ], <int>[
        117,
        208,
        203,
        79,
        122,
        36
      ], <int>[
        245,
        16,
        216,
        160,
        255,
        31,
        186,
        0,
        133,
        4,
        71,
        253,
        234,
        50,
        197,
        39
      ])),
      cancelToken: cancelToken,
    );
    return tadK8nl0ykk.fromJson(
        lc4yKscYdQPc.data ?? <String, dynamic>{}, fromJson);
  }

  Future<Response<T>> get<T>(
    String p9AYyPHc7ml, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.get<T>(
        p9AYyPHc7ml,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vv2M49bh76Ol.e('GET request failed: $p9AYyPHc7ml - $e');
      rethrow;
    }
  }

  Future<Response<T>> post<T>(
    String p2WWwbcCHy1jb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.post<T>(
        p2WWwbcCHy1jb,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vv2M49bh76Ol.e('POST request failed: $p2WWwbcCHy1jb - $e');
      rethrow;
    }
  }

  Future<Response<T>> put<T>(
    String pYfA5mBjYgj, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.put<T>(
        pYfA5mBjYgj,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vv2M49bh76Ol.e('PUT request failed: $pYfA5mBjYgj - $e');
      rethrow;
    }
  }

  Future<Response<T>> delete<T>(
    String pWF43RAtR8y, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await dio.delete<T>(
        pWF43RAtR8y,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      vv2M49bh76Ol.e('DELETE request failed: $pWF43RAtR8y - $e');
      rethrow;
    }
  }

  Future<Response> download(
    String pgd9NlcLJZB8,
    dynamic pQ9VQwbbg2kJ, {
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
        pgd9NlcLJZB8,
        pQ9VQwbbg2kJ,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        deleteOnError: deleteOnError,
        lengthHeader: lengthHeader,
        data: data,
        options: options,
      );
    } catch (e) {
      vv2M49bh76Ol.e('Download failed: $pgd9NlcLJZB8 - $e');
      rethrow;
    }
  }

  void cancelRequests([CancelToken? p6s0n4Srygq]) {
    if (p6s0n4Srygq != null) {
      p6s0n4Srygq.cancel(_obfStr(<int>[
        101,
        81,
        6,
        252,
        235,
        38,
        177,
        10,
        216,
        29,
        69,
        128
      ], <int>[
        219,
        195,
        2,
        153,
        227,
        27,
        224,
        51,
        185,
        73,
        197,
        172,
        236,
        136,
        30,
        2,
        160
      ], <int>[
        177,
        5,
        11,
        138,
        175,
        152,
        115,
        76,
        180,
        118,
        254,
        173,
        159,
        253,
        9,
        253
      ]));
    } else {
      dio.close(force: true);
    }
  }

  void updateBaseUrl(String py4nFM4knuZ) {
    dio.options.baseUrl = py4nFM4knuZ;
  }

  void updateHeaders(Map<String, dynamic> peXfgccY9ykw) {
    dio.options.headers.addAll(peXfgccY9ykw);
  }

  /// 生成curl命令字符串
  String getCurlCommand(
    String pUgjCBbB8AgB,
    String p0PhFgnDmCj, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) {
    final lR2PJwKUgi1 = RequestOptions(
      method: pUgjCBbB8AgB,
      path: p0PhFgnDmCj,
      baseUrl: dio.options.baseUrl,
      data: data,
      queryParameters: queryParameters ?? {},
      headers: {...dio.options.headers, ...(headers ?? {})},
    );

    return tdhc4lcOVxWb.getCurlCommand(lR2PJwKUgi1);
  }
}
