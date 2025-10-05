import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class tRyRQ3bOLSCP extends Interceptor {
  final Logger logger;
  final bool logRequest;
  final bool logResponse;
  final bool logError;

  tRyRQ3bOLSCP(
      {required this.logger,
      this.logRequest = true,
      this.logResponse = true,
      this.logError = true});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (logRequest) {
      logger.d('🚀 REQUEST[${options.method}] => ${options.uri}');
      logger.d('Headers: ${options.headers}');
      if (options.data != null) {
        logger.d('Data: ${options.data}');
      }
      if (options.queryParameters.isNotEmpty) {
        logger.d('Query Parameters: ${options.queryParameters}');
      }
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (logResponse) {
      logger.d(
          '✅ RESPONSE[${response.statusCode}] => ${response.requestOptions.uri}');
      logger.d('Response Headers: ${response.headers}');
      if (response.data != null) {
        logger.d('Response Data: ${response.data}');
      }
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    if (logError) {
      logger.e(
          '❌ ERROR[${err.response?.statusCode}] => ${err.requestOptions.uri}');
      logger.e('Error Type: ${err.type}');
      logger.e('Error Message: ${err.message}');
      if (err.response != null) {
        logger.e('Error Response: ${err.response?.data}');
      }
      if (err.stackTrace != null) {
        logger.e('Stack Trace: ${err.stackTrace}');
      }
    }
    super.onError(err, handler);
  }
}
