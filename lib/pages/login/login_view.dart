import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import 'login_logic.dart';

// ============ 设计稿资源 ============

// Logo 图片
const String _logoImg1 = 'https://www.figma.com/api/mcp/asset/c6408c68-9de7-4f2c-b0e3-f5d93a504834';
const String _logoImg2 = 'https://www.figma.com/api/mcp/asset/bf2ee0a2-e001-4eeb-9dc6-093f917b716d';
const String _logoImg3 = 'https://www.figma.com/api/mcp/asset/83758f1a-bf91-44b0-802c-d4ba0af8db24';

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
        height: 812.h,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_bgGradientStart, _bgGradientEnd],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 顶部区域：背景图 + Logo + 标题（使用 Stack 实现重叠效果）
              SizedBox(
                height: 502.h,
                child: Stack(
                  children: [
                    // 顶部背景图
                    Assets.images.loginHeadBg.image(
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
              // 协议文字
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: const _AgreementText(),
              ),
              SizedBox(height: 16.w),
            ],
          ),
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
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(_logoImg1, fit: BoxFit.cover),
              Image.network(_logoImg2, fit: BoxFit.cover),
              Image.network(_logoImg3, fit: BoxFit.cover),
              // 半透明边框叠加
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7.r),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.5),
                    width: 3.w,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _logoShadowColor,
                      blurRadius: 34.r,
                      offset: Offset(0, 5.h),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// App 标题 "Yocall"
class _AppTitle extends StatelessWidget {
  const _AppTitle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Yocall',
        style: TextStyle(
          fontFamily: 'Black Han Sans',
          fontSize: 24.sp,
          fontWeight: FontWeight.w400,
          color: Colors.white,
        ),
      ),
    );
  }
}

/// 操作区域（仅 Fast Login 按钮）
class _ActionArea extends StatelessWidget {
  const _ActionArea({required this.controller});

  final LoginLogic controller;

  @override
  Widget build(BuildContext context) {
    return _FastLoginButton(controller: controller);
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
        onTap: loading ? null : controller.login,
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
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 闪电图标：容器 24x24，图标 20x22，位于 left:2, top:1
                    SizedBox(
                      width: 24.w,
                      height: 24.w,
                      child: Padding(
                        padding: EdgeInsets.only(left: 2.w, top: 1.w),
                        child: Assets.images.loginBtnIco.image(
                          width: 20.w,
                          height: 22.w,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    // 文字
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

/// 协议文字
class _AgreementText extends StatelessWidget {
  const _AgreementText();

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: TranslationKeys.loginAgreementPrefix.tr),
          TextSpan(
            text: TranslationKeys.loginPrivacyPolicy.tr,
            style: TextStyle(
              color: AppColor.primaryColorPrimary.color,
              decoration: TextDecoration.underline,
            ),
          ),
          TextSpan(text: TranslationKeys.loginAgreementAnd.tr),
          TextSpan(
            text: TranslationKeys.loginTermsOfService.tr,
            style: TextStyle(
              color: AppColor.primaryColorPrimary.color,
              decoration: TextDecoration.underline,
            ),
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
      textAlign: TextAlign.center,
    );
  }
}
