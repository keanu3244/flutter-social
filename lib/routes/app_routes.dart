import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

/// 路由的集中枚举定义，使用字符串值作为路径
enum AppRoute<T> {
  splash('/splash'),
  login('/login'),
  phoneLogin('/phone_login'),
  home('/home'),
  chat('/chat'),
  userProfile('/user_profile'),
  profileEdit('/profile_edit'),
  textEdit('/text_edit'),
  callRinging('/call_ringing'),
  callInCall('/call_in_call'),
  coinStore('/coin_store'),
  settings('/settings'),
  language('/language'),
  aboutUs('/about_us'),
  h5web('/h5web'),
  gameWeb('/game_web'),
  firstChargeRule('/first_charge_rule');

  const AppRoute(this.path);

  /// 对应的 GetX 路径字符串
  final String path;

  /// 附带查询参数生成完整路径
  String withParameters(Map<String, String> parameters) {
    if (parameters.isEmpty) return path;
    return Uri(path: path, queryParameters: parameters).toString();
  }
}

extension AppRouteNavigation on AppRoute {
  Future<T?>? toNamed<T>({
    dynamic arguments,
    int? id,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
  }) {
    return Get.toNamed<T>(
      path,
      arguments: arguments,
      id: id,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
    );
  }

  Future<T?>? offNamed<T>({
    dynamic arguments,
    int? id,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
  }) {
    return Get.offNamed<T>(
      path,
      arguments: arguments,
      id: id,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
    );
  }

  Future<T?>? offAllNamed<T>({
    dynamic arguments,
    int? id,
    Map<String, String>? parameters,
  }) {
    return Get.offAllNamed<T>(
      path,
      arguments: arguments,
      id: id,
      parameters: parameters,
    );
  }

  Future<T?>? offAndToNamed<T>({
    dynamic arguments,
    int? id,
    dynamic result,
    Map<String, String>? parameters,
  }) {
    return Get.offAndToNamed<T>(
      path,
      arguments: arguments,
      id: id,
      result: result,
      parameters: parameters,
    );
  }

  Future<T?>? offNamedUntil<T>(
    RoutePredicate predicate, {
    int? id,
    dynamic arguments,
    Map<String, String>? parameters,
  }) {
    return Get.offNamedUntil<T>(
      path,
      predicate,
      id: id,
      arguments: arguments,
      parameters: parameters,
    );
  }
}
