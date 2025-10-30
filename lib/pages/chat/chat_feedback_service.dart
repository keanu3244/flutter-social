import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

/// 聊天模块中统一的 UI 反馈接口。
///
/// 抽象化后，业务逻辑不直接依赖具体弹窗实现，方便测试与未来替换。
abstract class ChatFeedbackService {
  /// 显示短消息提示。
  void showToast(String message);

  /// 显示加载提示，可选自定义文案。
  void showLoading({String? message});

  /// 关闭当前加载提示。
  void dismissLoading();
}

/// 基于 `flutter_smart_dialog` 的默认反馈实现。
class SmartDialogFeedbackService implements ChatFeedbackService {
  const SmartDialogFeedbackService();

  @override
  void dismissLoading() {
    SmartDialog.dismiss(status: SmartStatus.loading);
  }

  @override
  void showLoading({String? message}) {
    if (message != null && message.isNotEmpty) {
      SmartDialog.showLoading(msg: message);
    } else {
      SmartDialog.showLoading();
    }
  }

  @override
  void showToast(String message) {
    if (message.isEmpty) return;
    final AppLifecycleState? state = WidgetsBinding.instance.lifecycleState;
    if (state != null && state != AppLifecycleState.resumed) {
      return;
    }
    SmartDialog.showToast(
      message,
      displayType: SmartToastType.onlyRefresh,
      debounce: true,
    );
  }
}
