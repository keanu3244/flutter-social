import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../constants/app_colors.dart';
import '../../../../gen/fonts.gen.dart';
import '../../../../data/models/im_models.dart' as im;

/// Tips 消息内容组件，按照 H5 样式展示系统提示信息。
class TipsMessageContent extends StatelessWidget {
  const TipsMessageContent({super.key, required this.content});

  final im.TipsMessageContentData? content;

  @override
  Widget build(BuildContext context) {
    final String text = _decodeUtf8(content?.tips).trim();
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }

    final Color background = AppColor.textColorText2.color;
    final Color foreground = AppColor.textColorText6.color;

    return SizedBox(
      width: double.infinity,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 280.w),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.w),
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: foreground,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _decodeUtf8(String? value) {
    if (value == null || value.isEmpty) {
      return '';
    }
    try {
      return utf8.decode(latin1.encode(value));
    } catch (_) {
      return value;
    }
  }
}
