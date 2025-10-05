import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class tdhc4lcOVxWb extends Interceptor {
  final bool printCurl;

  tdhc4lcOVxWb({this.printCurl = true});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (printCurl) {
      final curl = _m2E4vKbJLttT(options);
      vv2M49bh76Ol.d('cURL: $curl');
    }
    super.onRequest(options, handler);
  }

  String _m2E4vKbJLttT(RequestOptions pCAs45xB4Jd) {
    final lLk4ePFAUvfb = StringBuffer();
    lLk4ePFAUvfb.write(_obfStr(<int>[
      226,
      250,
      98,
      71,
      12,
      54,
      33,
      51,
      98,
      94,
      98,
      234
    ], <int>[
      223,
      114,
      133,
      41
    ], <int>[
      135,
      68,
      223,
      32,
      112,
      182,
      3,
      155,
      119,
      115,
      19,
      232,
      9,
      161,
      129,
      8
    ]));

    // 添加方法
    lLk4ePFAUvfb.write(' -X ${pCAs45xB4Jd.method}');

    // 添加URL
    final ladvgocdD0aN = pCAs45xB4Jd.uri;
    lLk4ePFAUvfb.write(' "${ladvgocdD0aN.toString()}"');

    // 添加请求头
    pCAs45xB4Jd.headers.forEach((pBPS9yZJVBD, prfYjf8LjPC) {
      if (prfYjf8LjPC != null) {
        lLk4ePFAUvfb.write(' -H "$pBPS9yZJVBD: $prfYjf8LjPC"');
      }
    });

    // 添加请求体
    if (pCAs45xB4Jd.data != null) {
      String? lXVtrXb1ZShR;

      if (pCAs45xB4Jd.data is FormData) {
        // 处理FormData
        final lKgRKdNb0Mab = pCAs45xB4Jd.data as FormData;
        lLk4ePFAUvfb.write(_obfStr(<int>[
          148,
          27,
          70,
          182,
          244,
          60,
          35,
          230,
          9,
          16,
          126,
          179
        ], <int>[
          229,
          147,
          154,
          179,
          171,
          159,
          164
        ], <int>[
          55,
          93,
          39,
          254,
          92,
          5,
          93,
          75,
          200,
          12,
          52,
          100,
          157,
          188,
          211,
          123
        ]));
        for (final field in lKgRKdNb0Mab.fields) {
          lLk4ePFAUvfb.write(' --form "${field.key}=${field.value}"');
        }
        for (final file in lKgRKdNb0Mab.files) {
          lLk4ePFAUvfb.write(' --form "${file.key}=@${file.value.filename}"');
        }
      } else if (pCAs45xB4Jd.data is Map || pCAs45xB4Jd.data is List) {
        // 处理JSON数据
        try {
          lXVtrXb1ZShR = jsonEncode(pCAs45xB4Jd.data);
        } catch (e) {
          lXVtrXb1ZShR = pCAs45xB4Jd.data.toString();
        }
      } else {
        lXVtrXb1ZShR = pCAs45xB4Jd.data.toString();
      }

      if (lXVtrXb1ZShR != null && lXVtrXb1ZShR.isNotEmpty) {
        // 转义引号
        final lBV4X4bFW5Kl = lXVtrXb1ZShR.replaceAll(
            _obfStr(<int>[
              228,
              124,
              192,
              7,
              134,
              6,
              192,
              80,
              235,
              185,
              37,
              108
            ], <int>[
              248
            ], <int>[
              127,
              112,
              254,
              77,
              248,
              216,
              168,
              139,
              60,
              161,
              155,
              24,
              32,
              120,
              141,
              84
            ]),
            _obfStr(<int>[
              122,
              145,
              69,
              11,
              240,
              191,
              222,
              175,
              104,
              78,
              55,
              241
            ], <int>[
              142,
              76
            ], <int>[
              22,
              181,
              142,
              182,
              254,
              23,
              13,
              173,
              180,
              93,
              211,
              33,
              158,
              15,
              78,
              235
            ]));
        lLk4ePFAUvfb.write(' -d "$lBV4X4bFW5Kl"');
      }
    }

    return lLk4ePFAUvfb.toString();
  }

  /// 获取curl命令字符串（静态方法，可在其他地方调用）
  static String getCurlCommand(RequestOptions p283jCbq2Z8w) {
    return tdhc4lcOVxWb()._m2E4vKbJLttT(p283jCbq2Z8w);
  }
}
