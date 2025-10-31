import 'dart:io';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 图片消息展示组件，负责尺寸自适应与 Hero 动画。
class ImageMessageContent extends StatelessWidget {
  const ImageMessageContent({
    super.key,
    required this.url,
    required this.width,
    required this.height,
    required this.isMine,
    this.onPreview,
    this.heroTag,
  });

  final String? url;
  final int? width;
  final int? height;
  final bool isMine;
  final VoidCallback? onPreview;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final double maxWidth = 200.w;
    final double maxHeight = 240.w;
    double displayWidth = 160.w;
    double displayHeight = 160.w;

    if (width != null && height != null && width! > 0 && height! > 0) {
      final double ratio = width! / height!;
      if (ratio > 1) {
        displayWidth = maxWidth;
        displayHeight = (maxWidth / ratio).clamp(80.w, maxHeight);
      } else {
        displayHeight = maxHeight;
        displayWidth = (maxHeight * ratio).clamp(80.w, maxWidth);
      }
    }

    Widget child;
    if (url != null && url!.isNotEmpty) {
      if (url!.startsWith('http')) {
        child = ExtendedImage.network(
          url!,
          width: displayWidth,
          height: displayHeight,
          fit: BoxFit.cover,
          cache: true,
        );
      } else {
        final File file = File(url!);
        if (file.existsSync()) {
          child = Image.file(
            file,
            width: displayWidth,
            height: displayHeight,
            fit: BoxFit.cover,
          );
        } else {
          child = _imagePlaceholder(displayWidth, displayHeight);
        }
      }
    } else {
      child = _imagePlaceholder(displayWidth, displayHeight);
    }

    bool isLtr = Directionality.of(context) == TextDirection.ltr;

    final Widget content = ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: isMine
            ? Radius.circular(isLtr ? 16.r : 4.r)
            : Radius.circular(isLtr ? 4.r : 16.r),
        topRight: isMine
            ? Radius.circular(isLtr ? 4.r : 16.r)
            : Radius.circular(isLtr ? 16.r : 4.r),
        bottomLeft: Radius.circular(16.r),
        bottomRight: Radius.circular(16.r),
      ),
      child: child,
    );
    

    return GestureDetector(
      onTap: onPreview,
      child: heroTag != null ? Hero(tag: heroTag!, child: content) : content,
    );
  }

  Widget _imagePlaceholder(double width, double height) {
    return Container(
      width: width,
      height: height,
      color: isMine
          ? Colors.white.withValues(alpha: 0.5)
          : Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(Icons.image, color: Colors.grey, size: 32.w),
    );
  }
}
