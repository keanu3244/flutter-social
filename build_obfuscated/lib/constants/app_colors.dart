import 'package:flutter/material.dart';

/// 颜色常量集合（由 CSS 变量转换而来）
///
/// 说明：
/// - 常量命名遵循 lowerCamelCase，尽量与原 CSS 变量名对应，便于检索
/// - 颜色值统一为 ARGB（0xAARRGGBB），处理了 #RRGGBB / #RGB / #RRGGBBAA 与 rgba()
/// - 如存在同色值的不同命名，保留各自常量以保证语义可读性
class tpjps1OZ9Qgb {
  // 基础 / 品牌色
  static const Color primaryColorPrimary =
      Color(0xFFFF811C); // ----primary-color-primary
  static const Color primaryColorPrimaryLightDefault =
      Color(0xFFFFF2E8); // ----primary-color-primary-light-default
  static const Color primaryColorPrimaryDark =
      Color(0xFFCC6716); // ----primary-color-primary-dark
  static const Color themeColorSecondary =
      Color(0xFFFF4D79); // ----theme-color-secondary
  static const Color themeColorOnPrimary =
      Color(0xFFFFFFFF); // ----theme_color_on_primary
  static const Color buttonColorPrimaryBtnDefault =
      Color(0xFFFF811C); // ----button-color-primary-btn-default

  // 文本色
  static const Color textColorPrimary =
      Color(0xFF1A1A1A); // ----text_color_primary
  static const Color textColorText10 =
      Color(0xFF1A1A1A); // ----text-color-text-10
  static const Color textColorText9 =
      Color(0xFF333333); // ----text-color-text-9
  static const Color textColorText8 =
      Color(0xFF4D4D4D); // ----text-color-text-8
  static const Color textColorText7 =
      Color(0xFF666666); // ----text-color-text-7
  static const Color textColorText6 =
      Color(0xFF808080); // ----text-color-text-6
  static const Color textColorText5 =
      Color(0xFF999999); // ----text-color-text-5
  static const Color textColorText4 =
      Color(0xFFB3B3B3); // ----text-color-text-4
  static const Color textColorText3 =
      Color(0xFFCCCCCC); // ----text-color-text-3
  static const Color textColorText2 =
      Color(0xFFE6E6E6); // ----text-color-text-2
  static const Color textColorText0 =
      Color(0xFFFFFFFF); // ----text-color-text-0

  // 填充 / 背景
  static const Color fillColorFillPrimary =
      Color(0xFFFFF2E8); // ----fill-color-fill-primary
  static const Color fillColorFillGrey1 =
      Color(0xFFF2F2F2); // ----fill-color-fill-grey-1
  static const Color fillColorFillGrey2 =
      Color(0xFFE6E6E6); // ----fill-color-fill-grey-2
  static const Color fillColorFillGrey3 =
      Color(0xFFCCCCCC); // ----fill-color-fill-grey-3
  static const Color fillColorFillWhite =
      Color(0xFFFFFFFF); // ----fill-color-fill-white
  static const Color bgColorBg1 = Color(0xFFF2F2F2); // ----bg-Color-bg-1
  static const Color bgColorBg2 = Color(0xFFFFE6D2); // ----bg-color-bg-2
  static const Color bgColorBg3 = Color(0xFFF9F9F9); // ----bg-Color-bg-3
  static const Color borderColorBorder1 =
      Color(0xFFF2F2F2); // ----border-color-border-1

  // 成功 / 危险 / 状态
  static const Color successColorSuccess =
      Color(0xFF01DF85); // ----success-color-success
  static const Color successColorSuccessLightDefault =
      Color(0xFFE5FCF3); // ----success-color-success-light-default
  static const Color dangerColorDanger =
      Color(0xFFFF2F61); // ----danger-color-danger
  static const Color dangerColorDangerDisabled =
      Color(0xFFFFEAEF); // ----danger-color-danger-disabled
  static const Color colorStateDanger =
      Color(0xFFFF5555); // ----color_state_danger (#f55)

  // 次级 / 主题扩展
  static const Color secondaryColorSecondaryGreen =
      Color(0xFF01DF85); // ----secondary-color-secondary-green
  static const Color secondaryColorSecondaryYellow =
      Color(0xFFFADC59); // ----secondary-color-secondary_yellow
  static const Color secondaryColorSecondaryBule =
      Color(0xFF5ECCFF); // ----secondary-color-secondary-bule
  static const Color secondaryColorSecondaryRed =
      Color(0xFFFF5981); // ----secondary-Color-secondary-red
  static const Color secondaryColorSecondaryPink =
      Color(0xFFF293F8); // ----secondary-color-secondary-pink
  static const Color v05BuleV05Bule6 =
      Color(0xFF00B9F3); // ----secondary-color-secondary-blue

  // 透明 / 不透明度（黑/白）
  static const Color opacityColorBlack30 =
      Color(0x4D000000); // ----opacity-color-black-30 rgba(0,0,0,0.3)
  static const Color opacityColorBlack10 =
      Color(0x1A000000); // ----opacity-color-black-10 rgba(0,0,0,0.1)
  static const Color opacityColorBlack50 =
      Color(0x80000000); // ----opacity-color-black-50 rgba(0,0,0,0.5)
  static const Color opacityColorBlack0 =
      Color(0x00000000); // ----opacity-color-black-0 rgba(0,0,0,0)
  static const Color opacityColorWhite80 =
      Color(0x80FFFFFF); // ----opacity-color-white-80 #ffffff80
  static const Color opacityColorWhite70 =
      Color(0x70FFFFFF); // ----opacity-color-white-70 #ffffff70
  static const Color opacityColorWhite50 =
      Color(0x80FFFFFF); // ----opacity-color-white-50 rgba(255,255,255,0.5)
  static const Color opacityColorWhite30 =
      Color(0x4DFFFFFF); // ----opacity-color-white-30 rgba(255,255,255,0.30)
  static const Color opacityColorWhite0 =
      Color(0x00FFFFFF); // ----opacity-color-white-0 rgba(255,255,255,0.00)

  // 其他常用色
  static const Color colorBrandWrite100 =
      Color(0xFFFFFFFF); // ----color-brand-write-100 (#fff)
  static const Color colorWhite = Color(0xFFFFFFFF); // ----color_white (#fff)
  static const Color orangeOrange4 = Color(0xFFFFBD66); // ----orange-orange-4
  static const Color maleColor = Color(0xFF00B9F3); // ----male-color
  static const Color femaleColor = Color(0xFFFF5981); // ----female-color
  static const Color colorGray300 = Color(0xFFD1D5DB); // ----color-gray-300
}
