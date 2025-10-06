import 'package:dio/dio.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../error/app_exceptions.dart';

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

class trPUglCexQ6 extends Interceptor {
  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    final exception = t3Hdcmc00FoS.handleError(err);

    // 根据错误类型决定是否显示toast
    if (_m1pMppcn96rg(exception)) {
      _mg3Y58rJTmy(exception.message);
    }

    super.onError(err, handler);
  }

  bool _m1pMppcn96rg(tgMPhOBeVm2 pTc9eqcBGK3z) {
    // 以下情况不显示toast:
    // 1. 请求取消
    // 2. 401未授权（通常由登录逻辑处理）
    if (pTc9eqcBGK3z.code ==
        _obfStr(<int>[
          101,
          87,
          164,
          158,
          69,
          160,
          225,
          106,
          118,
          97,
          197,
          91
        ], <int>[
          246,
          24,
          221,
          193,
          251,
          237,
          123,
          44,
          99
        ], <int>[
          46,
          17,
          58,
          98,
          147,
          5,
          76,
          167,
          120,
          100,
          240,
          164,
          198,
          127,
          252,
          197
        ])) return false;
    if (pTc9eqcBGK3z is t88MikctsmLD) return false;

    return true;
  }

  void _mg3Y58rJTmy(String pFr4GsNs5Udb) {
    SmartDialog.showToast(pFr4GsNs5Udb,
        displayType: SmartToastType.onlyRefresh);
  }
}
