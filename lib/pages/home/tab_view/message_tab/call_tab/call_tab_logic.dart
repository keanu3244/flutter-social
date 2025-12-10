import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../core/http/request/intimate.dart';
import '../../../../../core/http/request/link.dart';
import '../../../../../core/http/request/online_status.dart';
import '../../../../../core/logger/app_logger.dart';
import '../../../../../data/models/intimate_models.dart';
import '../../../../../data/models/link_models.dart';
import '../../../../../data/models/online_status_models.dart';
import '../../../../../routes/app_routes.dart';
import '../../../../../services/event_bus_service.dart';
import '../../../../../services/events/call_events.dart';
import '../../../../../services/route_visibility_service.dart';
import '../../../../home/home_logic.dart';

/// Call Tab 页面控制器
///
/// 管理亲密好友列表和通话记录数据，包含：
/// - 亲密好友列表获取与展示
/// - 通话记录分页加载
/// - 在线状态管理
class CallTabLogic extends GetxController with WidgetsBindingObserver {
  // ======================== 亲密好友列表 ========================

  /// 亲密好友列表
  final RxList<IntimateListItem> closeFriends = <IntimateListItem>[].obs;

  /// 亲密好友是否正在加载
  final RxBool closeFriendsLoading = false.obs;

  // ======================== 通话记录列表 ========================

  /// 通话记录列表
  final RxList<CallRecordData> callRecords = <CallRecordData>[].obs;

  /// 通话记录是否正在加载
  final RxBool callRecordsLoading = false.obs;

  /// 是否有更多通话记录
  final RxBool hasMoreCallRecords = true.obs;

  /// 当前页码（从 0 开始）
  int _currentPage = 0;

  /// 每页数量
  static const int _pageSize = 20;

  // ======================== 在线状态管理 ========================

  /// 在线状态映射表
  final RxMap<int, OnlineStatusData?> onlineStatusMap = <int, OnlineStatusData?>{}.obs;

  /// 在线状态刷新定时器
  Timer? _onlineStatusTimer;

  /// 是否正在刷新在线状态
  bool _refreshingOnlineStatus = false;

  /// 监听 Home Tab 切换
  Worker? _tabIndexWorker;

  /// 监听路由可见性
  Worker? _routeWorker;

  /// 通话结束事件订阅
  StreamSubscription<CallEndedEvent>? _callEndedSubscription;

  HomeLogic? _homeLogic;
  RouteVisibilityService? _routeService;

  /// 当前消息 Tab 是否激活（index = 1）
  bool get _isMessageTabActive => (_homeLogic?.selectedTabIndex.value ?? 0) == 1;

  /// 当前页面是否可见
  bool get _isPageVisible => _isMessageTabActive && (_routeService?.isHomeOnTop ?? true);

  @override
  void onInit() {
    super.onInit();
    _initOnlineStatusManagement();
    _initCallEndedListener();
    // 首次加载数据
    loadCloseFriends();
    loadCallRecords(refresh: true);
  }

  /// 初始化通话结束事件监听
  void _initCallEndedListener() {
    _callEndedSubscription = EventBusService.to.listen<CallEndedEvent>((event) {
      appLogger.logger.i('[CallTabLogic] received CallEndedEvent: $event');
      // 延迟刷新，确保后端数据已更新
      Future.delayed(const Duration(milliseconds: 500), () {
        refreshAll();
      });
    });
  }

  @override
  void onClose() {
    _callEndedSubscription?.cancel();
    _disposeOnlineStatusManagement();
    super.onClose();
  }

  // ======================== 亲密好友接口 ========================

  /// 加载亲密好友列表
  Future<void> loadCloseFriends() async {
    if (closeFriendsLoading.value) return;

    try {
      closeFriendsLoading.value = true;
      final response = await IntimateRequest.list(page: 0, pageSize: 20);
      closeFriends.assignAll(response.items);
      // 获取在线状态
      _refreshOnlineStatusForCloseFriends();
    } catch (e, s) {
      appLogger.logger.e(
        'Load close friends failed: $e',
        error: e,
        stackTrace: s,
      );
    } finally {
      closeFriendsLoading.value = false;
    }
  }

  // ======================== 通话记录接口 ========================

  /// 加载通话记录列表
  ///
  /// [refresh] 是否刷新（重置分页）
  Future<void> loadCallRecords({bool refresh = false}) async {
    if (callRecordsLoading.value) return;

    if (refresh) {
      _currentPage = 0;
      hasMoreCallRecords.value = true;
    }

    if (!hasMoreCallRecords.value) return;

    try {
      callRecordsLoading.value = true;
      final records = await LinkRequest.callRecord(
        page: _currentPage,
        pageSize: _pageSize,
      );

      if (refresh) {
        callRecords.assignAll(records);
      } else {
        callRecords.addAll(records);
      }

      // 判断是否还有更多数据
      if (records.length < _pageSize) {
        hasMoreCallRecords.value = false;
      } else {
        _currentPage++;
      }

      // 获取在线状态
      _refreshOnlineStatusForCallRecords();
    } catch (e, s) {
      appLogger.logger.e(
        'Load call records failed: $e',
        error: e,
        stackTrace: s,
      );
    } finally {
      callRecordsLoading.value = false;
    }
  }

