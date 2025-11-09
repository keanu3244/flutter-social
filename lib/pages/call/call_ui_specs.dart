import 'package:flutter/material.dart';

/// 通话页 UI 规格（根据 Figma 设计统一管理尺寸/间距/圆角/渐变等）。
///
/// 注意：本文件中的数值为设计基准（375x812）下的逻辑像素值，
/// 实际使用时在 View 中配合 ScreenUtil 的 `.w/.h/.sp/.r` 进行转换。
class CallUISpec {
  CallUISpec._();

  // 页面级间距
  static const double pageHorizontalPadding = 16; // 左右边距
  static const double topBarExtraTop = 0; // 顶部信息栏紧贴安全区（Figma: y=44，高度 48）

  // 顶部信息栏
  static const double tipIconBoxSize = 24; // 左侧提示方块尺寸
  static const double tipIconRadius = 6; // 提示方块圆角
  static const double tipTextSize = 12; // 提示文案字号
  static const double tipSpacing = 8; // 提示图标与文案间距
  static const double walletCapsuleRadius = 16; // 余额胶囊圆角
  static const double walletCapsuleHPadding = 10; // 胶囊左右内边距
  static const double walletCapsuleVPadding = 6; // 胶囊上下内边距
  static const double walletIconSize = 16; // 金币图标尺寸
  static const double walletTextSize = 12; // 余额/充值文字字号
  static const double walletDividerHeight = 12; // 胶囊分隔线高度
  static const double walletDividerAlpha = 0.6; // 分隔线透明度

  // 预览小窗
  static const double previewWidth = 124; // Figma: 124
  static const double previewHeight = 220; // Figma: 220
  static const double previewRadius = 12;
  static const double previewTopSpacing = 16; // 距离安全区顶部距离
  static const double previewRightSpacing = 16; // 距离右侧距离

  // 渐隐蒙层高度
  static const double topGradientHeight = 180; // Figma: 頂部遮罩 180
  static const double bottomGradientHeight = 260; // Figma: 底部遮罩 260

  // 状态按钮（上排）
  static const double statusCircle = 40; // 圆底直径
  static const double statusIcon = 24; // 图标尺寸
  static const double statusText = 12; // 文案字号
  static const double statusBetween = 28; // 相邻按钮间距

  // 操作按钮（下排）
  static const double actionCircle = 40; // Figma: 40
  static const double actionIcon = 24; // 图标尺寸（设计内 21.5，统一用 24 更清晰）
  static const double actionSpacing = 64; // Figma: gift 与挂断中心距约 64
  static const double timeText = 10; // Figma: 文本高度 14

  // 底部分组（严格按 Figma 布局）
  static const double bottomGroupWidth = 343; // Group 9890 宽度
  static const double bottomGroupBottomMargin = 58; // 距画布底部（不含安全区）
  static const double topRowHeight = 62; // Frame 9217 高度（含时间+挂断）
  static const double lowerRowTopOffset = 22; // 第二排相对 topRow 顶部的 Y 偏移
  static const double quickPillWidth = 105;
  static const double quickPillHeight = 40;
  static const double quickPillRadius = 20;
  // 第二排内元素的局部 X 坐标（相对 Group 左侧）
  static const double quickLocalLeft = 0; // 输入框在组内最左
  static const double cameraLocalLeft = 175; // 按钮热区为 48*48，圆底 40
  static const double giftLocalLeft = 239;
  static const double hangupLocalLeft = 303; // 顶排右对齐，圆底 40

  // 颜色与渐变
  static const List<Color> hangupGradient = <Color>[
    // 参考设计：主题粉 → 危险红（可按 Figma 标注调整）
    // 从 AppColor 中取值，避免硬编码十六进制
    // 左：themeColorSecondary，右：dangerColorDanger
    Color(0xFFFF4D79), // fallback，若 AppColor 不可用时
    Color(0xFFFF2F61),
  ];

  static const List<Color> walletCapsuleGradient = <Color>[
    // 参考设计：浅橙 → 主色橙
    // 对应 AppColor.buttonColorPrimaryBtnLight1 → buttonColorPrimaryBtnDefault
    Color(0xFFFFB377),
    Color(0xFFFF811C),
  ];
}
