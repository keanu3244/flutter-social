import 'package:get/get.dart';

import 'en.dart';
import 'zh.dart';
import 'ar.dart';
import 'fr.dart';
import 'de.dart';
import 'es.dart';
import 'pt.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    // 使用语言码（不带国家码）
    'en': en,
    'zh': zh,
    'ar': ar,
    // 法语
    'fr': fr,
    // 德语
    'de': de,
    // 西班牙语
    'es': es,
    // 葡萄牙语
    'pt': pt,
  };
}
