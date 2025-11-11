import 'package:flutter/material.dart';
import 'call_surface.dart';

/// 全局自研画中画宿主：以 Stack 形式将通话层叠加在路由之上。
class GlobalPipHost extends StatelessWidget {
  const GlobalPipHost({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(children: [child, const CallSurface()]);
  }
}

