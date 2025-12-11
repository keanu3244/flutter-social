import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

/// Toast 工具类
///
/// 封装 SmartDialog.showToast，解决以下问题：
/// 1. 确保在 Flutter 框架初始化后再显示 toast
/// 2. 使用 SmartToastType.last 模式，避免 toast 队列残留问题
/// 3. 统一 toast 样式和行为
class ToastUtil {
  ToastUtil._();

  /// 显示普通 toast
  ///
  /// [msg] toast 消息内容
  /// [displayTime] 显示时长，默认 2 秒
  /// [alignment] 显示位置，默认底部居中
  static void show(
    String msg, {
    Duration displayTime = const Duration(milliseconds: 2000),
    Alignment alignment = Alignment.bottomCenter,
  }) {
    _showToast(
      msg,
      displayTime: displayTime,
      alignment: alignment,
    );
  }

  /// 即时显示 toast（不经过 addPostFrameCallback）
  ///
  /// 用于需要立即响应的场景，如通话状态检查等。
  static void showImmediate(
    String msg, {
    Duration displayTime = const Duration(milliseconds: 2000),
    Alignment alignment = Alignment.bottomCenter,
  }) {
    SmartDialog.showToast(
      msg,
      displayTime: displayTime,
      alignment: alignment,
      displayType: SmartToastType.normal,
    );
  }

  /// 显示成功 toast
  static void success(String msg) {
    _showToast(msg, alignment: Alignment.center);
  }

  /// 显示错误 toast
  static void error(String msg) {
    _showToast(msg, alignment: Alignment.center);
  }

  /// 显示警告 toast
  static void warning(String msg) {
    _showToast(msg, alignment: Alignment.center);
  }

  /// 内部方法：显示 toast
  static void _showToast(
    String msg, {
    Duration displayTime = const Duration(milliseconds: 2000),
    Alignment alignment = Alignment.bottomCenter,
  }) {
    // 使用 addPostFrameCallback 确保在 Flutter 框架初始化后再显示
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SmartDialog.showToast(
        msg,
        displayTime: displayTime,
        alignment: alignment,
        // 使用 last 模式：新 toast 会顶掉旧的，避免队列残留问题
        displayType: SmartToastType.last,
      );
    });
  }

  /// 关闭所有 toast
  static Future<void> dismiss() async {
    await SmartDialog.dismiss(status: SmartStatus.allToast);
  }
}
