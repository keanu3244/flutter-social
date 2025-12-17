import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../constants/app_colors.dart';
import '../../../gen/assets.gen.dart';
import '../../../i18n/index.dart';
import '../../../widgets/app_image.dart';

/// 页面底部操作区域（聊天 / 视频呼叫）。
class UserProfileActionsBar extends StatelessWidget {
  const UserProfileActionsBar({
    super.key,
    this.onChatPressed,
    this.onCallPressed,
    this.callEnabled = true,
    this.isFreeCall = false,
  });

  final VoidCallback? onChatPressed;
  final VoidCallback? onCallPressed;

  /// 是否允许呼叫（不在线则禁用）
  final bool callEnabled;

  /// 是否为免费视频通话入口（对齐 H5：anchorType.free）
  final bool isFreeCall;

  @override
  Widget build(BuildContext context) {
    final bool showFreeStyle = isFreeCall && callEnabled;
    final List<Color> gradientColors = callEnabled
        ? (showFreeStyle
              ? <Color>[
                  AppColor.freeCallGradientStart.color,
                  AppColor.freeCallGradientEnd.color,
                ]
              : <Color>[
                  AppColor.buttonColorPrimaryBtnDefault.color,
                  AppColor.orangeOrange4.color,
                ])
        : <Color>[
            AppColor.fillColorFillGrey3.color,
            AppColor.fillColorFillGrey2.color,
          ];
    final Color? iconColor = showFreeStyle ? AppColor.freeCallTextColor.color : (callEnabled ? null : AppColor.textColorText4.color);
    final Color labelColor = showFreeStyle ? AppColor.freeCallTextColor.color : (callEnabled ? AppColor.textColorText0.color : AppColor.textColorText4.color);

    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 10.h,
        bottom: 10.h + MediaQuery.of(context).padding.bottom,
      ),
      child: Row(
        spacing: 16.w,
        children: [
          GestureDetector(
            onTap: onChatPressed,
            child: AppImage.asset(
              name: Assets.images.chatBtn2.path,
              width: 50.w,
              height: 50.h,
              fit: BoxFit.contain,
              matchTextDirection: true,
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: callEnabled ? onCallPressed : null,
              child: AnimatedContainer(
                width: double.infinity,
                height: 50.h,
                alignment: Alignment.center,
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradientColors,
                    // 与 H5 保持一致：87deg 渐变角度
                    begin: const Alignment(-1.0, 0.05),
                    end: const Alignment(1.0, -0.05),
                  ),
                  borderRadius: BorderRadius.circular(48.r),
                ),
                child: Row(
                  spacing: 4.w,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Opacity(
                      opacity: callEnabled ? 1 : 0.5,
                      child: AppImage.asset(
                        name: Assets.images.callIco.path,
                        width: 24.w,
                        height: 24.w,
                        fit: BoxFit.contain,
                        matchTextDirection: true,
                        color: iconColor,
                      ),
                    ),
                    Opacity(
                      opacity: callEnabled ? 1 : 0.6,
                      child: Text(
                        (isFreeCall ? TranslationKeys.freeCall : TranslationKeys.video).tr,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: labelColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
