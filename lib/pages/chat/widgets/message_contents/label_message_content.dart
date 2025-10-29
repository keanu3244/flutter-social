import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 标签类消息（礼物、视频等）统一展示组件。
class LabelMessageContent extends StatelessWidget {
  const LabelMessageContent({
    super.key,
    required this.label,
    this.style,
  });

  final String label;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: style ?? TextStyle(fontSize: 14.sp),
    );
  }
}
