import 'package:get/get.dart';
import '../i18n/translation_service.dart';
import '../services/long_link_service.dart';
import '../services/user_service.dart';
import '../services/im_service.dart';
import '../services/event_bus_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // 注入全局服务，使用permanent保持常驻
    Get.put<TranslationService>(TranslationService(), permanent: true);
    Get.put<EventBusService>(EventBusService(), permanent: true);
    Get.put<UserService>(UserService(), permanent: true);
    Get.put<LongLinkService>(LongLinkService(), permanent: true);
    Get.put<ImService>(ImService(), permanent: true);
  }
}
