import 'package:get/get.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../core/http/request/index.dart';
import '../../core/utils/device_info/index.dart';
import '../../core/utils/encrypt/encrypt_utils.dart';
import '../../core/logger/app_logger.dart';
import '../../data/models/login_models.dart';
import '../../routes/app_routes.dart';
import '../../services/im_service.dart';
import '../../services/user_service.dart';
import '../../i18n/index.dart';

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

class tn6mEe2CclC extends GetxController {
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    vqdF1kc30Sokb.d(_obfStr(<int>[
      59,
      245,
      124,
      9,
      151,
      150,
      44,
      21,
      10,
      45,
      116,
      254
    ], <int>[
      82,
      155,
      141,
      252,
      120,
      35,
      83,
      253,
      248,
      117,
      255,
      97,
      212,
      29,
      53,
      231,
      225
    ], <int>[
      240,
      176,
      86,
      191,
      17,
      139,
      21,
      59,
      196,
      29,
      250,
      34,
      110,
      18,
      155,
      39
    ]));
    super.onInit();
  }

  Future<void> login() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading(msg: tfuIwebYMTlw.loginLoading.tr);

      final lJzO1qqNNHe = vZCcvZxc7R1.rsaUuid(
        tCibgebdRx5cb.allDeviceInfo?.udid ?? '',
      );

      // 构建登录请求
      final l86zuHbjmtOu = tWOcCccO5ru1(deviceId: lJzO1qqNNHe);

      final lZcsmIbvYGLx = await tgrrOxbj6AGw.singleLogin(l86zuHbjmtOu);

      if (lZcsmIbvYGLx.session.isNotEmpty) {
        await tBx8KGbOZXjG.to.setAuth(
          uid: lZcsmIbvYGLx.uid,
          session: lZcsmIbvYGLx.session,
        );

        SmartDialog.showToast(tfuIwebYMTlw.loginSuccess.tr);

        // 登录成功后初始化 IM 数据
        try {
          await Future.wait([tLrLRscOpOq6.to.init(), tBx8KGbOZXjG.to.init()]);
        } catch (e) {
          vqdF1kc30Sokb.w('登录后初始化 IM 数据失败: $e');
        }

        // 跳转到首页
        Get.offAllNamed(t7yBzhbD4Xny.home);
      }
    } catch (e) {
      vqdF1kc30Sokb.e('登录失败: $e');
      SmartDialog.showToast(tfuIwebYMTlw.loginFailed.tr);
    } finally {
      isLoading.value = false;
      SmartDialog.dismiss();
    }
  }

  // 保留必要的登录逻辑，移除未使用的方法以通过静态检查
}
