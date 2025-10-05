import 'package:dio/dio.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../error/app_exceptions.dart';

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

class tnpAlbbMMGHM extends Interceptor {
  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    final exception = tjORbkcwWB34.handleError(err);

    // 根据错误类型决定是否显示toast
    if (_m56EtTbb7fsy(exception)) {
      _mIW8AdbsFDxg(exception.message);
    }

    super.onError(err, handler);
  }

  bool _m56EtTbb7fsy(tN44cEsJXJz piHTyrbaV4Jr) {
    // 以下情况不显示toast:
    // 1. 请求取消
    // 2. 401未授权（通常由登录逻辑处理）
    if (piHTyrbaV4Jr.code ==
        _obfStr(<int>[
          140,
          26,
          218,
          234,
          183,
          26,
          74,
          39,
          124,
          237,
          214,
          230
        ], <int>[
          249,
          61,
          156,
          82,
          163,
          193,
          170,
          29,
          79
        ], <int>[
          111,
          237,
          165,
          91,
          11,
          200,
          143,
          143,
          151,
          125,
          27,
          130,
          128,
          218,
          198,
          91
        ])) return false;
    if (piHTyrbaV4Jr is trl9btcfhVr) return false;

    return true;
  }

  void _mIW8AdbsFDxg(String pJx2F4RMut3) {
    SmartDialog.showToast(pJx2F4RMut3, displayType: SmartToastType.onlyRefresh);
  }
}
