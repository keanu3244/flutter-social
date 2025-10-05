import 'package:dio/dio.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../error/app_exceptions.dart';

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

class tamowuXSpvc extends Interceptor {
  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    final exception = t8joOGbRREjeb.handleError(err);

    // 根据错误类型决定是否显示toast
    if (_mrgl8GbH89xG(exception)) {
      _mS42sxmp1Lgb(exception.message);
    }

    super.onError(err, handler);
  }

  bool _mrgl8GbH89xG(tX3HEbbcJZQx pAiCNJbbDx0o) {
    // 以下情况不显示toast:
    // 1. 请求取消
    // 2. 401未授权（通常由登录逻辑处理）
    if (pAiCNJbbDx0o.code ==
        _obfStr(<int>[
          114,
          160,
          147,
          51,
          191,
          244,
          215,
          153,
          220,
          229,
          230,
          110
        ], <int>[
          20,
          154,
          214,
          115,
          140,
          116,
          53,
          142,
          103
        ], <int>[
          5,
          202,
          53,
          251,
          123,
          177,
          121,
          242,
          140,
          126,
          26,
          13,
          81,
          109,
          13,
          11
        ])) return false;
    if (pAiCNJbbDx0o is tJsWTub9Dgx5) return false;

    return true;
  }

  void _mS42sxmp1Lgb(String pSlVvUC3404) {
    SmartDialog.showToast(pSlVvUC3404, displayType: SmartToastType.onlyRefresh);
  }
}
