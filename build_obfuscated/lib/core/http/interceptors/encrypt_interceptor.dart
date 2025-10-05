import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';
import '../../utils/encrypt/encrypt_utils.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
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

class t0wEKyWtM8c extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 只对POST请求进行数据加密
    if (options.method.toUpperCase() ==
            _obfStr(<int>[
              240,
              155,
              83,
              54,
              101,
              247,
              252,
              25,
              192,
              228,
              148,
              226
            ], <int>[
              198,
              152,
              151,
              249
            ], <int>[
              84,
              206,
              199,
              218,
              97,
              72,
              19,
              108,
              149,
              156,
              7,
              4,
              116,
              191,
              38,
              194
            ]) &&
        options.data != null) {
      try {
        // 使用AES加密POST数据
        vv2M49bh76Ol.d('加密前的body: ${options.data}');
        final encryptedData = vAaZAAlurxI.aesEncrypt(options.data);
        options.data = encryptedData;

        // 更新Content-Type为text/plain，因为加密后的数据不再是JSON
        options.headers[_obfStr(<int>[
          120,
          114,
          123,
          149,
          115,
          128,
          253,
          188,
          28,
          62,
          13,
          89
        ], <int>[
          83,
          237,
          51,
          72,
          171,
          156,
          187,
          243,
          223,
          28,
          28,
          61
        ], <int>[
          91,
          155,
          253,
          240,
          203,
          1,
          164,
          214,
          61,
          252,
          110,
          163,
          217,
          48,
          72,
          131
        ])] = _obfStr(<int>[
          228,
          95,
          110,
          41,
          157,
          169,
          246,
          203,
          34,
          118,
          26,
          237
        ], <int>[
          34,
          136,
          175,
          184,
          18,
          0,
          173,
          224,
          27,
          129
        ], <int>[
          55,
          214,
          207,
          175,
          111,
          39,
          246,
          161,
          193,
          50,
          66,
          242,
          60,
          163,
          23,
          15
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
              207,
              102,
              201,
              181,
              218,
              60,
              172,
              212,
              34,
              117,
              71,
              141
            ], <int>[
              86,
              229,
              24,
              131,
              91,
              100,
              36,
              20,
              94,
              255
            ], <int>[
              25,
              205,
              134,
              4,
              179,
              8,
              104,
              184,
              218,
              126,
              165,
              61,
              98,
              240,
              78,
              126
            ])] as int? ??
            0;

        if (isEncrypt == 1 &&
            responseData.containsKey(_obfStr(<int>[
              126,
              244,
              177,
              144,
              137,
              136,
              239,
              79,
              132,
              175,
              58,
              223
            ], <int>[
              219,
              24,
              130,
              147,
              121,
              218,
              147,
              142,
              137,
              184,
              106,
              207
            ], <int>[
              36,
              39,
              232,
              63,
              243,
              186,
              201,
              217,
              175,
              166,
              139,
              10,
              122,
              1,
              121,
              17
            ])) &&
            responseData[_obfStr(<int>[
              15,
              198,
              5,
              162,
              131,
              175,
              171,
              248,
              34,
              183,
              239,
              140
            ], <int>[
              153,
              221,
              190,
              145,
              28,
              27,
              79,
              243,
              102,
              249,
              25,
              255
            ], <int>[
              43,
              138,
              101,
              16,
              98,
              105,
              133,
              250,
              49,
              33,
              143,
              71,
              172,
              120,
              31,
              202
            ])] is String) {
          final encryptedData = responseData[_obfStr(<int>[
            187,
            229,
            134,
            68,
            226,
            117,
            36,
            191,
            86,
            158,
            138,
            159
          ], <int>[
            146,
            180,
            8,
            175,
            177,
            122,
            112,
            96,
            128,
            119,
            234,
            43
          ], <int>[
            194,
            60,
            66,
            208,
            245,
            0,
            5,
            245,
            230,
            77,
            44,
            42,
            203,
            60,
            139,
            125
          ])] as String;

          // 解密data字段
          if (encryptedData.isNotEmpty) {
            final decryptedData = vAaZAAlurxI.aesDecrypt(encryptedData);

            if (decryptedData.isNotEmpty) {
              try {
                // 尝试解析为JSON对象
                final decodedData = jsonDecode(decryptedData);
                response.data = decodedData;
              } catch (e) {
                // 如果不是JSON格式，保持原始字符串
                responseData[_obfStr(<int>[
                  46,
                  73,
                  242,
                  134,
                  236,
                  165,
                  70,
                  167,
                  204,
                  213,
                  231,
                  72
                ], <int>[
                  60,
                  168,
                  221,
                  241
                ], <int>[
                  133,
                  213,
                  128,
                  154,
                  233,
                  105,
                  234,
                  47,
                  181,
                  43,
                  136,
                  38,
                  100,
                  134,
                  126,
                  230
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
