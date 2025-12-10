import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../logger/app_logger.dart';
import '../agw_cipher.dart';

/// HTTP 日志拦截器
/// 提供结构化、易读的请求/响应日志输出
///
/// 性能优化：在构建日志内容之前会检查日志级别，
/// 生产环境下 debug 级别日志不会执行任何字符串拼接操作
class HttpLogInterceptor extends Interceptor {
  HttpLogInterceptor({AgwCipher? cipher}) : _cipher = cipher ?? const AgwCipher();

  // 存储原始请求信息的 extra keys
  static const _kOriginalUri = 'http_log:original_uri';
  static const _kOriginalMethod = 'http_log:original_method';
  static const _kOriginalHeaders = 'http_log:original_headers';
  static const _kOriginalQuery = 'http_log:original_query';
  static const _kOriginalBody = 'http_log:original_body';
  static const _kRequestStartTime = 'http_log:request_start_time';

  // 日志长度限制
  static const int _maxBodyLength = 4000;
  static const int _maxLineWidth = 100;

  final AgwCipher _cipher;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 记录请求开始时间（用于计算耗时，即使不输出日志也需要）
    options.extra[_kRequestStartTime] = DateTime.now().millisecondsSinceEpoch;

    // 性能优化：如果 debug 级别不会输出，跳过所有日志构建操作
    if (!appLogger.isLoggable(Level.debug)) {
      handler.next(options);
      return;
    }

    final uri = options.uri;
    final method = options.method;
    final headers = Map<String, dynamic>.from(options.headers);
    final query = Map<String, dynamic>.from(options.queryParameters);
    final body = _normalizeBody(options.data);

    // 保存原始请求信息（用于响应日志）
    options
      ..extra[_kOriginalUri] = uri.toString()
      ..extra[_kOriginalMethod] = method
      ..extra[_kOriginalHeaders] = headers
      ..extra[_kOriginalQuery] = query
      ..extra[_kOriginalBody] = body;

    // 构建请求日志
    final buffer = StringBuffer();
    _appendDivider(buffer, '┌');
    _appendLine(buffer, '🚀 $method ${uri.path}');
    _appendLine(buffer, '⏱ ${_formatDateTime(DateTime.now())}');

    if (query.isNotEmpty) {
      _appendDivider(buffer, '├');
      _appendLine(buffer, 'Query: ${_formatJson(query)}');
    }

    final maskedHeaders = _maskSensitiveHeaders(headers);
    if (maskedHeaders.isNotEmpty) {
      _appendDivider(buffer, '├');
      _appendLine(buffer, 'Headers: ${_formatCompactJson(maskedHeaders)}');
    }

    if (body != null) {
      _appendDivider(buffer, '├');
      _appendLine(buffer, 'Body:');
      _appendMultiLine(buffer, _formatJson(body));
    }

    // 生成 cURL 命令
    final curl = _generateCurlCommand(options);
    _appendDivider(buffer, '├');
    _appendLine(buffer, 'cURL: $curl');

    _appendDivider(buffer, '└');

    appLogger.logger.d(buffer.toString());

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final statusCode = response.statusCode ?? 0;

    // 根据状态码确定日志级别
    final Level logLevel;
    if (statusCode >= 200 && statusCode < 300) {
      logLevel = Level.debug;
    } else if (statusCode >= 400 && statusCode < 500) {
      logLevel = Level.warning;
    } else {
      logLevel = Level.info;
    }

    // 性能优化：如果该级别不会输出，跳过日志构建
    if (!appLogger.isLoggable(logLevel)) {
      handler.next(response);
      return;
    }

    final origin = _buildOrigin(response.requestOptions);
    final duration = _calculateDuration(response.requestOptions);
    final statusIcon = _getStatusIcon(statusCode);

    // 尝试解密响应数据
    final data = _maybeDecryptAgw(
      response.requestOptions,
      response.data,
      response,
    );

    final buffer = StringBuffer();
    _appendDivider(buffer, '┌');
    _appendLine(buffer, '$statusIcon $statusCode ${origin.method} ${Uri.parse(origin.uri).path}  [${duration}ms]');
    _appendDivider(buffer, '├');
    _appendLine(buffer, 'Response:');
    _appendMultiLine(buffer, _formatJson(data));
    _appendDivider(buffer, '└');

    // 根据状态码选择日志级别输出
    if (statusCode >= 200 && statusCode < 300) {
      appLogger.logger.d(buffer.toString());
    } else if (statusCode >= 400 && statusCode < 500) {
      appLogger.logger.w(buffer.toString());
    } else {
      appLogger.logger.i(buffer.toString());
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // 性能优化：如果 error 级别不会输出，跳过日志构建
    // 注意：error 级别在生产环境通常都会输出
    if (!appLogger.isLoggable(Level.error)) {
      handler.next(err);
      return;
    }

    final origin = _buildOrigin(err.requestOptions);
    final duration = _calculateDuration(err.requestOptions);
    final response = err.response;
    final statusCode = response?.statusCode;

    // 尝试解密错误响应
    final data = response == null
        ? null
        : _maybeDecryptAgw(err.requestOptions, response.data, response);

    final buffer = StringBuffer();
    _appendDivider(buffer, '┌');
    _appendLine(buffer, '❌ ${statusCode ?? 'N/A'} ${origin.method} ${Uri.parse(origin.uri).path}  [${duration}ms]');
    _appendDivider(buffer, '├');
    _appendLine(buffer, 'Error Type: ${err.type.name}');
    if (err.message != null) {
      _appendLine(buffer, 'Message: ${err.message}');
    }
    if (data != null) {
      _appendDivider(buffer, '├');
      _appendLine(buffer, 'Response:');
      _appendMultiLine(buffer, _formatJson(data));
    }
    _appendDivider(buffer, '└');

    appLogger.logger.e(buffer.toString());

    handler.next(err);
  }

