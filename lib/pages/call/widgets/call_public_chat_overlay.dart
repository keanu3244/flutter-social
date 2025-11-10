import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:extended_image/extended_image.dart';
import 'package:get/get.dart';

import '../../../i18n/translation_keys.dart';
import '../models/call_public_message.dart';

/// 通话页左下角公屏列表：持久存在、可滚动显示历史消息。
class CallPublicChatOverlay extends StatelessWidget {
  const CallPublicChatOverlay({
    super.key,
    required this.messages,
    this.maxWidth = 280.0,
    this.maxHeight = 220.0,
  });

  final List<CallPublicMessage> messages;
  final double maxWidth;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) return const SizedBox.shrink();
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: maxWidth.w,
        maxHeight: maxHeight.h,
      ),
      child: _ListView(messages: messages),
    );
  }
}

class _ListView extends StatelessWidget {
  const _ListView({required this.messages});
  final List<CallPublicMessage> messages;

  @override
  Widget build(BuildContext context) {
    // 底对齐显示：reverse=true，从下往上堆叠
    return ListView.separated(
      reverse: true,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final CallPublicMessage m = messages[messages.length - 1 - index];
        return _Bubble(message: m);
      },
      separatorBuilder: (c, i) => SizedBox(height: 6.w),
      itemCount: messages.length,
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message});
  final CallPublicMessage message;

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message.text, style: style),
            if (message.translatedText != null)
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: Text(
                  message.translatedText!,
                  style: style.copyWith(color: Colors.white70),
                ),
              ),
            if (message.isTranslating)
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: SizedBox(
                  width: 12.w,
                  height: 12.w,
                  child: const CircularProgressIndicator(strokeWidth: 1.5),
                ),
              ),
            if (message.showTranslateButton)
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: GestureDetector(
                  onTap: () {
                    // TODO: Implement translation logic
                  },
                  child: Text(
                    TranslationKeys.chatTranslate.tr,
                    style: style.copyWith(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    if (message.isMine) {
      return Align(
        alignment: Alignment.centerRight,
        child: bubble,
      );
    }

    // 对方消息：显示头像 + 气泡（头像在左）
    final String? avatar = message.avatarUrl?.trim();
    final Widget avatarWidget = (avatar != null && avatar.isNotEmpty)
        ? CircleAvatar(
            radius: 14.w,
            backgroundImage:
                ExtendedNetworkImageProvider(avatar, cache: true),
            backgroundColor: Colors.white24,
          )
        : CircleAvatar(radius: 14.w, backgroundColor: Colors.white24);

    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          avatarWidget,
          SizedBox(width: 6.w),
          Flexible(child: bubble),
        ],
      ),
    );
  }
}
