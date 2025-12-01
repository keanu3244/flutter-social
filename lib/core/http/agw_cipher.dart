import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:encrypt/encrypt.dart';

import 'agw_config.dart';

/// 负责将请求按照 AGW 协议打包，并对响应进行解密。
class AgwCipher {
  const AgwCipher();

  static const _contentTypeTextPlain = 'text/plain';

  /// 将普通请求转为 AGW 请求体，并修改 `RequestOptions`。
  RequestOptions wrapRequest(RequestOptions options) {
    final originalUri = options.uri;
    final serviceOrigin = _buildServiceOrigin(originalUri);
    final method = options.method.toUpperCase();

    final queryMap = Map<String, dynamic>.fromEntries(
      originalUri.queryParametersAll.entries.map(
        (entry) => MapEntry(
          entry.key,
          entry.value.length == 1 ? entry.value.first : entry.value,
        ),
      ),
    );

    final headersMap = Map<String, dynamic>.fromEntries(
      options.headers.entries.map((entry) => MapEntry(entry.key, entry.value)),
    );

    final data = options.data;
    if (data is FormData && data.files.isNotEmpty) {
      return _wrapUploadRequest(
        options,
        serviceOrigin: serviceOrigin,
        funcName: originalUri.path.isEmpty ? '/' : originalUri.path,
        method: method,
        urlParams: queryMap,
        headers: headersMap,
        formData: data,
      );
    }

    final packet = _generateSecretPayload(
      serviceName: serviceOrigin,
      funcName: originalUri.path.isEmpty ? '/' : originalUri.path,
      method: method,
      urlParams: queryMap,
      headers: headersMap,
      body: _extractBody(data),
    );

    if (packet == null) {
      throw DioException(
        requestOptions: options,
        error: 'AGW payload encode failed',
        type: DioExceptionType.unknown,
      );
    }

    final encoded = _generateSecretData(packet);
    if (encoded == null) {
      throw DioException(
        requestOptions: options,
        error: 'AGW payload encryption failed',
        type: DioExceptionType.unknown,
      );
    }

    // 将请求重定向至 AGW。
    options
      ..method = 'POST'
      ..baseUrl = AgwConfig.agwUri.toString()
      ..path = '/'
      ..data = encoded
      ..headers['Content-Type'] = _contentTypeTextPlain
      ..queryParameters.clear()
      ..extra['agwWrapped'] = true;

    return options;
  }

  RequestOptions _wrapUploadRequest(
    RequestOptions options, {
    required String serviceOrigin,
    required String funcName,
    required String method,
    required Map<String, dynamic> urlParams,
    required Map<String, dynamic> headers,
    required FormData formData,
  }) {
    if (formData.files.isEmpty) {
      return options;
    }

    final packet = _generateSecretPayload(
      serviceName: serviceOrigin,
      funcName: funcName,
      method: method,
      urlParams: urlParams,
      headers: headers,
      body: null,
    );

    if (packet == null) {
      throw DioException(
        requestOptions: options,
        error: 'AGW payload encode failed',
        type: DioExceptionType.unknown,
      );
    }

    final encoded = _generateSecretData(packet);
    if (encoded == null) {
      throw DioException(
        requestOptions: options,
        error: 'AGW payload encryption failed',
        type: DioExceptionType.unknown,
      );
    }

    final firstFile = formData.files.first;
    final newFormData = FormData();
    newFormData.files.add(MapEntry('data_binary', firstFile.value));
    newFormData.fields.add(MapEntry('request_packet', encoded));

    options
      ..method = 'POST'
      ..baseUrl = AgwConfig.agwUri.toString()
      ..path = '/'
      ..data = newFormData
      ..queryParameters.clear()
      ..extra['agwWrapped'] = true;

    // 移除原始 Content-Type，让 dio 重新生成 multipart 头。
    options.headers.removeWhere(
      (key, value) => key.toLowerCase() == 'content-type',
    );

    return options;
  }

  /// 按照 AGW 协议解析响应数据，返回 JSON 对象或字符串。
  dynamic unwrapResponse(Response response) {
    final payload = response.data;
    if (payload == null) {
      return null;
    }

    final hexString = payload is List<int> ? latin1.decode(payload) : payload.toString().trim();
    if (hexString.isEmpty) {
      return null;
    }

    final decrypted = _decodeData(hexString);
    if (decrypted == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: 'AGW response decrypt failed',
        type: DioExceptionType.badResponse,
      );
    }

