import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:extended_image/extended_image.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../i18n/translation_keys.dart';
import 'public_chat_models.dart';

/// 通话页左下角公屏列表（可复用组件）：
/// - 仅负责展示与交互，不持有业务状态
/// - 翻译动作通过 onTranslate 回调下放到上层
class CallPublicChatOverlay extends StatelessWidget {
  const CallPublicChatOverlay({
    super.key,
    required this.messages,
    required this.onTranslate,
    this.maxWidth = 280.0,
    this.maxHeight = 220.0,
  });

  final List<CallPublicMessage> messages;
  final double maxWidth;
  final double maxHeight;
  final Future<void> Function(CallPublicMessage) onTranslate;

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) return const SizedBox.shrink();
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth.w, maxHeight: maxHeight.h),
      child: _ListView(
        messages: messages,
        maxWidth: maxWidth.w,
        onTranslate: onTranslate,
      ),
    );
  }
}

class _ListView extends StatelessWidget {
  const _ListView({
    required this.messages,
    required this.maxWidth,
    required this.onTranslate,
  });
  final List<CallPublicMessage> messages;
  final double maxWidth;
  final Future<void> Function(CallPublicMessage) onTranslate;

  @override
  Widget build(BuildContext context) {
    // 底对齐显示：reverse=true，从下往上堆叠
    return ListView.separated(
      reverse: true,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final CallPublicMessage m = messages[messages.length - 1 - index];
        return _Bubble(
          message: m,
          maxWidth: maxWidth,
          onTranslate: onTranslate,
        );
      },
      separatorBuilder: (c, i) => SizedBox(height: 6.w),
      itemCount: messages.length,
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({
    required this.message,
    required this.maxWidth,
    required this.onTranslate,
  });
  final CallPublicMessage message;
  final double maxWidth;
  final Future<void> Function(CallPublicMessage) onTranslate;

  @override
  Widget build(BuildContext context) {
    final Color bg = Colors.black.withValues(alpha: 0.4);
    final BorderRadius radius = BorderRadius.circular(12.r);
    final TextStyle style = TextStyle(
      color: Colors.white,
      fontSize: 14.sp,
      height: 1.2,
    );

    final bubble = DecoratedBox(
      decoration: BoxDecoration(color: bg, borderRadius: radius),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message.text, style: style),
            if (message.translatedText != null)
              Padding(
                padding: EdgeInsets.only(top: 2.w),
                child: Container(
                  padding: EdgeInsets.only(top: 2.w),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Colors.white.withValues(alpha: 0.10),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Text(
                    message.translatedText!,
                    style: style.copyWith(color: Colors.white70),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    if (message.isMine) {
      // 自己的消息：仅限制最大宽度，宽度随内容自适应
      return Align(
        alignment: Alignment.centerRight,
        widthFactor: 1.0,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: bubble,
        ),
      );
    }

    // 对方消息：显示头像 + 气泡（头像在左）
    final String? avatar = message.avatarUrl?.trim();
    final Widget avatarWidget = (avatar != null && avatar.isNotEmpty)
        ? CircleAvatar(
            radius: 14.w,
            backgroundImage: ExtendedNetworkImageProvider(avatar, cache: true),
            backgroundColor: Colors.white24,
          )
        : CircleAvatar(radius: 14.w, backgroundColor: Colors.white24);

    final bool showTranslateButton =
        (!message.isMine &&
        (message.translatedText == null || message.translatedText!.isEmpty));

    return Align(
      alignment: Alignment.centerLeft,
      widthFactor: 1.0,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          avatarWidget,
          SizedBox(width: 6.w),
          // 计算非本人消息可用气泡最大宽度 = 总最大宽度 - 头像直径 - 间距
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: (maxWidth - (28.w + 6.w)).clamp(80.w, maxWidth),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                bubble,
                if (showTranslateButton) SizedBox(height: 2.w),
                if (showTranslateButton)
                  TextButton.icon(
                    onPressed: message.isTranslating
                        ? null
                        : () => onTranslate(message),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                      foregroundColor:
                          AppColor.secondaryColorSecondaryBule.color,
                      textStyle: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    icon: message.isTranslating
                        ? SizedBox(
                            width: 12.w,
                            height: 12.w,
                            child: CircularProgressIndicator(strokeWidth: 2.w),
                          )
                        : Icon(Icons.g_translate, size: 14.w),
                    label: Text(
                      message.isTranslating
                          ? TranslationKeys.chatTranslating.tr
                          : TranslationKeys.chatTranslate.tr,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
