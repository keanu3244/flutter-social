import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import 'supported_locales.dart';

class TranslationService {
  static TranslationService get to => Get.find<TranslationService>();

  /// 获取初始化语言
  ///
  /// 逻辑说明：
  /// - 已有存储的语言偏好 → 直接使用
  /// - 首次启动 → 使用系统语言并持久化，之后不再跟随系统自动切换
  static Locale getInitialLocale() {
    final storage = StorageService();
    final savedLang = storage.read<String>(StorageKey.languageCode);

    if (savedLang != null && savedLang.isNotEmpty) {
      final locale = Locale(savedLang);
      // 应用语言设置
      Get.updateLocale(locale);
      return locale;
    }

    // 首次启动：获取系统语言
    final deviceLocale = Get.deviceLocale;
    final systemLangCode = deviceLocale?.languageCode ?? 'en';

    // 检查系统语言是否在支持列表中，不在则回退到英文
    final supportedCodes = AppLocales.labelKeys.keys.toSet();
    final langToUse =
        supportedCodes.contains(systemLangCode) ? systemLangCode : 'en';

    // 存储语言偏好，确保之后启动不再跟随系统语言变化
    storage.write(StorageKey.languageCode, langToUse);

    final locale = Locale(langToUse);
    // 应用语言设置
    Get.updateLocale(locale);
    return locale;
  }

  /// 切换语言
  void changeLocale(String languageCode, [String? countryCode]) {
    Get.updateLocale(Locale(languageCode, countryCode));
  }

  /// 获取当前语言
  String get currentLanguage {
    return Get.locale?.languageCode ?? 'en';
  }
}
