import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/anchor.dart';
import '../../../../core/http/request/online_status.dart';
import '../../../../data/models/anchor_models.dart';
import '../../../home/home_logic.dart';
import '../../../../routes/app_routes.dart';
import '../../../../services/route_visibility_service.dart';

/// 视频 Tab 主播列表逻辑：
/// - 负责推荐主播分页加载；
/// - 维护当前屏幕可见主播 UID；
/// - 定时请求在线状态并更新 UI 展示（仅请求可见项，降低开销）；
/// - 感知 Tab 可见性与 App 前后台状态，按需启停轮询；
/// - 支持“可见即刷”的防抖触发与滚动空闲触发，提升响应性。
class VideoTabLogic extends GetxController with WidgetsBindingObserver {
  /// GetX 列表数据源，UI 通过 RxList 变更自动刷新
  final RxList<AnchorItem> anchors = <AnchorItem>[].obs;

  int _page = 1; // 当前分页页码（后端从 1 开始）
  bool _loading = false; // 请求状态标记，避免重复触发
  Timer? _onlineStatusTimer; // 30 秒轮询定时器
  bool _refreshingOnlineStatus = false; // 在线状态请求中的状态标记
  final Set<int> _visibleAnchorUids = <int>{}; // 当前屏幕可见主播 UID 集合

  /// 在线状态独立响应源：仅在状态变化时更新对应 UID，避免整列表重建
  final RxMap<int, StatusClientShow?> statusMap =
      <int, StatusClientShow?>{}.obs;

  /// 滚动中的状态标记：滚动中不触发“可见即刷”，等待停止后再防抖刷新
  bool _isScrolling = false;

  /// “可见即刷”的防抖计时器（默认 300ms）
  Timer? _immediateRefreshDebounce;

  /// 监听 Home 页签切换的 Worker
  Worker? _tabIndexWorker;
  Worker? _routeWorker;

  /// 便捷引用 HomeLogic（用于判断当前 Tab 是否可见）
  HomeLogic? _homeLogic;
  RouteVisibilityService? _routeService;

  /// 可见即刷的防抖间隔（毫秒）
  static const int _immediateDebounceMs = 250; // 调整为 250ms，提升“可见即刷”的敏捷性

  // 无限加载模式：不进入 noMore 状态，随时可继续尝试上拉（EasyRefresh 使用）
  bool get canLoadMore => !_loading;

  /// 下拉刷新：重置分页并拉取第一页
  Future<void> loadData() => _loadAnchors(reset: true);

  /// 上拉加载：拉取下一页追加到列表
  Future<void> loadMore() => _loadAnchors(reset: false);

  /// 统一加载列表数据（刷新/分页）
  Future<void> _loadAnchors({required bool reset}) async {
    if (_loading) return;
    _loading = true;
    final int originPage = _page;
    final int requestPage = reset ? 1 : originPage + 1;
    try {
      final data = await AnchorRequest.getRecommendList(page: requestPage);
      if (!reset && data.list.isEmpty) return;
      if (reset) {
        _page = 1;
        anchors.assignAll(data.list);
      } else {
        _page = requestPage;
        anchors.addAll(data.list);
      }
      _cleanVisibleUids(); // 列表内容更新后剔除已不存在的可见 UID
    } catch (e, s) {
      _page = originPage;
      final action = reset
          ? 'Refresh recommend list'
          : 'Load more recommend list';
      appLogger.e('$action failed: $e', e, s);
    } finally {
      _loading = false;
    }
  }

  /// 仅对当前屏幕可见主播刷新在线状态
  Future<void> _refreshOnlineStatus() async {
    if (_refreshingOnlineStatus) return;
    final List<int> uids = _visibleAnchorUids.where((uid) => uid > 0).toList();
    if (uids.isEmpty) return;
    _refreshingOnlineStatus = true;
    try {
      final statusList = await OnlineStatusRequest.getStatus(uids: uids);
      if (statusList.isEmpty) return;
      // 仅更新有变化的 UID 对应状态，触发局部 UI 刷新
      for (final item in statusList) {
        final int uid = item.uid;
        final StatusClientShow? newShow = item.clientShow;
        final StatusClientShow? oldShow = statusMap[uid];
        // 如果 RxMap 中还没有记录，使用 anchors 中的初始值进行对比，避免无意义 set
        final StatusClientShow? compareOld =
            oldShow ??
            anchors.firstWhereOrNull((e) => e.uid.toInt() == uid)?.clientShow;
        if (_isSameClientShow(compareOld, newShow)) continue;
        statusMap[uid] = newShow; // 仅写入变化项
      }
    } catch (e, s) {
      appLogger.e('Refresh online status failed: $e', e, s);
    } finally {
      _refreshingOnlineStatus = false;
    }
  }

