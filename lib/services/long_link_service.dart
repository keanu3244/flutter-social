import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/constants/app.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';

import '../core/http/request/app.dart';
import '../data/models/im_models.dart';
import '../socket_connection/socket_connection.dart';
import 'event_bus_service.dart';
import 'events/im_events.dart';
import 'user_service.dart';

class MySocketListener extends SocketListener {
  MySocketListener() : _eventBus = EventBusService.to;

  final EventBusService _eventBus;

  @override
  void connectionDidConnect() {
    appLogger.logger.d('连接成功');
  }

  @override
  void connectionDidReceiveHeartbeat() {
    appLogger.logger.d('收到心跳');
  }

  @override
  void connectionDidReceiveMessage(int cmd, SocketSendMessageResult result) {
    // 处理消息
    if (result.responseDict != null) {
      appLogger.logger.i(result.responseDict);
      final message = SocketMessageData.fromJson(result.responseDict!);
      if (message.b?.ev != null) {
        if (message.b?.ev == SocketEvent.imPeer && message.ms != null) {
          final data = SocketMessageData<SocketImPeerMessageData>.fromJson(
            result.responseDict!,
            parseMs: (json) => SocketImPeerMessageData.fromJson(json),
          );
          if (data.ms != null && data.ms!.isNotEmpty) {
            onImPeer(data.ms!);
          }
        }
        if (message.b?.ev == SocketEvent.media) {
          // 处理多媒体消息
          final data = SocketMessageData<SocketMediaMessageData>.fromJson(
            result.responseDict!,
            parseMs: (json) => SocketMediaMessageData.fromJson(json),
          );
          if (data.ms != null && data.ms!.isNotEmpty) {
            onMedia(data.ms!);
          }
        }
        if (message.b?.ev == SocketEvent.login && message.ms != null) {
          // 处理登录/登出相关消息
          final data = SocketMessageData<SocketLoginMessageData>.fromJson(
            result.responseDict!,
            parseMs: (json) => SocketLoginMessageData.fromJson(json),
          );
          if (data.ms != null && data.ms!.isNotEmpty) {
            onLogin(data.ms!);
          }
        }
        if (message.b?.ev == SocketEvent.globalClient && message.ms != null) {
          // 处理全局客户端消息（如金币更新等）
          final data = SocketMessageData<SocketGlobalClientMessageData>.fromJson(
            result.responseDict!,
            parseMs: (json) => SocketGlobalClientMessageData.fromJson(json),
          );
          if (data.ms != null && data.ms!.isNotEmpty) {
            onGlobalClient(data.ms!);
          }
        }
        if (message.b?.ev == SocketEvent.wishlistGift && message.ms != null) {
          // 处理心愿单礼物消息
          final data = SocketMessageData<SocketWishlistGiftMessageData>.fromJson(
            result.responseDict!,
            parseMs: (json) => SocketWishlistGiftMessageData.fromJson(json),
          );
          if (data.ms != null && data.ms!.isNotEmpty) {
            onWishlistGift(data.ms!);
          }
        }
      }
    }
  }

  void onImPeer(List<SocketImPeerMessageData> data) {
    appLogger.logger.i('收到即时消息: $data');
    // 透传到全局事件总线，让业务侧自行处理入库与 UI 更新。
    _eventBus.fire(ImPeerMessageEvent(socketMessages: data));
  }

  void onMedia(List<SocketMediaMessageData> data) {
    appLogger.logger.i('收到多媒体消息: $data');
    // 多媒体事件同样通过 EventBus 广播，按需订阅。
    _eventBus.fire(ImMediaMessageEvent(messages: data));
  }

  void onLogin(List<SocketLoginMessageData> data) {
    appLogger.logger.i('收到登录事件: $data');
    _eventBus.fire(ImLoginMessageEvent(messages: data));
  }

  void onGlobalClient(List<SocketGlobalClientMessageData> data) {
    appLogger.logger.i('收到全局客户端事件: $data');
    _eventBus.fire(ImGlobalClientMessageEvent(messages: data));
  }

  void onWishlistGift(List<SocketWishlistGiftMessageData> data) {
    appLogger.logger.i('收到心愿单礼物事件: $data');
    _eventBus.fire(ImWishlistGiftMessageEvent(messages: data));
  }
}

/// 长连接服务
class LongLinkService extends GetxService {
  static LongLinkService get to => Get.isRegistered<LongLinkService>() ? Get.find() : Get.put(LongLinkService());

  SocketService get _service => SocketService.shared;

  final listener = MySocketListener();

  // 是否已经发起过 start 请求，避免重复触发导致日志噪音
  bool _startRequested = false;

  // 节流登录态变化触发重连
  Worker? _userChangeWorker;

  // 节制重试的定时器，防止积累多次重试
  Timer? _retryTimer;

  /// 连接 socket
  void _connectSocket() async {
    if (!UserService.to.isLoggedIn.value) return;
    if (_startRequested || _service.isConnectionAvailable()) {
      return;
    }
    _startRequested = true;
    try {
      final res = await AppRequest.getWsNodes();
      if (res.singleIps.isEmpty) {
        _startRequested = false;
        appLogger.logger.w('长连节点列表为空，延迟重试');
        _scheduleRetry();
        return;
      }
      final config = _service.config;
      _service.addSocketListener(listener);
      // 简化先取第一个，后续可按需做轮询/随机
      config.host = res.singleIps.first;
      config.port = 3101;
      config.timeoutSeconds = 15;
      config.heartbeatIntervalSeconds = 5;
      config.cv = AppConstants.cv;
      config.appId = AppConstants.ikAppId;

      await _service.start(
        userId: UserService.to.uid!,
        completion: (code, message, _) {
          _startRequested = false;
          if (code == 0) {
            appLogger.logger.d('连接启动成功');
          } else {
            appLogger.logger.w(
              '连接启动失败: code=$code message=${message ?? ''}，将依赖内部重连',
            );
          }
        },
      );
    } catch (e, s) {
      _startRequested = false;
      appLogger.logger.e('获取长连节点或启动失败，准备重试: $e', error: e, stackTrace: s);
      _scheduleRetry();
    }
  }

  Future<void> init() async {
    _connectSocket();
  }

  /// 退出socket
  Future<void> logout() async {
    _retryTimer?.cancel();
    _retryTimer = null;
    _startRequested = false;
    await _service.stop(
      completion: (code, message, _) {
        appLogger.logger.d('连接已停止: code=$code message=${message ?? ''}');
      },
    );
    _service.removeSocketListener(listener);
    await _service.dispose();
  }

  @override
  void onInit() {
    init();
    // 登录态变化时自动拉起/关闭长连
    _userChangeWorker ??= ever<bool>(UserService.to.isLoggedIn, (isLoggedIn) {
      if (isLoggedIn) {
        _connectSocket();
      } else {
        unawaited(logout());
      }
    });
    super.onInit();
  }

  @override
  void onClose() {
    _userChangeWorker?.dispose();
    _retryTimer?.cancel();
    logout();
    super.onClose();
  }

  void _scheduleRetry() {
    _retryTimer?.cancel();
    _retryTimer = Timer(const Duration(seconds: 3), () {
      _retryTimer = null;
      _connectSocket();
    });
  }
}
