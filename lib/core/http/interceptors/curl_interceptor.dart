import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

class CurlInterceptor extends Interceptor {
  final bool printCurl;

  CurlInterceptor({this.printCurl = true});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final isAgwWrapped = options.extra['agwWrapped'] == true;
    if (printCurl && !isAgwWrapped) {
      final curl = _generateCurlCommand(options);
      appLogger.logger.d('cURL: $curl');
    }
    super.onRequest(options, handler);
  }

  String _generateCurlCommand(RequestOptions options) {
    final buffer = StringBuffer();
    buffer.write('curl');

    // 添加方法
    buffer.write(' -X ${options.method}');

    // 添加URL
    final uri = options.uri;
    buffer.write(' "${uri.toString()}"');

    // 添加请求头
    options.headers.forEach((key, value) {
      if (value != null) {
        buffer.write(' -H "$key: $value"');
      }
    });

    // 添加请求体
    if (options.data != null) {
      String? dataString;

      if (options.data is FormData) {
        // 处理FormData
        final formData = options.data as FormData;
        buffer.write(' --form');
        for (final field in formData.fields) {
          buffer.write(' --form "${field.key}=${field.value}"');
        }
        for (final file in formData.files) {
          buffer.write(' --form "${file.key}=@${file.value.filename}"');
        }
      } else if (options.data is Map || options.data is List) {
        // 处理JSON数据
        try {
          dataString = jsonEncode(options.data);
        } catch (e) {
          dataString = options.data.toString();
        }
      } else {
        dataString = options.data.toString();
      }

      if (dataString != null && dataString.isNotEmpty) {
        // 转义引号
        final escapedData = dataString.replaceAll('"', '\\"');
        buffer.write(' -d "$escapedData"');
      }
    }

    return buffer.toString();
  }

  /// 获取curl命令字符串（静态方法，可在其他地方调用）
  static String getCurlCommand(RequestOptions options) {
    return CurlInterceptor()._generateCurlCommand(options);
  }
}
