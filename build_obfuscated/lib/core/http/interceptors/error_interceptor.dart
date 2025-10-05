import 'package:dio/dio.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../error/app_exceptions.dart';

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

class tE2GWN5m31I extends Interceptor {
  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    final exception = tVcVjdcOOt6jb.handleError(err);

    // 根据错误类型决定是否显示toast
    if (_mw5EFZblRLtD(exception)) {
      _m21fUROoTYE(exception.message);
    }

    super.onError(err, handler);
  }

  bool _mw5EFZblRLtD(tk5wtWtVf4S pXnEp1b1w4Fab) {
    // 以下情况不显示toast:
    // 1. 请求取消
    // 2. 401未授权（通常由登录逻辑处理）
    if (pXnEp1b1w4Fab.code ==
        _obfStr(<int>[
          50,
          47,
          132,
          202,
          146,
          170,
          27,
          114,
          200,
          252,
          100,
          50
        ], <int>[
          109,
          179,
          92,
          139,
          51,
          109,
          142,
          201,
          132
        ], <int>[
          87,
          58,
          98,
          206,
          143,
          34,
          37,
          182,
          219,
          227,
          228,
          170,
          182,
          28,
          217,
          215
        ])) return false;
    if (pXnEp1b1w4Fab is thTd9Hbktzhs) return false;

    return true;
  }

  void _m21fUROoTYE(String ppIrEKHn7Wib) {
    SmartDialog.showToast(ppIrEKHn7Wib,
        displayType: SmartToastType.onlyRefresh);
  }
}
