import 'dart:async';

import 'package:get/get.dart';

import '../data/local/database/app_database.dart';
import '../data/local/database/app_database_service.dart';
import '../data/local/database/im_local_data_source.dart';
import '../data/local/database/translation_cache_local_data_source.dart';
import '../data/remote/im_remote_data_source.dart';
import '../data/repository/coin_store_repository.dart';
import '../data/repository/im_repository.dart';
import '../features/call/service/call_service.dart';
import '../features/first_charge/first_charge_feature.dart';
import '../features/pip/call_overlay_controller.dart';
import '../features/pip/pip_service.dart';
import '../features/pip/runtime/pip_controller.dart';
import '../i18n/translation_service.dart';
import '../pages/chat/chat_navigator_impl.dart';
import '../services/app_config_service.dart';
import '../services/apps_flyer_service.dart';
import '../services/event_bus_service.dart';
import '../services/first_charge_video_service.dart';
import '../services/gift_notify_service.dart';
import '../services/goods_service.dart';
import '../services/heartbeat_service.dart';
import '../services/im_facade.dart';
import '../services/im_service.dart';
import '../services/login_notify_service.dart';
import '../services/long_link_service.dart';
import '../services/message_notify_service.dart';
import '../services/navigation/chat_navigator.dart';
// TODO: 暂时禁用推送服务
// import '../services/push_notification_service.dart';
import '../services/robot_call_timer_service.dart';
import '../services/route_visibility_service.dart';
import '../services/tracking_service.dart';
import '../services/user_service.dart';

class InitialBinding extends Bindings {
  /// 手动初始化所有依赖，可在 runApp 前调用
  static Future<void> init() async {
    await _registerDependencies();
  }

  static Future<void> _registerDependencies() async {
    // 注入全局服务，使用permanent保持常驻
    Get.put<TranslationService>(TranslationService(), permanent: true);
    Get.put<EventBusService>(EventBusService(), permanent: true);
    Get.put<UserService>(UserService(), permanent: true);
    Get.put<HeartbeatService>(HeartbeatService(), permanent: true);

    // 初始化埋点服务（需在 DeviceInfoUtils 初始化之后）
    initTrackingServices();

    // 先注册登录事件处理与通话服务（通话服务需抢在长连前订阅事件）
    Get.put<LoginNotifyService>(LoginNotifyService(), permanent: true);
    Get.put<CallService>(CallService(), permanent: true);
    Get.put<LongLinkService>(LongLinkService(), permanent: true);

    final AppConfigService appConfigService = Get.put<AppConfigService>(
      AppConfigService(),
      permanent: true,
    );
    await appConfigService.init();

    final AppDatabaseService appDatabaseService = Get.put<AppDatabaseService>(
      AppDatabaseService(),
      permanent: true,
    );
    final AppDatabase appDatabase = appDatabaseService.database;
    final ImLocalDataSource imLocal = ImLocalDataSource(appDatabase);
    const ImRemoteDataSource imRemote = ImRemoteDataSource();
    final ImRepository imRepository = ImRepository(
      database: appDatabase,
      local: imLocal,
      remote: imRemote,
      userService: UserService.to,
    );

    // 翻译缓存（通话公屏用）
    Get.lazyPut<TranslationCacheLocalDataSource>(
      () => TranslationCacheLocalDataSource(appDatabase, maxEntries: 1000),
      fenix: true,
    );

    Get.put<AppDatabase>(appDatabase, permanent: true);
    Get.put<ImLocalDataSource>(imLocal, permanent: true);
    Get.put<ImRemoteDataSource>(imRemote, permanent: true);
    Get.put<ImRepository>(imRepository, permanent: true);
    Get.put<ImFacade>(ImFacade(repository: imRepository), permanent: true);
    Get.put<ImService>(ImService(), permanent: true);
    // 聊天导航接口，供 GiftNotifyService 等服务使用
    Get.put<ChatNavigator>(ChatNavigatorImpl(), permanent: true);
    Get.put<GiftNotifyService>(GiftNotifyService(), permanent: true);
    Get.put<MessageNotifyService>(MessageNotifyService(), permanent: true);
    Get.put<FirstChargeVideoService>(
      FirstChargeVideoService(),
      permanent: true,
    );
    final CoinStoreRepository repository = CoinStoreRepository();
    final FirstChargeFeature firstChargeFeature = Get.put<FirstChargeFeature>(
      FirstChargeFeature(repository: repository),
      permanent: true,
    );
    final GoodsService goodsService = Get.put<GoodsService>(
      GoodsService(
        repository: repository,
        firstChargeFeature: firstChargeFeature,
      ),
      permanent: true,
    );
    // 启动阶段拉取金币商店相关数据
    // 延迟执行，确保 SmartDialog 初始化完成后再调用（避免 toast 队列残留问题）
    Future.delayed(const Duration(milliseconds: 500), () {
      goodsService.bootstrap();
    });
    // TODO: 暂时禁用推送服务
    // Get.put<PushNotificationService>(
    //   PushNotificationService(),
    //   permanent: true,
    // );
    // AppsFlyer 归因与深链服务
    Get.put<AppsFlyerService>(AppsFlyerService(), permanent: true);
    // 路由可见性服务：用于感知 Home 是否在栈顶，便于各页面按可见性启停轮询/动画等
    Get.put<RouteVisibilityService>(RouteVisibilityService(), permanent: true);
    // 应用内画中画服务
    Get.put<CallPipService>(CallPipService(), permanent: true);
    Get.put<InAppPipController>(InAppPipController(), permanent: true);
    // 通话 UI 全局浮层控制器
    Get.put<CallUiOverlayController>(
      CallUiOverlayController(),
      permanent: true,
    );
    // 机器人呼入定时器服务（需在 CallService 和 RouteVisibilityService 之后注册）
    Get.put<RobotCallTimerService>(RobotCallTimerService(), permanent: true);
    // 通话服务已在长连之前注册，避免错过早到事件
  }

  @override
  void dependencies() {
    unawaited(_registerDependencies());
  }
}
