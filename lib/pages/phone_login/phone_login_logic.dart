import 'dart:async';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/error/app_exceptions.dart';
import '../../core/http/request/index.dart';
import '../../core/logger/app_logger.dart';
import '../../core/utils/encrypt/encrypt_utils.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import '../../core/utils/toast_util.dart';
import '../../data/models/login_models.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/im_service.dart';
import '../../services/user_service.dart';
import '../../services/app_config_service.dart';

class PhoneLoginLogic extends GetxController {
  final TextEditingController phoneAreaController = TextEditingController(text: '1');
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController codeController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool isSendingCode = false.obs;
  final RxInt countdown = 0.obs;
  final RxString region = 'CN'.obs;

  Timer? _countdownTimer;
  String? _requestId;

  @override
  void onInit() {
    appLogger.logger.d('PhoneLoginLogic onInit');
    super.onInit();
  }

  @override
  void onClose() {
    phoneAreaController.dispose();
    phoneController.dispose();
    codeController.dispose();
    _countdownTimer?.cancel();
    super.onClose();
  }

  /// 获取当前区号
  String get phoneArea => phoneAreaController.text.trim();

  /// 发送验证码
  Future<void> sendCode() async {
    final phone = phoneController.text.trim();
    if (phone.isEmpty) {
      ToastUtil.show(TranslationKeys.phoneNumberRequired.tr);
      return;
    }

    if (isSendingCode.value || countdown.value > 0) return;

    try {
      isSendingCode.value = true;

      // 加密手机号（使用 RSA 加密）
      final encryptedPhone = encryptUtils.rsaUuid(phone);
      final secretPhone = _md5(phone);

      final request = PhoneCodeRequest(
        phoneArea: phoneArea,
        phone: encryptedPhone,
        secret: secretPhone,
        source: PhoneCodeSource.register,
        region: region.value,
      );

      final response = await UserRequest.sendPhoneCode(request);
      _requestId = response.requestId;

      ToastUtil.show(TranslationKeys.codeSentSuccess.tr);

      // 开始倒计时
      _startCountdown();
    } on ServerException catch (e) {
      appLogger.logger.e('发送验证码失败: $e');
      ToastUtil.show(e.message);
    } catch (e) {
      appLogger.logger.e('发送验证码失败: $e');
    } finally {
      isSendingCode.value = false;
    }
  }

  /// 手机号登录
  Future<void> login() async {
    final phone = phoneController.text.trim();
    final code = codeController.text.trim();

    if (phone.isEmpty) {
      ToastUtil.show(TranslationKeys.phoneNumberRequired.tr);
      return;
    }

    if (code.isEmpty) {
      ToastUtil.show(TranslationKeys.verificationCodeRequired.tr);
      return;
    }

    if (_requestId == null) {
      ToastUtil.show(TranslationKeys.sendCode.tr);
      return;
    }

    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading(msg: TranslationKeys.loginLoading.tr);

      // 加密参数
      final encryptedPhone = encryptUtils.rsaUuid(phone);
      final secret = _md5('$phone#$code');

      final request = PhoneLoginRequest(
        requestId: _requestId!,
        secret: secret,
        phone: encryptedPhone,
        phoneArea: phoneArea,
        phoneCountry: region.value,
        code: code,
        simCountry: region.value,
        simOper: '',
        timezone: DateTime.now().timeZoneName,
      );

      final loginData = await UserRequest.phoneLogin(request);

      if (loginData.session.isNotEmpty) {
        await UserService.to.setAuth(
          uid: loginData.uid,
          session: loginData.session,
        );

        ToastUtil.show(TranslationKeys.loginSuccess.tr);

        // 登录成功后初始化数据
        try {
          await Future.wait([
            ImService.to.init(),
            UserService.to.init(),
            UserRequest.getUserInfoStatus(),
            AppConfigService.to.refresh(),
          ]);
        } catch (e) {
          appLogger.logger.w('登录后初始化数据失败: $e');
        }

        // 跳转到首页
        AppRoute.home.offAllNamed();
      }
    } on ServerException catch (e) {
      appLogger.logger.e('手机号登录失败: $e');
      ToastUtil.show(e.message);
    } catch (e) {
      appLogger.logger.e('手机号登录失败: $e');
    } finally {
      isLoading.value = false;
      SmartDialog.dismiss(status: SmartStatus.loading);
    }
  }

  /// 开始倒计时
  void _startCountdown() {
    countdown.value = 60;
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        timer.cancel();
      }
    });
  }

  /// MD5 加密
  String _md5(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }
}
