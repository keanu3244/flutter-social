import 'dart:convert';

import 'package:dio/dio.dart';

import '../../logger/app_logger.dart';

import '../agw_cipher.dart';

/// 按照原生客户端的 AGW 协议，对请求与响应进行统一处理。
class AgwInterceptor extends Interceptor {
  AgwInterceptor({AgwCipher? cipher}) : _cipher = cipher ?? const AgwCipher();

  final AgwCipher _cipher;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    try {
      final Object? requestData = options.data;
      String? bodyString;
      if (requestData is Map) {
        bodyString = jsonEncode(requestData);
      } else if (requestData is FormData) {
        bodyString = jsonEncode({
          for (final MapEntry<String, Object?> entry in requestData.fields)
            entry.key: entry.value,
        });
      } else if (requestData != null) {
        bodyString = requestData.toString();
      }
      appLogger.logger.i(
        '[HTTP][AGW] ${options.method} ${options.uri} body=${bodyString ?? "<empty>"}',
      );

      final transformed = _cipher.wrapRequest(options);
      super.onRequest(transformed, handler);
    } on DioException catch (error) {
      handler.reject(error);
    } catch (error, stackTrace) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          stackTrace: stackTrace,
          type: DioExceptionType.unknown,
        ),
      );
    }
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    try {
      final decoded = _cipher.unwrapResponse(response);
      response.data = decoded;
      super.onResponse(response, handler);
    } on DioException catch (error) {
      handler.reject(error);
    } catch (error, stackTrace) {
      handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: error,
          stackTrace: stackTrace,
          type: DioExceptionType.badResponse,
        ),
      );
    }
  }
}
