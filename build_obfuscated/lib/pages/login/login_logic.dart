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

class tMyXXFlKr4V extends GetxController {
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    vnjXehcyxKuH.d(_obfStr(<int>[
      249,
      184,
      208,
      70,
      12,
      111,
      172,
      3,
      57,
      145,
      119,
      109
    ], <int>[
      233,
      0,
      92,
      137,
      148,
      78,
      109,
      251,
      187,
      56,
      64,
      250,
      88,
      191,
      121,
      22,
      114
    ], <int>[
      7,
      193,
      151,
      163,
      177,
      150,
      134,
      249,
      19,
      37,
      51,
      207,
      182,
      232,
      203,
      106
    ]));
    super.onInit();
  }

  Future<void> login() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading(msg: t6OiTSG7jKr.loginLoading.tr);

      final lEwVId6Eoni = v1qkjQoAeSr.rsaUuid(
        twTDeWYUmZ1.allDeviceInfo?.udid ?? '',
      );

      // 构建登录请求
      final l7qMnicS9htbb = t77jR6bODaDX(deviceId: lEwVId6Eoni);

      final lJxzuobZMDOe = await t2uOfkc3ptsC.singleLogin(l7qMnicS9htbb);

      if (lJxzuobZMDOe.session.isNotEmpty) {
        await tbut8icXHKmL.to.setAuth(
          uid: lJxzuobZMDOe.uid,
          session: lJxzuobZMDOe.session,
        );

        SmartDialog.showToast(t6OiTSG7jKr.loginSuccess.tr);

        // 登录成功后初始化 IM 数据
        try {
          await Future.wait([tDblo4bvGYJib.to.init(), tbut8icXHKmL.to.init()]);
        } catch (e) {
          vnjXehcyxKuH.w('登录后初始化 IM 数据失败: $e');
        }

        // 跳转到首页
        Get.offAllNamed(twwNknGA4Pt.home);
      }
    } catch (e) {
      vnjXehcyxKuH.e('登录失败: $e');
      SmartDialog.showToast(t6OiTSG7jKr.loginFailed.tr);
    } finally {
      isLoading.value = false;
      SmartDialog.dismiss();
    }
  }

  // 保留必要的登录逻辑，移除未使用的方法以通过静态检查
}
