import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class tizGkXbef2hY extends Interceptor {
  final bool printCurl;

  tizGkXbef2hY({this.printCurl = true});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (printCurl) {
      final curl = _mUjWiQbC5IZjb(options);
      vSHuVqccsSzm.d('cURL: $curl');
    }
    super.onRequest(options, handler);
  }

  String _mUjWiQbC5IZjb(RequestOptions pCNVes0G0IP) {
    final l40ounH9JiI = StringBuffer();
    l40ounH9JiI.write(_obfStr(<int>[
      225,
      138,
      90,
      68,
      110,
      208,
      18,
      138,
      4,
      33,
      228,
      236
    ], <int>[
      208,
      43,
      252,
      161
    ], <int>[
      150,
      0,
      214,
      163,
      121,
      136,
      251,
      23,
      82,
      83,
      240,
      250,
      147,
      149,
      208,
      78
    ]));

    // 添加方法
    l40ounH9JiI.write(' -X ${pCNVes0G0IP.method}');

    // 添加URL
    final lli9vob4V84c = pCNVes0G0IP.uri;
    l40ounH9JiI.write(' "${lli9vob4V84c.toString()}"');

    // 添加请求头
    pCNVes0G0IP.headers.forEach((pE0TSLjw9bK, piD5WQ6fg2M) {
      if (piD5WQ6fg2M != null) {
        l40ounH9JiI.write(' -H "$pE0TSLjw9bK: $piD5WQ6fg2M"');
      }
    });

    // 添加请求体
    if (pCNVes0G0IP.data != null) {
      String? l8ZbWIbLrjed;

      if (pCNVes0G0IP.data is FormData) {
        // 处理FormData
        final lVD7py6l5Ym = pCNVes0G0IP.data as FormData;
        l40ounH9JiI.write(_obfStr(<int>[
          67,
          81,
          157,
          206,
          23,
          127,
          66,
          47,
          5,
          104,
          23,
          132
        ], <int>[
          207,
          96,
          93,
          77,
          160,
          58,
          33
        ], <int>[
          202,
          65,
          113,
          214,
          163,
          173,
          64,
          165,
          10,
          209,
          74,
          68,
          28,
          219,
          136,
          199
        ]));
        for (final field in lVD7py6l5Ym.fields) {
          l40ounH9JiI.write(' --form "${field.key}=${field.value}"');
        }
        for (final file in lVD7py6l5Ym.files) {
          l40ounH9JiI.write(' --form "${file.key}=@${file.value.filename}"');
        }
      } else if (pCNVes0G0IP.data is Map || pCNVes0G0IP.data is List) {
        // 处理JSON数据
        try {
          l8ZbWIbLrjed = jsonEncode(pCNVes0G0IP.data);
        } catch (e) {
          l8ZbWIbLrjed = pCNVes0G0IP.data.toString();
        }
      } else {
        l8ZbWIbLrjed = pCNVes0G0IP.data.toString();
      }

      if (l8ZbWIbLrjed != null && l8ZbWIbLrjed.isNotEmpty) {
        // 转义引号
        final lhr2zJb18LI3 = l8ZbWIbLrjed.replaceAll(
            _obfStr(<int>[
              17,
              190,
              74,
              112,
              215,
              250,
              98,
              187,
              199,
              157,
              136,
              135
            ], <int>[
              118
            ], <int>[
              41,
              91,
              144,
              235,
              32,
              31,
              129,
              41,
              173,
              14,
              206,
              22,
              32,
              97,
              116,
              220
            ]),
            _obfStr(<int>[
              235,
              33,
              163,
              147,
              236,
              236,
              244,
              72,
              102,
              211,
              237,
              113
            ], <int>[
              74,
              43
            ], <int>[
              203,
              80,
              12,
              201,
              135,
              40,
              184,
              169,
              117,
              185,
              22,
              54,
              249,
              114,
              43,
              25
            ]));
        l40ounH9JiI.write(' -d "$lhr2zJb18LI3"');
      }
    }

    return l40ounH9JiI.toString();
  }

  /// 获取curl命令字符串（静态方法，可在其他地方调用）
  static String getCurlCommand(RequestOptions pR1Bo9boWKsU) {
    return tizGkXbef2hY()._mUjWiQbC5IZjb(pR1Bo9boWKsU);
  }
}
