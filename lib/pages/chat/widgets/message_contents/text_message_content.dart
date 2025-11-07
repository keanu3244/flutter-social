import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../constants/app_colors.dart';
import '../../../../data/models/im_models.dart' as im;
import '../../../../i18n/index.dart';
import '../../chat_state.dart';
import '../../utils/text_message_formatter.dart';
import '../../../../widgets/global_action_sheet.dart';

/// 文本消息展示组件，负责拼装原文（含高亮）与翻译区块。
class TextMessageContent extends StatelessWidget {
  const TextMessageContent({
    super.key,
    required this.content,
    required this.isMine,
    this.style,
    this.translationState,
  });

  final im.TextMessageContentData? content;
  final bool isMine;
  final TextStyle? style;
  final MessageTranslationState? translationState;

  @override
  Widget build(BuildContext context) {
    final TextStyle baseStyle = _buildBaseTextStyle(context, style, isMine);
    final List<TextSegment> segments = TextMessageFormatter.resolveSegments(
      content,
    );
    final String fallbackText = TextMessageFormatter.resolveDisplayText(
      content,
    );

    final List<Widget> children = <Widget>[
      _MessageBody(
        segments: segments.isEmpty
            ? <TextSegment>[TextSegment(text: fallbackText)]
            : segments,
        baseStyle: baseStyle,
        isMine: isMine,
      ),
    ];

    final MessageTranslationState? translation = translationState;
    final bool loading = translation?.loading ?? false;
    final bool hasResult = translation?.hasResult ?? false;
    final bool error = translation?.error ?? false;
    final bool showTranslationSection =
        !isMine && translation != null && (loading || hasResult || error);
    if (showTranslationSection) {
      children.add(
        _TranslationSection(
          translation: translation,
          loading: loading,
          hasResult: hasResult,
          error: error,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }

  TextStyle _buildBaseTextStyle(
    BuildContext context,
    TextStyle? custom,
    bool isMine,
  ) {
    final TextStyle defaultStyle = DefaultTextStyle.of(context).style;
    final TextStyle merged = custom ?? TextStyle(fontSize: 15.sp, height: 1.35);
    final Color color = isMine ? Colors.white : Colors.black87;
    return defaultStyle.merge(merged).copyWith(color: color);
  }
}

class _MessageBody extends StatelessWidget {
  const _MessageBody({
    required this.segments,
    required this.baseStyle,
    required this.isMine,
  });

  final List<TextSegment> segments;
  final TextStyle baseStyle;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    if (segments.length == 1 && !segments.first.isHighlight) {
      return _CopyableText(text: segments.first.text, style: baseStyle);
    }

    final Color defaultHighlightColor = isMine
        ? AppColor.opacityColorWhite80.color
        : AppColor.primaryColorPrimary.color;

    return _CopyableText(
      text: segments.map((segment) => segment.text).join(),
      style: baseStyle,
      richBuilder: () => RichText(
        textDirection: TextDirection.ltr,
        text: TextSpan(
          style: baseStyle,
          children: segments
              .map(
                (segment) => TextSpan(
                  text: segment.text,
                  style: baseStyle.copyWith(
                    color:
                        segment.color ??
                        (segment.isHighlight
                            ? defaultHighlightColor
                            : baseStyle.color),
                    fontWeight: segment.isHighlight
                        ? FontWeight.w600
                        : baseStyle.fontWeight,
                  ),
                ),
              )
              .toList(growable: false),
        ),
      ),
    );
  }
}

class _TranslationSection extends StatelessWidget {
  const _TranslationSection({
    required this.translation,
    required this.loading,
    required this.hasResult,
    required this.error,
  });

  final MessageTranslationState translation;
  final bool loading;
  final bool hasResult;
  final bool error;

  @override
  Widget build(BuildContext context) {
    Widget child;
    if (loading) {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6.w,
        children: [
          SizedBox(
            width: 14.w,
            height: 14.w,
            child: CircularProgressIndicator(strokeWidth: 2.w),
          ),
          Text(
            TranslationKeys.chatTranslating.tr,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColor.textColorText6.color,
            ),
          ),
        ],
      );
    } else if (error) {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6.w,
        children: [
          Icon(Icons.error_outline, color: Colors.redAccent, size: 14.w),
          Flexible(
            child: Text(
              TranslationKeys.chatTranslateFailed.tr,
              style: TextStyle(fontSize: 13.sp, color: Colors.redAccent),
            ),
          ),
        ],
      );
    } else {
      child = Text(
        translation.translatedText ?? '',
        style: TextStyle(
          fontSize: 14.sp,
          color: AppColor.textColorText7.color,
          height: 1.2,
        ),
        textDirection: TextDirection.ltr,
      );
    }

    return Padding(
      padding: EdgeInsets.only(top: 8.w),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: AppColor.borderColorBorder1.color,
              width: 0.8,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 8.w),
          child: child,
        ),
      ),
    );
  }
}

class _CopyableText extends StatelessWidget {
  const _CopyableText({
    required this.text,
    required this.style,
    this.richBuilder,
  });

  final String text;
  final TextStyle style;
  final Widget Function()? richBuilder;

  @override
  Widget build(BuildContext context) {
    final Widget child =
        richBuilder?.call() ??
        Text(text, style: style, textDirection: TextDirection.ltr);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPress: () async {
        final int? index = await GlobalActionSheet.show(
          context: context,
          items: <String>[TranslationKeys.chatCopy.tr],
        );
        if (index == 0) {
          await Clipboard.setData(ClipboardData(text: text));
          SmartDialog.showToast(TranslationKeys.copySuccessSimple.tr);
        }
      },
      child: child,
    );
  }
}
