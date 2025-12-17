import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../constants/storage_keys.dart';
import '../../../../../core/http/request/anchor.dart';
import '../../../../../core/http/request/online_status.dart';
import '../../../../../core/logger/app_logger.dart';
import '../../../../../core/storage/storage_service.dart';
import '../../../../../data/models/anchor_models.dart';
import '../../../../../data/models/link_models.dart' show CallFrom;
import '../../../../../features/call/domain/call_end_reason.dart';
import '../../../../../services/event_bus_service.dart';
import '../../../../../services/events/call_events.dart';
import '../../../../../services/route_visibility_service.dart';
import '../../../../../services/user_service.dart';
import '../../../home_logic.dart';
import '../video_tab_logic.dart';
import '../video_tab_view.dart';

/// 主播列表逻辑控制器
///
/// 独立的列表管理逻辑，可复用于多个 Tab：
/// - 分页加载推荐主播列表
/// - 可见主播在线状态轮询（30秒周期）
/// - 本地缓存首屏数据（仅 area=0）
/// - 感知 Tab 和路由可见性，按需启停轮询
/// - 支持"可见即刷"的防抖触发
class AnchorListLogic extends GetxController with WidgetsBindingObserver {
  AnchorListLogic({
    required this.area,
    required this.callFrom,
    this.tabIndex = 0,
    this.videoTabLogic,
  });

  /// 分区标识（0=全部，1=亚洲，2=英语等）
  final int area;

  /// 呼叫来源标识（用于埋点和通话）
  final CallFrom callFrom;

  /// 当前 Tab 在父容器中的索引（用于判断激活状态）
  final int tabIndex;

  /// VideoTabLogic 实例（用于监听分区 Tab 切换，可通过构造函数注入或自动查找）
  final VideoTabLogic? videoTabLogic;

  // ==================== 公开状态 ====================

  /// 列表数据源
  final RxList<AnchorItem> anchors = <AnchorItem>[].obs;

  /// 首屏加载状态（用于显示骨架屏）
  final RxBool loadingFirstPage = false.obs;

  /// 在线状态映射（仅更新变化项，触发局部刷新）
  final RxMap<int, StatusClientShow?> statusMap = <int, StatusClientShow?>{}.obs;

  /// 免费视频主播信息映射（key 为 uid）
  final RxMap<int, FreeVideoAnchor> freeVideoMap = <int, FreeVideoAnchor>{}.obs;

  // ==================== 私有状态 ====================

  int _page = 1;
  bool _loading = false;
  Timer? _onlineStatusTimer;
  bool _refreshingOnlineStatus = false;
  final Set<int> _visibleAnchorUids = <int>{};
  final StorageService _storage = StorageService();
  bool _cacheCheckedOnce = false;
  bool _isScrolling = false;
  Timer? _immediateRefreshDebounce;

  StreamSubscription<CallEndedEvent>? _callEndedSubscription;

  Worker? _tabIndexWorker;
  Worker? _videoTabWorker;
  Worker? _routeWorker;
  HomeLogic? _homeLogic;
  VideoTabLogic? _resolvedVideoTabLogic;
  RouteVisibilityService? _routeService;

  static const int _immediateDebounceMs = 250;
  static const Duration _pollingInterval = Duration(seconds: 30);

  // ==================== 公开方法 ====================

  bool get canLoadMore => !_loading;

  /// 下拉刷新
  Future<void> loadData() async {
    await _loadFromCacheIfNeeded();
    if (anchors.isEmpty) loadingFirstPage.value = true;
    try {
      await _loadAnchors(reset: true, saveCacheOnSuccess: true);
    } finally {
      loadingFirstPage.value = false;
    }
  }

  /// 上拉加载
  Future<void> loadMore() => _loadAnchors(reset: false);

  /// 更新主播可见性（由卡片生命周期调用）
  void updateAnchorVisibility(int uid, bool visible) {
    if (uid <= 0 || isClosed) return;
    if (visible) {
      _visibleAnchorUids.add(uid);
    } else {
      _visibleAnchorUids.remove(uid);
    }
    if (!_isScrolling) {
      _scheduleImmediateRefresh();
    }
  }

  /// 设置滚动状态
  void setScrolling(bool scrolling) {
    if (_isScrolling == scrolling) return;
    _isScrolling = scrolling;
    if (!_isScrolling) {
      _scheduleImmediateRefresh();
    } else {
      _immediateRefreshDebounce?.cancel();
      _immediateRefreshDebounce = null;
    }
  }

  /// 查询指定 UID 的在线状态
  StatusClientShow? statusFor(int uid) => statusMap[uid];

  // ==================== 私有方法 ====================

