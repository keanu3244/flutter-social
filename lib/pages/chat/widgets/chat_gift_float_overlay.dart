import 'dart:ui' as ui;

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../chat_state.dart';
import '../chat_gift_float_constants.dart';

class ChatGiftFloatOverlay extends StatelessWidget {
  const ChatGiftFloatOverlay({super.key, required this.entries});

  final List<ChatGiftFloatData> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) return const SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12.w,
      children: entries
          .map((data) => _ChatGiftFloatCard(data: data))
          .toList(growable: false),
    );
  }
}

class _ChatGiftFloatCard extends StatelessWidget {
  const _ChatGiftFloatCard({required this.data});

  final ChatGiftFloatData data;

  @override
  Widget build(BuildContext context) {
    final String avatar = data.userAvatar.trim();
    final String giftImage = data.giftImageUrl.trim();
    final bool isVisible = data.visible;
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final Offset hiddenOffset = isRtl
        ? const Offset(1, 0)
        : const Offset(-1, 0);
    return AnimatedSlide(
      key: ValueKey<String>(data.id),
      offset: isVisible ? Offset.zero : hiddenOffset,
      duration: isVisible
          ? kChatGiftFloatEnterDuration
          : kChatGiftFloatExitDuration,
      curve: isVisible ? kChatGiftFloatEnterCurve : kChatGiftFloatExitCurve,
      child: AnimatedOpacity(
        duration: isVisible
            ? kChatGiftFloatEnterDuration
            : kChatGiftFloatExitDuration,
        curve: isVisible ? kChatGiftFloatEnterCurve : kChatGiftFloatExitCurve,
        opacity: isVisible ? 1 : 0,
        child: Stack(
          // 溢出不裁剪
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 200.w,
              height: 52.w,
              alignment: AlignmentDirectional.centerStart,
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: <Color>[
                    Color(0xFFFFB377),
                    Color(0xFFFF811C),
                    Color(0x00FF811C),
                  ],
                  stops: <double>[0.0023, 0.531, 0.9977],
                ),
                borderRadius: BorderRadius.circular(26.w),
              ),
              child: Row(
                spacing: 6.w,
                children: [
                  ExtendedImage.network(
                    avatar,
                    width: 40.w,
                    height: 40.w,
                    fit: BoxFit.cover,
                    border: BoxBorder.all(
                      width: 2.w,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                    shape: BoxShape.circle,
                  ),
                  SizedBox(
                    width: 86.w,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4.w,
                      children: [
                        Text(
                          data.userName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          data.giftName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: const Color(0xFFFFE34D),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              start: 140.w,
              top: -8.w,
              child: Row(
                spacing: 4.w,
                children: [
                  ExtendedImage.network(
                    giftImage,
                    width: 68.w,
                    height: 68.w,
                    fit: BoxFit.contain,
                  ),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    spacing: 4.w,
                    children: [
                      _OutlinedText(
                        text: 'x',
                        fillColor: const Color(0xFFFADC59),
                        strokeColor: const Color(0xFFCC6716),
                        strokeWidth: 2,
                        fontSize: 16.sp,
                      ),
                      _OutlinedText(
                        text: '${data.quantity}',
                        fillColor: const Color(0xFFFADC59),
                        strokeColor: const Color(0xFFCC6716),
                        strokeWidth: 2,
                        fontSize: 28.sp,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OutlinedText extends StatelessWidget {
  const _OutlinedText({
    required this.text,
    required this.fillColor,
    required this.strokeColor,
    required this.strokeWidth,
    required this.fontSize,
  });

  final String text;
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final double scaledStrokeWidth = strokeWidth.w;
    final TextStyle baseStyle = TextStyle(
      color: fillColor,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      height: 1,
    );
    final TextDirection textDirection = Directionality.of(context);
    final TextScaler textScaler =
        MediaQuery.maybeOf(context)?.textScaler ?? TextScaler.linear(1.0);
    final TextPainter painter = TextPainter(
      text: TextSpan(text: text, style: baseStyle),
      textDirection: textDirection,
      textScaler: textScaler,
    )..layout();
    final double height = painter.height;
    final double baseline = painter.computeDistanceToActualBaseline(
      TextBaseline.alphabetic,
    );

    return Baseline(
      baseline: baseline,
      baselineType: TextBaseline.alphabetic,
      child: SizedBox(
        height: height,
        child: Stack(
          alignment: AlignmentDirectional.bottomStart,
          children: [
            Text(
              text,
              style: baseStyle.copyWith(
                foreground: ui.Paint()
                  ..style = ui.PaintingStyle.stroke
                  ..strokeWidth = scaledStrokeWidth
                  ..color = strokeColor,
              ),
            ),
            Text(text, style: baseStyle),
          ],
        ),
      ),
    );
  }
}
