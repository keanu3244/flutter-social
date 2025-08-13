import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TranslationService extends GetxService {
  static TranslationService get to => Get.find<TranslationService>();
  
  // 获取翻译文本
  String tr(String key, {Map<String, String>? args}) {
    return key.trArgs(args?.values.toList() ?? []);
  }
  
  // 切换语言
  void changeLocale(String languageCode, String countryCode) {
    Get.updateLocale(Locale(languageCode, countryCode));
  }
  
  // 获取当前语言
  String get currentLanguage {
    return Get.locale?.languageCode ?? 'en';
  }
  
  // 获取当前地区
  String get currentCountry {
    return Get.locale?.countryCode ?? 'US';
  }
  
  // 获取当前语言显示名称
  String get currentLanguageName {
    switch (currentLanguage) {
      case 'zh':
        return '中文';
      case 'en':
      default:
        return 'English';
    }
  }
  
  // 检查是否是中文
  bool get isChineseLocale {
    return currentLanguage == 'zh';
  }
  
  // 检查是否是英文
  bool get isEnglishLocale {
    return currentLanguage == 'en';
  }
}