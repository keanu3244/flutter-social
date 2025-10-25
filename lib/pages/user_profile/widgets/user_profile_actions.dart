import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../constants/app_colors.dart';
import '../../../gen/assets.gen.dart';
import '../../../i18n/index.dart';

/// 页面底部操作区域（聊天 / 视频呼叫）。
class UserProfileActionsBar extends StatelessWidget {
  const UserProfileActionsBar({
    super.key,
    this.onChatPressed,
    this.onCallPressed,
  });

  final VoidCallback? onChatPressed;
  final VoidCallback? onCallPressed;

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
            child: Assets.images.chatBtn2.image(
              width: 50.w,
              height: 50.h,
              fit: BoxFit.contain,
              matchTextDirection: true,
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onCallPressed,
              child: Container(
                width: double.infinity,
                height: 50.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.buttonColorPrimaryBtnDefault.color,
                      AppColor.orangeOrange4.color,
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
                    Assets.images.callIco.image(
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.contain,
                      matchTextDirection: true,
                    ),
                    Text(
                      TranslationKeys.video.tr,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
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
