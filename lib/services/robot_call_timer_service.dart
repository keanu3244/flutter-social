import 'dart:async';

import 'package:get/get.dart';

import '../core/logger/app_logger.dart';
import '../features/call/domain/call_state.dart';
import '../features/call/service/call_service.dart';
import '../routes/app_routes.dart';
import 'app_config_service.dart';
import 'event_bus_service.dart';
import 'events/call_events.dart';
import 'route_visibility_service.dart';
import 'user_service.dart';

/// 机器人呼入触发定时器服务
///
/// 基于 H5 实现逻辑，追踪：
/// - APP 运行秒数
/// - 当前页面停留时间
/// 当满足配置条件时触发机器人呼入
class RobotCallTimerService extends GetxService {
  static RobotCallTimerService get to => Get.find<RobotCallTimerService>();

  Timer? _globalTimer;

  /// APP 运行总秒数
  final RxInt appRunningSeconds = 0.obs;

  /// 当前页面停留秒数
  final RxInt pageStaySeconds = 0.obs;

  /// 记录上一个页面路径，用于检测页面切换
  String _lastRoute = '';

  /// 记录当前用户主页的 uid（如果在用户主页）
  int? _currentProfileUid;

  /// 记录当前聊天页的 peerUid（如果在聊天页）
  int? _currentChatPeerUid;

  /// 是否已启动定时器
  bool _isRunning = false;

  /// 路由监听订阅
  StreamSubscription<String>? _routeSubscription;

  /// 登录状态监听
  Worker? _loginWorker;

  /// 通话结束事件监听
  StreamSubscription<CallEndedEvent>? _callEndedSubscription;

  @override
  void onInit() {
    super.onInit();
    _subscribeRouteChanges();
    _subscribeLoginState();
    _subscribeCallEnded();
  }

  @override
  void onClose() {
    stop();
    _routeSubscription?.cancel();
    _loginWorker?.dispose();
    _callEndedSubscription?.cancel();
    super.onClose();
  }

  /// 订阅登录状态变化
  void _subscribeLoginState() {
    _loginWorker?.dispose();
    _loginWorker = ever<bool>(UserService.to.isLoggedIn, (bool loggedIn) {
      if (loggedIn) {
        // 登录成功，延迟启动定时器（等待首页加载完成）
        Future.delayed(const Duration(seconds: 2), () {
          if (UserService.to.isLoggedIn.value) {
            start();
          }
        });
      } else {
        // 登出，停止定时器
        stop();
      }
    });

    // 如果启动时已经登录，直接启动定时器
    if (UserService.to.isLoggedIn.value) {
      Future.delayed(const Duration(seconds: 2), () {
        if (UserService.to.isLoggedIn.value) {
          start();
        }
      });
    }
  }

  /// 订阅通话结束事件
  void _subscribeCallEnded() {
    _callEndedSubscription?.cancel();
    _callEndedSubscription = EventBusService.to.on<CallEndedEvent>().listen((event) {
      // 通话结束后重置计时器（与 H5 行为一致）
      appLogger.logger.d('[RobotCallTimer] Call ended, resetting timers');
      reset();
    });
  }

  /// 订阅路由变化，用于追踪页面停留时间
  void _subscribeRouteChanges() {
    _routeSubscription?.cancel();
    _routeSubscription = RouteVisibilityService.to.currentRouteRx.listen((route) {
      if (route != _lastRoute) {
        _onRouteChanged(route);
      }
    });
  }

  /// 路由变化回调
  void _onRouteChanged(String newRoute) {
    _lastRoute = newRoute;
    // 重置页面停留时间
    pageStaySeconds.value = 0;

    // 如果离开用户主页，清除 uid
    if (newRoute != AppRoute.userProfile.path) {
      _currentProfileUid = null;
    }

    // 如果离开聊天页，清除 peerUid
    if (newRoute != AppRoute.chat.path) {
      _currentChatPeerUid = null;
    }

    appLogger.logger.d(
      '[RobotCallTimer] Route changed: $newRoute, profileUid=$_currentProfileUid, chatPeerUid=$_currentChatPeerUid',
    );
  }

