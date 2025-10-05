import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';
import '../../utils/encrypt/encrypt_utils.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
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

class tixEntIH42V extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 只对POST请求进行数据加密
    if (options.method.toUpperCase() ==
            _obfStr(<int>[
              184,
              192,
              115,
              112,
              235,
              11,
              177,
              149,
              131,
              238,
              69,
              39
            ], <int>[
              180,
              170,
              255,
              246
            ], <int>[
              208,
              78,
              179,
              66,
              183,
              117,
              223,
              82,
              188,
              57,
              136,
              20,
              127,
              62,
              244,
              163
            ]) &&
        options.data != null) {
      try {
        // 使用AES加密POST数据
        vSHuVqccsSzm.d('加密前的body: ${options.data}');
        final encryptedData = vF6cXTlJoXcb.aesEncrypt(options.data);
        options.data = encryptedData;

        // 更新Content-Type为text/plain，因为加密后的数据不再是JSON
        options.headers[_obfStr(<int>[
          191,
          237,
          247,
          249,
          5,
          198,
          151,
          35,
          100,
          34,
          105,
          114
        ], <int>[
          95,
          136,
          87,
          143,
          216,
          92,
          187,
          162,
          7,
          166,
          159,
          133
        ], <int>[
          23,
          25,
          11,
          87,
          11,
          100,
          24,
          199,
          142,
          134,
          134,
          101,
          91,
          12,
          222,
          249
        ])] = _obfStr(<int>[
          95,
          155,
          110,
          22,
          120,
          14,
          234,
          199,
          244,
          185,
          207,
          252
        ], <int>[
          177,
          59,
          223,
          135,
          229,
          147,
          9,
          145,
          137,
          194
        ], <int>[
          42,
          55,
          207,
          82,
          82,
          15,
          50,
          242,
          115,
          123,
          107,
          25,
          120,
          22,
          44,
          183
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
              226,
              112,
              101,
              78,
              207,
              243,
              113,
              131,
              59,
              44,
              185,
              78
            ], <int>[
              150,
              219,
              7,
              110,
              214,
              166,
              153,
              236,
              183,
              175
            ], <int>[
              208,
              73,
              184,
              154,
              96,
              172,
              43,
              100,
              119,
              75,
              117,
              217,
              187,
              220,
              37,
              215
            ])] as int? ??
            0;

        if (isEncrypt == 1 &&
            responseData.containsKey(_obfStr(<int>[
              114,
              22,
              54,
              199,
              182,
              56,
              233,
              103,
              255,
              53,
              68,
              137
            ], <int>[
              37,
              177,
              252,
              250,
              202,
              114,
              52,
              94,
              68,
              117,
              22,
              204
            ], <int>[
              91,
              23,
              127,
              141,
              126,
              170,
              55,
              110,
              228,
              193,
              64,
              76,
              202,
              159,
              94,
              247
            ])) &&
            responseData[_obfStr(<int>[
              55,
              124,
              131,
              221,
              209,
              252,
              213,
              120,
              218,
              2,
              111,
              16
            ], <int>[
              74,
              130,
              101,
              253,
              41,
              156,
              240,
              84,
              124,
              122,
              92,
              120
            ], <int>[
              225,
              154,
              58,
              171,
              55,
              113,
              220,
              147,
              201,
              58,
              24,
              1,
              252,
              195,
              133,
              215
            ])] is String) {
          final encryptedData = responseData[_obfStr(<int>[
            136,
            53,
            198,
            111,
            76,
            14,
            197,
            209,
            94,
            198,
            29,
            253
          ], <int>[
            83,
            229,
            46,
            160,
            43,
            24,
            92,
            203,
            255,
            68,
            156,
            189
          ], <int>[
            208,
            130,
            182,
            99,
            245,
            31,
            171,
            238,
            32,
            27,
            23,
            19,
            94,
            106,
            235,
            106
          ])] as String;

          // 解密data字段
          if (encryptedData.isNotEmpty) {
            final decryptedData = vF6cXTlJoXcb.aesDecrypt(encryptedData);

            if (decryptedData.isNotEmpty) {
              try {
                // 尝试解析为JSON对象
                final decodedData = jsonDecode(decryptedData);
                response.data = decodedData;
              } catch (e) {
                // 如果不是JSON格式，保持原始字符串
                responseData[_obfStr(<int>[
                  240,
                  90,
                  81,
                  29,
                  103,
                  0,
                  42,
                  2,
                  60,
                  113,
                  210,
                  155
                ], <int>[
                  48,
                  93,
                  197,
                  73
                ], <int>[
                  182,
                  2,
                  35,
                  115,
                  251,
                  104,
                  236,
                  40,
                  161,
                  205,
                  104,
                  173,
                  154,
                  111,
                  47,
                  211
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