    final utf8String = utf8.decode(decrypted);
    return _tryDecodeJson(utf8String);
  }

  Map<String, dynamic>? _generateSecretPayload({
    required String serviceName,
    required String funcName,
    required String method,
    required Map<String, dynamic> urlParams,
    required Map<String, dynamic> headers,
    dynamic body,
  }) {
    final filteredParams = _wrapValues(urlParams);
    final filteredHeaders = _wrapValues(headers);

    final payload = <String, dynamic>{
      'service_name': serviceName,
      'func_name': funcName,
      'method': method,
      'url_params': filteredParams,
      'headers': filteredHeaders,
    };

    if (body is List) {
      payload['body'] = body;
    } else if (body is Map<String, dynamic>) {
      payload['body'] = body;
    } else if (body != null) {
      payload['body'] = body;
    }

    return payload;
  }

  dynamic _extractBody(dynamic data) {
    if (data == null) return null;
    return data;
  }

  Map<String, List<dynamic>> _wrapValues(Map<String, dynamic> source) {
    final result = <String, List<dynamic>>{};
    source.forEach((key, value) {
      if (value == null) {
        return;
      }
      if (value is List) {
        result[key] = value;
      } else {
        result[key] = [value];
      }
    });
    return result;
  }

  String _buildServiceOrigin(Uri uri) {
    final portSegment = uri.hasPort ? ':${uri.port}' : '';
    return '${uri.scheme}://${uri.host}$portSegment';
  }

  String? _generateSecretData(Map<String, dynamic> payload) {
    final jsonData = jsonEncode(payload);
    final encryptedBytes = _aesEncrypt(utf8.encode(jsonData));
    if (encryptedBytes == null) {
      return null;
    }

    final secretPrefix = Uint8List.fromList([
      ...utf8.encode(AgwConfig.secretId),
      ...List<int>.filled(8, 0),
    ]);
    final buffer = Uint8List(secretPrefix.length + encryptedBytes.length);
    buffer.setAll(0, secretPrefix);
    buffer.setAll(secretPrefix.length, encryptedBytes);

    final sb = StringBuffer();
    for (final byte in buffer) {
      sb.write(byte.toRadixString(16).padLeft(2, '0'));
    }
    return sb.toString();
  }

  List<int>? _decodeData(String hexString) {
    final sanitized = hexString.replaceAll(RegExp(r'[^0-9a-fA-F]'), '');
    if (sanitized.length <= 64 || sanitized.length.isOdd) {
      return null;
    }
    final bytes = Uint8List(sanitized.length ~/ 2);
    for (var i = 0; i < sanitized.length; i += 2) {
      final byte = sanitized.substring(i, i + 2);
      bytes[i ~/ 2] = int.parse(byte, radix: 16);
    }

    if (bytes.length <= 32) {
      return null;
    }

    final encrypted = bytes.sublist(32); // 移除 secretId + padding。
    return _aesDecrypt(encrypted);
  }

  List<int>? _aesEncrypt(List<int> plainBytes) {
    try {
      final key = Key.fromUtf8(AgwConfig.secretKey);
      final iv = IV.fromUtf8(AgwConfig.secretKey);
      final aes = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS7'));
      return aes.encryptBytes(plainBytes, iv: iv).bytes;
    } catch (_) {
      return null;
    }
  }

  List<int>? _aesDecrypt(List<int> encryptedBytes) {
    try {
      final key = Key.fromUtf8(AgwConfig.secretKey);
      final iv = IV.fromUtf8(AgwConfig.secretKey);
      final aes = Encrypter(AES(key, mode: AESMode.cbc, padding: 'PKCS7'));
      final decrypted = aes.decryptBytes(
        Encrypted(Uint8List.fromList(encryptedBytes)),
        iv: iv,
      );
      return decrypted;
    } catch (_) {
      return null;
    }
  }

  dynamic _tryDecodeJson(String content) {
    try {
      return jsonDecode(content);
    } catch (_) {
      return content;
    }
  }
}
