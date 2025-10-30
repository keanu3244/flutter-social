import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../chat_state.dart';
import '../chat_gift_float_constants.dart';

class ChatGiftFloatOverlay extends StatelessWidget {
  const ChatGiftFloatOverlay({
    super.key,
    required this.entries,
  });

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
    return AnimatedSlide(
      key: ValueKey<String>(data.id),
      offset: isVisible ? Offset.zero : const Offset(-1, 0),
      duration:
          isVisible ? kChatGiftFloatEnterDuration : kChatGiftFloatExitDuration,
      curve: isVisible ? kChatGiftFloatEnterCurve : kChatGiftFloatExitCurve,
      child: AnimatedOpacity(
        duration:
            isVisible ? kChatGiftFloatEnterDuration : kChatGiftFloatExitDuration,
        curve: isVisible ? kChatGiftFloatEnterCurve : kChatGiftFloatExitCurve,
        opacity: isVisible ? 1 : 0,
        child: Container(
          width: 280.w,
          height: 68.w,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF5133B7), Color(0xFF6B46DB)],
            ),
            borderRadius: BorderRadius.circular(34.w),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 6.w,
                top: 14.w,
                child: Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 1.w,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: avatar.isNotEmpty
                      ? ExtendedImage.network(
                          avatar,
                          width: 40.w,
                          height: 40.w,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                ),
              ),
              Positioned(
                left: 52.w,
                top: 16.w,
                child: SizedBox(
                  width: 86.w,
                  child: Text(
                    data.userName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 52.w,
                top: 36.w,
                child: SizedBox(
                  width: 86.w,
                  child: Text(
                    data.giftName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFFFFE34D),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 142.w,
                top: 0,
                child: Container(
                  width: 68.w,
                  height: 68.w,
                  decoration: BoxDecoration(
                    image: giftImage.isNotEmpty
                        ? DecorationImage(
                            image: ExtendedNetworkImageProvider(giftImage),
                            fit: BoxFit.fill,
                          )
                        : null,
                  ),
                ),
              ),
              Positioned(
                left: 214.w,
                top: 19.w,
                child: Row(
                  spacing: 4.w,
                  children: [
                    Text(
                      'x',
                      style: TextStyle(
                        color: const Color(0xFFFADC59),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${data.quantity}',
                      style: TextStyle(
                        color: const Color(0xFFFADC59),
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
