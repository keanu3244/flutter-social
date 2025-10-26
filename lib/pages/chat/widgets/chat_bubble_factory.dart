import 'dart:io';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../data/models/im_models.dart' as im;
import '../../../i18n/index.dart';

/// 根据消息类型构建对应内容组件的工厂类。
class ChatBubbleFactory {
  const ChatBubbleFactory({
    required this.onPlayVoice,
    this.onPreviewImage,
    this.heroTag,
    required this.playing,
  });

  final VoidCallback onPlayVoice;
  final VoidCallback? onPreviewImage;
  final Object? heroTag;
  final bool playing;

  /// 根据消息类型返回对应的内容组件。
  Widget build(im.ContactsMessageData message, bool isMine) {
    return switch (message.msgType) {
      im.ContactsMessageType.text => _TextContent(
        text: message.content?.textContent?.content ?? '',
        isMine: isMine,
      ),
      im.ContactsMessageType.image => _ImageContent(
        url: message.content?.imageContent?.url,
        width: message.content?.imageContent?.width,
        height: message.content?.imageContent?.height,
        isMine: isMine,
        heroTag: heroTag,
        onPreview: onPreviewImage,
      ),
      im.ContactsMessageType.audio => _AudioContent(
        durationMs: message.content?.audioContent?.duration ?? 0,
        onPlay: onPlayVoice,
        playing: playing,
        isMine: isMine,
      ),
      im.ContactsMessageType.gift => _LabelContent(
        label: TranslationKeys.msgTypeGift.tr,
        isMine: isMine,
      ),
      im.ContactsMessageType.video => _LabelContent(
        label: TranslationKeys.msgTypeVideo.tr,
        isMine: isMine,
      ),
      im.ContactsMessageType.videoChat => _LabelContent(
        label: TranslationKeys.msgTypeVideoChat.tr,
        isMine: isMine,
      ),
      im.ContactsMessageType.shareRoom => _LabelContent(
        label: TranslationKeys.msgTypeShareRoom.tr,
        isMine: isMine,
      ),
      im.ContactsMessageType.card => _LabelContent(
        label: TranslationKeys.msgTypeCard.tr,
        isMine: isMine,
      ),
      im.ContactsMessageType.tips => _LabelContent(
        label: TranslationKeys.msgTypeTips.tr,
        isMine: isMine,
      ),
      _ => _LabelContent(
        label: TranslationKeys.requestFailed.tr,
        isMine: isMine,
      ),
    };
  }
}

/// 文本消息展示组件。
class _TextContent extends StatelessWidget {
  const _TextContent({required this.text, required this.isMine});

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

/// 图片消息展示组件，负责尺寸自适应与 Hero 动画。
class _ImageContent extends StatelessWidget {
  const _ImageContent({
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
    final double maxHeight = 240.h;
    double displayWidth = 160.w;
    double displayHeight = 160.h;

    if (width != null && height != null && width! > 0 && height! > 0) {
      final double ratio = width! / height!;
      if (ratio > 1) {
        displayWidth = maxWidth;
        displayHeight = (maxWidth / ratio).clamp(80.h, maxHeight);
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

    final Widget content = ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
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

/// 语音消息展示组件，模拟微信式宽度变化和播放指示。
class _AudioContent extends StatelessWidget {
  const _AudioContent({
    required this.durationMs,
    required this.onPlay,
    required this.playing,
    required this.isMine,
  });

  final int durationMs;
  final VoidCallback onPlay;
  final bool playing;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final double seconds = durationMs / 1000;
    final String display = '${seconds.clamp(1, 60).toStringAsFixed(0)}\'\'';
    final double bubbleWidth = 60.w + seconds.clamp(1, 20) * 6.w;

    return GestureDetector(
      onTap: onPlay,
      child: Container(
        width: bubbleWidth.clamp(80.w, 220.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: isMine
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          spacing: 6.w,
          children: [
            if (!isMine)
              Icon(
                playing ? Icons.volume_up : Icons.volume_mute,
                color: isMine ? Colors.white : Colors.black87,
                size: 18.w,
              ),
            Expanded(
              child: Container(
                height: 4.w,
                decoration: BoxDecoration(
                  color: isMine
                      ? Colors.white
                      : Colors.black.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
            Text(
              display,
              style: TextStyle(
                fontSize: 13.sp,
                color: isMine ? Colors.white : Colors.black87,
              ),
            ),
            if (isMine)
              Icon(
                playing ? Icons.volume_up : Icons.volume_mute,
                color: isMine ? Colors.white : Colors.black87,
                size: 18.w,
              ),
          ],
        ),
      ),
    );
  }
}

class _LabelContent extends StatelessWidget {
  const _LabelContent({required this.label, required this.isMine});

  final String label;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 15.sp,
          color: isMine ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}
