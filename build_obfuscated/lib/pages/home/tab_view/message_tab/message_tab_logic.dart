import 'package:get/get.dart';
import '../../../../services/im_service.dart';
import '../../../../services/user_service.dart';
import '../../../../core/logger/app_logger.dart';

class tR9qHtPDaQL extends GetxController {
  final tDblo4bvGYJib _fNUJMmW6n8s = tDblo4bvGYJib.to;

  /// 首次进入时尝试拉取（若已登录且本地为空）
  Future<void> ensureInit() async {
    try {
      if (Get.find<tbut8icXHKmL>().isLoggedIn &&
          _fNUJMmW6n8s.conversations.isEmpty &&
          !_fNUJMmW6n8s.isFetchingConversations.value) {
        await Future.wait([
          _fNUJMmW6n8s.refreshConversations(),
          _fNUJMmW6n8s.refreshTotalUnread(),
        ]);
      }
    } catch (e) {
      vnjXehcyxKuH.w('MessageTab ensureInit failed: $e');
    }
  }
}
