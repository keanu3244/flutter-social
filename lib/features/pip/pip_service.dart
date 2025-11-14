import 'package:get/get.dart';

import 'runtime/pip_controller.dart';

/// 全局 PIP（应用内画中画）服务
/// - 仅负责通话小窗形态的开/关，不再主动驱动路由导航
class CallPipService extends GetxService {
  static CallPipService get to => Get.find<CallPipService>();

  /// 当前是否处于小窗模式
  final RxBool isActive = false.obs;

  /// 记录进入小窗前的页面信息（仅保留为埋点/调试占位，不参与导航决策）
  void markLastNonCallRoute(String? route, {dynamic arguments}) {
    // 新版本不再依赖该信息做路由跳转，调用方如需记录可在此补充埋点。
  }

  /// 开启应用内 PIP 小窗，仅切换通话浮层形态，不改变底层路由栈。
  void present() {
    isActive.value = true;
    try {
      InAppPipController.to.present();
    } catch (_) {}
  }

  /// 关闭小窗但不额外处理动画状态（供通话结束时调用）。
  void dismiss() {
    isActive.value = false;
    try {
      InAppPipController.to.stopFloating();
    } catch (_) {}
  }

  /// 主动停止小窗并复位一次“展开到全屏”动画标记。
  void stopFloating() {
    isActive.value = false;
    try {
      final ctrl = InAppPipController.to;
      ctrl.stopFloating();
      // 在小窗被移除后再复位“展开到全屏”标记，避免回弹到小窗尺寸
      Future.microtask(() => ctrl.finishExpandToFull());
    } catch (_) {}
  }
}
