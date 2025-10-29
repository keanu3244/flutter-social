import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:svgaplayer_flutter_rhr/svgaplayer_flutter.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../widgets/rtl_mirror.dart';
import '../../chat_state.dart';

/// 语音消息展示组件，模拟宽度与播放状态。
class AudioMessageContent extends StatelessWidget {
  const AudioMessageContent({
    super.key,
    required this.state,
    required this.messageKey,
    required this.messageId,
    required this.messageUrl,
    required this.durationSeconds,
    required this.onPlay,
    required this.isMine,
  });

  final ChatState state;
  final String messageKey;
  final int? messageId;
  final String? messageUrl;
  final int durationSeconds;
  final VoidCallback onPlay;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final double seconds =
        durationSeconds <= 0 ? 1 : durationSeconds.toDouble();
    final String display = '${seconds.clamp(1, 60).toStringAsFixed(0)}\'\'';
    final double bubbleWidth = 60.w + seconds.clamp(1, 20) * 6.w;

    return Obx(() {
      final bool playing =
          (state.playingMessageId.value != null &&
              messageId != null &&
              state.playingMessageId.value == messageId) ||
          state.playingMessageKey.value == messageKey ||
          (state.playingMessageUrl.value != null &&
              state.playingMessageUrl.value == messageUrl);

      return GestureDetector(
        onTap: onPlay,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: bubbleWidth.clamp(80.w, 220.w),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment:
                isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
            spacing: 8.w,
            children: [
              if (!isMine)
                _SoundWaveIcon(
                  isMine: false,
                  playing: playing,
                  messageKey: messageKey,
                ),
              Expanded(
                child: Container(
                  height: 4.w,
                  decoration: BoxDecoration(
                    color: isMine
                        ? Colors.white.withValues(alpha: 0.8)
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
                _SoundWaveIcon(
                  isMine: true,
                  playing: playing,
                  messageKey: messageKey,
                ),
            ],
          ),
        ),
      );
    });
  }
}

class _SoundWaveIcon extends StatelessWidget {
  const _SoundWaveIcon({
    required this.isMine,
    required this.playing,
    required this.messageKey,
  });

  final bool isMine;
  final bool playing;
  final String messageKey;

  @override
  Widget build(BuildContext context) {
    final double size = 20.w;
    if (playing) {
      final String asset = isMine
          ? Assets.images.selfSoundWaveAnimation
          : Assets.images.otherSoundWaveAnimation;
      return SizedBox(
        width: size,
        height: size,
        child: RtlMirror(
          enabled: !isMine,
          child: SVGASimpleImage(
            key: ValueKey('${asset}_$isMine-$messageKey'),
            assetsName: asset,
          ),
        ),
      );
    }
    final AssetGenImage image = isMine
        ? Assets.images.selfSoundWaveIco
        : Assets.images.otherSoundWaveIco;
    return image.image(
      width: size,
      height: size,
      fit: BoxFit.contain,
      matchTextDirection: !isMine,
      key: ValueKey('png-$isMine-$messageKey'),
    );
  }
}
