import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import 'supported_locales.dart';

class TranslationService {
  static TranslationService get to => Get.find<TranslationService>();

  static final _storage = StorageService();

  /// 缓存的应用语言
  static Locale? _cachedLocale;

  /// 获取已保存的语言（用于 localeResolutionCallback 拦截系统语言变化）
  static Locale getSavedLocale() {
    // 优先返回内存中的缓存，避免频繁读写本地存储
    if (_cachedLocale != null) {
      return _cachedLocale!;
    }

    // 若缓存为空，则从本地存储中恢复；找不到时回退到英文
    final savedLang = _storage.read<String>(StorageKey.languageCode);
    if (savedLang != null && savedLang.isNotEmpty) {
      _cachedLocale = Locale(savedLang);
      return _cachedLocale!;
    }

    return const Locale('en');
  }

  /// 应用初始语言（在 GetMaterialApp.onInit 中调用）
  ///
  /// 首次启动使用系统语言并持久化，之后使用已保存的语言
  static void applyInitialLocale() {
    if (_cachedLocale != null) {
      Get.updateLocale(_cachedLocale!);
      return;
    }

    final savedLang = _storage.read<String>(StorageKey.languageCode);
    if (savedLang != null && savedLang.isNotEmpty) {
      _cachedLocale = Locale(savedLang);
    } else {
      // 首次启动：使用系统语言，不支持则回退到英文
      final systemLang = Get.deviceLocale?.languageCode ?? 'en';
      final langToUse =
          AppLocales.labelKeys.containsKey(systemLang) ? systemLang : 'en';
      _storage.write(StorageKey.languageCode, langToUse);
      _cachedLocale = Locale(langToUse);
    }

    Get.updateLocale(_cachedLocale!);
  }

  /// 切换语言
  void changeLocale(String languageCode) {
    _cachedLocale = Locale(languageCode);
    _storage.write(StorageKey.languageCode, languageCode);
    Get.updateLocale(_cachedLocale!);
  }

  /// 当前语言代码
  String get currentLanguage => Get.locale?.languageCode ?? 'en';
}
