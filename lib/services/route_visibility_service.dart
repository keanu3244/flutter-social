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

  String get currentRoute => currentRouteRx.value;
  bool get isHomeOnTop => currentRoute == AppRoute.home.path;

  /// GetMaterialApp.routingCallback 回调入口
  void onRouteChanged(String? route) {
    currentRouteRx.value = route ?? '';
  }
}

