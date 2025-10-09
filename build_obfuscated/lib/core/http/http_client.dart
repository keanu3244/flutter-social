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

class tbm2p1bTu93c {
  static final tbm2p1bTu93c _feCxk8be7UhA = tbm2p1bTu93c._();
  factory tbm2p1bTu93c() => _feCxk8be7UhA;

  late final Dio dio;

  tbm2p1bTu93c._() {
    // 初始化加密工具
    viwoQRvcpgc.init();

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

    _mziBhacnBobq();
  }

  void _mziBhacnBobq() {
    dio.interceptors.addAll([
      t6BSHjbM41Yk(),
      txSvrqchOHmZ(),
      tSwIArcTG3If(dio: dio),
      trPUglCexQ6(),
      if (const bool.fromEnvironment('DEBUG', defaultValue: true)) ...[
        tzXHDdcsau7s(printCurl: true),
        tYYssbchgCCz(logger: vQN4V4bC0alI.logger),
      ],
    ]);
  }

  // 统一封装：直接获取 ApiResponse，并按需解析 data
  Future<t5u9ifbNbffgb<R>> getApi<R>(
    String puLucT82sHo, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lhW3wLbzzCDH = await dio.request<Map<String, dynamic>>(
      puLucT82sHo,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        252,
        56,
        15,
        140,
        62,
        92,
        144,
        166,
        21,
        255,
        32,
        196
      ], <int>[
        114,
        218,
        176
      ], <int>[
        229,
        95,
        11,
        72,
        55,
        44,
        222,
        27,
        225,
        192,
        234,
        98,
        52,
        82,
        165,
        251
      ])),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    return t5u9ifbNbffgb.fromJson(
        lhW3wLbzzCDH.data ?? <String, dynamic>{}, fromJson);
  }

  Future<t5u9ifbNbffgb<R>> postApi<R>(
    String p0LXwyKgeup, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lYfa8abVIDv2 = await dio.request<Map<String, dynamic>>(
      p0LXwyKgeup,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        127,
        157,
        132,
        146,
        8,
        134,
        78,
        21,
        11,
        70,
        16,
        15
      ], <int>[
        138,
        175,
        102,
        142
      ], <int>[
        31,
        153,
        115,
        142,
        50,
        174,
        221,
        4,
        245,
        89,
        56,
        140,
        222,
        71,
        139,
        254
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return t5u9ifbNbffgb.fromJson(
        lYfa8abVIDv2.data ?? <String, dynamic>{}, fromJson);
  }

  // Convenience: directly return parsed data or throw on business error
  Future<R> getDataOrThrow<R>(
    String pmYvgncPKpsh, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lniGX7bm5bYu = await getApi<R>(
      pmYvgncPKpsh,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lniGX7bm5bYu.requireData();
  }

  Future<R> postDataOrThrow<R>(
    String pO1vBwbtadXf, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lAMuAJbgkwJf = await postApi<R>(
      pO1vBwbtadXf,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lAMuAJbgkwJf.requireData();
  }

  Future<R> putDataOrThrow<R>(
    String pttlizbB2aqh, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lxFGA4XL4Kdb = await putApi<R>(
      pttlizbB2aqh,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return lxFGA4XL4Kdb.requireData();
  }

  Future<R> deleteDataOrThrow<R>(
    String pYZoVd6CSpm, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final l4ZXWK0yThjb = await deleteApi<R>(
      pYZoVd6CSpm,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      fromJson: fromJson,
    );
    return l4ZXWK0yThjb.requireData();
  }

  Future<t5u9ifbNbffgb<R>> putApi<R>(
    String piL838W1BTf, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final lX6WuMb8dOph = await dio.request<Map<String, dynamic>>(
      piL838W1BTf,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        126,
        21,
        189,
        216,
        135,
        1,
        63,
        114,
        215,
        219,
        122,
        217
      ], <int>[
        254,
        104,
        162
      ], <int>[
        6,
        223,
        193,
        144,
        204,
        153,
        243,
        62,
        58,
        24,
        29,
        193,
        30,
        49,
        121,
        1
      ])),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return t5u9ifbNbffgb.fromJson(
        lX6WuMb8dOph.data ?? <String, dynamic>{}, fromJson);
  }

  Future<t5u9ifbNbffgb<R>> deleteApi<R>(
    String p09Kc3bUKz7I, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final l3muBPbC28St = await dio.request<Map<String, dynamic>>(
      p09Kc3bUKz7I,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
          method: _obfStr(<int>[
        31,
        239,
        104,
        130,
        73,
        46,
        133,
        109,
        82,
        221,
        133,
        211
      ], <int>[
        10,
        162,
        150,
        164,
        253,
        0
      ], <int>[
        158,
        91,
        31,
        96,
        66,
        190,
        52,
        150,
        7,
        8,
        118,
        40,
        224,
        125,
        170,
        68
      ])),
      cancelToken: cancelToken,
    );
    return t5u9ifbNbffgb.fromJson(
        l3muBPbC28St.data ?? <String, dynamic>{}, fromJson);
  }

  Future<Response<T>> get<T>(
    String pcq96ucjFef, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.get<T>(
        pcq96ucjFef,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vQN4V4bC0alI.e('GET request failed: $pcq96ucjFef - $e');
      rethrow;
    }
  }

  Future<Response<T>> post<T>(
    String ppi5qYbYTo4R, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.post<T>(
        ppi5qYbYTo4R,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vQN4V4bC0alI.e('POST request failed: $ppi5qYbYTo4R - $e');
      rethrow;
    }
  }

  Future<Response<T>> put<T>(
    String pABVomHjcYeb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.put<T>(
        pABVomHjcYeb,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      vQN4V4bC0alI.e('PUT request failed: $pABVomHjcYeb - $e');
      rethrow;
    }
  }

  Future<Response<T>> delete<T>(
    String p7dfXCEniTc, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await dio.delete<T>(
        p7dfXCEniTc,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      vQN4V4bC0alI.e('DELETE request failed: $p7dfXCEniTc - $e');
      rethrow;
    }
  }

  Future<Response> download(
    String pj2HgCbrCk2g,
    dynamic pqVi4kcmO1Ki, {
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
        pj2HgCbrCk2g,
        pqVi4kcmO1Ki,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        deleteOnError: deleteOnError,
        lengthHeader: lengthHeader,
        data: data,
        options: options,
      );
    } catch (e) {
      vQN4V4bC0alI.e('Download failed: $pj2HgCbrCk2g - $e');
      rethrow;
    }
  }

  void cancelRequests([CancelToken? pS618Hg3GKcb]) {
    if (pS618Hg3GKcb != null) {
      pS618Hg3GKcb.cancel(_obfStr(<int>[
        239,
        124,
        120,
        118,
        118,
        189,
        68,
        31,
        51,
        40,
        222,
        135
      ], <int>[
        10,
        204,
        198,
        225,
        200,
        117,
        28,
        104,
        24,
        166,
        214,
        210,
        130,
        230,
        25,
        29,
        194
      ], <int>[
        249,
        3,
        24,
        200,
        62,
        37,
        204,
        108,
        244,
        87,
        220,
        238,
        22,
        178,
        197,
        110
      ]));
    } else {
      dio.close(force: true);
    }
  }

  void updateBaseUrl(String pnTYFQPF4tv) {
    dio.options.baseUrl = pnTYFQPF4tv;
  }

  void updateHeaders(Map<String, dynamic> pwCoWNbXepEx) {
    dio.options.headers.addAll(pwCoWNbXepEx);
  }

  /// 生成curl命令字符串
  String getCurlCommand(
    String p9bOeMblI1d,
    String pU91HXtXPVcb, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) {
    final lN1J7RSFgL0 = RequestOptions(
      method: p9bOeMblI1d,
      path: pU91HXtXPVcb,
      baseUrl: dio.options.baseUrl,
      data: data,
      queryParameters: queryParameters ?? {},
      headers: {...dio.options.headers, ...(headers ?? {})},
    );

    return tzXHDdcsau7s.getCurlCommand(lN1J7RSFgL0);
  }
}
