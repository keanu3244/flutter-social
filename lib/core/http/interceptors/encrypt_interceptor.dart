import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:inke_1v1_demo/core/logger/index.dart';
import '../../utils/encrypt/encrypt_utils.dart';

class EncryptInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 只对POST请求进行数据加密
    if (options.method.toUpperCase() == 'POST' && options.data != null) {
      try {
        // 使用AES加密POST数据
        appLogger.d('加密前的body: ${options.data}');
        final encryptedData = encryptUtils.aesEncrypt(options.data);
        options.data = encryptedData;

        // 更新Content-Type为text/plain，因为加密后的数据不再是JSON
        options.headers['Content-Type'] = 'text/plain';
      } catch (e) {
        print('POST数据加密失败: $e');
      }
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    try {
      if (response.data != null && response.data is Map<String, dynamic>) {
        final responseData = response.data as Map<String, dynamic>;

        // 检查是否有is_encrypt字段，根据该字段判断是否需要解密
        final isEncrypt = responseData['is_encrypt'] as int? ?? 0;

        if (isEncrypt == 1 &&
            responseData.containsKey('encrypt_data') &&
            responseData['encrypt_data'] is String) {
          final encryptedData = responseData['encrypt_data'] as String;

          // 解密data字段
          if (encryptedData.isNotEmpty) {
            final decryptedData = encryptUtils.aesDecrypt(encryptedData);

            if (decryptedData.isNotEmpty) {
              try {
                // 尝试解析为JSON对象
                final decodedData = jsonDecode(decryptedData);
                response.data = decodedData;
              } catch (e) {
                // 如果不是JSON格式，保持原始字符串
                responseData['data'] = decryptedData;
                response.data = responseData;
              }
            }
          }
        }
      }
    } catch (e) {
      print('响应解密失败: $e');
    }

    super.onResponse(response, handler);
  }
}
