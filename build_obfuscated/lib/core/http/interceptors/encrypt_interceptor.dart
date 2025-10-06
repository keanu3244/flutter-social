import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';
import '../../utils/encrypt/encrypt_utils.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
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

class t6BSHjbM41Yk extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 只对POST请求进行数据加密
    if (options.method.toUpperCase() ==
            _obfStr(<int>[
              75,
              243,
              172,
              244,
              190,
              41,
              153,
              0,
              185,
              173,
              46,
              66
            ], <int>[
              117,
              46,
              221,
              154
            ], <int>[
              74,
              225,
              93,
              200,
              110,
              1,
              37,
              107,
              44,
              195,
              26,
              115,
              71,
              87,
              177,
              220
            ]) &&
        options.data != null) {
      try {
        // 使用AES加密POST数据
        vQN4V4bC0alI.d('加密前的body: ${options.data}');
        final encryptedData = viwoQRvcpgc.aesEncrypt(options.data);
        options.data = encryptedData;

        // 更新Content-Type为text/plain，因为加密后的数据不再是JSON
        options.headers[_obfStr(<int>[
          114,
          228,
          33,
          70,
          234,
          196,
          87,
          207,
          56,
          95,
          171,
          211
        ], <int>[
          141,
          80,
          84,
          47,
          207,
          186,
          101,
          183,
          166,
          211,
          195,
          227
        ], <int>[
          69,
          19,
          218,
          245,
          125,
          35,
          220,
          190,
          213,
          177,
          68,
          198,
          100,
          89,
          31,
          158
        ])] = _obfStr(<int>[
          246,
          3,
          21,
          173,
          99,
          48,
          35,
          33,
          243,
          7,
          223,
          60
        ], <int>[
          74,
          88,
          46,
          213,
          242,
          8,
          6,
          34,
          135,
          78
        ], <int>[
          68,
          160,
          138,
          8,
          129,
          31,
          165,
          130,
          134,
          111,
          114,
          139,
          206,
          241,
          190,
          63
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
              182,
              243,
              172,
              68,
              244,
              201,
              34,
              111,
              81,
              231,
              75,
              73
            ], <int>[
              155,
              78,
              117,
              252,
              99,
              3,
              38,
              27,
              149,
              205
            ], <int>[
              58,
              48,
              196,
              194,
              23,
              38,
              250,
              95,
              189,
              169,
              238,
              34,
              185,
              76,
              161,
              191
            ])] as int? ??
            0;

        if (isEncrypt == 1 &&
            responseData.containsKey(_obfStr(<int>[
              112,
              226,
              134,
              210,
              75,
              255,
              4,
              87,
              175,
              176,
              183,
              16
            ], <int>[
              102,
              103,
              35,
              82,
              139,
              84,
              236,
              46,
              229,
              184,
              216,
              39
            ], <int>[
              72,
              161,
              185,
              158,
              103,
              236,
              237,
              144,
              17,
              90,
              82,
              37,
              185,
              83,
              138,
              93
            ])) &&
            responseData[_obfStr(<int>[
              147,
              157,
              186,
              38,
              243,
              62,
              70,
              16,
              248,
              102,
              234,
              242
            ], <int>[
              208,
              37,
              20,
              170,
              15,
              34,
              188,
              133,
              6,
              224,
              252,
              228
            ], <int>[
              160,
              84,
              248,
              142,
              231,
              5,
              247,
              126,
              133,
              10,
              225,
              250,
              16,
              247,
              242,
              50
            ])] is String) {
          final encryptedData = responseData[_obfStr(<int>[
            121,
            136,
            181,
            10,
            49,
            117,
            95,
            137,
            20,
            133,
            162,
            251
          ], <int>[
            203,
            186,
            75,
            105,
            32,
            109,
            203,
            166,
            101,
            187,
            206,
            211
          ], <int>[
            189,
            57,
            32,
            116,
            28,
            28,
            109,
            204,
            53,
            150,
            109,
            116,
            41,
            33,
            249,
            219
          ])] as String;

          // 解密data字段
          if (encryptedData.isNotEmpty) {
            final decryptedData = viwoQRvcpgc.aesDecrypt(encryptedData);

            if (decryptedData.isNotEmpty) {
              try {
                // 尝试解析为JSON对象
                final decodedData = jsonDecode(decryptedData);
                response.data = decodedData;
              } catch (e) {
                // 如果不是JSON格式，保持原始字符串
                responseData[_obfStr(<int>[
                  202,
                  7,
                  16,
                  204,
                  248,
                  139,
                  174,
                  235,
                  125,
                  211,
                  169,
                  208
                ], <int>[
                  79,
                  102,
                  67,
                  103
                ], <int>[
                  132,
                  77,
                  168,
                  125,
                  117,
                  45,
                  100,
                  187,
                  7,
                  27,
                  223,
                  127,
                  235,
                  101,
                  39,
                  19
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
