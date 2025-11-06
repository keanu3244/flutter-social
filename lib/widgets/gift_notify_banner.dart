import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../gen/assets.gen.dart';
import '../i18n/index.dart';
import '../i18n/translation_keys.dart';
import '../services/events/gift_notify_event.dart';

class GiftNotifyBanner extends StatelessWidget {
  const GiftNotifyBanner({
    super.key,
    required this.tag,
    required this.event,
    required this.onTap,
    required this.onClose,
  });

  final String tag;
  final GiftNotifyEvent event;
  final VoidCallback onTap;
  final VoidCallback onClose;

  static Future<void> show({
    required String tag,
    required GiftNotifyEvent event,
    required VoidCallback onTap,
    required VoidCallback onClose,
  }) {
    return SmartDialog.show(
      tag: tag,
      alignment: Alignment.topCenter,
      usePenetrate: true,
      maskColor: Colors.transparent,
      builder: (_) => GiftNotifyBanner(
        tag: tag,
        event: event,
        onTap: onTap,
        onClose: onClose,
      ),
    );
  }

  static Future<void> dismiss(String tag) {
    return SmartDialog.dismiss(tag: tag);
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets padding = MediaQuery.of(context).padding;
    final theme = Theme.of(context);
    final String appName = TranslationKeys.appName.tr;
    final String timeLabel = TimeOfDay.fromDateTime(
      event.timestamp,
    ).format(context);
    final String giftLabel = event.giftCount > 1
        ? '${event.giftName} x${event.giftCount}'
        : event.giftName;

    return Padding(
      padding: EdgeInsets.only(top: padding.top + 12.h),
      child: Dismissible(
        key: ValueKey(tag),
        direction: DismissDirection.up,
        onDismissed: (_) => onClose(),
        child: GestureDetector(
          onTap: onTap,
          child: SizedBox(
            width: 344.w,
            height: 102.h,
            child: DecoratedBox(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: const AssetImage(
                    'assets/images/get_gift_notification_bg.png',
                  ),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: Assets.images.chatBtn.image(
                            width: 18.w,
                            height: 18.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: Text(
                            appName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontSize: 10.sp,
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          timeLabel,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: const Color(0xFFE6E6E6),
                            fontSize: 11.sp,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        InkWell(
                          onTap: onClose,
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                event.senderName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: const Color(0xFFE6E6E6),
                                  fontSize: 12.sp,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                TranslationKeys.giftSentYouGift.trParams({
                                  'gift': giftLabel,
                                }),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: Colors.white,
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12.w),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.network(
                            event.giftImageUrl,
                            width: 56.w,
                            height: 56.w,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Assets
                                .images
                                .giftIco
                                .image(width: 56.w, height: 56.w),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
