import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

import 'user_profile_logic.dart';

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    // 为可重复打开的资料页创建带 tag 的独立 Logic 实例
    final args = Get.arguments;
    String tag;
    if (args is Map) {
      final dynamic uid = args['uid'];
      // 优先使用 uid 作为 tag，保证同一用户页面共用同一个 Logic
      if (uid != null) {
        tag = uid.toString();
      } else {
        tag = (args['tag'] != null) ? args['tag'].toString() : UniqueKey().toString();
      }
      // 回写 tag 供页面读取
      args['tag'] = tag;
    } else {
      tag = UniqueKey().toString();
    }
    Get.put<UserProfileLogic>(UserProfileLogic(), tag: tag);
  }
}
