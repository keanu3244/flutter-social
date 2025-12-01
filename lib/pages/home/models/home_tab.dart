import 'package:flutter/material.dart';

/// 首页 Tab 配置模型
class HomeTab {
  /// 翻译 key，在渲染时动态调用 .tr 获取翻译，支持语言切换后自动更新
  final String labelKey;
  final Widget Function() builder;
  final Widget icon;
  final Widget activeIcon;

  const HomeTab({
    required this.labelKey,
    required this.builder,
    required this.icon,
    required this.activeIcon,
  });
}
