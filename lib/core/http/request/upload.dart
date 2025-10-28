import 'dart:typed_data';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:http_parser/http_parser.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:inke_1v1_demo/data/models/api_response.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as p;

import '../../../constants/app.dart';
import '../../../data/models/upload_models.dart';
import '../../error/app_exceptions.dart';
import '../http_client.dart';

/// 图片上传请求封装，复用 H5 端上传逻辑
class UploadRequest {
  UploadRequest._();

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _resolveUploadBaseUri().toString(),
      sendTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );

  /// 上传图片二进制数据，返回服务端业务数据
  static Future<UploadImageResponseData?> uploadImage({
    required Uint8List bytes,
    required String fileName,
    String? mimeType,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final suffix = _resolveSuffix(fileName);
    final resolvedMime =
        mimeType ?? lookupMimeType(fileName, headerBytes: bytes);
    final contentType = _parseMediaType(resolvedMime);

    final response = await _dio.post<dynamic>(
      '/upload/image',
      data: bytes,
      queryParameters: {'sufix': suffix},
      options: Options(
        contentType: contentType?.toString() ?? resolvedMime,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers: {'Content-Type': contentType?.toString() ?? resolvedMime},
      ),
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    final UploadImageResponseData parsed = UploadImageResponseData.fromJson(
      response.data as Map<String, dynamic>,
    );

    if (parsed.dmError != 0 && parsed.errorMsg!.isNotEmpty) {
      throw ServerException(message: parsed.errorMsg!);
    }
    return parsed;
  }

  /// 上传媒体二进制数据，返回服务端业务数据
  static Future<UploadImageResponseData> uploadMedia({
    required Uint8List bytes,
    required String fileName,
    String? mimeType,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final suffix = _resolveSuffix(fileName);
    final resolvedMime =
        mimeType ?? lookupMimeType(fileName, headerBytes: bytes);
    final contentType = _parseMediaType(resolvedMime);

    final response = await _dio.post<dynamic>(
      '/upload/media',
      data: bytes,
      queryParameters: {'sufix': suffix},
      options: Options(
        contentType: contentType?.toString() ?? resolvedMime,
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers: {'Content-Type': contentType?.toString() ?? resolvedMime},
      ),
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    final UploadImageResponseData parsed = UploadImageResponseData.fromJson(
      response.data as Map<String, dynamic>,
    );

    if (parsed.dmError != 0 && parsed.errorMsg!.isNotEmpty) {
      throw ServerException(message: parsed.errorMsg!);
    }
    return parsed;
  }

  static Uri _resolveUploadBaseUri() {
    return Uri.parse('https://upload.${AppConstants.domain}');
  }

  static String _resolveSuffix(String fileName) {
    final sanitized = p.basename(fileName);
    final parts = sanitized.split('.');
    if (parts.length <= 1) {
      return sanitized.toLowerCase();
    }
    final tail = parts.last;
    return tail.toLowerCase();
  }

  static MediaType? _parseMediaType(String? mime) {
    if (mime == null || mime.isEmpty) {
      return null;
    }
    try {
      return MediaType.parse(mime);
    } catch (_) {
      return null;
    }
  }
}
