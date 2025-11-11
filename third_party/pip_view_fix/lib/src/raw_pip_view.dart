import 'package:flutter/material.dart';

import 'constants.dart';

class RawPIPView extends StatefulWidget {
  final PIPViewCorner initialCorner;
  final double? floatingWidth;
  final double? floatingHeight;
  final Widget? topWidget;
  final Widget? bottomWidget;
  final void Function()? onTapTopWidget;
  final bool avoidKeyboard; // 与上游兼容，当前未用作偏移

  // 新增：仅允许从边缘拖动，降低与子控件手势竞争
  final bool dragEdgesOnly;
  final double dragEdgePadding;

  const RawPIPView({
    super.key,
    this.initialCorner = PIPViewCorner.topRight,
    this.floatingWidth,
    this.floatingHeight,
    this.topWidget,
    this.bottomWidget,
    this.onTapTopWidget,
    this.avoidKeyboard = true,
    this.dragEdgesOnly = true,
    this.dragEdgePadding = 14.0,
  });

  @override
  State<RawPIPView> createState() => RawPIPViewState();
}

class RawPIPViewState extends State<RawPIPView> with TickerProviderStateMixin {
  late PIPViewCorner _corner;
  bool _isFloating = false;
  bool _isDragging = false;
  late AnimationController _dragAnimationController;
  late AnimationController _toggleFloatingAnimationController;
  Map<PIPViewCorner, Offset> _offsets = {};
  Offset _dragOffset = Offset.zero;