  Future<void> _loadAnchors({
    required bool reset,
    bool saveCacheOnSuccess = false,
  }) async {
    if (_loading) return;
    _loading = true;
    final int originPage = _page;
    final int requestPage = reset ? 1 : originPage + 1;
    try {
      final data = await AnchorRequest.getRecommendList(
        page: requestPage,
        area: area,
      );
      if (reset) {
        // 刷新时使用合并列表（包含插入用户）
        final mergedItems = data.mergedList;
        if (mergedItems.isEmpty && data.list.isEmpty) return;
        _page = 1;
        anchors.assignAll(mergedItems);
        if (saveCacheOnSuccess && area == 0) {
          // 缓存合并后的列表
          unawaited(_saveRecommendCache(mergedItems));
        }
        // 获取免费视频主播信息
        unawaited(_fetchFreeVideoAnchors(mergedItems.map((e) => e.uid.toInt()).toList()));
      } else {
        // 加载更多时只追加原始列表（插入位置仅针对首屏）
        if (data.list.isEmpty) return;
        _page = requestPage;
        anchors.addAll(data.list);
        // 加载更多时也获取免费视频主播信息
        unawaited(_fetchFreeVideoAnchors(data.list.map((e) => e.uid.toInt()).toList()));
      }
      _cleanVisibleUids();
    } catch (e, s) {
      _page = originPage;
      final action = reset ? 'Refresh' : 'Load more';
      appLogger.logger.e(
        '$action recommend list failed (area=$area): $e',
        error: e,
        stackTrace: s,
      );
    } finally {
      _loading = false;
    }
  }

  Future<void> _loadFromCacheIfNeeded() async {
    // 仅对 area=0（全部）的 Tab 读取缓存
    if (_cacheCheckedOnce || area != 0) return;
    _cacheCheckedOnce = true;
    try {
      final List<dynamic>? raw = _storage.read<List<dynamic>>(StorageKey.homeRecommendListCache);
      if (raw == null || raw.isEmpty) return;
      final List<AnchorItem> cached = raw.whereType<Map>().map((e) => AnchorItem.fromJson(Map<String, dynamic>.from(e))).toList();
      if (cached.isNotEmpty) {
        anchors.assignAll(cached);
        _cleanVisibleUids();
      }
    } catch (e, s) {
      appLogger.logger.w('Load recommend cache failed: $e', error: e, stackTrace: s);
    }
  }

  Future<void> _saveRecommendCache(List<AnchorItem> list) async {
    try {
      final jsonList = list.map((e) => e.toJson()).toList();
      await _storage.write(StorageKey.homeRecommendListCache, jsonList);
    } catch (e, s) {
      appLogger.logger.w('Save recommend cache failed: $e', error: e, stackTrace: s);
    }
  }

  /// 获取免费视频主播信息
  Future<void> _fetchFreeVideoAnchors(List<int> anchorUids) async {
    if (anchorUids.isEmpty) return;
    try {
      final data = await AnchorRequest.getFreeAnchorList(
        anchorList: anchorUids,
        uid: UserService.to.uid,
      );
      // 批量更新 freeVideoMap，避免逐个赋值触发多次 Obx 重建
      final Map<int, FreeVideoAnchor> updates = {};
      for (final entry in data.freeVideoAnchorMap.entries) {
        final int? uid = int.tryParse(entry.key);
        if (uid != null) {
          updates[uid] = entry.value;
        }
      }
      if (updates.isNotEmpty) {
        freeVideoMap.addAll(updates);
      }
    } catch (e, s) {
      appLogger.logger.e('Fetch free video anchors failed: $e', error: e, stackTrace: s);
    }
  }

  /// 刷新免费视频主播信息（通话结束后调用）
  Future<void> refreshFreeVideoAnchors() async {
    final List<int> uids = anchors.map((e) => e.uid.toInt()).where((uid) => uid > 0).toList();
    await _fetchFreeVideoAnchors(uids);
  }

  Future<void> _refreshOnlineStatus() async {
    if (_refreshingOnlineStatus) return;
    final List<int> uids = _visibleAnchorUids.where((uid) => uid > 0).toList();
    if (uids.isEmpty) return;
    _refreshingOnlineStatus = true;
    try {
      final statusList = await OnlineStatusRequest.getStatus(uids: uids);
      for (final item in statusList) {
        final int uid = item.uid;
        final StatusClientShow? newShow = item.clientShow;
        final StatusClientShow? oldShow = statusMap[uid];
        final StatusClientShow? compareOld = oldShow ?? anchors.firstWhereOrNull((e) => e.uid.toInt() == uid)?.clientShow;
        if (_isSameClientShow(compareOld, newShow)) continue;
        statusMap[uid] = newShow;
      }
    } catch (e, s) {
      appLogger.logger.e('Refresh online status failed: $e', error: e, stackTrace: s);
    } finally {
      _refreshingOnlineStatus = false;
    }
  }

