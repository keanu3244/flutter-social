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

class tEeY76bzJVcw {
  static final tEeY76bzJVcw _fTns5YbLi9Og = tEeY76bzJVcw._();
  factory tEeY76bzJVcw() => _fTns5YbLi9Og;

  late final Dio dio;

  tEeY76bzJVcw._() {
    // 初始化加密工具
    v1qkjQoAeSr.init();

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

    _mLXtIpcrS9AF();
  }

  void _mLXtIpcrS9AF() {
    dio.interceptors.addAll([
      tzQcQeUa8r0(),
      tWIQspcyukigb(),
      tnXk6Wb485rB(dio: dio),
      tamowuXSpvc(),
      if (const bool.fromEnvironment('DEBUG', defaultValue: true)) ...[
        t0aHFIbfvSV6(printCurl: true),
        tMf5eicj3ukd(logger: vnjXehcyxKuH.logger),
      ],
    ]);
  }

  // 统一封装：直接获取 ApiResponse，并按需解析 data
  Future<tiq9tmNtBeg<R>> getApi<R>(
    String pKEYB3PHzP9, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lZfCiobohT5hb = await dio.request<Map<String, dynamic>>(
      pKEYB3PHzP9,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        92,
        132,
        119,
        52,
        224,
        120,
        47,
        184,
        201,
        36,
        16,
        202
      ], <int>[
        218,
        215,
        243
      ], <int>[
        236,
        153,
        151,
        101,
        61,
        205,
        134,
        35,
        23,
        224,
        103,
        83,
        213,
        19,
        214,
        155
      ])),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    return tiq9tmNtBeg.fromJson(
        lZfCiobohT5hb.data ?? <String, dynamic>{}, fromJson);
  }

  Future<tiq9tmNtBeg<R>> postApi<R>(
    String pFir9dbfQfdkb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lSugtUyUbDz = await dio.request<Map<String, dynamic>>(
      pFir9dbfQfdkb,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        150,
        203,
        227,
        146,
        136,
        159,
        8,
        126,
        159,
        237,
        15,
        37
      ], <int>[
        192,
        176,
        16,
        11
      ], <int>[
        176,
        133,
        77,
        181,
        59,
        163,
        240,
        18,
        105,
        86,
        52,
        137,
        134,
        92,
        130,
        101
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return tiq9tmNtBeg.fromJson(
        lSugtUyUbDz.data ?? <String, dynamic>{}, fromJson);
  }

  // Convenience: directly return parsed data or throw on business error
  Future<R> getDataOrThrow<R>(
    String ptWiapbNsbY, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lDvnPZbcbhbC = await getApi<R>(
      ptWiapbNsbY,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lDvnPZbcbhbC.requireData();
  }

  Future<R> postDataOrThrow<R>(
    String pUsy7ccZXh9b, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lHFS6Cb3QKFt = await postApi<R>(
      pUsy7ccZXh9b,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lHFS6Cb3QKFt.requireData();
  }

  Future<R> putDataOrThrow<R>(
    String pAC21bctME3hb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lbnClib9QsXJ = await putApi<R>(
      pAC21bctME3hb,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lbnClib9QsXJ.requireData();
  }

  Future<R> deleteDataOrThrow<R>(
    String pJSU6ULWSXP, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final l9t9rxLZdND = await deleteApi<R>(
      pJSU6ULWSXP,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      fromJson: fromJson,
    );
    return l9t9rxLZdND.requireData();
  }

  Future<tiq9tmNtBeg<R>> putApi<R>(
    String pBRkuuoP1A9, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lWIWbqbYXu4m = await dio.request<Map<String, dynamic>>(
      pBRkuuoP1A9,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        200,
        214,
        23,
        115,
        196,
        179,
        226,
        148,
        41,
        237,
        133,
        103
      ], <int>[
        106,
        156,
        28
      ], <int>[
        17,
        253,
        46,
        240,
        2,
        42,
        14,
        195,
        145,
        11,
        154,
        30,
        252,
        251,
        200,
        118
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return tiq9tmNtBeg.fromJson(
        lWIWbqbYXu4m.data ?? <String, dynamic>{}, fromJson);
  }

  Future<tiq9tmNtBeg<R>> deleteApi<R>(
    String psvzxrb9bDXjb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final lv5WQIbsD7SB = await dio.request<Map<String, dynamic>>(
      psvzxrb9bDXjb,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        72,
        19,
        91,
        244,
        248,
        196,
        83,
        0,
        231,
        5,
        187,
        77
      ], <int>[
        103,
        28,
        85,
        20,
        29,
        152
      ], <int>[
        185,
        114,
        191,
        136,
        89,
        28,
        251,
        48,
        33,
        55,
        239,
        235,
        32,
        155,
        146,
        156
      ])),
      cancelToken: cancelToken,
    );
    return tiq9tmNtBeg.fromJson(
        lv5WQIbsD7SB.data ?? <String, dynamic>{}, fromJson);
  }

  Future<Response<T>> get<T>(
    String p1BBjNOrMtx, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.get<T>(
        p1BBjNOrMtx,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vnjXehcyxKuH.e('GET request failed: $p1BBjNOrMtx - $e');
      rethrow;
    }
  }

  Future<Response<T>> post<T>(
    String pYAUDJb8FvWf, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.post<T>(
        pYAUDJb8FvWf,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vnjXehcyxKuH.e('POST request failed: $pYAUDJb8FvWf - $e');
      rethrow;
    }
  }

  Future<Response<T>> put<T>(
    String pxz3O0P2L62, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.put<T>(
        pxz3O0P2L62,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vnjXehcyxKuH.e('PUT request failed: $pxz3O0P2L62 - $e');
      rethrow;
    }
  }

  Future<Response<T>> delete<T>(
    String pzG86YdtWfb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await dio.delete<T>(
        pzG86YdtWfb,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      vnjXehcyxKuH.e('DELETE request failed: $pzG86YdtWfb - $e');
      rethrow;
    }
  }

  Future<Response> download(
    String pDDSHObpFP4N,
    dynamic pxHC6gcfmH4j, {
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
        pDDSHObpFP4N,
        pxHC6gcfmH4j,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        deleteOnError: deleteOnError,
        lengthHeader: lengthHeader,
        data: data,
        options: options,
      );
    } catch (e) {
      vnjXehcyxKuH.e('Download failed: $pDDSHObpFP4N - $e');
      rethrow;
    }
  }

  void cancelRequests([CancelToken? phxnT6n4XeE]) {
    if (phxnT6n4XeE != null) {
      phxnT6n4XeE.cancel(_obfStr(<int>[
        49,
        122,
        112,
        143,
        206,
        144,
        104,
        153,
        23,
        50,
        129,
        25
      ], <int>[
        33,
        127,
        83,
        231,
        177,
        92,
        173,
        38,
        95,
        25,
        219,
        63,
        98,
        26,
        82,
        230,
        118
      ], <int>[
        202,
        14,
        104,
        165,
        4,
        80,
        37,
        181,
        201,
        157,
        76,
        89,
        212,
        247,
        49,
        146
      ]));
    } else {
      dio.close(force: true);
    }
  }

  void updateBaseUrl(String p5vnHj5qk23) {
    dio.options.baseUrl = p5vnHj5qk23;
  }

  void updateHeaders(Map<String, dynamic> pH4cOpb0ACLl) {
    dio.options.headers.addAll(pH4cOpb0ACLl);
  }

  /// 生成curl命令字符串
  String getCurlCommand(
    String pa8MaobudTA0,
    String piLYpY5KCnK, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) {
    final l6Dz3NA8cCO = RequestOptions(
      method: pa8MaobudTA0,
      path: piLYpY5KCnK,
      baseUrl: dio.options.baseUrl,
      data: data,
      queryParameters: queryParameters ?? {},
      headers: {...dio.options.headers, ...(headers ?? {})},
    );

    return t0aHFIbfvSV6.getCurlCommand(l6Dz3NA8cCO);
  }
}
