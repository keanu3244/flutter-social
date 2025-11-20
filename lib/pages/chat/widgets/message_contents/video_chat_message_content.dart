import 'dart:convert';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/im_models.dart' as im;

/// 视频聊天类型消息内容组件，展示图标与文案，并支持点击触发视频通话。
class VideoChatMessageContent extends StatelessWidget {
  const VideoChatMessageContent({
    super.key,
    required this.content,
    required this.isMine,
    this.onTap,
  });

  final im.TextMessageContentData? content;
  final bool isMine;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final String text = _decodeContent(content?.content);
    final List<String> leading = content?.leading ?? const <String>[];
    final int iconIndex = isMine && leading.length > 1
        ? 0
        : (leading.length > 1 ? 1 : 0);
    final String? iconUrl = leading.isEmpty
        ? null
        : leading[iconIndex.clamp(0, leading.length - 1)];

    final row = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (iconUrl != null && iconUrl.isNotEmpty)
          Padding(
            padding: EdgeInsetsDirectional.only(end: 4.w),
            child: ExtendedImage.network(
              iconUrl,
              width: 28.w,
              height: 28.w,
              fit: BoxFit.contain,
              cache: true,
              matchTextDirection: true,
            ),
          ),
        Flexible(
          child: Text(text, style: TextStyle(fontSize: 15.sp), softWrap: true),
        ),
      ],
    );

    if (onTap == null) return row;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: row,
    );
  }

  String _decodeContent(String? value) {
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