  Size _floatingWidgetSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _corner = widget.initialCorner;
    _dragAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _toggleFloatingAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    // 首帧根据传入参数确定是否处于小窗态，避免 onPan* 被置空导致无法拖拽
    _isFloating = widget.topWidget != null && widget.bottomWidget != null;
    _toggleFloatingAnimationController.value = _isFloating ? 1.0 : 0.0;
  }

  @override
  void didUpdateWidget(RawPIPView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if ((widget.topWidget == null || widget.bottomWidget == null) &&
        (oldWidget.topWidget != null && oldWidget.bottomWidget != null)) {
      _toggleFloatingAnimationController.reverse();
      _isFloating = false;
    }
    if ((widget.topWidget != null && widget.bottomWidget != null) &&
        (oldWidget.topWidget == null || oldWidget.bottomWidget == null)) {
      _toggleFloatingAnimationController.forward();
      _isFloating = true;
    }
  }

  @override
  void dispose() {
    _dragAnimationController.dispose();
    _toggleFloatingAnimationController.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails details) {
    _dragAnimationController.stop();
    // 锚定到当前角落位置，避免拖拽首帧跳到(0,0)
    final current = _offsets[_corner];
    if (current != null) {
      _dragOffset = current;
    }
    _isDragging = true;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _dragOffset += details.delta;
    });
  }

  void _onPanCancel() {
    _isDragging = false;
  }

  void _onPanEnd(DragEndDetails details) {
    _isDragging = false;
    _dragAnimationController
      ..reset()
      ..forward();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bottomWidget = widget.bottomWidget;
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        final windowPadding = MediaQuery.viewPaddingOf(context);
        final widgetSize = _floatingWidgetSize == Size.zero
            ? Size(width, height)
            : _floatingWidgetSize;
        _offsets = _calculateOffsets(
          spaceSize: Size(width, height),
          widgetSize: widgetSize,
          windowPadding: windowPadding,
        );

        return Stack(
          children: <Widget>[
            if (bottomWidget != null) bottomWidget,
            if (widget.topWidget != null)
              AnimatedBuilder(
                animation: Listenable.merge([
                  _toggleFloatingAnimationController,
                  _dragAnimationController,
                ]),
                builder: (context, child) {
                  final animationCurve = CurveTween(curve: Curves.easeInOutQuad);
                  final dragAnimationValue = animationCurve.transform(_dragAnimationController.value);
                  final toggleFloatingAnimationValue = animationCurve.transform(_toggleFloatingAnimationController.value);

                  final calculatedOffset = _offsets[_corner]!;

                  double? floatingWidth = widget.floatingWidth;
                  double? floatingHeight = widget.floatingHeight;
                  if (floatingWidth == null && floatingHeight != null) {
                    floatingWidth = width / height * floatingHeight;
                  }
                  floatingWidth ??= 100.0;
                  if (floatingHeight == null) {
                    floatingHeight = height / width * floatingWidth;
                  }

                  final floatingWidgetSize = Size(floatingWidth, floatingHeight);
                  _floatingWidgetSize = floatingWidgetSize;

                  // BoxFit.cover 的缩放规则
                  final widthRatio = floatingWidth / width;
                  final heightRatio = floatingHeight / height;
                  final scaledDownScale = widthRatio > heightRatio
                      ? floatingWidgetSize.width / width
                      : floatingWidgetSize.height / height;

                  final floatingOffset = _isDragging
                      ? _dragOffset
                      : Tween<Offset>(begin: _dragOffset, end: calculatedOffset).transform(
                          _dragAnimationController.isAnimating ? dragAnimationValue : toggleFloatingAnimationValue,
                        );
                  final borderRadius = Tween<double>(begin: 0, end: 10).transform(toggleFloatingAnimationValue);
                  final fw = Tween<double>(begin: width, end: floatingWidgetSize.width).transform(toggleFloatingAnimationValue);
                  final fh = Tween<double>(begin: height, end: floatingWidgetSize.height).transform(toggleFloatingAnimationValue);
                  final scale = Tween<double>(begin: 1, end: scaledDownScale).transform(toggleFloatingAnimationValue);

                  return Positioned(
                    left: floatingOffset.dx,
                    top: floatingOffset.dy,
                    child: GestureDetector(
                      onPanStart: _isFloating ? _onPanStart : null,
                      onPanUpdate: _isFloating ? _onPanUpdate : null,
                      onPanCancel: _isFloating ? _onPanCancel : null,
                      onPanEnd: _isFloating ? _onPanEnd : null,
                      onTap: widget.onTapTopWidget,
                      child: Material(
                        elevation: 10,
                        borderRadius: BorderRadius.circular(borderRadius),
                        child: Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(borderRadius),
                          ),
                          width: fw,
                          height: fh,
                          child: Transform.scale(
                            scale: scale,
                            child: OverflowBox(
                              maxHeight: height,
                              maxWidth: width,
                              child: child,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
                child: widget.topWidget,
              ),
          ],
        );
      },
    );
  }
}

enum PIPViewCorner { topLeft, topRight, bottomLeft, bottomRight }

class _CornerDistance {
  final PIPViewCorner corner;
  final double distance;
  _CornerDistance({required this.corner, required this.distance});
}

PIPViewCorner _calculateNearestCorner({
  required Offset offset,
  required Map<PIPViewCorner, Offset> offsets,
}) {
  _CornerDistance calculateDistance(PIPViewCorner corner) {
    final distance = offsets[corner]!
        .translate(-offset.dx, -offset.dy)
        .distanceSquared;
    return _CornerDistance(corner: corner, distance: distance);
  }

  final distances = PIPViewCorner.values.map(calculateDistance).toList();
  distances.sort((cd0, cd1) => cd0.distance.compareTo(cd1.distance));
  return distances.first.corner;
}

Map<PIPViewCorner, Offset> _calculateOffsets({
  required Size spaceSize,
  required Size widgetSize,
  required EdgeInsets windowPadding,
}) {
  Offset getOffsetForCorner(PIPViewCorner corner) {
    const spacing = kPipDragSpacing;
    final left = spacing + windowPadding.left;
    final top = spacing + windowPadding.top;
    final right = spaceSize.width - widgetSize.width - windowPadding.right - spacing;
    final bottom = spaceSize.height - widgetSize.height - windowPadding.bottom - spacing;
    switch (corner) {
      case PIPViewCorner.topLeft:
        return Offset(left, top);
      case PIPViewCorner.topRight:
        return Offset(right, top);
      case PIPViewCorner.bottomLeft:
        return Offset(left, bottom);
      case PIPViewCorner.bottomRight:
        return Offset(right, bottom);
    }
  }

  final corners = PIPViewCorner.values;
  final Map<PIPViewCorner, Offset> offsets = {};
  for (final corner in corners) {
    offsets[corner] = getOffsetForCorner(corner);
  }
  return offsets;
}
