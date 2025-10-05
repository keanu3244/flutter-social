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

class twC25AbbdGjj {
  static final twC25AbbdGjj _fYS2GQbgpCiw = twC25AbbdGjj._();
  factory twC25AbbdGjj() => _fYS2GQbgpCiw;

  late final Dio dio;

  twC25AbbdGjj._() {
    // 初始化加密工具
    vF6cXTlJoXcb.init();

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

    _mI5tcmcu3UYZ();
  }

  void _mI5tcmcu3UYZ() {
    dio.interceptors.addAll([
      tixEntIH42V(),
      tds3NNb3bOm7(),
      tKeKzWbAYMhP(dio: dio),
      tnpAlbbMMGHM(),
      if (const bool.fromEnvironment('DEBUG', defaultValue: true)) ...[
        tizGkXbef2hY(printCurl: true),
        tRyRQ3bOLSCP(logger: vSHuVqccsSzm.logger),
      ],
    ]);
  }

  // 统一封装：直接获取 ApiResponse，并按需解析 data
  Future<t6ws7XpPVdy<R>> getApi<R>(
    String pRH7AojYocQ, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lE7r5obmpZRQ = await dio.request<Map<String, dynamic>>(
      pRH7AojYocQ,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        222,
        47,
        15,
        246,
        252,
        119,
        253,
        163,
        225,
        148,
        208,
        101
      ], <int>[
        56,
        220,
        128
      ], <int>[
        112,
        138,
        181,
        34,
        254,
        92,
        146,
        161,
        228,
        26,
        9,
        53,
        209,
        128,
        78,
        97
      ])),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    return t6ws7XpPVdy.fromJson(
        lE7r5obmpZRQ.data ?? <String, dynamic>{}, fromJson);
  }

  Future<t6ws7XpPVdy<R>> postApi<R>(
    String pcVuKwIifXJ, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lVI5nOcu4bN = await dio.request<Map<String, dynamic>>(
      pcVuKwIifXJ,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        152,
        59,
        221,
        225,
        63,
        205,
        31,
        58,
        101,
        153,
        84,
        65
      ], <int>[
        34,
        91,
        54,
        190
      ], <int>[
        139,
        201,
        19,
        170,
        5,
        240,
        133,
        1,
        201,
        129,
        101,
        140,
        80,
        121,
        140,
        60
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return t6ws7XpPVdy.fromJson(
        lVI5nOcu4bN.data ?? <String, dynamic>{}, fromJson);
  }

  // Convenience: directly return parsed data or throw on business error
  Future<R> getDataOrThrow<R>(
    String pRBOsIbiBGgt, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final l868KccS4bpr = await getApi<R>(
      pRBOsIbiBGgt,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return l868KccS4bpr.requireData();
  }

  Future<R> postDataOrThrow<R>(
    String pue78sbYXIH, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lQglJIbCms2M = await postApi<R>(
      pue78sbYXIH,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lQglJIbCms2M.requireData();
  }

  Future<R> putDataOrThrow<R>(
    String pfA3RgcN282m, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lFeXIoeFHSi = await putApi<R>(
      pfA3RgcN282m,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lFeXIoeFHSi.requireData();
  }

  Future<R> deleteDataOrThrow<R>(
    String pmQiTkqvWUw, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final lV76YxL225hb = await deleteApi<R>(
      pmQiTkqvWUw,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      fromJson: fromJson,
    );
    return lV76YxL225hb.requireData();
  }

  Future<t6ws7XpPVdy<R>> putApi<R>(
    String pMwLRbQle5E, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lhiLmscqkfr6 = await dio.request<Map<String, dynamic>>(
      pMwLRbQle5E,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        9,
        57,
        106,
        73,
        35,
        94,
        125,
        37,
        55,
        60,
        143,
        56
      ], <int>[
        184,
        39,
        252
      ], <int>[
        103,
        218,
        77,
        41,
        176,
        38,
        23,
        74,
        98,
        43,
        17,
        200,
        251,
        87,
        134,
        72
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return t6ws7XpPVdy.fromJson(
        lhiLmscqkfr6.data ?? <String, dynamic>{}, fromJson);
  }

  Future<t6ws7XpPVdy<R>> deleteApi<R>(
    String pqVWSecqR5tE, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final lIWueAbjjbIh = await dio.request<Map<String, dynamic>>(
      pqVWSecqR5tE,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        188,
        0,
        151,
        147,
        105,
        59,
        197,
        168,
        148,
        255,
        184,
        9
      ], <int>[
        11,
        68,
        157,
        64,
        83,
        188
      ], <int>[
        215,
        177,
        114,
        121,
        58,
        223,
        234,
        141,
        62,
        98,
        5,
        106,
        253,
        97,
        101,
        27
      ])),
      cancelToken: cancelToken,
    );
    return t6ws7XpPVdy.fromJson(
        lIWueAbjjbIh.data ?? <String, dynamic>{}, fromJson);
  }

  Future<Response<T>> get<T>(
    String pfsj9S3N7Pm, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.get<T>(
        pfsj9S3N7Pm,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vSHuVqccsSzm.e('GET request failed: $pfsj9S3N7Pm - $e');
      rethrow;
    }
  }

  Future<Response<T>> post<T>(
    String pDGmInbwMSrbb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.post<T>(
        pDGmInbwMSrbb,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vSHuVqccsSzm.e('POST request failed: $pDGmInbwMSrbb - $e');
      rethrow;
    }
  }

  Future<Response<T>> put<T>(
    String pJ31FB2XNtZ, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.put<T>(
        pJ31FB2XNtZ,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vSHuVqccsSzm.e('PUT request failed: $pJ31FB2XNtZ - $e');
      rethrow;
    }
  }

  Future<Response<T>> delete<T>(
    String pQQASz1qeyq, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await dio.delete<T>(
        pQQASz1qeyq,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      vSHuVqccsSzm.e('DELETE request failed: $pQQASz1qeyq - $e');
      rethrow;
    }
  }

  Future<Response> download(
    String pnfoHLbTaAxjb,
    dynamic pWRIyXb2hqrP, {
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
        pnfoHLbTaAxjb,
        pWRIyXb2hqrP,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        deleteOnError: deleteOnError,
        lengthHeader: lengthHeader,
        data: data,
        options: options,
      );
    } catch (e) {
      vSHuVqccsSzm.e('Download failed: $pnfoHLbTaAxjb - $e');
      rethrow;
    }
  }

  void cancelRequests([CancelToken? pgzhUnhl41ab]) {
    if (pgzhUnhl41ab != null) {
      pgzhUnhl41ab.cancel(_obfStr(<int>[
        139,
        12,
        155,
        167,
        186,
        249,
        134,
        217,
        224,
        180,
        156,
        217
      ], <int>[
        186,
        173,
        172,
        122,
        140,
        137,
        21,
        180,
        77,
        181,
        87,
        210,
        57,
        194,
        205,
        239,
        173
      ], <int>[
        245,
        249,
        123,
        27,
        189,
        4,
        219,
        232,
        146,
        151,
        222,
        14,
        41,
        15,
        253,
        74
      ]));
    } else {
      dio.close(force: true);
    }
  }

  void updateBaseUrl(String pymLwrfNa4h) {
    dio.options.baseUrl = pymLwrfNa4h;
  }

  void updateHeaders(Map<String, dynamic> pS9A7ubRi46ab) {
    dio.options.headers.addAll(pS9A7ubRi46ab);
  }

  /// 生成curl命令字符串
  String getCurlCommand(
    String pvQKbEbkiZ6db,
    String p7iMhQFvOzw, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) {
    final lmKTSjDUEm1 = RequestOptions(
      method: pvQKbEbkiZ6db,
      path: p7iMhQFvOzw,
      baseUrl: dio.options.baseUrl,
      data: data,
      queryParameters: queryParameters ?? {},
      headers: {...dio.options.headers, ...(headers ?? {})},
    );

    return tizGkXbef2hY.getCurlCommand(lmKTSjDUEm1);
  }
}
