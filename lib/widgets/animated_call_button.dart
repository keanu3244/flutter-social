import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 带循环动画的呼叫按钮
///
/// 动画效果：
/// - 放大缩小：1.0 → 1.15 → 1.0 循环
/// - 左右旋转：-15° → +15° → -15° 循环
///
/// 性能优化：
/// - 使用 `RepaintBoundary` 隔离重绘区域
/// - 使用单个 `Matrix4` 合并 scale 和 rotate 变换
/// - 使用 `AnimatedBuilder` 仅重建变换层
class AnimatedCallButton extends StatefulWidget {
  const AnimatedCallButton({
    super.key,
    required this.child,
    this.size,
    this.onTap,
  });

  /// 按钮内容（图片组件）
  final Widget child;

  /// 按钮尺寸，默认 40.w
  final double? size;

  /// 点击回调
  final VoidCallback? onTap;

  @override
  State<AnimatedCallButton> createState() => _AnimatedCallButtonState();
}

class _AnimatedCallButtonState extends State<AnimatedCallButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _rotationAnimation;

  /// 旋转角度（弧度），15° ≈ 0.262 弧度
  static const double _rotationAngle = 15 * math.pi / 180;

  /// 缩放范围
  static const double _minScale = 1.0;
  static const double _maxScale = 1.15;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // 缩放动画：1.0 → 1.15 → 1.0
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: _minScale, end: _maxScale)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: _maxScale, end: _minScale)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 50,
      ),
    ]).animate(_controller);

    // 旋转动画：-15° → +15° → -15°
    _rotationAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: -_rotationAngle, end: _rotationAngle)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: _rotationAngle, end: -_rotationAngle)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_controller);

    // 循环播放
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double size = widget.size ?? 40.w;

    return GestureDetector(
      onTap: widget.onTap,
      child: SizedBox(
        width: size,
        height: size,
        // RepaintBoundary 隔离动画重绘，避免影响父级
        child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Transform.rotate(
                  angle: _rotationAnimation.value,
                  child: child,
                ),
              );
            },
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
