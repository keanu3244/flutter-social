import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../widgets/app_image.dart';
import '../../../../widgets/svga_player.dart';
import '../../../../widgets/rtl_mirror.dart';
import '../../chat_state.dart';
import '../../utils/chat_direction.dart';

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
    final double seconds = durationSeconds <= 0
        ? 1
        : durationSeconds.toDouble();
    final String display = '${seconds.clamp(1, 60).toStringAsFixed(0)}\'\'';
    final bool alignRight = ChatDirection.alignRight(context, isMine: isMine);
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
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: Row(
            textDirection: TextDirection.ltr,
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: alignRight
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            children: alignRight
                ? <Widget>[
                    Text(
                      display,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: isMine ? Colors.white : Colors.black87,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    _SoundWaveIcon(
                      isMine: isMine,
                      playing: playing,
                      messageKey: messageKey,
                    ),
                  ]
                : <Widget>[
                    _SoundWaveIcon(
                      isMine: isMine,
                      playing: playing,
                      messageKey: messageKey,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      display,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: isMine ? Colors.white : Colors.black87,
                      ),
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
          child: SvgaPlayer(
            key: ValueKey('${asset}_$isMine-$messageKey'),
            source: SvgaSource.asset(asset),
            mirrorInRtl: false, // 由外层 RtlMirror 统一处理
          ),
        ),
      );
    }
    final AssetGenImage image = isMine
        ? Assets.images.selfSoundWaveIco
        : Assets.images.otherSoundWaveIco;
    return AppImage.asset(
      name: image.path,
      width: size,
      height: size,
      fit: BoxFit.contain,
      matchTextDirection: true,
    );
  }
}
