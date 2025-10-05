import 'package:get/get.dart';
import '../../../../services/im_service.dart';
import '../../../../services/user_service.dart';
import '../../../../core/logger/app_logger.dart';

class tYNtdLZDCIj extends GetxController {
  final tW7wmzbIf5vu _fbUTfSYflShb = tW7wmzbIf5vu.to;

  /// 首次进入时尝试拉取（若已登录且本地为空）
  Future<void> ensureInit() async {
    try {
      if (Get.find<tL4btwbgMsml>().isLoggedIn &&
          _fbUTfSYflShb.conversations.isEmpty &&
          !_fbUTfSYflShb.isFetchingConversations.value) {
        await Future.wait([
          _fbUTfSYflShb.refreshConversations(),
          _fbUTfSYflShb.refreshTotalUnread(),
        ]);
      }
    } catch (e) {
      vv2M49bh76Ol.w('MessageTab ensureInit failed: $e');
    }
  }
}
