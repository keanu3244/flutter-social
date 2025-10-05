import 'package:get/get.dart';
import '../../../../services/im_service.dart';
import '../../../../services/user_service.dart';
import '../../../../core/logger/app_logger.dart';

class tgsmU3BtsgJ extends GetxController {
  final tLrLRscOpOq6 _fTa2rrijj4 = tLrLRscOpOq6.to;

  /// 首次进入时尝试拉取（若已登录且本地为空）
  Future<void> ensureInit() async {
    try {
      if (Get.find<tBx8KGbOZXjG>().isLoggedIn &&
          _fTa2rrijj4.conversations.isEmpty &&
          !_fTa2rrijj4.isFetchingConversations.value) {
        await Future.wait([
          _fTa2rrijj4.refreshConversations(),
          _fTa2rrijj4.refreshTotalUnread(),
        ]);
      }
    } catch (e) {
      vqdF1kc30Sokb.w('MessageTab ensureInit failed: $e');
    }
  }
}
