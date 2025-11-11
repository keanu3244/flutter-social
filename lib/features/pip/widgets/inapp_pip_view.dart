import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../runtime/pip_controller.dart';
import '../pip_service.dart';
import '../call_overlay_controller.dart';

/// 自研应用内 PiP 容器：
/// - `bottom` 为底页（通常是整个 App 的路由树）
/// - `top` 为悬浮小窗内容（为 null 时不显示小窗）
/// - 支持拖拽、左右侧吸附（非四角）、安全区与边距留白
class InAppPipView extends StatefulWidget {
  const InAppPipView({
    super.key,
    required this.bottom,
    this.top,
    this.initialCorner = PipCorner.topRight,
    required this.floatingWidth,
    required this.floatingHeight,
    this.spacing,
  });

  final Widget bottom;
  final Widget? top;
  final PipCorner initialCorner;
  final double floatingWidth;
  final double floatingHeight;
  final EdgeInsets? spacing; // 额外留白，默认 16.w

  @override
  State<InAppPipView> createState() => _InAppPipViewState();
}

enum PipCorner { topLeft, topRight, bottomLeft, bottomRight }

class _InAppPipViewState extends State<InAppPipView> with TickerProviderStateMixin {
  late PipCorner _corner;
  Offset? _offset; // 当前左上角坐标（像素）；未设定时按 corner 计算
  bool _didLayoutOnce = false;
  // 吸附与出现/消失动效
  late final AnimationController _snapCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  );
  late final AnimationController _appearCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
  );
  Offset? _fromOffset;
  Offset? _toOffset;
  Widget? _topCached; // 为实现出场动效，缓存 top
  bool _shrinkAppearing = false; // 首帧用全屏尺寸，下一帧收缩到 mini

  @override
  void initState() {
    super.initState();
    _corner = widget.initialCorner;
    if (widget.top != null) {
      _topCached = widget.top;
      _appearCtrl.value = 1.0; // 初始已显示
    }
    _snapCtrl.addListener(() {
      if (_fromOffset == null || _toOffset == null) return;
      final t = CurvedAnimation(parent: _snapCtrl, curve: Curves.easeOutQuad).value;
      final lerp = Offset(
        _fromOffset!.dx + (_toOffset!.dx - _fromOffset!.dx) * t,
        _fromOffset!.dy + (_toOffset!.dy - _fromOffset!.dy) * t,
      );
      setState(() => _offset = lerp);
    });
  }

  @override
  void dispose() {
    _snapCtrl.dispose();
    _appearCtrl.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant InAppPipView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 进入小窗：缓存 top 并播放入场动效
    if (oldWidget.top == null && widget.top != null) {
      _topCached = widget.top;
      final pip = Get.isRegistered<InAppPipController>() ? InAppPipController.to : null;
      final shrink = pip?.shrinkToMini.value == true;
      if (_offset == null && _didLayoutOnce) {
        _offset = _calcOffsetForCorner(_lastSize, widget.spacing);
      }
      if (shrink) {
        // 首帧用全屏尺寸/位置，下一帧切到 mini 触发收缩动画
        _shrinkAppearing = true;
        _appearCtrl.value = 1.0;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          setState(() {
            _shrinkAppearing = false;
          });
          // 动画完成后复位标记
          Future<void>.delayed(const Duration(milliseconds: 280), () {
            if (mounted && InAppPipController.to.shrinkToMini.value) {
              InAppPipController.to.finishShrinkToMini();
            }
          });
        });
      } else {
        _appearCtrl
          ..value = 0
          ..forward();
      }
    }
    // 退出小窗：播放出场动效，结束后清空缓存
    if (oldWidget.top != null && widget.top == null) {
      _appearCtrl.reverse().whenCompleteOrCancel(() {
        if (mounted) setState(() => _topCached = null);
      });
    }
  }

  // 上一次布局尺寸缓存
  Size _lastSize = Size.zero;

  Offset _calcOffsetForCorner(Size fullSize, EdgeInsets? extra) {
    final padding = MediaQuery.viewPaddingOf(context);
    final EdgeInsets spacing = extra ?? EdgeInsets.all(16.w);
    final double left = spacing.left + padding.left;
    final double top = spacing.top + padding.top;
    final double right = fullSize.width - widget.floatingWidth - spacing.right - padding.right;
    final double bottom = fullSize.height - widget.floatingHeight - spacing.bottom - padding.bottom;
    switch (_corner) {
      case PipCorner.topLeft:
        return Offset(left, top);
      case PipCorner.topRight:
        return Offset(right, top);
      case PipCorner.bottomLeft:
        return Offset(left, bottom);
      case PipCorner.bottomRight:
        return Offset(right, bottom);
    }
  }

  // 已改为左右侧吸附，此方法不再使用，保留空实现避免误用

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size full = Size(constraints.maxWidth, constraints.maxHeight);
        _lastSize = full;
        _didLayoutOnce = true;

        final Widget bottom = widget.bottom;
        final Widget? top = _topCached;
        final pipCtrl = Get.isRegistered<InAppPipController>()
            ? InAppPipController.to
            : null;

        // 计算显示位置（如未拖动过或首次进入小窗，按 corner 落位）
        final Offset baseOffset = _offset ?? _calcOffsetForCorner(full, widget.spacing);
        final Offset clamped = _clampOffset(baseOffset, full);

        return Stack(
          fit: StackFit.expand,
          children: [
            bottom,
            if (top != null)
              Obx(() {
                final expanding = pipCtrl?.expandToFull.value ?? false;
                final shrinking = pipCtrl?.shrinkToMini.value ?? false;
                final fromFull = _shrinkAppearing;
                final targetLeft = expanding ? 0.0 : clamped.dx;
                final targetTop = expanding ? 0.0 : clamped.dy;
                final targetW = expanding ? full.width : widget.floatingWidth;
                final targetH = expanding ? full.height : widget.floatingHeight;
                final currentLeft = fromFull ? 0.0 : targetLeft;
                final currentTop = fromFull ? 0.0 : targetTop;
                final currentW = fromFull ? full.width : targetW;
                final currentH = fromFull ? full.height : targetH;
                final radius = expanding || fromFull ? 0.0 : 12.r;
                return AnimatedPositioned(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  left: currentLeft,
                  top: currentTop,
                  child: FadeTransition(
                    opacity: _appearCtrl.drive(CurveTween(curve: Curves.easeOut)),
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.96, end: 1.0).animate(
                        CurvedAnimation(parent: _appearCtrl, curve: Curves.easeOutBack),
                      ),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                        width: currentW,
                        height: currentH,
                        child: _DraggablePip(
                          enabled: !expanding && !shrinking && !_shrinkAppearing,
                          size: Size(currentW, currentH),
                          borderRadius: radius,
                          child: top,
                          onPanStart: () => setState(() => _offset = clamped),
                          onPanUpdate: (delta) => setState(() => _offset = _clampOffset((_offset ?? clamped) + delta, full)),
                          onPanEnd: () {
                            final padding = MediaQuery.viewPaddingOf(context);
                            final EdgeInsets spacing = widget.spacing ?? EdgeInsets.all(16.w);
                            final double minX = spacing.left + padding.left;
                            final double maxX = full.width - widget.floatingWidth - spacing.right - padding.right;
                            final Offset cur = _clampOffset(_offset ?? clamped, full);
                            final double centerX = cur.dx + widget.floatingWidth / 2;
                            final double targetX = centerX < full.width / 2 ? minX : maxX;
                            _fromOffset = cur;
                            _toOffset = Offset(targetX, cur.dy);
                            _snapCtrl..stop()..reset()..forward();
                          },
                        ),
                      ),
                    ),
                  ),
                  onEnd: () {
                    if (pipCtrl?.expandToFull.value == true) {
                      // 结束放大：先移除小窗内容，立即复位 expand 标记，再显示全屏，最后统一停小窗
                      setState(() { _topCached = null; });
                      try { pipCtrl?.finishExpandToFull(); } catch (_) {}
                      try { CallUiOverlayController.to.backFromPip(); } catch (_) {}
                      try { CallPipService.to.stopFloating(); } catch (_) {}
                    }
                  },
                );
              }),
          ],
        );
      },
    );
  }

  Offset _clampOffset(Offset o, Size full) {
    final padding = MediaQuery.viewPaddingOf(context);
    final EdgeInsets spacing = widget.spacing ?? EdgeInsets.all(16.w);
    final double minX = spacing.left + padding.left;
    final double maxX = full.width - widget.floatingWidth - spacing.right - padding.right;
    final double minY = spacing.top + padding.top;
    final double maxY = full.height - widget.floatingHeight - spacing.bottom - padding.bottom;
    return Offset(
      o.dx.clamp(minX, maxX),
      o.dy.clamp(minY, maxY),
    );
  }
}

class _DraggablePip extends StatelessWidget {
  const _DraggablePip({
    required this.size,
    required this.borderRadius,
    required this.child,
    required this.onPanStart,
    required this.onPanUpdate,
    required this.onPanEnd,
    this.enabled = true,
  });
  final Size size;
  final double borderRadius;
  final Widget child;
  final VoidCallback onPanStart;
  final void Function(Offset delta) onPanUpdate;
  final VoidCallback onPanEnd;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width,
      height: size.height,
      child: GestureDetector(
        behavior: HitTestBehavior.deferToChild,
        onPanStart: enabled ? (_) => onPanStart() : null,
        onPanUpdate: enabled ? (details) => onPanUpdate(details.delta) : null,
        onPanEnd: enabled ? (_) => onPanEnd() : null,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: child,
        ),
      ),
    );
  }
}
