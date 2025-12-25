import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../core/http/request/app.dart';
import '../core/logger/app_logger.dart';
import '../core/utils/device_info/index.dart';
import '../core/utils/track.dart';
import 'user_service.dart';

/// 全局心跳服务
///
/// 用于维持用户在线状态，自动监听登录状态变化。
/// - API 心跳：登录后立即上报一次，之后每 30 秒上报一次
/// - 埋点心跳：登录后立即上报一次，之后每 10 秒上报一次
/// 应用进入后台时暂停心跳，回到前台时恢复。
class HeartbeatService extends GetxService with WidgetsBindingObserver {
  static HeartbeatService get to => Get.find();

  /// API 心跳间隔：30 秒
  static const Duration _apiHeartbeatInterval = Duration(seconds: 30);

  /// 埋点心跳间隔：10 秒
  static const Duration _trackHeartbeatInterval = Duration(seconds: 10);

  Timer? _apiTimer;
  Timer? _trackTimer;
  Worker? _loginWorker;
  bool _isBackground = false;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);

    // 监听登录状态变化
    _loginWorker = ever<bool>(UserService.to.isLoggedIn, _onLoginStateChanged);

    // 如果启动时已登录，立即开始心跳
    if (UserService.to.isLoggedIn.value) {
      _startHeartbeat();
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _loginWorker?.dispose();
    _stopHeartbeat();
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _isBackground = false;
        // 回到前台时，如果已登录则恢复心跳
        if (UserService.to.isLoggedIn.value) {
          _startHeartbeat();
        }
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
        _isBackground = true;
        _stopHeartbeat();
        break;
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        break;
    }
  }

  void _onLoginStateChanged(bool isLoggedIn) {
    if (isLoggedIn) {
      _startHeartbeat();
    } else {
      _stopHeartbeat();
    }
  }

  void _startHeartbeat() {
    if (_isBackground) return;

    appLogger.logger.d('心跳服务启动');

    // 启动 API 心跳（30 秒间隔）
    if (_apiTimer == null || !_apiTimer!.isActive) {
      _sendApiHeartbeat();
      _apiTimer = Timer.periodic(_apiHeartbeatInterval, (_) => _sendApiHeartbeat());
    }

    // 启动埋点心跳（10 秒间隔）
    if (_trackTimer == null || !_trackTimer!.isActive) {
      _sendTrackHeartbeat();
      _trackTimer = Timer.periodic(_trackHeartbeatInterval, (_) => _sendTrackHeartbeat());
    }
  }

  void _stopHeartbeat() {
    if (_apiTimer != null || _trackTimer != null) {
      _apiTimer?.cancel();
      _apiTimer = null;
      _trackTimer?.cancel();
      _trackTimer = null;
      appLogger.logger.d('心跳服务停止');
    }
  }

  /// 构建设备 UA 信息
  String _buildUserAgent() {
    final deviceInfo = DeviceInfoUtils.allDeviceInfo;
    if (deviceInfo == null) return '';

    if (Platform.isIOS && deviceInfo.iosInfo != null) {
      final ios = deviceInfo.iosInfo!;
      return '${ios.model}/${ios.systemName} ${ios.systemVersion}';
    } else if (Platform.isAndroid && deviceInfo.androidInfo != null) {
      final android = deviceInfo.androidInfo!;
      return '${android.brand} ${android.model}/Android ${android.systemVersion}';
    }
    return '';
  }

  /// API 心跳上报（30 秒间隔）
  Future<void> _sendApiHeartbeat() async {
    if (!UserService.to.isLoggedIn.value) return;
    try {
      await AppRequest.heartbeat();
      appLogger.logger.d('API 心跳上报成功');
    } catch (e, s) {
      appLogger.logger.w('API 心跳上报失败: $e', error: e, stackTrace: s);
    }
  }

  /// 埋点心跳上报（10 秒间隔）
  void _sendTrackHeartbeat() {
    if (!UserService.to.isLoggedIn.value) return;
    Track.heartbeat({
      'action': _isBackground ? 2 : 1, // 1=前台, 2=后台
      'longitude': '', // 地理位置（预留）
      'latitude': '', // 地理位置（预留）
      'errcode': 0, // 错误码
      'user_agent': _buildUserAgent(), // 设备 UA
    });
  }
}
