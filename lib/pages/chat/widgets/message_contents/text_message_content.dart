import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 文本消息展示组件。
class TextMessageContent extends StatelessWidget {
  const TextMessageContent({
    super.key,
    required this.text,
    required this.isMine,
  });

  final String text;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 15.sp,
          color: isMine ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}
