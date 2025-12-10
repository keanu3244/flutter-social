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
      response.requestOptions.extra['agwDecrypted'] = true;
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

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final response = err.response;
    if (response != null && response.data != null) {
      try {
        // 失败场景同样尝试解密，方便后续日志输出与错误处理
        response.data = _cipher.unwrapResponse(response);
        response.requestOptions.extra['agwDecrypted'] = true;
      } catch (error, stackTrace) {
        appLogger.logger.w(
          '[HTTP][AGW] 解密错误响应失败: ${err.requestOptions.uri}',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }

    super.onError(err, handler);
  }
}
