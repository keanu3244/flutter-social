import '../../data/models/api_response.dart';
import '../error/app_exceptions.dart';
import '../../i18n/index.dart';
import 'package:get/get.dart';
import '../../services/user_service.dart';
import '../../routes/app_routes.dart';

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

extension ApiResponseX<T> on tiq9tmNtBeg<T> {
  /// Throws AppException when dm_error != 0
  void ensureSuccess() {
    if (isError) {
      // 业务约定：dm_error 为 604 表示 token 过期，需要退出到登录页
      if (dmError == 604) {
        _ujiVNtaH2H9();
        // 抛出未授权异常，交给统一错误处理器（不再 toast）
        throw tJsWTub9Dgx5();
      }

      throw teo4bgcVVBbB(
        message:
            (errorMsg.isNotEmpty ? errorMsg : t6OiTSG7jKr.requestFailed.tr),
        code: _obfStr(<int>[
          187,
          158,
          66,
          25,
          152,
          252,
          45,
          213,
          58,
          155,
          169,
          61
        ], <int>[
          126,
          233,
          210,
          144,
          151,
          76,
          111,
          85,
          136
        ], <int>[
          132,
          233,
          176,
          193,
          0,
          181,
          238,
          247,
          86,
          143,
          141,
          144,
          48,
          156,
          138,
          104
        ]),
        statusCode: dmError,
      );
    }
  }

  /// Ensure success and return non-null data, otherwise throws.
  T requireData() {
    ensureSuccess();
    final lVAnu2KbEM6 = data;
    if (lVAnu2KbEM6 == null) {
      throw tX3HEbbcJZQx(message: t6OiTSG7jKr.systemError.tr);
    }
    return lVAnu2KbEM6 as T;
  }
}

// 防抖：避免并发请求同时触发多次跳转
bool _vWnPGQbMiWmD = false;

void _ujiVNtaH2H9() {
  if (_vWnPGQbMiWmD) return;
  _vWnPGQbMiWmD = true;

  try {
    if (Get.isRegistered<tbut8icXHKmL>()) {
      // 清理本地登录态
      tbut8icXHKmL.to.clearAuth();
    }
    // 跳转到登录页，替换路由栈
    Get.offAllNamed(twwNknGA4Pt.login);
  } finally {
    // 放到下一帧再允许二次触发，避免短时间内重复
    Future.microtask(() => _vWnPGQbMiWmD = false);
  }
}
