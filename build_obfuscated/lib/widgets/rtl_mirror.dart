import 'package:flutter/material.dart';

/// RTL 自动水平镜像包装组件
///
/// 用途：当内层控件（如第三方动画/图片组件）本身不支持 `matchTextDirection`
/// 时，可用本组件在阿拉伯语等 RTL 语言下自动进行水平翻转。
class t2NzhVXLvJZ extends StatelessWidget {
  const t2NzhVXLvJZ(
      {super.key,
      required this.child,
      this.enabled = true,
      this.alignment = Alignment.center});

  /// 需要被镜像的子组件
  final Widget child;

  /// 是否开启镜像
  final bool enabled;

  /// 变换基准点
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    if (!enabled || !isRtl) return child;

    // 水平翻转（镜像），点击区域也将随之变换（保持交互一致）
    return Transform(
      alignment: alignment,
      transform: Matrix4.identity()..scale(-1.0, 1.0, 1.0),
      child: child,
    );
  }
}
