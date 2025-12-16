import 'package:get/get.dart';

import '../../../../constants/storage_keys.dart';
import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/recommend.dart';
import '../../../../core/storage/storage_service.dart';
import '../../../../data/models/link_models.dart' show CallFrom;
import '../../../../data/models/recommend_models.dart';

/// 视频 Tab 主逻辑控制器
///
/// 职责：
/// - 获取首页标签配置（支持缓存）
/// - 管理 Tab 切换状态
/// - 懒加载 Tab 内容
class VideoTabLogic extends GetxController {
  /// 当前选中的 Tab 索引
  final RxInt currentTabIndex = 0.obs;

  /// Tab 配置列表
  final RxList<HomeTabConfig> tabs = <HomeTabConfig>[].obs;

  /// 是否正在加载 Tab 配置
  final RxBool loadingTabs = true.obs;

  /// 已加载过的 Tab 索引（懒加载优化）
  final RxSet<int> loadedTabs = <int>{}.obs;

  /// 本地存储
  final StorageService _storage = StorageService();

  /// 标记 Tab 已加载
  void markTabLoaded(int index) {
    loadedTabs.add(index);
  }

  /// 检查 Tab 是否已加载
  bool isTabLoaded(int index) => loadedTabs.contains(index);

  /// 切换 Tab
  void switchTab(int index) {
    if (index < 0 || index >= tabs.length) return;
    currentTabIndex.value = index;
    markTabLoaded(index);
  }

  /// 加载 Tab 配置（优先读缓存，再请求接口）
  Future<void> loadTabs() async {
    loadingTabs.value = true;
    try {
      // 1. 尝试读取缓存
      await _loadTabsFromCache();

      // 2. 请求最新配置
      final response = await RecommendRequest.indexTag();
      final List<HomeTabConfig> newTabs = response.tagList
          .map((item) => item.toConfig())
          .where((config) => config.label.isNotEmpty)
          .toList();

      if (newTabs.isNotEmpty) {
        tabs.assignAll(newTabs);
        // 保存到缓存
        await _saveTabsToCache(response);
      }

      // 确保至少有一个 Tab
      if (tabs.isEmpty) {
        tabs.add(const HomeTabConfig(
          label: 'All',
          area: 0,
          callFrom: CallFrom.homeAll,
        ));
      }

      // 标记第一个 Tab 为已加载
      markTabLoaded(0);
    } catch (e, s) {
      appLogger.logger.e(
        'Load index tags failed: $e',
        error: e,
        stackTrace: s,
      );
      // 兜底：至少显示一个默认 Tab
      if (tabs.isEmpty) {
        tabs.add(const HomeTabConfig(
          label: 'All',
          area: 0,
          callFrom: CallFrom.homeAll,
        ));
        markTabLoaded(0);
      }
    } finally {
      loadingTabs.value = false;
    }
  }

  /// 从缓存读取 Tab 配置
  Future<void> _loadTabsFromCache() async {
    try {
      final Map<String, dynamic>? cached =
          _storage.read<Map<String, dynamic>>(StorageKey.homeIndexTagCache);
      if (cached == null) return;

      // 校验语言环境
      final String? cachedLocale = cached['locale'] as String?;
      final String currentLocale = Get.locale?.languageCode ?? 'en';
      if (cachedLocale != currentLocale) {
        // 语言不匹配，忽略缓存
        return;
      }

      final Map<String, dynamic>? data =
          cached['data'] as Map<String, dynamic>?;
      if (data == null) return;

      final response = GetIndexTagResponse.fromJson(data);
      final List<HomeTabConfig> cachedTabs = response.tagList
          .map((item) => item.toConfig())
          .where((config) => config.label.isNotEmpty)
          .toList();

      if (cachedTabs.isNotEmpty) {
        tabs.assignAll(cachedTabs);
      }
    } catch (e, s) {
      appLogger.logger.w(
        'Load tab cache failed: $e',
        error: e,
        stackTrace: s,
      );
    }
  }

  /// 保存 Tab 配置到缓存
  Future<void> _saveTabsToCache(GetIndexTagResponse response) async {
    try {
      final String currentLocale = Get.locale?.languageCode ?? 'en';
      final Map<String, dynamic> cacheData = {
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'locale': currentLocale,
        'data': response.toJson(),
      };
      await _storage.write(StorageKey.homeIndexTagCache, cacheData);
    } catch (e, s) {
      appLogger.logger.w(
        'Save tab cache failed: $e',
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadTabs();
  }
}
