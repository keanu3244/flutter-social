import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../i18n/index.dart';
import 'text_edit_logic.dart';

/// 文本编辑页 View
class TextEditView extends GetView<TextEditLogic> {
  const TextEditView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bgColorBg3.color,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            size: 20.w,
            color: AppColor.textColorText9.color,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          controller.args.title,
          style: TextStyle(
            fontSize: 18.sp,
            color: AppColor.textColorText9.color,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        actions: [
          // 保存按钮
          Obx(() {
            final hasText = controller.currentLength.value > 0;
            return TextButton(
              onPressed: controller.save,
              child: Text(
                TranslationKeys.textEditSave.tr,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: hasText
                      ? AppColor.primaryColorPrimary.color
                      : AppColor.textColorText4.color,
                ),
              ),
            );
          }),
        ],
      ),
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // 输入框
            Stack(
              children: [
                TextField(
                  controller: controller.textController,
                  autofocus: true,
                  maxLength: controller.args.maxLength,
                  maxLines: null,
                  decoration: InputDecoration(
                    hintText: controller.args.placeholder,
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: AppColor.textColorText4.color,
                    ),
                    border: InputBorder.none,
                    counterText: '', // 隐藏默认的计数器
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColor.textColorText9.color,
                  ),
                ),
                // 自定义字符计数器（右上角）
                Positioned(
                  right: 0,
                  top: 0,
                  child: Obx(() => Text(
                        '${controller.currentLength.value}/${controller.args.maxLength}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColor.textColorText4.color,
                        ),
                      )),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
