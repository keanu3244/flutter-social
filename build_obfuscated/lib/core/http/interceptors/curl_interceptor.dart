import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class tzXHDdcsau7s extends Interceptor {
  final bool printCurl;

  tzXHDdcsau7s({this.printCurl = true});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (printCurl) {
      final curl = _mJQzCkcRljOc(options);
      vQN4V4bC0alI.d('cURL: $curl');
    }
    super.onRequest(options, handler);
  }

  String _mJQzCkcRljOc(RequestOptions pfD5I9CaEEG) {
    final lXjf5TcSslC = StringBuffer();
    lXjf5TcSslC.write(_obfStr(<int>[
      137,
      110,
      22,
      116,
      89,
      48,
      242,
      125,
      60,
      69,
      138,
      244
    ], <int>[
      71,
      203,
      165,
      42
    ], <int>[
      123,
      183,
      224,
      131,
      223,
      206,
      38,
      190,
      211,
      32,
      187,
      12,
      152,
      201,
      120,
      216
    ]));

    // 添加方法
    lXjf5TcSslC.write(' -X ${pfD5I9CaEEG.method}');

    // 添加URL
    final lxWRsscX5f4K = pfD5I9CaEEG.uri;
    lXjf5TcSslC.write(' "${lxWRsscX5f4K.toString()}"');

    // 添加请求头
    pfD5I9CaEEG.headers.forEach((pns1pEuDrvX, pjybwcbc6Ptt) {
      if (pjybwcbc6Ptt != null) {
        lXjf5TcSslC.write(' -H "$pns1pEuDrvX: $pjybwcbc6Ptt"');
      }
    });

    // 添加请求体
    if (pfD5I9CaEEG.data != null) {
      String? lgoeKGb9fAvZ;

      if (pfD5I9CaEEG.data is FormData) {
        // 处理FormData
        final lc8au9GoA2k = pfD5I9CaEEG.data as FormData;
        lXjf5TcSslC.write(_obfStr(<int>[
          80,
          174,
          15,
          241,
          206,
          150,
          172,
          143,
          136,
          19,
          197,
          22
        ], <int>[
          99,
          117,
          153,
          115,
          2,
          204,
          175
        ], <int>[
          52,
          35,
          180,
          89,
          167,
          2,
          175,
          166,
          108,
          45,
          26,
          42,
          230,
          119,
          79,
          54
        ]));
        for (final field in lc8au9GoA2k.fields) {
          lXjf5TcSslC.write(' --form "${field.key}=${field.value}"');
        }
        for (final file in lc8au9GoA2k.files) {
          lXjf5TcSslC.write(' --form "${file.key}=@${file.value.filename}"');
        }
      } else if (pfD5I9CaEEG.data is Map || pfD5I9CaEEG.data is List) {
        // 处理JSON数据
        try {
          lgoeKGb9fAvZ = jsonEncode(pfD5I9CaEEG.data);
        } catch (e) {
          lgoeKGb9fAvZ = pfD5I9CaEEG.data.toString();
        }
      } else {
        lgoeKGb9fAvZ = pfD5I9CaEEG.data.toString();
      }

      if (lgoeKGb9fAvZ != null && lgoeKGb9fAvZ.isNotEmpty) {
        // 转义引号
        final l8mNRrbR0oejb = lgoeKGb9fAvZ.replaceAll(
            _obfStr(<int>[
              52,
              46,
              204,
              188,
              206,
              129,
              67,
              163,
              160,
              170,
              245,
              152
            ], <int>[
              137
            ], <int>[
              94,
              99,
              92,
              153,
              73,
              99,
              45,
              17,
              56,
              155,
              151,
              99,
              19,
              143,
              131,
              103
            ]),
            _obfStr(<int>[
              148,
              146,
              232,
              100,
              106,
              26,
              177,
              122,
              61,
              211,
              93,
              123
            ], <int>[
              105,
              204
            ], <int>[
              93,
              152,
              196,
              99,
              172,
              8,
              158,
              45,
              123,
              30,
              227,
              8,
              25,
              80,
              35,
              228
            ]));
        lXjf5TcSslC.write(' -d "$l8mNRrbR0oejb"');
      }
    }

    return lXjf5TcSslC.toString();
  }

  /// 获取curl命令字符串（静态方法，可在其他地方调用）
  static String getCurlCommand(RequestOptions pJgDK8bynGPl) {
    return tzXHDdcsau7s()._mJQzCkcRljOc(pJgDK8bynGPl);
  }
}
