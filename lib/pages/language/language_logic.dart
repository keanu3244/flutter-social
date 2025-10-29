import 'package:get/get.dart';

import '../../core/storage/storage_service.dart';
import '../../constants/storage_keys.dart';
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
    final saved = _storage.read<String>(StorageKey.languageCode);
    if (saved != null && saved.isNotEmpty) {
      selected.value = saved;
    } else {
      final current = TranslationService.to.currentLanguage;
      selected.value = current.isNotEmpty ? current : 'en';
    }
  }

  void choose(String code) {
    selected.value = code;
    TranslationService.to.changeLocale(code);
    _storage.write(StorageKey.languageCode, code);
  }
}
