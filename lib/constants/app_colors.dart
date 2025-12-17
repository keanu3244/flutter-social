import 'package:flutter/material.dart';

/// 颜色常量集合（由 CSS 变量转换而来）
///
/// 说明：
/// - 常量命名遵循 lowerCamelCase，尽量与原 CSS 变量名对应，便于检索
/// - 颜色值统一为 ARGB（0xAARRGGBB），处理了 #RRGGBB / #RGB / #RRGGBBAA 与 rgba()
/// - 如存在同色值的不同命名，保留各自常量以保证语义可读性
enum AppColor {
  // 基础 / 品牌色
  primaryColorPrimary(Color(0xFFFF811C)), // ----primary-color-primary
  primaryColorPrimaryLightDefault(
    Color(0xFFFFF2E8),
  ), // ----primary-color-primary-light-default
  primaryColorPrimaryDark(Color(0xFFCC6716)), // ----primary-color-primary-dark
  themeColorSecondary(Color(0xFFFF4D79)), // ----theme-color-secondary
  themeColorOnPrimary(Color(0xFFFFFFFF)), // ----theme_color_on_primary
  buttonColorPrimaryBtnDefault(
    Color(0xFFFF811C),
  ), // ----button-color-primary-btn-default
  buttonColorPrimaryBtnLight1(
    Color(0xFFFFB377),
  ), // ----button-color-primary-btn-light-1

  // 免费视频通话按钮渐变（对齐 H5：userHome `.free-vido`）
  freeCallGradientStart(Color(0xFFFCF916)), // free-call-gradient-start
  freeCallGradientEnd(Color(0xFF79F6D8)), // free-call-gradient-end
  freeCallTextColor(Color(0xFF0E1A0B)), // free-call-text-color

  // 文本色
  textColorPrimary(Color(0xFF1A1A1A)), // ----text_color_primary
  textColorText10(Color(0xFF1A1A1A)), // ----text-color-text-10
  textColorText9(Color(0xFF333333)), // ----text-color-text-9
  textColorText8(Color(0xFF4D4D4D)), // ----text-color-text-8
  textColorText7(Color(0xFF666666)), // ----text-color-text-7
  textColorText6(Color(0xFF808080)), // ----text-color-text-6
  textColorText5(Color(0xFF999999)), // ----text-color-text-5
  textColorText4(Color(0xFFB3B3B3)), // ----text-color-text-4
  textColorText3(Color(0xFFCCCCCC)), // ----text-color-text-3
  textColorText2(Color(0xFFE6E6E6)), // ----text-color-text-2
  textColorText0(Color(0xFFFFFFFF)), // ----text-color-text-0
  textColorTextBlack1(Color(0xFF111111)), // ----text-color-text-black-1
  textColorTextBlack3(Color(0xFF777777)), // ----text-color-text-black-3

  // 填充 / 背景
  fillColorFillPrimary(Color(0xFFFFF2E8)), // ----fill-color-fill-primary
  fillColorFillGrey1(Color(0xFFF2F2F2)), // ----fill-color-fill-grey-1
  fillColorFillGrey2(Color(0xFFE6E6E6)), // ----fill-color-fill-grey-2
  fillColorFillGrey3(Color(0xFFCCCCCC)), // ----fill-color-fill-grey-3
  fillColorFillWhite(Color(0xFFFFFFFF)), // ----fill-color-fill-white
  bgColorBg1(Color(0xFFF2F2F2)), // ----bg-Color-bg-1
  bgColorBg2(Color(0xFFFFE6D2)), // ----bg-color-bg-2
  bgColorBg3(Color(0xFFF9F9F9)), // ----bg-Color-bg-3
  bgColorBg5(Color(0xFFFFFFFF)), // ----bg-Color-bg-5
  borderColorBorder1(Color(0xFFF2F2F2)), // ----border-color-border-1

