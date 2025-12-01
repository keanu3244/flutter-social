import 'dart:convert';

import 'package:dio/dio.dart';
import '../../constants/app.dart';
import '../../data/models/api_response.dart';
import 'api_response_ext.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/retry_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/curl_interceptor.dart';
import '../logger/app_logger.dart';
import 'interceptors/agw_interceptor.dart';
import 'interceptors/http_log_interceptor.dart';

export 'package:dio/dio.dart';
export 'api_response_ext.dart';

class HttpClient {
  static final HttpClient _instance = HttpClient._();
  factory HttpClient() => _instance;

  late final Dio dio;

  HttpClient._() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.apiUrl.toString(),
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
        responseType: ResponseType.plain,
        followRedirects: true,
      ),
    );

    _setupInterceptors();
  }

  void _setupInterceptors() {
    dio.interceptors.addAll([
      AuthInterceptor(),
      HttpLogInterceptor(),
      AgwInterceptor(),
      RetryInterceptor(dio: dio),
      ErrorInterceptor(),
      CurlInterceptor(printCurl: true),
    ]);
  }

  // 统一封装：直接获取 ApiResponse，并按需解析 data
  Future<ApiResponse<R>> getApi<R>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final res = await dio.request<dynamic>(
      path,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(method: 'GET'),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    final payload = _ensureJsonMap(res);
    return ApiResponse.fromJson(payload, fromJson);
  }

  Future<ApiResponse<R>> postApi<R>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final res = await dio.request<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(method: 'POST'),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    final payload = _ensureJsonMap(res);
    return ApiResponse.fromJson(payload, fromJson);
  }

  // Convenience: directly return parsed data or throw on business error
  Future<R> getDataOrThrow<R>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final res = await getApi<R>(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return res.requireData();
  }

  Future<R> postDataOrThrow<R>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final res = await postApi<R>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return res.requireData();
  }

  Future<R> putDataOrThrow<R>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final res = await putApi<R>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      fromJson: fromJson,
    );
    return res.requireData();
  }

  Future<R> deleteDataOrThrow<R>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final res = await deleteApi<R>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      fromJson: fromJson,
    );
    return res.requireData();
  }

  Future<ApiResponse<R>> putApi<R>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    R Function(dynamic)? fromJson,
  }) async {
    final res = await dio.request<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(method: 'PUT'),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    final payload = _ensureJsonMap(res);
    return ApiResponse.fromJson(payload, fromJson);
  }

  Future<ApiResponse<R>> deleteApi<R>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    R Function(dynamic)? fromJson,
  }) async {
    final res = await dio.request<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(method: 'DELETE'),
      cancelToken: cancelToken,
    );
    final payload = _ensureJsonMap(res);
    return ApiResponse.fromJson(payload, fromJson);
  }

  Future<Response<T>> get<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.get<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      appLogger.logger.e('GET request failed: $path - $e');
      rethrow;
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      appLogger.logger.e('POST request failed: $path - $e');
      rethrow;
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      appLogger.logger.e('PUT request failed: $path - $e');
      rethrow;
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      appLogger.logger.e('DELETE request failed: $path - $e');
      rethrow;
    }
  }

  Future<Response> download(
    String urlPath,
    dynamic savePath, {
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
        urlPath,
        savePath,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        deleteOnError: deleteOnError,
        lengthHeader: lengthHeader,
        data: data,
        options: options,
      );
    } catch (e) {
      appLogger.logger.e('Download failed: $urlPath - $e');
      rethrow;
    }
  }

  void cancelRequests([CancelToken? cancelToken]) {
    if (cancelToken != null) {
      cancelToken.cancel('Request cancelled');
    } else {
      dio.close(force: true);
    }
  }

  void updateBaseUrl(String baseUrl) {
    dio.options.baseUrl = baseUrl;
  }

  void updateHeaders(Map<String, dynamic> headers) {
    dio.options.headers.addAll(headers);
  }

  Map<String, dynamic> _ensureJsonMap(Response response) {
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return data;
    }

    if (data is String && data.isNotEmpty) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
      } catch (_) {
        // ignore and fall through to error.
      }
    }

    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      error: 'AGW response is not a JSON map',
      type: DioExceptionType.badResponse,
    );
  }

  /// 生成curl命令字符串
  String getCurlCommand(
    String method,
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) {
    final options = RequestOptions(
      method: method,
      path: path,
      baseUrl: dio.options.baseUrl,
      data: data,
      queryParameters: queryParameters ?? {},
      headers: {...dio.options.headers, ...(headers ?? {})},
    );

    return CurlInterceptor.getCurlCommand(options);
  }
}
