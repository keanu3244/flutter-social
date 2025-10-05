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

class tqWvOLVFBmo extends GetxController {
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    vSHuVqccsSzm.d(_obfStr(<int>[
      246,
      10,
      159,
      206,
      251,
      172,
      34,
      37,
      161,
      185,
      14,
      136
    ], <int>[
      195,
      4,
      77,
      105,
      232,
      217,
      24,
      165,
      146,
      217,
      62,
      112,
      49,
      82,
      20,
      44,
      1
    ], <int>[
      187,
      36,
      90,
      222,
      77,
      112,
      75,
      144,
      115,
      39,
      54,
      128,
      166,
      114,
      216,
      160
    ]));
    super.onInit();
  }

  Future<void> login() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading(msg: t04d77UscPe.loginLoading.tr);

      final lCgVMmke1yj = vF6cXTlJoXcb.rsaUuid(
        t68WxKk1z3K.allDeviceInfo?.udid ?? '',
      );

      // 构建登录请求
      final lk2vSqcEv2zw = tUfxKNbWeoHr(deviceId: lCgVMmke1yj);

      final lIYknZbNQm1ib = await tehbqEbJQ2fn.singleLogin(lk2vSqcEv2zw);

      if (lIYknZbNQm1ib.session.isNotEmpty) {
        await tGzFj3bvSc8k.to.setAuth(
          uid: lIYknZbNQm1ib.uid,
          session: lIYknZbNQm1ib.session,
        );

        SmartDialog.showToast(t04d77UscPe.loginSuccess.tr);

        // 登录成功后初始化 IM 数据
        try {
          await Future.wait([twkcqicHgzGk.to.init(), tGzFj3bvSc8k.to.init()]);
        } catch (e) {
          vSHuVqccsSzm.w('登录后初始化 IM 数据失败: $e');
        }

        // 跳转到首页
        Get.offAllNamed(tSCXRu63Vob.home);
      }
    } catch (e) {
      vSHuVqccsSzm.e('登录失败: $e');
      SmartDialog.showToast(t04d77UscPe.loginFailed.tr);
    } finally {
      isLoading.value = false;
      SmartDialog.dismiss();
    }
  }

  // 保留必要的登录逻辑，移除未使用的方法以通过静态检查
}
