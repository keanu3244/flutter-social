import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../domain/call_session.dart';

/// 负责通话相关页面的编排与收口，确保同一时刻只有一个通话相关页面在栈顶。
class CallCoordinator {
  static final CallCoordinator to = CallCoordinator._();
  CallCoordinator._();

  /// 打开呼叫页（响铃/来电）
  Future<void> openRinging(CallSession session) async {
    // 去重：若已在呼叫或通话页面，避免重复跳转
    if (_isInCallStacks()) return;
    await AppRoute.callRinging.toNamed(arguments: session, preventDuplicates: false);
  }

  /// 进入通话页
  Future<void> openInCall(CallSession session) async {
    // 如果当前就在呼叫页，使用 replace 方式更顺滑
    if (Get.currentRoute == AppRoute.callRinging.path) {
      await AppRoute.callInCall.offAndToNamed(arguments: session);
      return;
    }
    await AppRoute.callInCall.toNamed(arguments: session, preventDuplicates: false);
  }

  /// 关闭所有通话相关页面
  void closeAll() {
    // 精准回退到非通话相关路由
    Get.until((route) {
      final String? name = route.settings.name;
      return name != AppRoute.callRinging.path &&
          name != AppRoute.callInCall.path &&
          name != AppRoute.videoCall.path;
    });
  }

  bool _isInCallStacks() {
    return Get.currentRoute == AppRoute.callRinging.path ||
        Get.currentRoute == AppRoute.callInCall.path ||
        Get.currentRoute == AppRoute.videoCall.path; // 兼容已有视频通话页
  }
}
