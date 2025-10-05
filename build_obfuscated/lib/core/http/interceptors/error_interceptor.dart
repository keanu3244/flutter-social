import 'package:dio/dio.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../error/app_exceptions.dart';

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

class tcRAq9QSH6E extends Interceptor {
  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    final exception = tKrnuecOVwTo.handleError(err);

    // 根据错误类型决定是否显示toast
    if (_mD0QpqbuB4Ry(exception)) {
      _mpwIQ4gYNRK(exception.message);
    }

    super.onError(err, handler);
  }

  bool _mD0QpqbuB4Ry(tn65MENMyDfb pSFWkhcDPvqO) {
    // 以下情况不显示toast:
    // 1. 请求取消
    // 2. 401未授权（通常由登录逻辑处理）
    if (pSFWkhcDPvqO.code ==
        _obfStr(<int>[
          49,
          16,
          186,
          15,
          122,
          55,
          106,
          143,
          2,
          120,
          164,
          82
        ], <int>[
          101,
          64,
          54,
          105,
          16,
          180,
          218,
          46,
          131
        ], <int>[
          4,
          144,
          52,
          158,
          221,
          15,
          154,
          228,
          189,
          31,
          90,
          232,
          203,
          7,
          197,
          253
        ])) return false;
    if (pSFWkhcDPvqO is tauhb9bd75Nj) return false;

    return true;
  }

  void _mpwIQ4gYNRK(String pKyuEfbvAuR2) {
    SmartDialog.showToast(pKyuEfbvAuR2,
        displayType: SmartToastType.onlyRefresh);
  }
}
