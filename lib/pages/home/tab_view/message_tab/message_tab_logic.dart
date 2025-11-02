import 'package:get/get.dart';
import '../../../../services/im_service.dart';
import '../../../../services/user_service.dart';
import '../../../../core/logger/app_logger.dart';

class MessageTabLogic extends GetxController {
  final ImService _im = ImService.to;

  /// 首次进入时尝试拉取（若已登录且本地为空）
  Future<void> ensureInit() async {
    try {
      if (Get.find<UserService>().isLoggedIn &&
          _im.conversations.isEmpty &&
          !_im.isFetchingConversations.value) {
        await Future.wait([
          _im.refreshConversations(),
          _im.refreshTotalUnread(),
        ]);
      }
    } catch (e) {
      appLogger.w('MessageTab ensureInit failed: $e');
    }
  }
}
