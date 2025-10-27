import 'package:get/get.dart';

import 'user_profile_logic.dart';
import 'user_profile_route.dart';

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    // 为可重复打开的资料页创建带 tag 的独立 Logic 实例
    final dynamic args = Get.arguments;
    if (args is! UserProfileArguments) {
      throw ArgumentError(
        'UserProfile requires UserProfileArguments. Received: ${args.runtimeType}',
      );
    }

    final String tag = args.uid.toString();
    Get.put<UserProfileLogic>(UserProfileLogic(args), tag: tag);
  }
}
