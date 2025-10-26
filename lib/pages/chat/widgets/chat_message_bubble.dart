import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../chat_layout_config.dart';

/// 套壳通用的对话气泡，负责控制最大宽度与阴影圆角。
class ChatMessageBubble extends StatelessWidget {
  const ChatMessageBubble({
    super.key,
    required this.isMine,
    required this.child,
    required this.layoutConfig,
  });

  final bool isMine;
  final Widget child;
  final ChatLayoutConfig layoutConfig;

  @override
  Widget build(BuildContext context) {
    final TextDirection textDirection = Directionality.of(context);
    final bool tailOnRight = textDirection == TextDirection.ltr
        ? isMine
        : !isMine;
    final BorderRadius radius = BorderRadius.only(
      topLeft: Radius.circular(16.r),
      topRight: Radius.circular(16.r),
      bottomLeft: Radius.circular(tailOnRight ? 16.r : 4.r),
      bottomRight: Radius.circular(tailOnRight ? 4.r : 16.r),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: layoutConfig.bubbleMaxWidth(context),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isMine ? const Color(0xFF07C160) : Colors.white,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              offset: const Offset(0, 2),
              blurRadius: 6,
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}
