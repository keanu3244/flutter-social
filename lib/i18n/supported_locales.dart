import 'package:flutter/material.dart';

/// 使用 `Map<String, String>` 统一维护语言映射，更易扩展与复用。
class AppLocales {
  const AppLocales._();

  /// 语言码 → 原生语言名称（写死字符串，不随界面语言变化）
  /// 新增语言时，仅需追加一行。
  static const Map<String, String> labelKeys = <String, String>{
    'en': 'English',
    'zh': '简体中文',
    'ar': 'العربية',
    'fr': 'Français',
    'de': 'Deutsch',
    'es': 'Español',
    'pt': 'Português',
  };

  /// supportedLocales 列表由 Map 的 key 推导
  static List<Locale> get supported => labelKeys.keys.map((code) => Locale(code)).toList(growable: false);

  /// 返回指定语言码的原生名称；未知 code 回退为 code 本身。
  static String labelOf(String code) {
    return labelKeys[code] ?? code;
  }
}
