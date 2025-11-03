import 'dart:async';

import 'package:get/get.dart';
import '../i18n/translation_service.dart';
import '../services/long_link_service.dart';
import '../services/user_service.dart';
import '../services/im_service.dart';
import '../services/event_bus_service.dart';
import '../services/app_config_service.dart';
import '../services/goods_service.dart';
import '../services/first_charge_video_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // 注入全局服务，使用permanent保持常驻
    Get.put<TranslationService>(TranslationService(), permanent: true);
    Get.put<EventBusService>(EventBusService(), permanent: true);
    Get.put<UserService>(UserService(), permanent: true);
    Get.put<LongLinkService>(LongLinkService(), permanent: true);
    Get.put<ImService>(ImService(), permanent: true);
    final AppConfigService appConfigService = Get.put<AppConfigService>(
      AppConfigService(),
      permanent: true,
    );
    unawaited(appConfigService.init());
    Get.put<FirstChargeVideoService>(
      FirstChargeVideoService(),
      permanent: true,
    );
    final GoodsService goodsService = Get.put<GoodsService>(
      GoodsService(),
      permanent: true,
    );
    // 启动阶段拉取金币商店相关数据
    unawaited(goodsService.bootstrap());
  }
}
