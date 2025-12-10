import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/http/request/app.dart';
import '../core/logger/app_logger.dart';
import '../core/storage/storage_service.dart';
import '../data/models/app_models.dart';

/// 全局 App 配置服务：负责拉取并缓存服务端配置
/// 包括首充弹窗样式、视频、其他客户端开关，保持与 H5 一致
class AppConfigService extends GetxService {
  AppConfigService();

  static AppConfigService get to => Get.find<AppConfigService>();

  final Rxn<AppConfigData> _appConfig = Rxn<AppConfigData>();
  final RxList<String> firstChargeVideos = <String>[].obs;
  final RxBool loading = false.obs;

  /// 是否自动翻译文本消息，默认关闭，由设置页或远端配置控制。
  final RxBool autoTranslateText = false.obs;

  // 使用 late 延迟初始化，避免在测试环境构造服务时立即触发 GetStorage 的平台依赖
  late final StorageService _storage = StorageService();

  AppConfigData? get appConfig => _appConfig.value;

  /// 提供给外部的快捷访问——首充弹窗样式编号。
  int get firstChargePopupStyle => _appConfig.value?.indexPopConfig?.popStyleSelect ?? 0;

  /// 是否加白模式
  bool get hasJiaBai => appConfig?.jiabai ?? true;

  /// 初始化时调用，确保配置至少拉取一次。
  Future<void> init() async {
    // 先加载本地持久化的自动翻译开关，保证启动阶段状态一致
    final bool? saved = _storage.read<bool>(StorageKey.autoTranslateText);
    if (saved != null) {
      autoTranslateText.value = saved;
    }

    await ensureLoaded();
  }

  Future<void> ensureLoaded({bool force = false}) async {
    // 已有缓存且无强制刷新，直接复用
    if (!force && _appConfig.value != null) return;
    if (loading.value) {
      await loading.stream.firstWhere((value) => value == false);
      return;
    }
    await _loadConfig();
  }

  Future<void> refresh() async {
    await _loadConfig(force: true);
  }

  /// 更新自动翻译开关。
  void setAutoTranslateText(bool enabled) {
    if (autoTranslateText.value == enabled) return;
    autoTranslateText.value = enabled;
    _storage.write(StorageKey.autoTranslateText, enabled);
  }

  Future<void> _loadConfig({bool force = false}) async {
    if (!force && loading.value) return;
    loading.value = true;
    try {
      final AppConfigData data = await AppRequest.getAppConfig();
      _appConfig.value = data;
      firstChargeVideos.assignAll(data.rechargeVideo ?? const []);
    } catch (e, s) {
      appLogger.logger.e(
        '获取 APP 配置失败',
        error: e,
        stackTrace: s,
      );
    } finally {
      loading.value = false;
    }
  }

  // Future<void> initJiaBia() async {
  //   final loginConfig = await fetchLoginConfigWithRetry();
  //   hasJiaBai.value = loginConfig.jiabai;
  // }
  //
  // Future<LoginConfig> fetchLoginConfigWithRetry() async {
  //   while (true) {
  //     try {
  //       return await AppRequest.getLoginConfig();
  //     } catch (e, s) {
  //       // 获取登录配置失败，立即重试
  //     }
  //   }
  // }
}
