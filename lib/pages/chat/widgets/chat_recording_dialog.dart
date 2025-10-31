import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:svgaplayer_flutter_rhr/svgaplayer_flutter.dart';

import '../../../gen/assets.gen.dart';
import '../../../gen/fonts.gen.dart';
import '../../../i18n/index.dart';
import '../chat_state.dart';

class ChatRecordingDialog extends StatelessWidget {
  const ChatRecordingDialog({super.key, required this.state});

  final ChatState state;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: true,
      child: Obx(() {
        final bool cancelHint = state.recordingCancelHint.value;
        final int durationMs = state.recordingDurationMs.value;
        final Gradient gradient = cancelHint
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[Color(0xFFFB9798), Color(0xFFFE6E6E)],
              )
            : const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[Color(0xFFB4B6C3), Color(0xFF8F8E9C)],
              );
        final String durationText = _formatDuration(durationMs);

        return Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(16.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 20.w,
              children: [
                Text(
                  durationText,
                  style: TextStyle(
                    color: Colors.white.withValues(
                      alpha: 0.70,
                    ) /* 不透明度-opacity-color-white-70% */,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(
                  width: 92.w,
                  height: 38.w,
                  child: SVGASimpleImage(
                    assetsName: Assets.images.recordingIco,
                  ),
                ),
                Text(
                  TranslationKeys.chatRecordSlideUpHint.tr,
                  style: TextStyle(
                    color: Colors.white.withValues(
                      alpha: 0.70,
                    ) /* 不透明度-opacity-color-white-70% */,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  String _formatDuration(int milliseconds) {
    if (milliseconds <= 0) {
      return '0:00';
    }
    final int totalSeconds = (milliseconds / 1000).floor();
    final int minutes = totalSeconds ~/ 60;
    final int seconds = totalSeconds % 60;
    final String minutesPart = minutes.toString();
    final String secondsPart = seconds.toString().padLeft(2, '0');
    return '$minutesPart:$secondsPart';
  }
}
