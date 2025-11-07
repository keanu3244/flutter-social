import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../i18n/index.dart';
import '../services/events/message_notify_event.dart';

class MessageNotifyBanner extends StatelessWidget {
  const MessageNotifyBanner({
    super.key,
    required this.tag,
    required this.event,
    required this.onTap,
    required this.onClose,
  });

  final String tag;
  final MessageNotifyEvent event;
  final VoidCallback onTap;
  final VoidCallback onClose;

  static Future<void> show({
    required String tag,
    required MessageNotifyEvent event,
    required VoidCallback onTap,
    required VoidCallback onClose,
  }) {
    return SmartDialog.show(
      tag: tag,
      alignment: Alignment.topCenter,
      usePenetrate: true,
      maskColor: Colors.transparent,
      builder: (_) => MessageNotifyBanner(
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
    return Padding(
      padding: EdgeInsets.only(top: padding.top + 16.h),
      child: Dismissible(
        key: ValueKey<String>(tag),
        direction: DismissDirection.up,
        onDismissed: (_) => onClose(),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(16.r),
            onTap: onTap,
            child: Container(
              width: 351.w,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  _Avatar(url: event.senderAvatar),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          event.senderName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF333333),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          event.messagePreview,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: const Color(0xFF666666),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  _ReplyButton(onPressed: onTap),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final bool hasAvatar = url != null && url!.isNotEmpty;
    final double size = 44.w;
    if (hasAvatar) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(size / 2),
        child: ExtendedImage.network(
          url!,
          width: size,
          height: size,
          fit: BoxFit.cover,
          cache: true,
        ),
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Color(0xFFE0E0E0),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.person,
        size: 22.w,
        color: const Color(0xFF999999),
      ),
    );
  }
}

class _ReplyButton extends StatelessWidget {
  const _ReplyButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color primary = theme.colorScheme.primary;
    return SizedBox(
      height: 32.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: primary, width: 1.w),
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          minimumSize: Size(64.w, 32.h),
          foregroundColor: primary,
          textStyle: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
          ),
          shape: StadiumBorder(side: BorderSide(color: primary, width: 1.w)),
        ),
        child: Text(TranslationKeys.commonReply.tr),
      ),
    );
  }
}
