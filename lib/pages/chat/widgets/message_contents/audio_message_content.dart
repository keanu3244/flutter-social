import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 语音消息展示组件，模拟宽度变化与播放状态。
class AudioMessageContent extends StatelessWidget {
  const AudioMessageContent({
    super.key,
    required this.durationSeconds,
    required this.onPlay,
    required this.playing,
    required this.isMine,
  });

  final int durationSeconds;
  final VoidCallback onPlay;
  final bool playing;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final double seconds =
        durationSeconds <= 0 ? 1 : durationSeconds.toDouble();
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
                color: Colors.white,
                size: 18.w,
              ),
          ],
        ),
      ),
    );
  }
}
