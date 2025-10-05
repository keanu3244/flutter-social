import 'dart:convert';
import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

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

class t0aHFIbfvSV6 extends Interceptor {
  final bool printCurl;

  t0aHFIbfvSV6({this.printCurl = true});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (printCurl) {
      final curl = _mxw6q2be0aG3(options);
      vnjXehcyxKuH.d('cURL: $curl');
    }
    super.onRequest(options, handler);
  }

  String _mxw6q2be0aG3(RequestOptions ppP8COVEGBR) {
    final lR6kU72qPeE = StringBuffer();
    lR6kU72qPeE.write(_obfStr(<int>[
      81,
      49,
      35,
      66,
      225,
      194,
      131,
      160,
      65,
      102,
      82,
      42
    ], <int>[
      70,
      107,
      17,
      179
    ], <int>[
      119,
      20,
      107,
      247,
      13,
      174,
      25,
      14,
      216,
      104,
      102,
      240,
      192,
      138,
      178,
      37
    ]));

    // 添加方法
    lR6kU72qPeE.write(' -X ${ppP8COVEGBR.method}');

    // 添加URL
    final l8EQuybbxEPV = ppP8COVEGBR.uri;
    lR6kU72qPeE.write(' "${l8EQuybbxEPV.toString()}"');

    // 添加请求头
    ppP8COVEGBR.headers.forEach((pG6lBiA4vMC, poKhwGujSuS) {
      if (poKhwGujSuS != null) {
        lR6kU72qPeE.write(' -H "$pG6lBiA4vMC: $poKhwGujSuS"');
      }
    });

    // 添加请求体
    if (ppP8COVEGBR.data != null) {
      String? lObd9MbpK7SN;

      if (ppP8COVEGBR.data is FormData) {
        // 处理FormData
        final lyKRPlmuZTn = ppP8COVEGBR.data as FormData;
        lR6kU72qPeE.write(_obfStr(<int>[
          208,
          50,
          250,
          239,
          204,
          45,
          233,
          160,
          93,
          128,
          175,
          208
        ], <int>[
          224,
          237,
          62,
          102,
          159,
          221,
          185
        ], <int>[
          59,
          209,
          46,
          72,
          26,
          52,
          129,
          168,
          164,
          241,
          6,
          215,
          178,
          255,
          82,
          243
        ]));
        for (final field in lyKRPlmuZTn.fields) {
          lR6kU72qPeE.write(' --form "${field.key}=${field.value}"');
        }
        for (final file in lyKRPlmuZTn.files) {
          lR6kU72qPeE.write(' --form "${file.key}=@${file.value.filename}"');
        }
      } else if (ppP8COVEGBR.data is Map || ppP8COVEGBR.data is List) {
        // 处理JSON数据
        try {
          lObd9MbpK7SN = jsonEncode(ppP8COVEGBR.data);
        } catch (e) {
          lObd9MbpK7SN = ppP8COVEGBR.data.toString();
        }
      } else {
        lObd9MbpK7SN = ppP8COVEGBR.data.toString();
      }

      if (lObd9MbpK7SN != null && lObd9MbpK7SN.isNotEmpty) {
        // 转义引号
        final ldBb0pbPpY3cb = lObd9MbpK7SN.replaceAll(
            _obfStr(<int>[
              132,
              173,
              29,
              147,
              104,
              88,
              36,
              179,
              232,
              240,
              210,
              240
            ], <int>[
              164
            ], <int>[
              188,
              134,
              123,
              237,
              77,
              229,
              159,
              90,
              199,
              149,
              57,
              56,
              206,
              209,
              7,
              247
            ]),
            _obfStr(<int>[
              169,
              171,
              123,
              232,
              0,
              64,
              173,
              113,
              142,
              224,
              63,
              255
            ], <int>[
              23,
              214
            ], <int>[
              30,
              32,
              39,
              132,
              207,
              247,
              76,
              191,
              17,
              190,
              20,
              248,
              33,
              104,
              117,
              49
            ]));
        lR6kU72qPeE.write(' -d "$ldBb0pbPpY3cb"');
      }
    }

    return lR6kU72qPeE.toString();
  }

  /// 获取curl命令字符串（静态方法，可在其他地方调用）
  static String getCurlCommand(RequestOptions pJtlhcc4eYMe) {
    return t0aHFIbfvSV6()._mxw6q2be0aG3(pJtlhcc4eYMe);
  }
}
