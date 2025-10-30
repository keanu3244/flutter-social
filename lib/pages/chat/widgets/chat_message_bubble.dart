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
    this.padding,
    this.textStyle,
    this.applyDefaultTextStyle = true,
    this.decoration,
  });

  final bool isMine;
  final Widget child;
  final ChatLayoutConfig layoutConfig;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final bool applyDefaultTextStyle;
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    final TextDirection direction = Directionality.of(context);
    final bool alignRight =
        direction == TextDirection.ltr ? isMine : !isMine;
    final bool tailOnStart = !alignRight;
    final Radius large = Radius.circular(16.r);
    final Radius small = Radius.circular(4.r);
    final BorderRadius radius = BorderRadius.only(
      topLeft: tailOnStart ? small : large,
      topRight: tailOnStart ? large : small,
      bottomLeft: large,
      bottomRight: large,
    );

    final EdgeInsetsGeometry resolvedPadding =
        padding ?? EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h);

    final List<BoxShadow> defaultShadow = [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.04),
        offset: const Offset(0, 2),
        blurRadius: 6,
      ),
    ];

    final BoxDecoration resolvedDecoration;
    if (decoration != null) {
      resolvedDecoration = decoration!.copyWith(
        borderRadius: decoration!.borderRadius ?? radius,
        boxShadow: decoration!.boxShadow ?? defaultShadow,
      );
    } else {
      resolvedDecoration = BoxDecoration(
        color: isMine ? AppColor.primaryColorPrimary.color : Colors.white,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            offset: const Offset(0, 2),
            blurRadius: 6,
          ),
        ],
      );
    }

    final Widget content = Padding(
      padding: resolvedPadding,
      child: applyDefaultTextStyle
          ? DefaultTextStyle.merge(
              style:
                  textStyle ??
                  TextStyle(
                    fontSize: 15.sp,
                    color: isMine ? Colors.white : Colors.black87,
                  ),
              child: child,
            )
          : child,
    );

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: layoutConfig.bubbleMaxWidth(context),
      ),
      child: DecoratedBox(decoration: resolvedDecoration, child: content),
    );
  }
}