  // 成功 / 危险 / 状态
  successColorSuccess(Color(0xFF01DF85)), // ----success-color-success
  successColorSuccessLightDefault(
    Color(0xFFE5FCF3),
  ), // ----success-color-success-light-default
  dangerColorDanger(Color(0xFFFF2F61)), // ----danger-color-danger
  dangerColorDangerDisabled(
    Color(0xFFFFEAEF),
  ), // ----danger-color-danger-disabled
  colorStateDanger(Color(0xFFFF5555)), // ----color_state_danger (#f55)

  // 次级 / 主题扩展
  secondaryColorSecondaryGreen(
    Color(0xFF01DF85),
  ), // ----secondary-color-secondary-green
  secondaryColorSecondaryYellow(
    Color(0xFFFADC59),
  ), // ----secondary-color-secondary_yellow
  secondaryColorSecondaryOrange(
    Color(0xFFFFA733),
  ), // ----secondary-color-secondary-orange
  secondaryColorSecondaryBule(
    Color(0xFF5ECCFF),
  ), // ----secondary-color-secondary-bule
  secondaryColorSecondaryRed(
    Color(0xFFFF5981),
  ), // ----secondary-Color-secondary-red
  secondaryColorSecondaryPink(
    Color(0xFFF293F8),
  ), // ----secondary-color-secondary-pink
  v05BuleV05Bule6(Color(0xFF00B9F3)), // ----secondary-color-secondary-blue

  // 透明 / 不透明度（黑/白）
  opacityColorBlack30(
    Color(0x4D000000),
  ), // ----opacity-color-black-30 rgba(0,0,0,0.3)
  opacityColorBlack10(
    Color(0x1A000000),
  ), // ----opacity-color-black-10 rgba(0,0,0,0.1)
  opacityColorBlack50(
    Color(0x80000000),
  ), // ----opacity-color-black-50 rgba(0,0,0,0.5)
  opacityColorBlack60(
    Color(0x99000000),
  ), // ----opacity-color-black-60 rgba(0,0,0,0.6)
  opacityColorBlack0(
    Color(0x00000000),
  ), // ----opacity-color-black-0 rgba(0,0,0,0)
  opacityColorWhite80(
    Color(0x80FFFFFF),
  ), // ----opacity-color-white-80 #ffffff80
  opacityColorWhite70(
    Color(0x70FFFFFF),
  ), // ----opacity-color-white-70 #ffffff70
  opacityColorWhite50(
    Color(0x80FFFFFF),
  ), // ----opacity-color-white-50 rgba(255,255,255,0.5)
  opacityColorWhite30(
    Color(0x4DFFFFFF),
  ), // ----opacity-color-white-30 rgba(255,255,255,0.30)
  opacityColorWhite0(
    Color(0x00FFFFFF),
  ), // ----opacity-color-white-0 rgba(255,255,255,0.00)

  // 其他常用色
  colorBrandWrite100(Color(0xFFFFFFFF)), // ----color-brand-write-100 (#fff)
  colorWhite(Color(0xFFFFFFFF)), // ----color_white (#fff)
  orangeOrange4(Color(0xFFFFBD66)), // ----orange-orange-4
  maleColor(Color(0xFF00B9F3)), // ----male-color
  femaleColor(Color(0xFFFF5981)), // ----female-color
  colorGray300(Color(0xFFD1D5DB)), // ----color-gray-300

  // 登录页渐变
  buttonColorFastLoginStart(Color(0xFFFFBB64)), // ----button-color-fast-login-start
  buttonColorFastLoginMiddle(Color(0xFFFF9F41)), // ----button-color-fast-login-middle
  buttonColorFastLoginEnd(Color(0xFFFF8521)), // ----button-color-fast-login-end
  loginBgStart(Color(0xFF332301)), // ----login-bg-start
  loginBgEnd(Color(0xFF201609)), // ----login-bg-end
  loginSubText(Color(0xFFBFA684)), // ----login-sub-text
  loginDivider(Color(0xFF6E6253))
  ; // ----login-divider

  const AppColor(this.color);

  /// 颜色值
  final Color color;
}
