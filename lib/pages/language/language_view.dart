import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../i18n/index.dart';
import '../../services/app_config_service.dart';
import 'language_logic.dart';

class LanguageView extends GetView<LanguageLogic> {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    // 跟随 H5：过滤掉简体中文（zh）
    final List<String> codes = AppLocales.labelKeys.keys
        .where((code) => code != 'zh')
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 44.w,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text(
          TranslationKeys.language.tr,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
            color: AppColor.textColorText10.color,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: Obx(() {
        final String selectedCode = controller.selected.value;
        final bool autoTranslate = AppConfigService.to.autoTranslateText.value;
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(top: 20.w, left: 0, right: 0),
            child: Column(
              children: [
                ...codes.map(
                  (code) => _LangItem(
                    name: AppLocales.labelOf(code),
                    selected: selectedCode == code,
                    onTap: () {
                      controller.choose(code);
                      Get.rawSnackbar(
                        message: TranslationKeys.languageChanged.tr,
                        duration: const Duration(milliseconds: 800),
                      );
                    },
                  ),
                ),
                SizedBox(height: 12.w),
                _AutoTranslateItem(
                  enabled: autoTranslate,
                  onChanged: (v) => AppConfigService.to.setAutoTranslateText(v),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _LangItem extends StatelessWidget {
  const _LangItem({
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 46.w,
        alignment: Alignment.center,
        padding: EdgeInsets.only(left: 24.w, right: 24.w),
        child: Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColor.textColorText10.color,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            if (selected)
              Icon(
                Icons.check_circle,
                size: 16.w,
                color: AppColor.primaryColorPrimary.color,
                semanticLabel: 'selected',
              )
            else
              Container(
                width: 16.w,
                height: 16.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.textColorText0.color,
                  border: Border.all(
                    color: AppColor.textColorText4.color.withValues(alpha: 0.5),
                    width: 2,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AutoTranslateItem extends StatelessWidget {
  const _AutoTranslateItem({required this.enabled, required this.onChanged});

  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.w,
      alignment: Alignment.center,
      padding: EdgeInsets.only(left: 24.w, right: 24.w),
      child: Row(
        children: [
          Expanded(
            child: Text(
              TranslationKeys.autoTranslate.tr,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColor.textColorText10.color,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(10.w, 0),
            child: Transform.scale(
              scale: 0.8,
              child: Switch(
                value: enabled,
                onChanged: onChanged,
                activeThumbColor: AppColor.primaryColorPrimary.color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
