import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 文本消息展示组件。
class TextMessageContent extends StatelessWidget {
  const TextMessageContent({super.key, required this.text, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style ?? TextStyle(fontSize: 15.sp),
      textDirection: TextDirection.ltr,
    );
  }
}
