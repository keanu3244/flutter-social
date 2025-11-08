import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../i18n/translation_service.dart';
import '../../i18n/supported_locales.dart';
import '../../routes/app_routes.dart';
import '../../widgets/app_confirm_dialog.dart';
import '../../services/user_service.dart';
import '../../constants/h5_web_link.dart';
import '../h5_web/h5_web_arguments.dart';
import 'settings_logic.dart';

/// 设置页视图
class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  @override
  void dispose() {
    Get.delete<SettingsLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 计算当前语言显示文案
    final String langCode = TranslationService.to.currentLanguage;
    final String currentLanguageLabel = AppLocales.labelOf(langCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          TranslationKeys.settings.tr,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
            color: AppColor.textColorText10.color,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              spacing: 12.w,
              children: [
                _entry(
                  icon: Assets.images.languageIco.image(
                    width: 24.w,
                    height: 24.w,
                    fit: BoxFit.contain,
                  ),
                  title: TranslationKeys.language.tr,
                  trailing: Row(
                    spacing: 8.w,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        currentLanguageLabel,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500, // 500
                          color: AppColor.textColorText9.color,
                        ),
                      ),
                      Assets.images.rightArrowIco.image(
                        width: 16.w,
                        height: 16.w,
                        fit: BoxFit.contain,
                        color: AppColor.textColorText5.color,
                        matchTextDirection: true,
                      ),
                    ],
                  ),
                  onTap: () => AppRoute.language.toNamed(),
                ),
                _entry(
                  icon: Assets.images.aboutUsIco.image(
                    width: 24.w,
                    height: 24.w,
                    fit: BoxFit.contain,
                  ),
                  title: TranslationKeys.aboutUs.tr,
                  trailing: Assets.images.rightArrowIco.image(
                    width: 16.w,
                    height: 16.w,
                    fit: BoxFit.contain,
                    color: AppColor.textColorText5.color,
                    matchTextDirection: true,
                  ),
                  onTap: () {
                    // 与 H5 的 AboutUs 保持一致性占位：暂无专属链接，临时跳 H5【帮助与反馈】页
                    final uri = H5WebLink.helpAndFeedback.toUri();
                    AppRoute.h5web.toNamed(
                      arguments: H5WebArguments(
                        url: uri.toString(),
                        isAppendedOriginalParams: true,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 200.w),
          Padding(
            padding: EdgeInsets.only(bottom: 24.w),
            child: SizedBox(
              width: 299.w,
              height: 50.w,
              child: OutlinedButton(
                onPressed: _onLogoutTap,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColor.dangerColorDanger.color,
                  side: BorderSide(
                    color: AppColor.dangerColorDanger.color,
                    width: 2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.w),
                  ),
                  textStyle: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                child: Text(TranslationKeys.logout.tr),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 统一的入口行
  Widget _entry({
    required Widget icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 40.w,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        alignment: Alignment.center,
        child: Row(
          children: [
            icon,
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColor.textColorText9.color,
                ),
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  /// 退出登录按钮处理：弹出确认框，确认后清理登录态并回到登录页
  Future<void> _onLogoutTap() async {
    await AppConfirmDialog.show(
      title: TranslationKeys.commonTips.tr,
      message: TranslationKeys.exitThisAccount.tr,
      confirmText: TranslationKeys.commonConfirm.tr,
      closeText: TranslationKeys.commonCancel.tr,
      onConfirm: () async {
        await UserService.to.clearAuth();
        await AppRoute.login.offAllNamed();
      },
    );
  }
}
