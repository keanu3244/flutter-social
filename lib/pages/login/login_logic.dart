import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/error/app_exceptions.dart';

import '../../constants/app_colors.dart';
import '../../constants/h5_web_link.dart';
import '../../constants/storage_keys.dart';
import '../../core/http/request/index.dart';
import '../../core/logger/app_logger.dart';
import '../../core/storage/storage_service.dart';
import '../../core/utils/device_info/index.dart';
import '../../core/utils/encrypt/encrypt_utils.dart';
import '../../core/utils/toast_util.dart';
import '../../data/models/login_models.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/app_config_service.dart';
import '../../services/im_service.dart';
import '../../services/user_service.dart';
import '../../widgets/app_confirm_dialog.dart';
import '../h5_web/h5_web_arguments.dart';

class LoginLogic extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool isAgreementAccepted = false.obs;
  final StorageService _storage = StorageService();

  /// 弹窗中协议链接的手势识别器
  late final TapGestureRecognizer _dialogPrivacyRecognizer;
  late final TapGestureRecognizer _dialogTermsRecognizer;

  @override
  void onInit() {
    appLogger.logger.d('LoginLogic onInit');
    super.onInit();
    _loadAgreementState();
    _initDialogRecognizers();
  }

  @override
  void onClose() {
    _dialogPrivacyRecognizer.dispose();
    _dialogTermsRecognizer.dispose();
    super.onClose();
  }

  /// 初始化弹窗手势识别器
  void _initDialogRecognizers() {
    _dialogPrivacyRecognizer = TapGestureRecognizer()..onTap = openPrivacyPolicy;
    _dialogTermsRecognizer = TapGestureRecognizer()..onTap = openTermsOfService;
  }

  /// 从本地存储加载协议确认状态
  void _loadAgreementState() {
    final accepted = _storage.read<bool>(StorageKey.loginAgreementAccepted) ?? false;
    isAgreementAccepted.value = accepted;
  }

  /// 切换协议确认状态
  void toggleAgreement() {
    isAgreementAccepted.value = !isAgreementAccepted.value;
    _storage.write(StorageKey.loginAgreementAccepted, isAgreementAccepted.value);
  }

  /// 点击登录按钮
  Future<void> onLoginTap() async {
    if (isAgreementAccepted.value) {
      // 已勾选协议，直接登录
      await login();
    } else {
      // 未勾选协议，弹窗提示
      _showAgreementDialog();
    }
  }

  /// 显示协议确认弹窗
  void _showAgreementDialog() {
    AppConfirmDialog.show(
      title: TranslationKeys.loginAgreementDialogTitle.tr,
      messageWidget: _buildAgreementMessage(),
      confirmText: TranslationKeys.loginAgreementDialogConfirm.tr,
      closeText: TranslationKeys.loginAgreementDialogCancel.tr,
      barrierDismissible: true,
      onConfirm: () {
        // 用户点击同意，更新状态并执行登录
        isAgreementAccepted.value = true;
        _storage.write(StorageKey.loginAgreementAccepted, true);
        login();
      },
    );
  }

  /// 构建协议确认弹窗的富文本消息
  Widget _buildAgreementMessage() {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: TranslationKeys.loginAgreementDialogMessagePrefix.tr),
          TextSpan(
            text: TranslationKeys.loginPrivacyPolicy.tr,
            style: TextStyle(
              color: AppColor.primaryColorPrimary.color,
            ),
            recognizer: _dialogPrivacyRecognizer,
          ),
          TextSpan(text: TranslationKeys.loginAgreementAnd.tr),
          TextSpan(
            text: TranslationKeys.loginTermsOfService.tr,
            style: TextStyle(
              color: AppColor.primaryColorPrimary.color,
            ),
            recognizer: _dialogTermsRecognizer,
          ),
          TextSpan(text: TranslationKeys.loginAgreementDialogMessageSuffix.tr),
        ],
        style: TextStyle(
          fontSize: 14.sp,
          color: AppColor.textColorText9.color,
        ),
      ),
      textAlign: TextAlign.center,
    );
  }

  /// 打开隐私政策
  void openPrivacyPolicy() {
    _openH5(H5WebLink.privacyAgreement);
  }

  /// 打开服务条款
  void openTermsOfService() {
    _openH5(H5WebLink.userAgreement);
  }

  /// 跳转到 H5 页面
  void _openH5(H5WebLink link) {
    final uri = link.toUri();
    AppRoute.h5web.toNamed(
      arguments: H5WebArguments(
        url: uri.toString(),
        isAppendedOriginalParams: true,
      ),
    );
  }

  Future<void> login() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      SmartDialog.showLoading();
      final encrypt = encryptUtils.rsaUuid(
        DeviceInfoUtils.allDeviceInfo?.udid ?? '',
      );

      // 构建登录请求
      final request = LoginRequest(deviceId: encrypt);

      final loginData = await UserRequest.singleLogin(request);

      if (loginData.session.isNotEmpty) {
        await UserService.to.setAuth(
          uid: loginData.uid,
          session: loginData.session,
        );
        await SmartDialog.dismiss(status: SmartStatus.loading);

        ToastUtil.show(TranslationKeys.loginSuccess.tr);

        // 登录成功后初始化 IM 数据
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
    } catch (e, s) {
      // 统一通过 ExceptionHandler 转换为 AppException，保证 message 可用
      final AppException exception = ExceptionHandler.handleError(e);
      appLogger.logger.e(
        '登录失败: ${exception.message}',
        error: e,
        stackTrace: s,
      );
      await SmartDialog.dismiss(status: SmartStatus.loading);
      ToastUtil.show(exception.message);
    } finally {
      isLoading.value = false;
    }
  }

  // 保留必要的登录逻辑，移除未使用的方法以通过静态检查
}
