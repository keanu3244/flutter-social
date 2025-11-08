import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'translation_keys.dart';

/// 使用 `Map<String, String>` 统一维护语言映射，更易扩展与复用。
class AppLocales {
  const AppLocales._();

  /// 语言码 → i18n 文案键
  /// 新增语言时，仅需追加一行并在各语言文件中为对应键补翻译。
  static const Map<String, String> labelKeys = <String, String>{
    'en': TranslationKeys.languageEnglish,
    'zh': TranslationKeys.languageChinese,
    'ar': TranslationKeys.languageArabic,
  };

  /// supportedLocales 列表由 Map 的 key 推导
  static List<Locale> get supported =>
      labelKeys.keys.map((code) => Locale(code)).toList(growable: false);

  /// 返回指定语言码在当前界面语言下的本地化名称；未知 code 回退为 code 本身。
  static String labelOf(String code) {
    final String? key = labelKeys[code];
    return key == null ? code : key.tr;
  }
}
