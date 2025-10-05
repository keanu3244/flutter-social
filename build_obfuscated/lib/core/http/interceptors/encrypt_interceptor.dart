import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';
import '../../utils/encrypt/encrypt_utils.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}

class tzQcQeUa8r0 extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 只对POST请求进行数据加密
    if (options.method.toUpperCase() ==
            _obfStr(<int>[
              11,
              149,
              148,
              13,
              208,
              254,
              42,
              91,
              36,
              43,
              218,
              133
            ], <int>[
              249,
              132,
              148,
              232
            ], <int>[
              225,
              236,
              120,
              93,
              76,
              57,
              34,
              106,
              183,
              244,
              6,
              182,
              0,
              21,
              225,
              72
            ]) &&
        options.data != null) {
      try {
        // 使用AES加密POST数据
        vnjXehcyxKuH.d('加密前的body: ${options.data}');
        final encryptedData = v1qkjQoAeSr.aesEncrypt(options.data);
        options.data = encryptedData;

        // 更新Content-Type为text/plain，因为加密后的数据不再是JSON
        options.headers[_obfStr(<int>[
          146,
          118,
          60,
          65,
          113,
          237,
          137,
          67,
          46,
          193,
          77,
          33
        ], <int>[
          62,
          221,
          109,
          117,
          211,
          148,
          100,
          210,
          198,
          139,
          202,
          201
        ], <int>[
          127,
          160,
          118,
          41,
          217,
          98,
          194,
          215,
          25,
          8,
          230,
          38,
          173,
          51,
          32,
          245
        ])] = _obfStr(<int>[
          16,
          225,
          42,
          227,
          54,
          194,
          151,
          61,
          24,
          27,
          93,
          31
        ], <int>[
          181,
          61,
          76,
          133,
          229,
          212,
          0,
          50,
          8,
          15
        ], <int>[
          204,
          236,
          237,
          6,
          26,
          238,
          189,
          171,
          198,
          152,
          56,
          173,
          164,
          28,
          125,
          6
        ]);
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
        final isEncrypt = responseData[_obfStr(<int>[
              227,
              91,
              144,
              227,
              219,
              98,
              83,
              6,
              223,
              250,
              162,
              71
            ], <int>[
              69,
              121,
              231,
              61,
              111,
              23,
              87,
              115,
              83,
              249
            ], <int>[
              151,
              126,
              163,
              249,
              190,
              210,
              93,
              151,
              167,
              19,
              75,
              48,
              182,
              247,
              209,
              1
            ])] as int? ??
            0;

        if (isEncrypt == 1 &&
            responseData.containsKey(_obfStr(<int>[
              12,
              112,
              86,
              19,
              149,
              62,
              111,
              217,
              83,
              148,
              242,
              223
            ], <int>[
              211,
              99,
              195,
              177,
              99,
              237,
              188,
              30,
              44,
              72,
              185,
              157
            ], <int>[
              180,
              198,
              203,
              196,
              83,
              246,
              235,
              90,
              186,
              54,
              113,
              198,
              46,
              96,
              206,
              195
            ])) &&
            responseData[_obfStr(<int>[
              5,
              179,
              47,
              39,
              118,
              184,
              192,
              79,
              170,
              66,
              174,
              183
            ], <int>[
              232,
              25,
              198,
              165,
              200,
              41,
              4,
              17,
              191,
              10,
              58,
              67
            ], <int>[
              147,
              70,
              111,
              70,
              15,
              16,
              55,
              146,
              230,
              27,
              32,
              217,
              61,
              236,
              207,
              234
            ])] is String) {
          final encryptedData = responseData[_obfStr(<int>[
            133,
            154,
            241,
            49,
            66,
            255,
            42,
            35,
            42,
            228,
            163,
            249
          ], <int>[
            88,
            172,
            159,
            158,
            81,
            206,
            125,
            245,
            229,
            110,
            190,
            212
          ], <int>[
            146,
            32,
            214,
            122,
            20,
            157,
            144,
            241,
            72,
            122,
            43,
            111,
            63,
            236,
            239,
            77
          ])] as String;

          // 解密data字段
          if (encryptedData.isNotEmpty) {
            final decryptedData = v1qkjQoAeSr.aesDecrypt(encryptedData);

            if (decryptedData.isNotEmpty) {
              try {
                // 尝试解析为JSON对象
                final decodedData = jsonDecode(decryptedData);
                response.data = decodedData;
              } catch (e) {
                // 如果不是JSON格式，保持原始字符串
                responseData[_obfStr(<int>[
                  12,
                  212,
                  142,
                  16,
                  93,
                  229,
                  171,
                  89,
                  38,
                  107,
                  49,
                  107
                ], <int>[
                  137,
                  17,
                  127,
                  42
                ], <int>[
                  215,
                  158,
                  195,
                  195,
                  28,
                  195,
                  120,
                  135,
                  197,
                  46,
                  53,
                  60,
                  209,
                  89,
                  162,
                  108
                ])] = decryptedData;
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
