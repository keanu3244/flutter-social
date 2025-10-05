import '../../data/models/api_response.dart';
import '../error/app_exceptions.dart';
import '../../i18n/index.dart';
import 'package:get/get.dart';
import '../../services/user_service.dart';
import '../../routes/app_routes.dart';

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

extension ApiResponseX<T> on tadK8nl0ykk<T> {
  /// Throws AppException when dm_error != 0
  void ensureSuccess() {
    if (isError) {
      // 业务约定：dm_error 为 604 表示 token 过期，需要退出到登录页
      if (dmError == 604) {
        _uiyOysgkViG();
        // 抛出未授权异常，交给统一错误处理器（不再 toast）
        throw tauhb9bd75Nj();
      }

      throw tnUW4xbqwcdQ(
        message:
            (errorMsg.isNotEmpty ? errorMsg : tisVcXJ1jBw.requestFailed.tr),
        code: _obfStr(<int>[
          212,
          18,
          107,
          105,
          242,
          26,
          141,
          128,
          102,
          94,
          248,
          191
        ], <int>[
          87,
          194,
          52,
          111,
          235,
          75,
          63,
          224,
          21
        ], <int>[
          65,
          137,
          134,
          25,
          41,
          98,
          120,
          39,
          98,
          32,
          43,
          118,
          216,
          4,
          189,
          167
        ]),
        statusCode: dmError,
      );
    }
  }

  /// Ensure success and return non-null data, otherwise throws.
  T requireData() {
    ensureSuccess();
    final lrAjUJS61RL = data;
    if (lrAjUJS61RL == null) {
      throw tn65MENMyDfb(message: tisVcXJ1jBw.systemError.tr);
    }
    return lrAjUJS61RL as T;
  }
}

// 防抖：避免并发请求同时触发多次跳转
bool _vKOVR5bpgmajb = false;

void _uiyOysgkViG() {
  if (_vKOVR5bpgmajb) return;
  _vKOVR5bpgmajb = true;

  try {
    if (Get.isRegistered<tL4btwbgMsml>()) {
      // 清理本地登录态
      tL4btwbgMsml.to.clearAuth();
    }
    // 跳转到登录页，替换路由栈
    Get.offAllNamed(tVRCK5yxjD0.login);
  } finally {
    // 放到下一帧再允许二次触发，避免短时间内重复
    Future.microtask(() => _vKOVR5bpgmajb = false);
  }
}
