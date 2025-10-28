import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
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
    final bool tailOnStart = textDirection == TextDirection.rtl
        ? isMine
        : !isMine;
    final Radius large = Radius.circular(16.r);
    final Radius small = Radius.circular(4.r);
    final BorderRadiusGeometry radius = BorderRadiusDirectional.only(
      topStart: tailOnStart ? small : large,
      topEnd: tailOnStart ? large : small,
      bottomStart: large,
      bottomEnd: large,
    );

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: layoutConfig.bubbleMaxWidth(context),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isMine
              ? AppColor.primaryColorPrimary.color
              : Colors.white,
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
