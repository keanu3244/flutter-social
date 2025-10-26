import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../i18n/index.dart';

/// 包装 emoji_picker_flutter，统一项目内表情面板样式与回调。
class ChatEmojiPanel extends StatelessWidget {
  const ChatEmojiPanel({
    super.key,
    required this.onEmojiSelected,
    required this.onBackspace,
  });

  final ValueChanged<String> onEmojiSelected;
  final VoidCallback onBackspace;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      child: EmojiPicker(
        onEmojiSelected: (Category? _, Emoji emoji) {
          onEmojiSelected(emoji.emoji);
        },
        onBackspacePressed: onBackspace,
        config: Config(
          height: 260.h,
          checkPlatformCompatibility: false,
          emojiViewConfig: EmojiViewConfig(
            columns: 8,
            emojiSizeMax: 28.sp,
            verticalSpacing: 8.h,
            horizontalSpacing: 8.w,
            backgroundColor: const Color(0xFFF8F8F8),
            gridPadding: EdgeInsets.zero,
            recentsLimit: 30,
            noRecents: Center(
              child: Text(
                TranslationKeys.chatEmojiRecentsEmpty.tr,
                style: TextStyle(fontSize: 12.sp, color: Colors.black38),
              ),
            ),
            buttonMode: ButtonMode.MATERIAL,
          ),
          categoryViewConfig: CategoryViewConfig(
            backgroundColor: const Color(0xFFF0F0F0),
            iconColor: Colors.black26,
            iconColorSelected: theme.colorScheme.primary,
            indicatorColor: theme.colorScheme.primary,
            backspaceColor: theme.colorScheme.primary,
            tabBarHeight: 36.h,
            recentTabBehavior: RecentTabBehavior.RECENT,
          ),
          bottomActionBarConfig: BottomActionBarConfig(
            enabled: true,
            showBackspaceButton: true,
            showSearchViewButton: true,
            backgroundColor: Colors.transparent,
            buttonColor: theme.colorScheme.primary,
            buttonIconColor: Colors.white,
          ),
          searchViewConfig: SearchViewConfig(
            backgroundColor: const Color(0xFFF0F0F0),
            hintText: TranslationKeys.chatEmojiSearchHint.tr,
            hintTextStyle: TextStyle(fontSize: 14.sp, color: Colors.black26),
            inputTextStyle: TextStyle(fontSize: 14.sp, color: Colors.black87),
          ),
        ),
      ),
    );
  }
}
