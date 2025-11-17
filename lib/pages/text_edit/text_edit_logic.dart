import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 文本编辑页参数
class TextEditArguments {
  /// 页面标题
  final String title;

  /// 输入框占位符
  final String placeholder;

  /// 初始文本
  final String initialText;

  /// 最大字符长度
  final int maxLength;

  const TextEditArguments({
    required this.title,
    required this.placeholder,
    this.initialText = '',
    this.maxLength = 30,
  });
}

/// 文本编辑页 Logic
class TextEditLogic extends GetxController {
  late final TextEditArguments args;
  late final TextEditingController textController;
  final RxInt currentLength = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // 从路由参数中获取配置
    args = Get.arguments as TextEditArguments;
    textController = TextEditingController(text: args.initialText);
    currentLength.value = args.initialText.length;

    // 监听文本变化
    textController.addListener(_onTextChanged);
  }

  @override
  void onClose() {
    textController.removeListener(_onTextChanged);
    textController.dispose();
    super.onClose();
  }

  void _onTextChanged() {
    currentLength.value = textController.text.length;
  }

  /// 保存并返回
  void save() {
    final text = textController.text.trim();
    Get.back(result: text);
  }
}
