import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../../core/http/request/im.dart';
import '../../../../../core/http/request/online_status.dart';
import '../../../../../core/logger/app_logger.dart';
import '../../../../../core/utils/toast_util.dart';
import '../../../../../data/models/im_models.dart' as im;
import '../../../../../data/models/status_models.dart';
import '../../../../../i18n/index.dart';
import '../../../../../routes/app_routes.dart';
import '../../../../../services/im_service.dart';
import '../../../../../services/route_visibility_service.dart';
import '../../../../../services/user_service.dart';
import '../../../../home/home_logic.dart';

/// 会话列表控制器
///
/// 封装会话列表的完整业务逻辑，包括：
/// - 初始化加载会话
/// - 置顶/取消置顶
/// - 删除单个/全部会话
/// - 标记已读
/// - 在线状态管理（定时刷新、Tab切换感知、前后台感知）
class ConversationListController extends GetxController
    with WidgetsBindingObserver {
  final ImService _im = ImService.to;

  /// 会话列表（响应式）
  RxList<im.ContactsData> get conversations => _im.conversations;

  /// 是否正在加载
  RxBool get isLoading => _im.isFetchingConversations;

  // ======================== 在线状态管理 ========================

  /// 在线状态独立响应源：仅在状态变化时更新对应 UID，避免整列表重建
  final RxMap<int, StatusClientShow?> statusMap =
      <int, StatusClientShow?>{}.obs;

  /// 当前屏幕可见会话对方 UID 集合
  final Set<int> _visiblePeerUids = <int>{};

  /// 30 秒轮询定时器
  Timer? _onlineStatusTimer;

  /// 在线状态请求中标记，避免重复请求
  bool _refreshingOnlineStatus = false;

  /// 滚动中状态标记：滚动中不触发"可见即刷"
  bool _isScrolling = false;

  /// "可见即刷"的防抖计时器（250ms）
  Timer? _immediateRefreshDebounce;

  /// 可见即刷的防抖间隔（毫秒）
  static const int _immediateDebounceMs = 250;

  /// 监听 Home Tab 切换的 Worker
  Worker? _tabIndexWorker;

  /// 监听路由可见性的 Worker
  Worker? _routeWorker;

  /// 便捷引用 HomeLogic（用于判断当前 Tab 是否可见）
  HomeLogic? _homeLogic;

  /// 路由可见性服务
  RouteVisibilityService? _routeService;

  /// 当前消息 Tab 是否处于激活（选中）状态（index = 1）
  bool get _isMessageTabActive =>
      (_homeLogic?.selectedTabIndex.value ?? 0) == 1;

  /// 当前页面是否可见（Tab 激活且 Home 在栈顶）
  bool get _isPageVisible =>
      _isMessageTabActive && (_routeService?.isHomeOnTop ?? true);

  /// 首次进入时尝试拉取（若已登录且本地为空）
  /// 为防止卡顿，所有异步操作都限制在 10 秒内完成
  Future<void> ensureInit() async {
    try {
      if (Get.find<UserService>().isLoggedIn.value &&
          _im.conversations.isEmpty &&
          !_im.isFetchingConversations.value) {
        try {
          await Future.wait([
            _im.refreshConversations(),
            _im.refreshTotalUnread(),
          ]).timeout(const Duration(seconds: 10));
        } on TimeoutException {
          appLogger.logger.w('ConversationList initialization timeout after 10 seconds');
        }
      }
    } catch (e) {
      appLogger.logger.w('ConversationList ensureInit failed: $e');
    }
  }

  /// 刷新会话列表
  Future<void> refreshList() async {
    await Future.wait([
      _im.refreshConversations(),
      _im.refreshTotalUnread(),
    ]);
  }

  /// 置顶/取消置顶会话
  Future<void> togglePinConversation(im.ContactsData data) async {
    final int? contactId = data.contactId?.toInt();
    if (contactId == null || contactId <= 0) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      return;
    }
    final bool isPinned = data.contactBusType == 50;
    await _runMutation(() async {
      await ImRequest.topConversation(
        contactId: contactId,
        type: isPinned ? 2 : 1,
      );
    });
  }

  /// 删除单个会话
  Future<void> deleteConversation(im.ContactsData data) async {
    final num? contactId = data.contactId;
    if (contactId == null) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      return;
    }
    final int? peerId = data.peerUser?.uid;
    await _runMutation(() async {
      await ImRequest.deleteConversation(contactId: contactId, peerId: peerId);
      await _im.deleteLocalConversationByRemote(
        remoteContactId: contactId,
        peerUid: peerId,
      );
    });
  }

  /// 删除全部会话
  Future<void> deleteAllConversations() async {
    await _runMutation(() async {
      await Future.wait([
        ImRequest.deleteAllConversation(),
        ImRequest.clearAllUnreadCount(),
      ]);
      await _im.clearLocalConversations();
    });
  }

  /// 标记全部已读
  Future<void> markAllAsRead() async {
    await _runMutation(() async {
      await _im.clearAllUnread();
    });
  }

  /// 检查会话是否可操作（长按菜单）
  bool canShowMenu(im.ContactsData item) {
    if ((item.contactId ?? 0) <= 0) return false;
    if (item.contactBusType == 100) return false;
    return true;
  }

  /// 检查会话是否已置顶
  bool isPinned(im.ContactsData item) {
    return item.contactBusType == 50;
  }

  /// 执行变更操作的通用包装
  Future<void> _runMutation(Future<void> Function() task) async {
    SmartDialog.showLoading();
    try {
      await task();
      await refreshList();
    } catch (e, s) {
      appLogger.logger.e(
        'Conversation action failed: $e',
        error: e,
        stackTrace: s,
      );
      ToastUtil.show(TranslationKeys.requestFailed.tr);
    } finally {
      SmartDialog.dismiss();
    }
  }

  // ======================== 在线状态管理方法 ========================

  @override
  void onInit() {
    super.onInit();
    _initOnlineStatusManagement();
  }

  @override
  void onClose() {
    _disposeOnlineStatusManagement();
    super.onClose();
  }

  /// 初始化在线状态管理
  void _initOnlineStatusManagement() {
    // 监听 App 生命周期（前后台切换）
    WidgetsBinding.instance.addObserver(this);

    // 获取 HomeLogic 和路由服务
    _homeLogic = Get.isRegistered<HomeLogic>() ? Get.find<HomeLogic>() : null;
    _routeService = Get.isRegistered<RouteVisibilityService>()
        ? Get.find<RouteVisibilityService>()
        : RouteVisibilityService.to;

    // 初始化时根据当前可见状态启停定时器
    if (_homeLogic != null) {
      if (_isPageVisible) {
        _startOnlineStatusTimer();
      }
      // 监听 Tab 切换
      _tabIndexWorker = ever<int>(_homeLogic!.selectedTabIndex, (index) {
        if (index == 1 && _isPageVisible) {
          // 切回消息 Tab：先立即刷新一次，再启动周期
          _refreshOnlineStatus();
          _startOnlineStatusTimer();
        } else {
          _stopOnlineStatusTimer();
        }
      });
    }

    // 监听路由可见性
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

  /// 释放在线状态管理资源
  void _disposeOnlineStatusManagement() {
    _immediateRefreshDebounce?.cancel();
    _stopOnlineStatusTimer();
    _tabIndexWorker?.dispose();
    _routeWorker?.dispose();
    WidgetsBinding.instance.removeObserver(this);
  }

  /// App 前后台切换回调
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        // 回到前台：若消息 Tab 可见，立即刷新并恢复定时器
        if (_isPageVisible) {
          _refreshOnlineStatus();
          _startOnlineStatusTimer();
        }
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        // 进入后台：停止定时器
        _stopOnlineStatusTimer();
        break;
    }
  }

  /// 启动在线状态轮询定时器，每 30 秒刷新一次
  void _startOnlineStatusTimer() {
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

  /// 仅对当前屏幕可见会话刷新在线状态
  Future<void> _refreshOnlineStatus() async {
    if (_refreshingOnlineStatus) return;
    final List<int> uids = _visiblePeerUids.where((uid) => uid > 0).toList();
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
        if (_isSameClientShow(oldShow, newShow)) continue;
        statusMap[uid] = newShow;
      }
    } catch (e, s) {
      appLogger.logger.e(
        'Refresh conversation online status failed: $e',
        error: e,
        stackTrace: s,
      );
    } finally {
      _refreshingOnlineStatus = false;
    }
  }

  /// 判断两个客户端展示状态是否等价，避免无意义的 UI 重建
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

  /// 更新可见会话对方 UID
  /// 子项通过生命周期回调调用，维护当前可见 UID 集合
  void updatePeerVisibility(int uid, bool visible) {
    if (uid <= 0 || isClosed) return;
    if (visible) {
      _visiblePeerUids.add(uid);
    } else {
      _visiblePeerUids.remove(uid);
    }
    // 滚动中不触发"可见即刷"
    if (!_isScrolling) {
      _scheduleImmediateRefresh();
    }
  }

  /// 标记滚动状态；滚动结束后触发一次"可见即刷"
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

  /// 安排一次"可见即刷"的防抖刷新
  void _scheduleImmediateRefresh() {
    if (!_isMessageTabActive) return;
    _immediateRefreshDebounce?.cancel();
    _immediateRefreshDebounce = Timer(
      const Duration(milliseconds: _immediateDebounceMs),
      () => _refreshOnlineStatus(),
    );
  }

  /// 对外提供查询：获取某 UID 的最新客户端展示状态
  StatusClientShow? statusFor(int uid) => statusMap[uid];

  /// 判断用户是否在线
  bool isOnline(int uid) {
    final status = statusMap[uid];
    return status?.status == ClientShowStatus.online;
  }
}
