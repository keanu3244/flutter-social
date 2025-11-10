import 'package:get/get.dart';

import '../routes/app_routes.dart';

/// 路由可见性服务
/// - 通过 GetX 的 routingCallback 注入当前顶层路由名
/// - 提供是否 Home 在栈顶的便捷判断，供页面/逻辑感知可见性
class RouteVisibilityService extends GetxService {
  static RouteVisibilityService get to =>
      Get.isRegistered<RouteVisibilityService>()
          ? Get.find<RouteVisibilityService>()
          : Get.put(RouteVisibilityService(), permanent: true);

  /// 顶层路由名称（GetX 路径）
  final RxString currentRouteRx = ''.obs;
  final RxString lastNonCallRouteRx = ''.obs;
  dynamic lastNonCallArguments;

  String get currentRoute => currentRouteRx.value;
  bool get isHomeOnTop => currentRoute == AppRoute.home.path;

  /// GetMaterialApp.routingCallback 回调入口
  void onRouteChanged(String? route) {
    final String r = route ?? '';
    // 进入通话相关路由前，记录“上一页”作为 PIP 的默认 below
    if (r == AppRoute.callRinging.path ||
        r == AppRoute.callInCall.path ||
        r == AppRoute.videoCall.path) {
      // 仅当当前记录不是通话页时更新
      if (currentRouteRx.value.isNotEmpty &&
          currentRouteRx.value != AppRoute.callRinging.path &&
          currentRouteRx.value != AppRoute.callInCall.path &&
          currentRouteRx.value != AppRoute.videoCall.path) {
        lastNonCallRouteRx.value = currentRouteRx.value;
        // Get.arguments 只能在路由时刻读取，保存一份弱引用
        try {
          lastNonCallArguments = Get.arguments;
        } catch (_) {}
      }
    }
    currentRouteRx.value = r;
  }
}
