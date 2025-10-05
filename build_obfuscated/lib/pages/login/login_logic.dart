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

class tAgSIhRpYqcb extends GetxController {
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    vv2M49bh76Ol.d(_obfStr(<int>[
      35,
      169,
      30,
      79,
      44,
      124,
      163,
      4,
      43,
      77,
      150,
      24
    ], <int>[
      238,
      108,
      107,
      223,
      11,
      52,
      212,
      163,
      204,
      190,
      21,
      120,
      1,
      22,
      118,
      69,
      254
    ], <int>[
      42,
      201,
      154,
      104,
      124,
      50,
      249,
      82,
      159,
      254,
      66,
      229,
      117,
      219,
      47,
      234
    ]));
    super.onInit();
  }

  Future<void> login() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading(msg: tisVcXJ1jBw.loginLoading.tr);

      final lW9AbCUq0BN = vAaZAAlurxI.rsaUuid(
        t18R1jbOQRX.allDeviceInfo?.udid ?? '',
      );

      // 构建登录请求
      final lIyybJbLjfGj = t5IPMVb7e3p3(deviceId: lW9AbCUq0BN);

      final llu1cSbDoJWD = await tuXMw4bDxFxfb.singleLogin(lIyybJbLjfGj);

      if (llu1cSbDoJWD.session.isNotEmpty) {
        await tL4btwbgMsml.to.setAuth(
          uid: llu1cSbDoJWD.uid,
          session: llu1cSbDoJWD.session,
        );

        SmartDialog.showToast(tisVcXJ1jBw.loginSuccess.tr);

        // 登录成功后初始化 IM 数据
        try {
          await Future.wait([tW7wmzbIf5vu.to.init(), tL4btwbgMsml.to.init()]);
        } catch (e) {
          vv2M49bh76Ol.w('登录后初始化 IM 数据失败: $e');
        }

        // 跳转到首页
        Get.offAllNamed(tVRCK5yxjD0.home);
      }
    } catch (e) {
      vv2M49bh76Ol.e('登录失败: $e');
      SmartDialog.showToast(tisVcXJ1jBw.loginFailed.tr);
    } finally {
      isLoading.value = false;
      SmartDialog.dismiss();
    }
  }

  // 保留必要的登录逻辑，移除未使用的方法以通过静态检查
}
