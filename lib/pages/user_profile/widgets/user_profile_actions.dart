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
  });

  final VoidCallback? onChatPressed;
  final VoidCallback? onCallPressed;

  /// 是否允许呼叫（不在线则禁用）
  final bool callEnabled;

  @override
  Widget build(BuildContext context) {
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
                  gradient: callEnabled
                      ? LinearGradient(
                          colors: [
                            AppColor.buttonColorPrimaryBtnDefault.color,
                            AppColor.orangeOrange4.color,
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        )
                      : LinearGradient(
                          colors: [
                            AppColor.fillColorFillGrey3.color,
                            AppColor.fillColorFillGrey2.color,
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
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
                      ),
                    ),
                    Opacity(
                      opacity: callEnabled ? 1 : 0.6,
                      child: Text(
                        TranslationKeys.video.tr,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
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
