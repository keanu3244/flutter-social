import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../chat_state.dart';

/// 通话页左下角的文本消息浮层（最多展示若干条，自动消失）。
class ChatTextFloatOverlay extends StatelessWidget {
  const ChatTextFloatOverlay({super.key, required this.entries});

  final List<ChatTextFloatData> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) return const SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.w,
      children: entries
          .map((e) => _ChatTextBubble(data: e))
          .toList(growable: false),
    );
  }
}

class _ChatTextBubble extends StatelessWidget {
  const _ChatTextBubble({required this.data});

  final ChatTextFloatData data;

  @override
  Widget build(BuildContext context) {
    final bool isVisible = data.visible;
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final Offset hiddenOffset = isRtl
        ? const Offset(1, 0)
        : const Offset(-1, 0);
    return AnimatedSlide(
      key: ValueKey<String>(data.id),
      offset: isVisible ? Offset.zero : hiddenOffset,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        opacity: isVisible ? 1 : 0,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 260.w),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.w),
              child: Text(
                data.text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  height: 1.2,
                ),
                textAlign: TextAlign.start,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
