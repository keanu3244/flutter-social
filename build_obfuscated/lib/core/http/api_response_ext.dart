import '../../data/models/api_response.dart';
import '../error/app_exceptions.dart';
import '../../i18n/index.dart';
import 'package:get/get.dart';
import '../../services/user_service.dart';
import '../../routes/app_routes.dart';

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

extension ApiResponseX<T> on t6ws7XpPVdy<T> {
  /// Throws AppException when dm_error != 0
  void ensureSuccess() {
    if (isError) {
      // 业务约定：dm_error 为 604 表示 token 过期，需要退出到登录页
      if (dmError == 604) {
        _usclMc5GxNP();
        // 抛出未授权异常，交给统一错误处理器（不再 toast）
        throw trl9btcfhVr();
      }

      throw tLioZPbuebYjb(
        message:
            (errorMsg.isNotEmpty ? errorMsg : t04d77UscPe.requestFailed.tr),
        code: _obfStr(<int>[
          212,
          171,
          196,
          232,
          96,
          104,
          30,
          163,
          210,
          34,
          0,
          67
        ], <int>[
          120,
          149,
          197,
          6,
          40,
          72,
          51,
          79,
          192
        ], <int>[
          73,
          172,
          219,
          180,
          161,
          109,
          171,
          55,
          158,
          56,
          247,
          115,
          246,
          19,
          111,
          179
        ]),
        statusCode: dmError,
      );
    }
  }

  /// Ensure success and return non-null data, otherwise throws.
  T requireData() {
    ensureSuccess();
    final lcFXJB6d6kn = data;
    if (lcFXJB6d6kn == null) {
      throw tN44cEsJXJz(message: t04d77UscPe.systemError.tr);
    }
    return lcFXJB6d6kn as T;
  }
}

// 防抖：避免并发请求同时触发多次跳转
bool _vVR9o6byNINF = false;

void _usclMc5GxNP() {
  if (_vVR9o6byNINF) return;
  _vVR9o6byNINF = true;

  try {
    if (Get.isRegistered<tGzFj3bvSc8k>()) {
      // 清理本地登录态
      tGzFj3bvSc8k.to.clearAuth();
    }
    // 跳转到登录页，替换路由栈
    Get.offAllNamed(tSCXRu63Vob.login);
  } finally {
    // 放到下一帧再允许二次触发，避免短时间内重复
    Future.microtask(() => _vVR9o6byNINF = false);
  }
}