  // ========== 辅助方法 ==========

  _RequestOrigin _buildOrigin(RequestOptions options) {
    return _RequestOrigin(
      method: options.extra[_kOriginalMethod] as String? ?? options.method,
      uri: options.extra[_kOriginalUri] as String? ?? options.uri.toString(),
    );
  }

  /// 计算请求耗时
  int _calculateDuration(RequestOptions options) {
    final startTime = options.extra[_kRequestStartTime] as int?;
    if (startTime == null) return 0;
    return DateTime.now().millisecondsSinceEpoch - startTime;
  }

  /// 获取状态码图标
  String _getStatusIcon(int statusCode) {
    if (statusCode >= 200 && statusCode < 300) return '✅';
    if (statusCode >= 400 && statusCode < 500) return '⚠️';
    return '❌';
  }

  /// 格式化日期时间
  String _formatDateTime(DateTime dt) {
    return '${dt.year}-${_pad(dt.month)}-${_pad(dt.day)} '
        '${_pad(dt.hour)}:${_pad(dt.minute)}:${_pad(dt.second)}.${_pad(dt.millisecond, 3)}';
  }

  String _pad(int n, [int width = 2]) => n.toString().padLeft(width, '0');

  /// 规范化请求体
  dynamic _normalizeBody(dynamic data) {
    if (data is FormData) {
      return {
        '_type': 'FormData',
        'fields': {for (final field in data.fields) field.key: field.value},
        'files': [
          for (final file in data.files)
            {'key': file.key, 'name': file.value.filename},
        ],
      };
    }
    return data;
  }

  /// 格式化 JSON（美化输出）
  String _formatJson(dynamic data) {
    if (data == null) return '<empty>';
    if (data is String && data.isEmpty) return '<empty>';

    try {
      final encoder = const JsonEncoder.withIndent('  ');
      final jsonStr = encoder.convert(data);
      return _truncate(jsonStr);
    } catch (_) {
      final str = data.toString();
      return _truncate(str);
    }
  }

  /// 格式化 JSON（紧凑输出，用于 headers）
  String _formatCompactJson(dynamic data) {
    if (data == null) return '<empty>';
    try {
      return _truncate(jsonEncode(data), 500);
    } catch (_) {
      return _truncate(data.toString(), 500);
    }
  }

  /// 脱敏处理敏感 headers
  Map<String, dynamic> _maskSensitiveHeaders(Map<String, dynamic> headers) {
    final masked = <String, dynamic>{};
    const sensitiveKeys = {
      'authorization',
      'token',
      'cookie',
      'set-cookie',
      'x-auth-token',
      'session',
    };

    for (final entry in headers.entries) {
      final keyLower = entry.key.toLowerCase();
      if (sensitiveKeys.contains(keyLower)) {
        masked[entry.key] = '***';
      } else {
        masked[entry.key] = entry.value;
      }
    }
    return masked;
  }

  /// 尝试解密 AGW 响应
  dynamic _maybeDecryptAgw(
    RequestOptions options,
    dynamic data,
    Response<dynamic>? response,
  ) {
    if (response == null) return data;
    if (!_isAgwWrapped(options) || _isAgwDecrypted(options)) return data;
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

  /// 截断过长字符串
  String _truncate(String input, [int maxLength = _maxBodyLength]) {
    if (input.length <= maxLength) return input;
    final remaining = input.length - maxLength;
    return '${input.substring(0, maxLength)}\n... (truncated $remaining chars)';
  }

  /// 生成 cURL 命令
  String _generateCurlCommand(RequestOptions options) {
    final buffer = StringBuffer('curl -X ${options.method}');
    buffer.write(' "${options.uri}"');

    // 添加关键 headers（排除过长或敏感的）
    final importantHeaders = ['Content-Type', 'Accept', 'uid'];
    for (final key in importantHeaders) {
      final value = options.headers[key];
      if (value != null) {
        buffer.write(' -H "$key: $value"');
      }
    }

    // 添加请求体
    if (options.data != null && options.data is! FormData) {
      try {
        final dataStr = options.data is String
            ? options.data as String
            : jsonEncode(options.data);
        if (dataStr.length < 500) {
          final escaped = dataStr.replaceAll('"', '\\"');
          buffer.write(" -d \"$escaped\"");
        } else {
          buffer.write(" -d '<data too long>'");
        }
      } catch (_) {
        buffer.write(" -d '<non-json data>'");
      }
    }

    return buffer.toString();
  }

  // ========== 日志格式化辅助 ==========

  void _appendDivider(StringBuffer buffer, String prefix) {
    buffer.writeln('$prefix${'─' * (_maxLineWidth - 1)}');
  }

  void _appendLine(StringBuffer buffer, String content) {
    buffer.writeln('│ $content');
  }

  void _appendMultiLine(StringBuffer buffer, String content) {
    final lines = content.split('\n');
    for (final line in lines) {
      buffer.writeln('│   $line');
    }
  }
}

class _RequestOrigin {
  _RequestOrigin({required this.method, required this.uri});

  final String method;
  final String uri;
}
