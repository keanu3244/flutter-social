import 'package:get/get.dart';
import '../../../../services/im_service.dart';
import '../../../../services/user_service.dart';
import '../../../../core/logger/app_logger.dart';

class tl1hkVrVhyg extends GetxController {
  final tZDbEobVy2Cc _f59xBEn8BtN = tZDbEobVy2Cc.to;

  /// 首次进入时尝试拉取（若已登录且本地为空）
  Future<void> ensureInit() async {
    try {
      if (Get.find<tM1PembQ6SFA>().isLoggedIn &&
          _f59xBEn8BtN.conversations.isEmpty &&
          !_f59xBEn8BtN.isFetchingConversations.value) {
        await Future.wait([
          _f59xBEn8BtN.refreshConversations(),
          _f59xBEn8BtN.refreshTotalUnread(),
        ]);
      }
    } catch (e) {
      vQN4V4bC0alI.w('MessageTab ensureInit failed: $e');
    }
  }
}