  void _startOnlineStatusTimer() {
    _onlineStatusTimer?.cancel();
    _onlineStatusTimer = Timer.periodic(_pollingInterval, (_) {
      _refreshOnlineStatus();
    });
  }

  void _stopOnlineStatusTimer() {
    _onlineStatusTimer?.cancel();
    _onlineStatusTimer = null;
  }

  void _cleanVisibleUids() {
    if (_visibleAnchorUids.isEmpty) return;
    _visibleAnchorUids.retainAll(
      anchors.map((item) => item.uid.toInt()).where((uid) => uid > 0),
    );
  }

  void _scheduleImmediateRefresh() {
    if (!_isTabActive) return;
    _immediateRefreshDebounce?.cancel();
    _immediateRefreshDebounce = Timer(
      const Duration(milliseconds: _immediateDebounceMs),
      () => _refreshOnlineStatus(),
    );
  }

  /// 查找 VideoTabLogic 实例
  /// 优先使用构造函数注入的实例，否则尝试从 GetX 查找
  VideoTabLogic? _findVideoTabLogic() {
    if (videoTabLogic != null) return videoTabLogic;
    if (Get.isRegistered<VideoTabLogic>(tag: VideoTabView.logicTag)) {
      return Get.find<VideoTabLogic>(tag: VideoTabView.logicTag);
    }
    return null;
  }

  bool _isSameClientShow(StatusClientShow? a, StatusClientShow? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    return a.isCallable == b.isCallable && a.showText == b.showText && a.showTextColor == b.showTextColor && a.status == b.status && a.statusBgColor == b.statusBgColor && a.statusColor == b.statusColor;
  }

  /// 判断当前分区 Tab 是否激活
  /// 条件：底部导航在 Video Tab 且 VideoTab 内部分区 Tab 索引匹配
  bool get _isTabActive {
    final bool isVideoTabActive = (_homeLogic?.selectedTabIndex.value ?? 0) == HomeLogic.tabIndexVideo;
    final bool isAreaTabActive = (_resolvedVideoTabLogic?.currentTabIndex.value ?? 0) == tabIndex;
    return isVideoTabActive && isAreaTabActive;
  }

  bool get _isPageVisible => _isTabActive && (_routeService?.isHomeOnTop ?? true);

  /// 可见性变化时的统一处理
  void _onVisibilityChanged() {
    if (_isPageVisible) {
      _refreshOnlineStatus();
      _startOnlineStatusTimer();
    } else {
      _stopOnlineStatusTimer();
    }
  }

  // ==================== 生命周期 ====================

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);

    loadData();

    // 获取 HomeLogic（底部导航）
    _homeLogic = Get.isRegistered<HomeLogic>() ? Get.find<HomeLogic>() : null;

    // 获取 VideoTabLogic（分区 Tab）- 优先使用注入的实例
    _resolvedVideoTabLogic = _findVideoTabLogic();

    if (_homeLogic != null) {
      if (_isPageVisible) {
        _startOnlineStatusTimer();
      }
      // 监听底部导航 Tab 切换
      _tabIndexWorker = ever<int>(
        _homeLogic!.selectedTabIndex,
        (_) => _onVisibilityChanged(),
      );
    } else {
      _startOnlineStatusTimer();
    }

    // 监听 VideoTab 内部分区 Tab 切换
    if (_resolvedVideoTabLogic != null) {
      _videoTabWorker = ever<int>(
        _resolvedVideoTabLogic!.currentTabIndex,
        (_) => _onVisibilityChanged(),
      );
    }

    _routeService = Get.isRegistered<RouteVisibilityService>() ? Get.find<RouteVisibilityService>() : RouteVisibilityService.to;
    if (_routeService != null) {
      if (!_routeService!.isHomeOnTop) {
        _stopOnlineStatusTimer();
      }
      _routeWorker = ever<String>(
        _routeService!.currentRouteRx,
        (_) => _onVisibilityChanged(),
      );
    }

    _subscribeRobotCallEnded();
  }

  @override
  void onClose() {
    _immediateRefreshDebounce?.cancel();
    _stopOnlineStatusTimer();
    _tabIndexWorker?.dispose();
    _videoTabWorker?.dispose();
    _routeWorker?.dispose();
    _callEndedSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  /// 机器人通话结束后刷新主播免费/机器人状态（对齐 H5 的 `app.robot.video.hangup` 行为）。
  void _subscribeRobotCallEnded() {
    _callEndedSubscription?.cancel();
    _callEndedSubscription = EventBusService.to.listen<CallEndedEvent>((event) {
      final reason = event.reason;
      if (reason != CallEndReason.robotHangup && reason != CallEndReason.robotRejected && reason != CallEndReason.robotIncomingTimeout) {
        return;
      }
      unawaited(refreshFreeVideoAnchors());
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _onVisibilityChanged();
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        _stopOnlineStatusTimer();
        break;
    }
  }
}
