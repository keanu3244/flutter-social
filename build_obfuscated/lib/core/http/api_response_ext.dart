import '../../data/models/api_response.dart';
import '../error/app_exceptions.dart';
import '../../i18n/index.dart';
import 'package:get/get.dart';
import '../../services/user_service.dart';
import '../../routes/app_routes.dart';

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

extension ApiResponseX<T> on t5u9ifbNbffgb<T> {
  /// Throws AppException when dm_error != 0
  void ensureSuccess() {
    if (isError) {
      // 业务约定：dm_error 为 604 表示 token 过期，需要退出到登录页
      if (dmError == 604) {
        _uytsRcbBLZTm();
        // 抛出未授权异常，交给统一错误处理器（不再 toast）
        throw t88MikctsmLD();
      }

      throw tIkhMocjTS7n(
        message:
            (errorMsg.isNotEmpty ? errorMsg : tmECPabagQRf.requestFailed.tr),
        code: _obfStr(<int>[
          255,
          149,
          180,
          209,
          76,
          215,
          171,
          114,
          137,
          27,
          155,
          151
        ], <int>[
          164,
          131,
          179,
          103,
          176,
          244,
          51,
          204,
          193
        ], <int>[
          30,
          246,
          248,
          94,
          220,
          30,
          180,
          64,
          145,
          224,
          5,
          3,
          247,
          114,
          20,
          195
        ]),
        statusCode: dmError,
      );
    }
  }

  /// Ensure success and return non-null data, otherwise throws.
  T requireData() {
    ensureSuccess();
    final lt8Dy2IoY8J = data;
    if (lt8Dy2IoY8J == null) {
      throw tgMPhOBeVm2(message: tmECPabagQRf.systemError.tr);
    }
    return lt8Dy2IoY8J as T;
  }
}

// 防抖：避免并发请求同时触发多次跳转
bool _vHqPWWb3isyj = false;

void _uytsRcbBLZTm() {
  if (_vHqPWWb3isyj) return;
  _vHqPWWb3isyj = true;

  try {
    if (Get.isRegistered<tM1PembQ6SFA>()) {
      // 清理本地登录态
      tM1PembQ6SFA.to.clearAuth();
    }
    // 跳转到登录页，替换路由栈
    Get.offAllNamed(tQay6fbMW8Oib.login);
  } finally {
    // 放到下一帧再允许二次触发，避免短时间内重复
    Future.microtask(() => _vHqPWWb3isyj = false);
  }
}
