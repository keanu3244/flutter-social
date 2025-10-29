import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 标签类消息（礼物、视频等）统一展示组件。
class LabelMessageContent extends StatelessWidget {
  const LabelMessageContent({
    super.key,
    required this.label,
    required this.isMine,
  });

  final String label;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14.sp,
          color: isMine ? Colors.white : Colors.black54,
        ),
      ),
    );
  }
}
