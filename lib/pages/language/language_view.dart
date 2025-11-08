import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import '../../i18n/supported_locales.dart';
import 'language_logic.dart';

class LanguageView extends GetView<LanguageLogic> {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> codes = AppLocales.labelKeys.keys.toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: Text(TranslationKeys.languageTitle.tr)),
      backgroundColor: Colors.white,
      body: Obx(() {
        // 直接在 Obx 中读取一次响应式，确保监听建立
        final selectedCode = controller.selected.value;
        return ListView.separated(
          itemCount: codes.length,
          separatorBuilder: (context, _) => Divider(height: 1.h),
          itemBuilder: (context, index) {
            final String code = codes[index];
            final bool selected = selectedCode == code;
            return ListTile(
              title: Text(AppLocales.labelOf(code)),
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
      }),
    );
  }
}
