import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/storage/storage_service.dart';
import '../../constants/storage_keys.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../i18n/translation_service.dart';

/// 语言页逻辑
class LanguageLogic extends GetxController {
  /// 选中的语言代码：'system' | 'en' | 'zh' | 'ar'
  final RxString selected = ''.obs;
  final StorageService _storage = StorageService();

  @override
  void onInit() {
    super.onInit();
    // 优先读取持久化语言；否则使用当前语言；默认 en
    final saved = _storage.read<String>(StorageKeys.languageCode);
    if (saved != null && saved.isNotEmpty) {
      selected.value = saved;
    } else {
      final current = TranslationService.currentLanguage;
      selected.value = current.isNotEmpty ? current : 'en';
    }
  }

  void choose(String code) {
    selected.value = code;
    TranslationService.changeLocale(code);
    _storage.write(StorageKeys.languageCode, code);
  }
}
