import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../constants/app_colors.dart';
import '../../../../data/models/im_models.dart' as im;
import '../../../../data/models/link_models.dart';
import '../../../../features/call/service/call_service.dart';
import '../../../../i18n/index.dart';
import '../../../../routes/app_routes.dart';
import '../../../h5_web/h5_web_arguments.dart';
import '../../chat_state.dart';
import '../../utils/text_message_formatter.dart';
import '../../../../widgets/global_action_sheet.dart';
import '../../../home/home_logic.dart';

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
    // 仅在有翻译结果或失败时展示翻译区块；
    // “翻译中”状态只通过按钮展示，气泡内不再单独显示。
    final bool showTranslationSection =
        !isMine && translation != null && (hasResult || error);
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
        text: TextSpan(
          style: baseStyle,
          children: segments
              .map((segment) => _buildSpan(segment, defaultHighlightColor))
              .toList(growable: false),
        ),
      ),
    );
  }

  /// 构造可点击高亮片段。
  TextSpan _buildSpan(TextSegment segment, Color defaultHighlightColor) {
    final bool clickable =
        segment.link != null && segment.link!.trim().isNotEmpty;
    return TextSpan(
      text: segment.text,
      style: baseStyle.copyWith(
        color:
            segment.color ??
            (segment.isHighlight ? defaultHighlightColor : baseStyle.color),
        fontWeight: segment.isHighlight
            ? FontWeight.w600
            : baseStyle.fontWeight,
        // 保持原有样式，不额外添加下划线，避免视觉偏移
        decoration: baseStyle.decoration,
      ),
      recognizer: clickable
          ? (TapGestureRecognizer()..onTap = () => _handleLinkTap(segment.link))
          : null,
    );
  }

  void _handleLinkTap(String? link) async {
    if (link == null || link.trim().isEmpty) return;
    final String target = link.trim();
    final Uri? uri = Uri.tryParse(target);
    if (uri == null) {
      return;
    }

    final String? pname = uri.queryParameters['pname']?.toLowerCase();
    switch (pname) {
      case 'videocall':
        await _handleVideoCall(uri);
        return;
      case 'web':
        await _handleWeb(uri);
        return;
      case 'my_attire':
        await _handleMyAttire(uri);
        return;
      default:
        return;
    }
  }

  Future<void> _handleVideoCall(Uri uri) async {
    final String? raw =
        uri.queryParameters['peer_id'] ?? uri.queryParameters['peerId'];
    final int? peerId = int.tryParse((raw ?? '').trim());
    if (peerId == null || peerId <= 0) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      return;
    }
    try {
      await CallService.to.callUser(
        peerUid: peerId,
        source: CallFrom.imCallRecord,
      );
    } catch (_) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  Future<void> _handleWeb(Uri uri) async {
    final String? urlParam = uri.queryParameters['url'];
    String? finalUrl = urlParam?.trim();
    if (finalUrl == null || finalUrl.isEmpty) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      return;
    }
    // 尝试解码一次，兼容 encodeURIComponent 传值
    try {
      finalUrl = Uri.decodeComponent(finalUrl);
    } catch (_) {}
    try {
      final String safeUrl = finalUrl!;
      await AppRoute.h5web.toNamed(
        arguments: H5WebArguments(
          url: safeUrl,
          isAppendedOriginalParams: false,
        ),
        preventDuplicates: false,
      );
    } catch (_) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  Future<void> _handleMyAttire(Uri uri) async {
    final String? tabTypeParam = uri.queryParameters['tab_type'];
    final int? tabIndex = int.tryParse((tabTypeParam ?? '').trim());
    try {
      final homeLogic = Get.find<HomeLogic>();
      if (tabIndex == null || !homeLogic.isValidTabIndex(tabIndex)) {
        return;
      }
      // 关闭所有页面并回到首页
      await AppRoute.home.offAllNamed();
      // 切换首页 tab
      homeLogic.onTabSelected(tabIndex);
    } catch (_) {}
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
    final Widget child = richBuilder?.call() ?? Text(text, style: style);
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
