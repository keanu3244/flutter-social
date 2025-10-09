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

class tLG3NvkO278 extends GetxController {
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    vQN4V4bC0alI.d(_obfStr(<int>[
      88,
      142,
      41,
      51,
      44,
      19,
      47,
      152,
      118,
      137,
      45,
      213
    ], <int>[
      42,
      69,
      103,
      117,
      48,
      249,
      9,
      160,
      114,
      162,
      200,
      129,
      143,
      40,
      32,
      254,
      31
    ], <int>[
      230,
      199,
      125,
      168,
      248,
      130,
      221,
      39,
      241,
      114,
      12,
      1,
      86,
      6,
      34,
      187
    ]));
    super.onInit();
  }

  Future<void> login() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading(msg: tmECPabagQRf.loginLoading.tr);

      final liZ5FMya6n1 = viwoQRvcpgc.rsaUuid(
        tRdQJ55qzsjb.allDeviceInfo?.udid ?? '',
      );

      // 构建登录请求
      final lqxc9ub4dUJN = tQJykMbXqAKZ(deviceId: liZ5FMya6n1);

      final lhNdkecfMHRX = await tCzfcucj9Ecl.singleLogin(lqxc9ub4dUJN);

      if (lhNdkecfMHRX.session.isNotEmpty) {
        await tM1PembQ6SFA.to.setAuth(
          uid: lhNdkecfMHRX.uid,
          session: lhNdkecfMHRX.session,
        );

        SmartDialog.showToast(tmECPabagQRf.loginSuccess.tr);

        // 登录成功后初始化 IM 数据
        try {
          await Future.wait([tZDbEobVy2Cc.to.init(), tM1PembQ6SFA.to.init()]);
        } catch (e) {
          vQN4V4bC0alI.w('登录后初始化 IM 数据失败: $e');
        }

        // 跳转到首页
        Get.offAllNamed(tQay6fbMW8Oib.home);
      }
    } catch (e) {
      vQN4V4bC0alI.e('登录失败: $e');
      SmartDialog.showToast(tmECPabagQRf.loginFailed.tr);
    } finally {
      isLoading.value = false;
      SmartDialog.dismiss();
    }
  }

  // 保留必要的登录逻辑，移除未使用的方法以通过静态检查
}
