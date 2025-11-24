import 'package:flutter/material.dart';

/// 首页 Tab 配置模型
class HomeTab {
  final String label;
  final Widget Function() builder;
  final Widget icon;
  final Widget activeIcon;

  const HomeTab({
    required this.label,
    required this.builder,
    required this.icon,
    required this.activeIcon,
  });
}
