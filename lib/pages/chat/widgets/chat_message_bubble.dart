import 'dart:io';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../data/models/im_models.dart' as im;
import '../../../i18n/index.dart';

class ChatMessageBubble extends StatelessWidget {
  const ChatMessageBubble({
    super.key,
    required this.message,
    required this.isMine,
    required this.peerAvatar,
    required this.selfAvatar,
    required this.playing,
    required this.onPlayVoice,
    this.onPreviewImage,
    this.heroTag,
    this.onPeerAvatarTap,
  });

  final im.ContactsMessageData message;
  final bool isMine;
  final String peerAvatar;
  final String selfAvatar;
  final bool playing;
  final VoidCallback onPlayVoice;
  final VoidCallback? onPreviewImage;
  final Object? heroTag;
  final VoidCallback? onPeerAvatarTap;

  @override
  Widget build(BuildContext context) {
    final String avatarUrl = isMine ? selfAvatar : peerAvatar;
    final Widget avatar = ChatAvatar(url: avatarUrl, size: 36.w);
    final Widget tappableAvatar = onPeerAvatarTap != null
        ? GestureDetector(onTap: onPeerAvatarTap, child: avatar)
        : avatar;
    final BorderRadius radius = BorderRadius.only(
      topLeft: Radius.circular(16.r),
      topRight: Radius.circular(16.r),
      bottomLeft: Radius.circular(isMine ? 16.r : 4.r),
      bottomRight: Radius.circular(isMine ? 4.r : 16.r),
    );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: isMine
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8.w,
        children: [
          if (!isMine) tappableAvatar,
          Flexible(
            child: Align(
              alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(Get.context!).size.width * 0.7,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: isMine ? const Color(0xFF07C160) : Colors.white,
                    borderRadius: radius,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        offset: const Offset(0, 2),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: _MessageContent(
                    message: message,
                    isMine: isMine,
                    playing: playing,
                    onPlayVoice: onPlayVoice,
                    onPreviewImage: onPreviewImage,
                    heroTag: heroTag,
                  ),
                ),
              ),
            ),
          ),
          if (isMine) avatar,
        ],
      ),
    );
  }
}

class _MessageContent extends StatelessWidget {
  const _MessageContent({
    required this.message,
    required this.isMine,
    required this.playing,
    required this.onPlayVoice,
    this.onPreviewImage,
    this.heroTag,
  });

  final im.ContactsMessageData message;
  final bool isMine;
  final bool playing;
  final VoidCallback onPlayVoice;
  final VoidCallback? onPreviewImage;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    switch (message.msgType) {
      case im.ContactsMessageType.text:
        return _TextContent(
          text: message.content?.textContent?.content ?? '',
          isMine: isMine,
        );
      case im.ContactsMessageType.image:
        return _ImageContent(
          url: message.content?.imageContent?.url,
          width: message.content?.imageContent?.width,
          height: message.content?.imageContent?.height,
          isMine: isMine,
          heroTag: heroTag,
          onPreview: onPreviewImage,
        );
      case im.ContactsMessageType.audio:
        return _AudioContent(
          durationMs: message.content?.audioContent?.duration ?? 0,
          onPlay: onPlayVoice,
          playing: playing,
          isMine: isMine,
        );
      default:
        final String label = switch (message.msgType) {
          im.ContactsMessageType.gift => TranslationKeys.msgTypeGift.tr,
          im.ContactsMessageType.video => TranslationKeys.msgTypeVideo.tr,
          im.ContactsMessageType.videoChat =>
            TranslationKeys.msgTypeVideoChat.tr,
          im.ContactsMessageType.shareRoom =>
            TranslationKeys.msgTypeShareRoom.tr,
          im.ContactsMessageType.card => TranslationKeys.msgTypeCard.tr,
          im.ContactsMessageType.tips => TranslationKeys.msgTypeTips.tr,
          _ => TranslationKeys.requestFailed.tr,
        };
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
}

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
        final file = File(url!);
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

class ChatAvatar extends StatelessWidget {
  const ChatAvatar({super.key, required this.url, required this.size});

  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return _placeholder();
    }

    if (url.startsWith('http')) {
      return ClipOval(
        child: ExtendedImage.network(
          url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          cache: true,
        ),
      );
    }

    final file = File(url);
    if (file.existsSync()) {
      return ClipOval(
        child: Image.file(file, width: size, height: size, fit: BoxFit.cover),
      );
    }

    return _placeholder();
  }

  Widget _placeholder() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey.shade200,
      ),
      alignment: Alignment.center,
      child: Icon(Icons.person, color: Colors.grey, size: size / 2),
    );
  }
}
