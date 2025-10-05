import 'package:get/get.dart';
import '../../../../services/im_service.dart';
import '../../../../services/user_service.dart';
import '../../../../core/logger/app_logger.dart';

class tbGrUxol9bQ extends GetxController {
  final twkcqicHgzGk _fATKvjb8hdbb = twkcqicHgzGk.to;

  /// 首次进入时尝试拉取（若已登录且本地为空）
  Future<void> ensureInit() async {
    try {
      if (Get.find<tGzFj3bvSc8k>().isLoggedIn &&
          _fATKvjb8hdbb.conversations.isEmpty &&
          !_fATKvjb8hdbb.isFetchingConversations.value) {
        await Future.wait([
          _fATKvjb8hdbb.refreshConversations(),
          _fATKvjb8hdbb.refreshTotalUnread(),
        ]);
      }
    } catch (e) {
      vSHuVqccsSzm.w('MessageTab ensureInit failed: $e');
    }
  }
}
