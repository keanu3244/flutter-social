import 'package:app_icon_provider/app_icon_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/gen/fonts.gen.dart';

import '../../constants/app_colors.dart';
import '../../core/utils/device_info/app_info_utils.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../widgets/app_image.dart';
import 'login_logic.dart';

// ============ 颜色常量 ============

const Color _bgGradientStart = Color(0xFF332301);
const Color _bgGradientEnd = Color(0xFF201609);
const Color _logoShadowColor = Color(0x4DFF8106); // rgba(255,129,6,0.3)
const Color _textGray = Color(0xFF777777);

class LoginView extends GetView<LoginLogic> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 375.w,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_bgGradientStart, _bgGradientEnd],
          ),
        ),
        child: Column(
          children: [
            // 顶部区域：背景图 + Logo + 标题（使用 Stack 实现重叠效果）
            SizedBox(
              height: 502.h,
              child: Stack(
                children: [
                  // 顶部背景图
                  AppImage.asset(
                    name: Assets.images.loginHeadBg.path,
                    width: 375.w,
                    fit: BoxFit.fitWidth,
                  ),
                  // Logo + 标题
                  Positioned(
                    top: 357.h,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        const _Logo(),
                        SizedBox(height: 25.h),
                        const _AppTitle(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // 撑开中间空间，让底部内容靠下
            const Spacer(),
            // 操作区域
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _ActionArea(controller: controller),
            ),
            SizedBox(height: 16.h),
            // 协议文字（带复选框）
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _AgreementSection(controller: controller),
            ),
            SizedBox(height: 16.w + MediaQuery.of(context).padding.bottom),
          ],
        ),
      ),
    );
  }
}

/// Logo（90x90，圆角 10，阴影）
class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 90.w,
        height: 90.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: Colors.white, width: 3.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.7),
              blurRadius: 54.r,
              offset: Offset(0, 5.h),
            ),
            BoxShadow(
              color: _logoShadowColor,
              blurRadius: 34.r,
              offset: Offset(0, 5.h),
            ),
          ],
        ),
        child: AppIconImage(
          size: 84.w,
          borderRadius: BorderRadius.circular(7.r),
          placeholderColor: Colors.white,
        ),
      ),
    );
  }
}

/// App 标题（从系统获取应用名称）
class _AppTitle extends StatelessWidget {
  const _AppTitle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        AppInfoUtils.cachedAppInfo?.appName ?? '',
        style: TextStyle(
          fontSize: 24.sp,
          fontWeight: FontWeight.w400,
          fontFamily: FontFamily.avenirNext,
          color: Colors.white,
        ),
      ),
    );
  }
}

/// 操作区域（手机号登录入口 + Fast Login 按钮，固定宽度 327 居中）
class _ActionArea extends StatelessWidget {
  const _ActionArea({required this.controller});

  final LoginLogic controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 327.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 手机号登录入口
          const _PhoneLoginButton(),
          SizedBox(height: 16.h),
          // 快速登录按钮
          _FastLoginButton(controller: controller),
        ],
      ),
    );
  }
}

/// 手机号登录按钮
class _PhoneLoginButton extends StatelessWidget {
  const _PhoneLoginButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => AppRoute.phoneLogin.toNamed(),
      child: Container(
        height: 56.h,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(33.r),
          border: Border.all(
            color: AppColor.primaryColorPrimary.color,
            width: 1.5.w,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.phone_android,
              size: 20.w,
              color: AppColor.primaryColorPrimary.color,
            ),
            SizedBox(width: 8.w),
            Text(
              TranslationKeys.phoneLogin.tr,
              style: TextStyle(
                fontFamily: 'AvenirNext',
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: AppColor.primaryColorPrimary.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fast Login 按钮
class _FastLoginButton extends StatelessWidget {
  const _FastLoginButton({required this.controller});

  final LoginLogic controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final loading = controller.isLoading.value;
      return GestureDetector(
        onTap: loading ? null : controller.onLoginTap,
        child: Container(
          height: 56.h,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0, 0.51051, 1],
              colors: [
                Color(0xFFFFBB64),
                Color(0xFFFF9F41),
                Color(0xFFFF8521),
              ],
            ),
            borderRadius: BorderRadius.circular(33.r),
          ),
          child: loading
              ? Center(
                  child: SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.w,
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                )
              : Stack(
                  alignment: Alignment.center,
                  children: [
                    // 闪电图标：固定在左侧
                    Positioned(
                      left: 24.w,
                      child: SizedBox(
                        width: 24.w,
                        height: 24.w,
                        child: Padding(
                          padding: EdgeInsets.only(left: 2.w, top: 1.w),
                          child: AppImage.asset(
                            name: Assets.images.loginBtnIco.path,
                            width: 20.w,
                            height: 22.w,
                          ),
                        ),
                      ),
                    ),
                    // 文字居中
                    Text(
                      TranslationKeys.loginFastButton.tr,
                      style: TextStyle(
                        fontFamily: 'AvenirNext',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
        ),
      );
    });
  }
}

/// 协议区域（复选框 + 协议文字）
class _AgreementSection extends StatefulWidget {
  const _AgreementSection({required this.controller});

  final LoginLogic controller;

  @override
  State<_AgreementSection> createState() => _AgreementSectionState();
}

class _AgreementSectionState extends State<_AgreementSection> {
  late final TapGestureRecognizer _prefixRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;
  late final TapGestureRecognizer _andRecognizer;
  late final TapGestureRecognizer _termsRecognizer;

  @override
  void initState() {
    super.initState();
    _prefixRecognizer = TapGestureRecognizer()..onTap = widget.controller.toggleAgreement;
    _privacyRecognizer = TapGestureRecognizer()..onTap = widget.controller.openPrivacyPolicy;
    _andRecognizer = TapGestureRecognizer()..onTap = widget.controller.toggleAgreement;
    _termsRecognizer = TapGestureRecognizer()..onTap = widget.controller.openTermsOfService;
  }

  @override
  void dispose() {
    _prefixRecognizer.dispose();
    _privacyRecognizer.dispose();
    _andRecognizer.dispose();
    _termsRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 复选框
        Obx(
          () => GestureDetector(
            onTap: widget.controller.toggleAgreement,
            child: Container(
              width: 16.w,
              height: 16.w,
              margin: EdgeInsets.only(top: 2.w, right: 8.w),
              decoration: BoxDecoration(
                color: widget.controller.isAgreementAccepted.value ? AppColor.primaryColorPrimary.color : Colors.transparent,
                borderRadius: BorderRadius.circular(4.r),
                border: Border.all(
                  color: widget.controller.isAgreementAccepted.value ? AppColor.primaryColorPrimary.color : _textGray,
                  width: 1.5.w,
                ),
              ),
              child: widget.controller.isAgreementAccepted.value
                  ? Icon(
                      Icons.check,
                      size: 12.w,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
        ),
        // 协议文字
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: TranslationKeys.loginAgreementPrefix.tr,
                  recognizer: _prefixRecognizer,
                ),
                TextSpan(
                  text: TranslationKeys.loginPrivacyPolicy.tr,
                  style: TextStyle(
                    color: AppColor.primaryColorPrimary.color,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: _privacyRecognizer,
                ),
                TextSpan(
                  text: TranslationKeys.loginAgreementAnd.tr,
                  recognizer: _andRecognizer,
                ),
                TextSpan(
                  text: TranslationKeys.loginTermsOfService.tr,
                  style: TextStyle(
                    color: AppColor.primaryColorPrimary.color,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: _termsRecognizer,
                ),
              ],
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                height: 20 / 12,
                color: _textGray,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
