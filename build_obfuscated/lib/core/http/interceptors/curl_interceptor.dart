import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class tRmluAbRlgPn extends Interceptor {
  final bool printCurl;

  tRmluAbRlgPn({this.printCurl = true});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (printCurl) {
      final curl = _mKetpdc0uzaX(options);
      vqdF1kc30Sokb.d('cURL: $curl');
    }
    super.onRequest(options, handler);
  }

  String _mKetpdc0uzaX(RequestOptions pszWqxJUEcH) {
    final lEDCrt1s3i7 = StringBuffer();
    lEDCrt1s3i7.write(_obfStr(<int>[
      170,
      59,
      38,
      59,
      202,
      65,
      170,
      237,
      62,
      156,
      164,
      109
    ], <int>[
      109,
      79,
      229,
      0
    ], <int>[
      33,
      7,
      166,
      189,
      93,
      161,
      108,
      255,
      104,
      111,
      89,
      180,
      137,
      179,
      4,
      46
    ]));

    // 添加方法
    lEDCrt1s3i7.write(' -X ${pszWqxJUEcH.method}');

    // 添加URL
    final lVzatwb0zt6hb = pszWqxJUEcH.uri;
    lEDCrt1s3i7.write(' "${lVzatwb0zt6hb.toString()}"');

    // 添加请求头
    pszWqxJUEcH.headers.forEach((pApmvf0D9qH, pwbH9HZj6ig) {
      if (pwbH9HZj6ig != null) {
        lEDCrt1s3i7.write(' -H "$pApmvf0D9qH: $pwbH9HZj6ig"');
      }
    });

    // 添加请求体
    if (pszWqxJUEcH.data != null) {
      String? leZ56ZbczXFL;

      if (pszWqxJUEcH.data is FormData) {
        // 处理FormData
        final lY2y5aFaA8 = pszWqxJUEcH.data as FormData;
        lEDCrt1s3i7.write(_obfStr(<int>[
          40,
          98,
          146,
          218,
          209,
          23,
          21,
          27,
          48,
          163,
          187,
          71
        ], <int>[
          223,
          124,
          223,
          105,
          73,
          173,
          74
        ], <int>[
          142,
          164,
          113,
          49,
          56,
          4,
          155,
          216,
          172,
          7,
          33,
          24,
          78,
          77,
          87,
          249
        ]));
        for (final field in lY2y5aFaA8.fields) {
          lEDCrt1s3i7.write(' --form "${field.key}=${field.value}"');
        }
        for (final file in lY2y5aFaA8.files) {
          lEDCrt1s3i7.write(' --form "${file.key}=@${file.value.filename}"');
        }
      } else if (pszWqxJUEcH.data is Map || pszWqxJUEcH.data is List) {
        // 处理JSON数据
        try {
          leZ56ZbczXFL = jsonEncode(pszWqxJUEcH.data);
        } catch (e) {
          leZ56ZbczXFL = pszWqxJUEcH.data.toString();
        }
      } else {
        leZ56ZbczXFL = pszWqxJUEcH.data.toString();
      }

      if (leZ56ZbczXFL != null && leZ56ZbczXFL.isNotEmpty) {
        // 转义引号
        final lQzqVgc1n7iib = leZ56ZbczXFL.replaceAll(
            _obfStr(<int>[
              224,
              238,
              189,
              68,
              30,
              141,
              77,
              52,
              55,
              18,
              242,
              75
            ], <int>[
              207
            ], <int>[
              230,
              18,
              117,
              135,
              115,
              37,
              39,
              177,
              193,
              44,
              184,
              217,
              90,
              94,
              108,
              255
            ]),
            _obfStr(<int>[
              180,
              216,
              181,
              207,
              56,
              233,
              243,
              118,
              13,
              178,
              165,
              237
            ], <int>[
              81,
              180
            ], <int>[
              144,
              81,
              42,
              126,
              164,
              49,
              67,
              135,
              89,
              116,
              40,
              35,
              133,
              254,
              253,
              4
            ]));
        lEDCrt1s3i7.write(' -d "$lQzqVgc1n7iib"');
      }
    }

    return lEDCrt1s3i7.toString();
  }

  /// 获取curl命令字符串（静态方法，可在其他地方调用）
  static String getCurlCommand(RequestOptions pVE5kRbXXQ8s) {
    return tRmluAbRlgPn()._mKetpdc0uzaX(pVE5kRbXXQ8s);
  }
}
