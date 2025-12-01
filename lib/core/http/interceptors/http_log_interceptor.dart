import 'dart:convert';

import 'package:dio/dio.dart';

import '../../logger/app_logger.dart';
import '../agw_cipher.dart';

class HttpLogInterceptor extends Interceptor {
  HttpLogInterceptor({AgwCipher? cipher}) : _cipher = cipher ?? const AgwCipher();

  static const _kOriginalUri = 'http_log:original_uri';
  static const _kOriginalMethod = 'http_log:original_method';
  static const _kOriginalHeaders = 'http_log:original_headers';
  static const _kOriginalQuery = 'http_log:original_query';
  static const _kOriginalBody = 'http_log:original_body';
  static const int _maxLogLength = 8000;

  final AgwCipher _cipher;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final uri = options.uri;
    final method = options.method;
    final headers = Map<String, dynamic>.from(options.headers);
    final query = Map<String, dynamic>.from(options.queryParameters);
    final bodySummary = _stringify(_normalizeBody(options.data));

    options
      ..extra[_kOriginalUri] = uri.toString()
      ..extra[_kOriginalMethod] = method
      ..extra[_kOriginalHeaders] = headers
      ..extra[_kOriginalQuery] = query
      ..extra[_kOriginalBody] = bodySummary;

    appLogger.logger.i(
      '[HTTP][REQ] $method $uri query=$query headers=${_stringifyHeaders(headers)} body=$bodySummary',
    );

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final origin = _buildOrigin(response.requestOptions);
    final dataString = _stringify(
      _maybeDecryptAgw(response.requestOptions, response.data, response),
    );
    appLogger.logger.i(
      '[HTTP][RESP] ${origin.method} ${origin.uri} status=${response.statusCode} data=$dataString',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final origin = _buildOrigin(err.requestOptions);
    final response = err.response;
    final status = response?.statusCode;
    final dataString = _stringify(
      response == null ? null : _maybeDecryptAgw(err.requestOptions, response.data, response),
    );
    appLogger.logger.e(
      '[HTTP][ERROR] ${origin.method} ${origin.uri} status=$status type=${err.type} message=${err.message} data=$dataString',
    );
    handler.next(err);
  }

  _RequestOrigin _buildOrigin(RequestOptions options) {
    return _RequestOrigin(
      method: options.extra[_kOriginalMethod] as String? ?? options.method,
      uri: options.extra[_kOriginalUri] as String? ?? options.uri.toString(),
    );
  }

  dynamic _normalizeBody(dynamic data) {
    if (data is FormData) {
      return {
        'fields': {for (final field in data.fields) field.key: field.value},
        'files': [
          for (final file in data.files)
            {
              'key': file.key,
              'name': file.value.filename,
            },
        ],
      };
    }
    return data;
  }

  String _stringify(dynamic data) {
    if (data == null) return '<empty>';
    if (data is String) return _truncate(data);
    try {
      return _truncate(jsonEncode(data));
    } catch (_) {
      return _truncate(data.toString());
    }
  }

  String _stringifyHeaders(Map<String, dynamic> headers) {
    final masked = Map<String, dynamic>.from(headers);
    const sensitiveKeys = [
      'Authorization',
      'authorization',
      'token',
      'Token',
      'cookie',
      'Cookie',
      'X-Auth-Token',
      'x-auth-token',
      'Set-Cookie',
    ];
    for (final key in sensitiveKeys) {
      if (masked.containsKey(key)) {
        masked[key] = '<masked>';
      }
    }
    return _stringify(masked);
  }

  dynamic _maybeDecryptAgw(
    RequestOptions options,
    dynamic data,
    Response<dynamic>? response,
  ) {
    if (response == null || !_isAgwWrapped(options) || _isAgwDecrypted(options)) {
      return data;
    }
    if (data is Map || data is List) return data;
    try {
      final tmp = Response(
        requestOptions: response.requestOptions,
        data: response.data,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
        headers: response.headers,
        isRedirect: response.isRedirect,
        redirects: response.redirects,
        extra: response.extra,
      );
      return _cipher.unwrapResponse(tmp);
    } catch (_) {
      return data;
    }
  }

  bool _isAgwWrapped(RequestOptions options) => options.extra['agwWrapped'] == true;

  bool _isAgwDecrypted(RequestOptions options) => options.extra['agwDecrypted'] == true;

  String _truncate(String input) {
    if (input.length <= _maxLogLength) return input;
    final remaining = input.length - _maxLogLength;
    return '${input.substring(0, _maxLogLength)}...(truncated $remaining chars)';
  }
}

class _RequestOrigin {
  _RequestOrigin({required this.method, required this.uri});

  final String method;
  final String uri;
}
