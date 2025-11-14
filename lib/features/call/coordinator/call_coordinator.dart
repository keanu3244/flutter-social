import 'package:get/get.dart';

// import '../../../routes/app_routes.dart';
import '../../pip/pip_service.dart';
import '../../pip/call_overlay_controller.dart';
import '../../../services/route_visibility_service.dart';
// 保持常规路由行为；全局 PIP 宿主确保小窗不受影响
import '../domain/call_session.dart';
import '../../../pages/call/call_incall_logic.dart';
// import '../../../routes/app_routes.dart';

/// 负责通话相关页面的编排与收口，确保同一时刻只有一个通话相关页面在栈顶。
class CallCoordinator {
  static final CallCoordinator to = CallCoordinator._();
  CallCoordinator._();

  /// 打开呼叫页（响铃/来电）
  Future<void> openRinging(CallSession session) async {
    // 去重：若已在呼叫或通话页面，避免重复跳转
    if (_isInCallStacks()) return;
    // 记录进入通话前的路由，供进入 PIP 时作为 below 页面
    if (Get.isRegistered<RouteVisibilityService>()) {
      final vis = RouteVisibilityService.to;
      // currentRoute 即进入呼叫前的路由
      if (Get.isRegistered<CallPipService>()) {
        CallPipService.to.markLastNonCallRoute(
          vis.currentRoute,
          arguments: Get.arguments,
        );
      }
    }
    // 改为全局浮层展示，不影响底层路由
    CallUiOverlayController.to.showRinging();
  }

  /// 进入通话页
  Future<void> openInCall(CallSession session) async {
    // 若小窗已激活：避免切换底页为通话页，但需要确保通话逻辑已创建
    if (Get.isRegistered<CallPipService>() &&
        CallPipService.to.isActive.value) {
      // 仅注册逻辑（引擎初始化等不依赖页面 UI）
      if (!Get.isRegistered<CallInCallLogic>()) {
        try {
          Get.put<CallInCallLogic>(CallInCallLogic(), permanent: true);
        } catch (_) {}
      }
      // 在小窗模式下：提示“返回全屏”应呈现的状态为连接中/通话
      CallUiOverlayController.to.setFullStateHint(
        CallUiOverlayState.connecting,
      );
      return;
    }
    // 无小窗：全屏通话浮层
    CallUiOverlayController.to.showInCallFull();
  }

  /// 关闭所有通话相关页面
  void closeAll() {
    // 仅关闭浮层，不动业务路由
    CallUiOverlayController.to.hide();
    // 关闭小窗（如有）
    try {
      CallPipService.to.stopFloating();
    } catch (_) {}
    // 若历史上仍存在基于路由的通话页，安全关闭之
    const callRoutes = <String>{'/call_ringing', '/call_in_call'};
    int guard = 0;
    while (callRoutes.contains(Get.currentRoute) &&
        Get.key.currentState?.canPop() == true &&
        guard++ < 5) {
      Get.back<void>();
    }
  }

  bool _isInCallStacks() {
    // 全局浮层模式下不再依赖路由栈
    return CallUiOverlayController.to.isVisible;
  }
}
