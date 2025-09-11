import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TranslationService {
  static TranslationService get to => Get.find<TranslationService>();

  // 切换语言
  static void changeLocale(String languageCode, [String? countryCode]) {
    Get.updateLocale(Locale(languageCode, countryCode));
  }

  // 获取当前语言
  static String get currentLanguage {
    return Get.locale?.languageCode ?? 'en';
  }
}
