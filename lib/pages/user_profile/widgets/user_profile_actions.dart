import 'package:flutter/material.dart';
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
        left: 16,
        right: 16,
        top: 10,
        bottom: 10 + MediaQuery.of(context).padding.bottom,
      ),
      child: Row(
        spacing: 16,
        children: [
          GestureDetector(
            onTap: onChatPressed,
            child: Assets.images.chatBtn2.image(
              width: 50,
              height: 50,
              fit: BoxFit.contain,
              matchTextDirection: true,
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onCallPressed,
              child: Container(
                width: double.infinity,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.buttonColorPrimaryBtnDefault,
                      AppColors.orangeOrange4,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(48),
                ),
                child: Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.images.callIco.image(
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      matchTextDirection: true,
                    ),
                    Text(
                      TranslationKeys.video.tr,
                      style: const TextStyle(
                        fontSize: 18,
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