  /// 刷新全部数据
  Future<void> refreshAll() async {
    await Future.wait([
      loadCloseFriends(),
      loadCallRecords(refresh: true),
    ]);
  }

  // ======================== 在线状态管理 ========================

  void _initOnlineStatusManagement() {
    WidgetsBinding.instance.addObserver(this);

    _homeLogic = Get.isRegistered<HomeLogic>() ? Get.find<HomeLogic>() : null;
    _routeService = Get.isRegistered<RouteVisibilityService>() ? Get.find<RouteVisibilityService>() : null;

    if (_homeLogic != null) {
      if (_isPageVisible) {
        _startOnlineStatusTimer();
      }
      _tabIndexWorker = ever<int>(_homeLogic!.selectedTabIndex, (index) {
        if (index == 1 && _isPageVisible) {
          _refreshOnlineStatus();
          _startOnlineStatusTimer();
        } else {
          _stopOnlineStatusTimer();
        }
      });
    }

    if (_routeService != null) {
      if (!_routeService!.isHomeOnTop) {
        _stopOnlineStatusTimer();
      }
      _routeWorker = ever<String>(_routeService!.currentRouteRx, (route) {
        if (route == AppRoute.home.path) {
          if (_isMessageTabActive) {
            _refreshOnlineStatus();
            _startOnlineStatusTimer();
          }
        } else {
          _stopOnlineStatusTimer();
        }
      });
    }
  }

  void _disposeOnlineStatusManagement() {
    _stopOnlineStatusTimer();
    _tabIndexWorker?.dispose();
    _routeWorker?.dispose();
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        if (_isPageVisible) {
          _refreshOnlineStatus();
          _startOnlineStatusTimer();
        }
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        _stopOnlineStatusTimer();
        break;
    }
  }

  void _startOnlineStatusTimer() {
    _onlineStatusTimer?.cancel();
    _onlineStatusTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _refreshOnlineStatus();
    });
  }

  void _stopOnlineStatusTimer() {
    _onlineStatusTimer?.cancel();
    _onlineStatusTimer = null;
  }

  /// 刷新在线状态
  Future<void> _refreshOnlineStatus() async {
    if (_refreshingOnlineStatus) return;

    // 收集所有需要查询在线状态的 UID
    final Set<int> uids = <int>{};

    for (final friend in closeFriends) {
      if (friend.uid > 0) uids.add(friend.uid);
    }

    for (final record in callRecords) {
      if (record.uid > 0) uids.add(record.uid);
    }

    if (uids.isEmpty) return;

    _refreshingOnlineStatus = true;
    try {
      final statusList = await OnlineStatusRequest.getStatus(
        uids: uids.toList(),
      );
      for (final item in statusList) {
        onlineStatusMap[item.uid] = item;
      }
    } catch (e, s) {
      appLogger.logger.e(
        'Refresh online status failed: $e',
        error: e,
        stackTrace: s,
      );
    } finally {
      _refreshingOnlineStatus = false;
    }
  }

  /// 刷新亲密好友的在线状态
  Future<void> _refreshOnlineStatusForCloseFriends() async {
    final List<int> uids = closeFriends.where((f) => f.uid > 0).map((f) => f.uid).toList();
    if (uids.isEmpty) return;

    try {
      final statusList = await OnlineStatusRequest.getStatus(uids: uids);
      for (final item in statusList) {
        onlineStatusMap[item.uid] = item;
      }
    } catch (e, s) {
      appLogger.logger.e(
        'Refresh close friends online status failed: $e',
        error: e,
        stackTrace: s,
      );
    }
  }

  /// 刷新通话记录的在线状态
  Future<void> _refreshOnlineStatusForCallRecords() async {
    final List<int> uids = callRecords.where((r) => r.uid > 0).map((r) => r.uid).toList();
    if (uids.isEmpty) return;

    try {
      final statusList = await OnlineStatusRequest.getStatus(uids: uids);
      for (final item in statusList) {
        onlineStatusMap[item.uid] = item;
      }
    } catch (e, s) {
      appLogger.logger.e(
        'Refresh call records online status failed: $e',
        error: e,
        stackTrace: s,
      );
    }
  }

  /// 检查用户是否在线
  bool isOnline(int uid) {
    return onlineStatusMap[uid]?.online ?? false;
  }

  /// 检查用户是否在通话中
  bool isInCall(int uid) {
    return onlineStatusMap[uid]?.call ?? false;
  }

  /// 检查用户是否忙碌
  bool isBusy(int uid) {
    return onlineStatusMap[uid]?.clientShow?.status.code == 3;
  }

  /// 获取用户在线状态
  OnlineStatusData? getStatus(int uid) {
    return onlineStatusMap[uid];
  }
}
