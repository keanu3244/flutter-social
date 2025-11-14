import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// 简单跑马灯（从右向左）文本组件。
/// - 文本超出容器宽度时启动滚动；否则静态显示。
/// - 通过像素速度 `velocity` 控制滚动速度（px/s），默认 40。
/// - `gap` 为两段文本之间的空隙，避免首尾相接时贴合。
class MarqueeText extends StatefulWidget {
  const MarqueeText({
    super.key,
    required this.text,
    this.style,
    this.velocity = 40.0,
    this.gap = 24.0,
    this.textAlign,
    this.maxLines = 1,
  });

  final String text;
  final TextStyle? style;
  final double velocity; // px per second
  final double gap; // 间隔像素
  final TextAlign? textAlign;
  final int maxLines;

  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  Duration _lastElapsed = Duration.zero; // 上一次 tick 的累计时长
  double _offset = 0.0; // 当前偏移（向左为正值）
  double _textWidth = 0.0; // 单段文本宽度
  double _textHeight = 0.0; // 单行文本高度
  double _maxWidth = 0.0; // 可用宽度
  bool _shouldScroll = false;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick)..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant MarqueeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text || oldWidget.style != widget.style) {
      // 触发重新测量
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    }
  }

  void _onTick(Duration elapsed) {
    if (!_shouldScroll) return;
    double dt;
    if (_lastElapsed == Duration.zero) {
      dt = 1 / 60.0; // 首帧估算
    } else {
      dt = (elapsed - _lastElapsed).inMicroseconds / 1e6;
      if (dt <= 0) dt = 1 / 60.0; // 兜底
    }
    _lastElapsed = elapsed;
    _offset += widget.velocity * dt;
    final double loopWidth = _textWidth + widget.gap;
    if (_offset >= loopWidth) {
      _offset -= loopWidth; // 循环复位
    }
    if (mounted) setState(() {});
  }

  Size _measureTextSize(BuildContext context) {
    final TextPainter tp = TextPainter(
      text: TextSpan(text: widget.text, style: widget.style),
      textDirection: Directionality.of(context),
      maxLines: widget.maxLines,
    )..layout(minWidth: 0, maxWidth: double.infinity);
    return tp.size;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _maxWidth = constraints.maxWidth.isFinite ? constraints.maxWidth : 0;
        final Size textSize = _measureTextSize(context);
        _textWidth = textSize.width;
        _textHeight = textSize.height;
        _shouldScroll = _maxWidth > 0 && _textWidth > _maxWidth;
        if (!_shouldScroll) {
          // 不需要滚动：静态文本即可
          return Text(
            widget.text,
            style: widget.style,
            maxLines: widget.maxLines,
            overflow: TextOverflow.ellipsis,
            textAlign: widget.textAlign,
          );
        }

        // 需要滚动：两段文本首尾相接，整体向左平移
        final double loopWidth = _textWidth + widget.gap;
        final double dx = -_offset; // 从右往左移动
      return SizedBox(
        height: _textHeight,
        child: ClipRect(
          child: Stack(
          children: [
            Transform.translate(
              offset: Offset(dx, 0),
              child: OverflowBox(
                alignment: Alignment.topLeft,
                minWidth: 0,
                maxWidth: double.infinity,
                minHeight: _textHeight,
                maxHeight: _textHeight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(widget.text, style: widget.style),
                    SizedBox(width: widget.gap),
                    Text(widget.text, style: widget.style),
                  ],
                ),
              ),
            ),
              // 当偏移接近一轮结束时，提前渲染下一轮，避免空窗
              if (_offset > _textWidth)
              Transform.translate(
                offset: Offset(dx + loopWidth, 0),
                child: OverflowBox(
                  alignment: Alignment.topLeft,
                  minWidth: 0,
                  maxWidth: double.infinity,
                  minHeight: _textHeight,
                  maxHeight: _textHeight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(widget.text, style: widget.style),
                      SizedBox(width: widget.gap),
                      Text(widget.text, style: widget.style),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
      },
    );
  }
}