  /// 启动全局定时器
  void start() {
    if (_isRunning) return;

    // 检查前置条件
    if (!_canStart()) {
      appLogger.logger.d('[RobotCallTimer] Cannot start: preconditions not met');
      return;
    }

    _isRunning = true;
    appRunningSeconds.value = 0;
    pageStaySeconds.value = 0;
    _lastRoute = RouteVisibilityService.to.currentRoute;

    _globalTimer?.cancel();
    _globalTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _onTick();
    });

    appLogger.logger.i('[RobotCallTimer] Started');
  }

  /// 停止全局定时器
  void stop() {
    if (!_isRunning) return;

    _isRunning = false;
    _globalTimer?.cancel();
    _globalTimer = null;

    appLogger.logger.i('[RobotCallTimer] Stopped');
  }

  /// 重置定时器（例如通话结束后）
  void reset() {
    appRunningSeconds.value = 0;
    pageStaySeconds.value = 0;
    appLogger.logger.d('[RobotCallTimer] Reset');
  }

  /// 检查是否可以启动
  bool _canStart() {
    // 必须已登录
    final int? uid = UserService.to.uid;
    if (uid == null || uid <= 0) return false;

    // 必须未处于通话状态
    if (!Get.isRegistered<CallService>()) return false;
    final CallService callService = CallService.to;
    if (callService.state != CallState.idle) return false;

    return true;
  }

  /// 每秒触发
  void _onTick() {
    // 检查是否仍然满足运行条件
    if (!_canContinue()) {
      return;
    }

    appRunningSeconds.value++;
    pageStaySeconds.value++;

    // 检查 APP 停留触发条件
    _checkAppStayTrigger();

    // 检查用户主页停留触发条件
    _checkProfileStayTrigger();
  }

  /// 检查是否可以继续运行
  bool _canContinue() {
    // 必须已登录
    final int? uid = UserService.to.uid;
    if (uid == null || uid <= 0) return false;

    // 必须未处于通话状态
    if (!Get.isRegistered<CallService>()) return false;
    final CallService callService = CallService.to;
    if (callService.state != CallState.idle) return false;

    return true;
  }

  /// 检查 APP 停留触发条件
  /// 被动触发只发生在主播个人页和聊天页，首页通过点击呼叫按钮主动触发
  /// - 主播个人页: location=1, peerId=当前主播uid
  /// - 聊天页: location=2, peerId=当前聊天对象uid
  void _checkAppStayTrigger() {
    final int? appStayDuration = AppConfigService.to.appConfig?.appStayDuration;
    if (appStayDuration == null || appStayDuration <= 0) return;

    // 检查是否到达触发时间点
    if (appRunningSeconds.value > 0 && appRunningSeconds.value % appStayDuration == 0) {
      // 根据当前页面确定 location 和 peerId
      final (int location, int? peerId) = _getLocationForCurrentRoute();

      // peer_id 是必传参数，首页不触发被动机器人呼入
      if (peerId == null) {
        appLogger.logger.d(
          '[RobotCallTimer] APP stay trigger skipped: peerId is null, route=$_lastRoute',
        );
        return;
      }

      appLogger.logger.i(
        '[RobotCallTimer] APP stay trigger: ${appRunningSeconds.value}s (every ${appStayDuration}s), '
        'route=$_lastRoute, location=$location, peerId=$peerId',
      );
      _triggerRobotIncoming(location: location, peerId: peerId);
    }
  }

  /// 根据当前路由获取 location 和 peerId
  /// 返回 (location, peerId) 元组
  (int, int?) _getLocationForCurrentRoute() {
    if (_lastRoute == AppRoute.userProfile.path && _currentProfileUid != null) {
      // 主播个人页
      return (1, _currentProfileUid);
    } else if (_lastRoute == AppRoute.chat.path && _currentChatPeerUid != null) {
      // 聊天页
      return (2, _currentChatPeerUid);
    } else {
      // 首页或其他页面
      return (3, null);
    }
  }

  /// 检查用户主页停留触发条件
  void _checkProfileStayTrigger() {
    // 必须在用户主页
    if (_lastRoute != AppRoute.userProfile.path) return;

    // peer_id 是必传参数，如果没有则不触发
    if (_currentProfileUid == null) return;

    final int? profileStayDuration = AppConfigService.to.appConfig?.profileStayDuration;
    if (profileStayDuration == null || profileStayDuration <= 0) return;

    // 检查是否到达触发时间点
    if (pageStaySeconds.value == profileStayDuration) {
      appLogger.logger.i(
        '[RobotCallTimer] Profile stay trigger: ${pageStaySeconds.value}s',
      );
      _triggerRobotIncoming(
        location: 1, // 1=主播个人页
        peerId: _currentProfileUid,
      );
    }
  }

  /// 触发机器人呼入
  void _triggerRobotIncoming({
    required int location,
    int? peerId,
  }) {
    if (!Get.isRegistered<CallService>()) return;
    final CallService callService = CallService.to;

    // 再次检查状态
    if (callService.state != CallState.idle) {
      appLogger.logger.d('[RobotCallTimer] Skip trigger: call in progress');
      return;
    }

    // 检查是否已处于机器人通话
    if (callService.isRobotCall) {
      appLogger.logger.d('[RobotCallTimer] Skip trigger: already in robot call');
      return;
    }

    appLogger.logger.i(
      '[RobotCallTimer] Triggering robot incoming: location=$location, peerId=$peerId',
    );

    // 调用机器人呼入方法
    callService.triggerRobotIncoming(
      location: location,
      peerId: peerId,
    );
  }

  /// 设置当前用户主页的 uid（由 UserProfileLogic 调用）
  void setCurrentProfileUid(int? uid) {
    _currentProfileUid = uid;
    // 进入新的主播页时重置页面停留时间
    if (uid != null) {
      pageStaySeconds.value = 0;
    }
  }

  /// 设置当前聊天页的 peerUid（由 ChatLogic 调用）
  void setCurrentChatPeerUid(int? uid) {
    _currentChatPeerUid = uid;
    // 进入新的聊天页时重置页面停留时间
    if (uid != null) {
      pageStaySeconds.value = 0;
    }
  }
}
