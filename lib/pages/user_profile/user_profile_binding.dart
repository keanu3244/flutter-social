import 'package:get/get.dart';

import 'user_profile_logic.dart';
import 'user_profile_route.dart';

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    // 为可重复打开的资料页创建带 tag 的独立 Logic 实例
    final dynamic args = Get.arguments;
    final UserProfileArguments parsed = switch (args) {
      UserProfileArguments value => value,
      Map<dynamic, dynamic> map => UserProfileArguments.fromMap(map),
      _ => throw ArgumentError(
        'UserProfile requires a uid parameter to instantiate logic.',
      ),
    };

    final String tag = parsed.uid.toString();
    Get.put<UserProfileLogic>(UserProfileLogic(parsed), tag: tag);
  }
}
