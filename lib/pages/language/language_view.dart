import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import 'language_logic.dart';

class LanguageView extends GetView<LanguageLogic> {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> options = [
      {'code': 'en', 'label': TranslationKeys.languageEnglish.tr},
      {'code': 'zh', 'label': TranslationKeys.languageChinese.tr},
      {'code': 'ar', 'label': TranslationKeys.languageArabic.tr},
    ];

    return Scaffold(
      appBar: AppBar(title: Text(TranslationKeys.languageTitle.tr)),
      backgroundColor: Colors.white,
      body: Obx(
        () {
          // 直接在 Obx 中读取一次响应式，确保监听建立
          final selectedCode = controller.selected.value;
          return ListView.separated(
            itemCount: options.length,
            separatorBuilder: (_, __) => Divider(height: 1.h),
            itemBuilder: (context, index) {
              final code = options[index]['code']!;
              final label = options[index]['label']!;
            final selected = selectedCode == code;
            return ListTile(
              title: Text(label),
              trailing: selected
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () {
                controller.choose(code);
                Get.rawSnackbar(
                  message: TranslationKeys.languageChanged.tr,
                  duration: const Duration(milliseconds: 800),
                );
              },
            );
          },
          );
        },
      ),
    );
  }
}