  /// 启动在线状态轮询定时器，每 30 秒刷新一次
  void _startOnlineStatusTimer() {
    // 初始化与页面恢复时均重置定时器，保证只有一个实例在跑
    _onlineStatusTimer?.cancel();
    _onlineStatusTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _refreshOnlineStatus();
    });
  }

  /// 停止在线状态轮询定时器
  void _stopOnlineStatusTimer() {
    _onlineStatusTimer?.cancel();
    _onlineStatusTimer = null;
  }

  /// 更新可见锚点 UID，避免对整列表发起在线状态请求
  /// 子项通过生命周期回调调用，维护当前可见主播 UID 集合；状态刷新仍由定时器驱动
  void updateAnchorVisibility(int uid, bool visible) {
    if (uid <= 0 || isClosed) return;
    if (visible) {
      _visibleAnchorUids.add(uid);
    } else {
      _visibleAnchorUids.remove(uid);
    }
    // 滚动中不触发“可见即刷”，避免高频请求；
    // 当滚动空闲或是无滚动时，对可见集合变化做一次防抖刷新。
    if (!_isScrolling) {
      _scheduleImmediateRefresh();
    }
  }

  /// 移除已不在列表中的 UID，防止刷新时访问到旧数据
  void _cleanVisibleUids() {
    if (_visibleAnchorUids.isEmpty) return;
    _visibleAnchorUids.retainAll(
      anchors.map((item) => item.uid.toInt()).where((uid) => uid > 0),
    );
  }

  /// 标记滚动状态；滚动结束后触发一次“可见即刷”
  void setScrolling(bool scrolling) {
    if (_isScrolling == scrolling) return;
    _isScrolling = scrolling;
    if (!_isScrolling) {
      // 滚动停止后，做一次防抖刷新
      _scheduleImmediateRefresh();
    } else {
      // 滚动过程中取消已排队的防抖刷新
      _immediateRefreshDebounce?.cancel();
      _immediateRefreshDebounce = null;
    }
  }

  /// 安排一次“可见即刷”的防抖刷新（默认 300ms）
  void _scheduleImmediateRefresh() {
    // 仅在视频 Tab 处于激活（可见）时才执行
    if (!_isVideoTabActive) return;
    _immediateRefreshDebounce?.cancel();
    _immediateRefreshDebounce = Timer(
      const Duration(milliseconds: _immediateDebounceMs),
      () => _refreshOnlineStatus(),
    );
  }

  /// 判断两个客户端展示状态是否等价，避免无意义的列表重建
  bool _isSameClientShow(StatusClientShow? a, StatusClientShow? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    return a.isCallable == b.isCallable &&
        a.showText == b.showText &&
        a.showTextColor == b.showTextColor &&
        a.status == b.status &&
        a.statusBgColor == b.statusBgColor &&
        a.statusColor == b.statusColor;
  }

  /// 对外提供查询：获取某 UID 的最新客户端展示状态（优先取增量 Map）
  StatusClientShow? statusFor(int uid) => statusMap[uid];

  /// 当前视频 Tab 是否处于激活（选中）状态
  bool get _isVideoTabActive => (_homeLogic?.selectedTabIndex.value ?? 0) == 0;
  bool get _isPageVisible =>
      _isVideoTabActive && (_routeService?.isHomeOnTop ?? true);

  @override
  void onInit() {
    super.onInit();
    // 监听 App 生命周期（前后台切换）
    WidgetsBinding.instance.addObserver(this);

    // 拉取初始数据
    loadData();

    // 监听 Home 页签切换：仅在视频 Tab 选中时启动轮询
    _homeLogic = Get.isRegistered<HomeLogic>() ? Get.find<HomeLogic>() : null;
    if (_homeLogic != null) {
      // 首次根据当前选中状态对齐定时器
      if (_isPageVisible) {
        _startOnlineStatusTimer();
      } else {
        _stopOnlineStatusTimer();
      }
      _tabIndexWorker = ever<int>(_homeLogic!.selectedTabIndex, (index) {
        if (index == 0 && _isPageVisible) {
          // 切回视频 Tab：先立即刷新一次，再启动周期
          _refreshOnlineStatus();
          _startOnlineStatusTimer();
        } else {
          _stopOnlineStatusTimer();
        }
      });
    } else {
      // 兜底：若未能获取到 HomeLogic，维持原行为（直接启动）
      _startOnlineStatusTimer();
    }

    // 监听路由可见性：Home 不在栈顶时暂停轮询；返回时在视频 Tab 下恢复
    _routeService = Get.isRegistered<RouteVisibilityService>()
        ? Get.find<RouteVisibilityService>()
        : RouteVisibilityService.to;
    if (_routeService != null) {
      // 首次对齐
      if (!_routeService!.isHomeOnTop) {
        _stopOnlineStatusTimer();
      }
      _routeWorker = ever<String>(_routeService!.currentRouteRx, (route) {
        if (route == AppRoute.home.path) {
          if (_isVideoTabActive) {
            _refreshOnlineStatus();
            _startOnlineStatusTimer();
          }
        } else {
          _stopOnlineStatusTimer();
        }
      });
    }
  }

  @override
  void onClose() {
    // 资源释放
    _immediateRefreshDebounce?.cancel();
    _stopOnlineStatusTimer();
    _tabIndexWorker?.dispose();
    _routeWorker?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  /// App 前后台切换的回调
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        // 回到前台：若视频 Tab 可见，立即刷新并恢复定时器
        if (_isPageVisible) {
          _refreshOnlineStatus();
          _startOnlineStatusTimer();
        }
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        // 进入后台：停止定时器，避免无意义轮询
        _stopOnlineStatusTimer();
        break;
    }
  }
}
