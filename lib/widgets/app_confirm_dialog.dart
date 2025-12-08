import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import '../constants/app_colors.dart';

/// 全局通用确认弹窗。
class AppConfirmDialog extends StatelessWidget {
  const AppConfirmDialog({
    super.key,
    this.message,
    this.messageWidget,
    this.title,
    this.confirmText,
    this.closeText,
    this.onConfirm,
    this.onClose,
  }) : assert(message != null || messageWidget != null,
            'message 或 messageWidget 必须至少提供一个');

  static const String _defaultTag = 'app-confirm-dialog';

  final String? title;
  final String? message;
  final Widget? messageWidget;
  final String? confirmText;
  final String? closeText;
  final VoidCallback? onConfirm;
  final VoidCallback? onClose;

  static Future<void> show({
    String? title,
    String? message,
    Widget? messageWidget,
    String? confirmText,
    String? closeText,
    VoidCallback? onConfirm,
    VoidCallback? onClose,
    bool barrierDismissible = true,
  }) {
    assert(message != null || messageWidget != null,
        'message 或 messageWidget 必须至少提供一个');
    return SmartDialog.show(
      tag: _defaultTag,
      alignment: Alignment.center,
      keepSingle: true,
      clickMaskDismiss: barrierDismissible,
      maskColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => AppConfirmDialog(
        title: title,
        message: message,
        messageWidget: messageWidget,
        confirmText: confirmText,
        closeText: closeText,
        onConfirm: () {
          close();
          onConfirm?.call();
        },
        onClose: () {
          close();
          onClose?.call();
        },
      ),
    );
  }

  static Future<void> close() async {
    await SmartDialog.dismiss(tag: _defaultTag);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: Container(
          width: 315.w,
          padding: EdgeInsets.all(26.w),
          decoration: BoxDecoration(
            color: AppColor.fillColorFillWhite.color,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 20.w, // 与 H5 效果接近
            children: [
              if (title != null && title!.isNotEmpty) ...[
                Text(
                  title!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textColorText9.color,
                  ),
                ),
              ],
              messageWidget ??
                  Text(
                    message ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColor.textColorText9.color,
                    ),
                  ),
              ElevatedButton(
                onPressed: onConfirm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColorPrimary.color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.w),
                  ),
                  side: BorderSide.none,
                  elevation: 0,
                  minimumSize: Size(double.infinity, 44.w),
                  foregroundColor: AppColor.textColorText0.color,
                  textStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                child: Text(
                  confirmText ?? '',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
              TextButton(
                onPressed: onClose,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  foregroundColor: AppColor.textColorText5.color,
                  textStyle: TextStyle(
                    fontSize: 12.sp,
                    color: AppColor.textColorText5.color,
                  ),
                ),
                child: Text(closeText ?? ''),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
