import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../pages/home/home_logic.dart';
import 'runtime/pip_controller.dart';

/// 全局 PIP（应用内画中画）服务
/// - 维护 PIPView 的 GlobalKey，便于跨层调用 presentBelow/dismiss
/// - 记录“进入 PIP 前”的非通话路由，作为默认 below 页面
class CallPipService extends GetxService {
  static CallPipService get to => Get.find<CallPipService>();

  final RxBool isActive = false.obs;

  // 最近一次进入通话前的非通话路由（仅用于默认选择 below，非强依赖）
  String? _lastNonCallRoute; // ignore: unused_field
  dynamic _lastArguments; // ignore: unused_field

  void markLastNonCallRoute(String? route, {dynamic arguments}) {
    if (route == null || route.isEmpty) return;
    if (route == AppRoute.callRinging.path ||
        route == AppRoute.callInCall.path ||
        route == AppRoute.videoCall.path) {
      return;
    }
    _lastNonCallRoute = route;
    _lastArguments = arguments;
  }

  /// 切换 PIP并把底页导航回进入通话前的页面（以 push 方式，保留通话路由）
  void present() {
    isActive.value = true;
    // 同步自研控制器（不指定 below，默认使用全局路由树）
    try { InAppPipController.to.present(); } catch (_) {}
    final String route = _lastNonCallRoute ?? AppRoute.home.path;
    if (Get.currentRoute == route) return;
    if (route == AppRoute.chat.path) {
      AppRoute.chat.toNamed(arguments: _lastArguments, preventDuplicates: false);
    } else if (route == AppRoute.home.path) {
      // 避免重复压入 Home 导致 PageController 复用异常
      if (!Get.isRegistered<HomeLogic>()) {
        AppRoute.home.toNamed(preventDuplicates: false);
      }
    } else {
      Get.toNamed(route, arguments: _lastArguments, preventDuplicates: false);
    }
  }
  void dismiss() {
    isActive.value = false;
    try { InAppPipController.to.stopFloating(); } catch (_) {}
  }
  void stopFloating() {
    isActive.value = false;
    try {
      final ctrl = InAppPipController.to;
      ctrl.stopFloating();
      // 在小窗被移除后再复位“展开到全屏”标记，避免回弹到小窗尺寸
      Future.microtask(() => ctrl.finishExpandToFull());
    } catch (_) {}
  }

  // 全局宿主使用当前路由树作为 below，因此无需构造默认 below。
}
