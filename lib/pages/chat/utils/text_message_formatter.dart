import 'package:flutter/material.dart';

import '../../../data/models/im_models.dart' as im;

/// 单个渲染片段，记录原文内容与高亮信息。
class TextSegment {
  const TextSegment({
    required this.text,
    this.isHighlight = false,
    this.color,
    this.link,
  });

  final String text;
  final bool isHighlight;
  final Color? color;
  final String? link;
}

/// 文本消息解析工具：负责拆分高亮段、解析色值等。
class TextMessageFormatter {
  const TextMessageFormatter._();

  /// 根据 content/highlightContent/leading 解析主文案。
  static String resolveDisplayText(im.TextMessageContentData? content) {
    if (content == null) return '';
    final String? primary = content.content;
    if (primary != null && primary.isNotEmpty) return primary;
    final String? highlight = content.highlightContent;
    if (highlight != null && highlight.isNotEmpty) return highlight;
    final List<String>? leading = content.leading;
    if (leading != null && leading.isNotEmpty) {
      return leading.join(' ');
    }
    return '';
  }

  /// 将原文拆分为普通/高亮片段，供 RichText 使用。
  static List<TextSegment> resolveSegments(im.TextMessageContentData? content) {
    final String raw = content?.content ?? '';
    final List<im.TextMessageContentHighlightsData>? highlights =
        content?.highlights;
    if (raw.isEmpty || highlights == null || highlights.isEmpty) {
      if (raw.isEmpty) return const <TextSegment>[];
      return <TextSegment>[TextSegment(text: raw)];
    }

    final List<_HighlightRange> ranges = <_HighlightRange>[];
    for (final im.TextMessageContentHighlightsData highlight in highlights) {
      final List<List<int>>? targetRanges = highlight.ranges;
      if (targetRanges == null || targetRanges.isEmpty) continue;
      final Color? color = _extractColor(highlight);
      final String? link = _extractLink(highlight);
      for (final List<int> range in targetRanges) {
        if (range.length < 2) continue;
        ranges.add(
          _HighlightRange(
            start: range[0],
            end: range[1],
            color: color,
            link: link,
          ),
        );
      }
    }
    if (ranges.isEmpty) {
      return <TextSegment>[TextSegment(text: raw)];
    }

    ranges.sort((a, b) => a.start.compareTo(b.start));
    final List<TextSegment> segments = <TextSegment>[];
    int cursor = 0;
    for (final _HighlightRange range in ranges) {
      int start = range.start;
      int end = range.end;
      if (start >= raw.length) continue;
      start = start.clamp(0, raw.length - 1);
      end = end.clamp(0, raw.length - 1);
      if (start > end) continue;
      if (start > cursor) {
        segments.add(TextSegment(text: raw.substring(cursor, start)));
      }
      final int effectiveStart = start < cursor ? cursor : start;
      if (effectiveStart <= end) {
        segments.add(
          TextSegment(
            text: raw.substring(effectiveStart, end + 1),
            isHighlight: true,
            color: range.color,
            link: range.link,
          ),
        );
        cursor = end + 1;
      }
    }
    if (cursor < raw.length) {
      segments.add(TextSegment(text: raw.substring(cursor)));
    }
    return segments.where((segment) => segment.text.isNotEmpty).toList();
  }

  /// 从高亮配置中解析出 color action。
  static Color? _extractColor(im.TextMessageContentHighlightsData highlight) {
    final List<im.HighlightAction>? actions =
        highlight.actions?.isNotEmpty == true
        ? highlight.actions
        : highlight.baseActions;
    if (actions == null) return null;
    for (final im.HighlightAction action in actions) {
      if (action.name == 'color') {
        return _parseColor(action.param?.textColor);
      }
    }
    return null;
  }

  /// 提取点击跳转链接（来源于 action.name == 'router'，param.links 为目标）。
  static String? _extractLink(im.TextMessageContentHighlightsData highlight) {
    final List<im.HighlightAction>? actions =
        highlight.actions?.isNotEmpty == true
        ? highlight.actions
        : highlight.baseActions;
    if (actions == null) return null;
    for (final im.HighlightAction action in actions) {
      if (action.name == 'router') {
        final String? link = action.param?.links;
        if (link != null && link.trim().isNotEmpty) {
          return link.trim();
        }
      }
    }
    return null;
  }

  /// 将字符串色值（#RRGGBB 或 RRGGBB）转换成 [Color]。
  static Color? _parseColor(String? value) {
    if (value == null || value.isEmpty) return null;
    String hex = value.trim();
    if (hex.startsWith('#')) {
      hex = hex.substring(1);
    }
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    final int? colorValue = int.tryParse(hex, radix: 16);
    if (colorValue == null) return null;
    return Color(colorValue);
  }
}

/// 内部使用的高亮区间描述。
class _HighlightRange {
  const _HighlightRange({
    required this.start,
    required this.end,
    this.color,
    this.link,
  });

  final int start;
  final int end;
  final Color? color;
  final String? link;
}
