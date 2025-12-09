import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import '../../../constants/app_colors.dart';
import '../../../i18n/index.dart';
import '../../../gen/assets.gen.dart';
import '../../../widgets/app_image.dart';

/// 通话免费体验挽留弹窗，参考 h5-b FreeFacetimeDialog。
class FreeFacetimeDialog extends StatelessWidget {
  const FreeFacetimeDialog({
    super.key,
    required this.secondsRx,
    required this.onContinue,
    required this.onHangup,
  });

  static const String _tag = 'free-retention-dialog';

  /// 以统一配置弹出弹窗
  static Future<void> show({
    required RxInt secondsRx,
    required VoidCallback onContinue,
    required Future<void> Function() onHangup,
  }) async {
    // 先关闭可能存在的旧弹窗，避免重复叠加
    await dismiss();
    await SmartDialog.show(
      tag: _tag,
      alignment: Alignment.center,
      clickMaskDismiss: true,
      maskColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => FreeFacetimeDialog(
        secondsRx: secondsRx,
        onContinue: () async {
          await dismiss();
          onContinue();
        },
        onHangup: () async {
          await dismiss();
          await onHangup();
        },
      ),
    );
  }

  static Future<void> dismiss() async {
    try {
      await SmartDialog.dismiss(tag: _tag);
    } catch (_) {}
  }

  final RxInt secondsRx;
  final VoidCallback onContinue;
  final Future<void> Function() onHangup;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: Container(
          width: 315.w,
          padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 26.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(() => _buildRichTitle(secondsRx.value)),
              SizedBox(height: 18.w),
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: AppImage.asset(
                  name: Assets.images.freeFacetimeImg.path,
                  width: 280.w,
                  height: 200.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 18.w),
              Column(
                children: [
                  _gradientButton(
                    label: TranslationKeys.callContinue.tr,
                    onTap: onContinue,
                  ),
                  SizedBox(height: 12.w),
                  _ghostButton(
                    label: TranslationKeys.callHangup.tr,
                    onTap: () => onHangup(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _gradientButton({required String label, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 44.w,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColor.buttonColorPrimaryBtnDefault.color,
              AppColor.orangeOrange4.color,
            ],
          ),
          borderRadius: BorderRadius.circular(24.w),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(24.w),
          child: InkWell(
            borderRadius: BorderRadius.circular(24.w),
            onTap: onTap,
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textColorText0.color,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _ghostButton({required String label, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 44.w,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.w),
          ),
          side: BorderSide(color: AppColor.textColorText5.color, width: 0.8),
          foregroundColor: AppColor.textColorText5.color,
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildRichTitle(int seconds) {
    final String secondsText = seconds.toString();
    final String freeText = TranslationKeys.callFreeText.tr;
    final String tpl = TranslationKeys.callFreeRetentionTitle.trParams(
      {'seconds': secondsText, 'freeText': freeText},
    );

    // 高亮秒数和"免费"文案
    final normalStyle = TextStyle(
      fontSize: 18.sp,
      fontWeight: FontWeight.w600,
      color: AppColor.textColorText9.color,
    );
    final highlightStyle = TextStyle(
      fontSize: 18.sp,
      fontWeight: FontWeight.w700,
      color: AppColor.primaryColorPrimary.color,
    );

    // 收集所有需要高亮的文本及其位置
    final highlights = <({int start, int end, String text})>[];

    final secondsIdx = tpl.indexOf(secondsText);
    if (secondsIdx >= 0) {
      highlights.add((
        start: secondsIdx,
        end: secondsIdx + secondsText.length,
        text: secondsText,
      ));
    }

    final freeIdx = tpl.indexOf(freeText);
    if (freeIdx >= 0) {
      highlights.add((
        start: freeIdx,
        end: freeIdx + freeText.length,
        text: freeText,
      ));
    }

    // 按位置排序
    highlights.sort((a, b) => a.start.compareTo(b.start));

    // 构建 TextSpan 列表
    final List<TextSpan> spans = [];
    int currentPos = 0;

    for (final h in highlights) {
      // 添加高亮前的普通文本
      if (h.start > currentPos) {
        spans.add(TextSpan(
          text: tpl.substring(currentPos, h.start),
          style: normalStyle,
        ));
      }
      // 添加高亮文本
      spans.add(TextSpan(text: h.text, style: highlightStyle));
      currentPos = h.end;
    }

    // 添加最后一段普通文本
    if (currentPos < tpl.length) {
      spans.add(TextSpan(
        text: tpl.substring(currentPos),
        style: normalStyle,
      ));
    }

    // 如果没有找到任何高亮内容，显示原始文本
    if (spans.isEmpty) {
      spans.add(TextSpan(text: tpl, style: normalStyle));
    }

    return RichText(textAlign: TextAlign.center, text: TextSpan(children: spans));
  }
}
