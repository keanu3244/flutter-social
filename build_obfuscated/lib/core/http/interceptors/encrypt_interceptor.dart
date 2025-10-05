import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';
import '../../utils/encrypt/encrypt_utils.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    186,
    246,
    25,
    220,
    72,
    223,
    67,
    102,
    48,
    145,
    107,
    150,
    154,
    51,
    181,
    212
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

class tTZM6e0ivcr extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 只对POST请求进行数据加密
    if (options.method.toUpperCase() ==
            _obfStr(<int>[
              127,
              70,
              52,
              241,
              94,
              166,
              145,
              79,
              83,
              175,
              68,
              223
            ], <int>[
              168,
              162,
              223,
              20
            ], <int>[
              36,
              96,
              61,
              29,
              134,
              13,
              139,
              67,
              217,
              205,
              85,
              207,
              10,
              63,
              137,
              230
            ]) &&
        options.data != null) {
      try {
        // 使用AES加密POST数据
        vqdF1kc30Sokb.d('加密前的body: ${options.data}');
        final encryptedData = vZCcvZxc7R1.aesEncrypt(options.data);
        options.data = encryptedData;

        // 更新Content-Type为text/plain，因为加密后的数据不再是JSON
        options.headers[_obfStr(<int>[
          74,
          207,
          251,
          232,
          111,
          9,
          20,
          25,
          255,
          82,
          61,
          132
        ], <int>[
          34,
          35,
          170,
          123,
          19,
          22,
          97,
          87,
          85,
          96,
          59,
          141
        ], <int>[
          7,
          205,
          177,
          108,
          66,
          65,
          185,
          254,
          169,
          249,
          2,
          179,
          35,
          206,
          99,
          16
        ])] = _obfStr(<int>[
          242,
          129,
          9,
          207,
          189,
          171,
          84,
          10,
          92,
          105,
          153,
          247
        ], <int>[
          80,
          72,
          201,
          62,
          222,
          207,
          146,
          174,
          116,
          164
        ], <int>[
          142,
          15,
          134,
          75,
          15,
          1,
          57,
          228,
          197,
          254,
          182,
          52,
          75,
          239,
          114,
          109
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
              8,
              115,
              35,
              139,
              165,
              6,
              215,
              251,
              165,
              24,
              216,
              222
            ], <int>[
              29,
              125,
              124,
              213,
              41,
              8,
              228,
              128,
              75,
              169
            ], <int>[
              242,
              223,
              150,
              51,
              34,
              223,
              75,
              241,
              205,
              173,
              234,
              139,
              246,
              17,
              79,
              249
            ])] as int? ??
            0;

        if (isEncrypt == 1 &&
            responseData.containsKey(_obfStr(<int>[
              249,
              48,
              35,
              147,
              242,
              87,
              241,
              249,
              3,
              41,
              187,
              131
            ], <int>[
              213,
              227,
              216,
              29,
              222,
              165,
              10,
              14,
              169,
              113,
              27,
              119
            ], <int>[
              170,
              139,
              152,
              141,
              37,
              85,
              186,
              119,
              55,
              130,
              31,
              243,
              54,
              29,
              90,
              70
            ])) &&
            responseData[_obfStr(<int>[
              72,
              90,
              243,
              106,
              203,
              174,
              158,
              56,
              4,
              44,
              25,
              244
            ], <int>[
              54,
              64,
              59,
              166,
              81,
              119,
              179,
              241,
              202,
              52,
              47,
              59
            ], <int>[
              90,
              209,
              5,
              21,
              84,
              191,
              160,
              101,
              185,
              215,
              118,
              29,
              112,
              19,
              35,
              66
            ])] is String) {
          final encryptedData = responseData[_obfStr(<int>[
            172,
            202,
            132,
            81,
            26,
            65,
            131,
            116,
            112,
            4,
            19,
            160
          ], <int>[
            94,
            62,
            93,
            121,
            243,
            114,
            81,
            218,
            17,
            118,
            6,
            44
          ], <int>[
            15,
            86,
            146,
            202,
            246,
            201,
            192,
            229,
            31,
            39,
            40,
            183,
            33,
            53,
            89,
            45
          ])] as String;

          // 解密data字段
          if (encryptedData.isNotEmpty) {
            final decryptedData = vZCcvZxc7R1.aesDecrypt(encryptedData);

            if (decryptedData.isNotEmpty) {
              try {
                // 尝试解析为JSON对象
                final decodedData = jsonDecode(decryptedData);
                response.data = decodedData;
              } catch (e) {
                // 如果不是JSON格式，保持原始字符串
                responseData[_obfStr(<int>[
                  206,
                  35,
                  140,
                  93,
                  200,
                  151,
                  56,
                  35,
                  198,
                  194,
                  2,
                  254
                ], <int>[
                  61,
                  9,
                  94,
                  63
                ], <int>[
                  36,
                  63,
                  144,
                  203,
                  193,
                  198,
                  48,
                  140,
                  55,
                  184,
                  69,
                  75,
                  40,
                  53,
                  0,
                  154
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
