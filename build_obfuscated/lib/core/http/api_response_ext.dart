import '../../data/models/api_response.dart';
import '../error/app_exceptions.dart';
import '../../i18n/index.dart';
import 'package:get/get.dart';
import '../../services/user_service.dart';
import '../../routes/app_routes.dart';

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

extension ApiResponseX<T> on t9XHmlyAZg4<T> {
  /// Throws AppException when dm_error != 0
  void ensureSuccess() {
    if (isError) {
      // 业务约定：dm_error 为 604 表示 token 过期，需要退出到登录页
      if (dmError == 604) {
        _uxgVcFpZoDO();
        // 抛出未授权异常，交给统一错误处理器（不再 toast）
        throw thTd9Hbktzhs();
      }

      throw tyEgUecYLByj(
        message:
            (errorMsg.isNotEmpty ? errorMsg : tfuIwebYMTlw.requestFailed.tr),
        code: _obfStr(<int>[
          91,
          239,
          7,
          56,
          63,
          109,
          178,
          98,
          160,
          129,
          139,
          5
        ], <int>[
          122,
          66,
          196,
          70,
          211,
          12,
          211,
          70,
          103
        ], <int>[
          152,
          114,
          82,
          20,
          154,
          157,
          74,
          141,
          22,
          221,
          18,
          230,
          95,
          88,
          248,
          35
        ]),
        statusCode: dmError,
      );
    }
  }

  /// Ensure success and return non-null data, otherwise throws.
  T requireData() {
    ensureSuccess();
    final lJKJXu6d4qt = data;
    if (lJKJXu6d4qt == null) {
      throw tk5wtWtVf4S(message: tfuIwebYMTlw.systemError.tr);
    }
    return lJKJXu6d4qt as T;
  }
}

// 防抖：避免并发请求同时触发多次跳转
bool _v3Xg60bbUkuab = false;

void _uxgVcFpZoDO() {
  if (_v3Xg60bbUkuab) return;
  _v3Xg60bbUkuab = true;

  try {
    if (Get.isRegistered<tBx8KGbOZXjG>()) {
      // 清理本地登录态
      tBx8KGbOZXjG.to.clearAuth();
    }
    // 跳转到登录页，替换路由栈
    Get.offAllNamed(t7yBzhbD4Xny.login);
  } finally {
    // 放到下一帧再允许二次触发，避免短时间内重复
    Future.microtask(() => _v3Xg60bbUkuab = false);
  }
}
