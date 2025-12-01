import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../i18n/index.dart';
import 'phone_login_logic.dart';

class PhoneLoginView extends GetView<PhoneLoginLogic> {
  const PhoneLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          TranslationKeys.phoneLogin.tr,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 32.h),

                // 手机号输入框
                _buildPhoneInput(),
                SizedBox(height: 16.h),

                // 验证码输入框
                _buildCodeInput(),
                SizedBox(height: 32.h),

                // 登录按钮
                _buildLoginButton(),
                SizedBox(height: 24.h),

                // 协议提示
                Center(
                  child: Text(
                    TranslationKeys.loginAgreement.tr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColor.textColorText4.color,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 手机号输入框
  Widget _buildPhoneInput() {
    return Container(
      height: 52.h,
      decoration: BoxDecoration(
        color: AppColor.fillColorFillGrey1.color,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          // 区号输入
          Container(
            width: 80.w,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: [
                Text(
                  '+',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textColorText9.color,
                  ),
                ),
                Expanded(
                  child: TextField(
                    controller: controller.phoneAreaController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.textColorText9.color,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 分割线
          Container(
            width: 1,
            height: 24.h,
            color: AppColor.textColorText4.color.withValues(alpha: 0.3),
          ),
          // 手机号输入
          Expanded(
            child: TextField(
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColor.textColorText9.color,
              ),
              decoration: InputDecoration(
                hintText: TranslationKeys.phoneNumberHint.tr,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: AppColor.textColorText4.color,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 验证码输入框
  Widget _buildCodeInput() {
    return Container(
      height: 52.h,
      decoration: BoxDecoration(
        color: AppColor.fillColorFillGrey1.color,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          // 验证码输入
          Expanded(
            child: TextField(
              controller: controller.codeController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ],
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColor.textColorText9.color,
              ),
              decoration: InputDecoration(
                hintText: TranslationKeys.verificationCodeHint.tr,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: AppColor.textColorText4.color,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
              ),
            ),
          ),
          // 发送验证码按钮
          Obx(
            () => GestureDetector(
              onTap: controller.countdown.value > 0 || controller.isSendingCode.value
                  ? null
                  : controller.sendCode,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  controller.countdown.value > 0
                      ? '${controller.countdown.value}s'
                      : controller.isSendingCode.value
                          ? '...'
                          : TranslationKeys.sendCode.tr,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: controller.countdown.value > 0 || controller.isSendingCode.value
                        ? AppColor.textColorText4.color
                        : AppColor.primaryColorPrimary.color,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 登录按钮
  Widget _buildLoginButton() {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        height: 48.h,
        child: ElevatedButton(
          onPressed: controller.isLoading.value ? null : controller.login,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.primaryColorPrimary.color,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppColor.primaryColorPrimary.color.withValues(alpha: 0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24.r),
            ),
            elevation: 0,
          ),
          child: controller.isLoading.value
              ? SizedBox(
                  width: 20.w,
                  height: 20.h,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Text(
                  TranslationKeys.phoneLoginButton.tr,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }

}
