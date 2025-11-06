import 'dart:async';

import 'package:get/get.dart';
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
}

/// 长连接服务
class LongLinkService extends GetxService {
  static LongLinkService get to => Get.isRegistered<LongLinkService>()
      ? Get.find()
      : Get.put(LongLinkService());

  SocketService get _service => SocketService.shared;

  final listener = MySocketListener();

  /// 连接 socket
  void _connectSocket() async {
    if (!UserService.to.isLoggedIn) return;
    var res = await AppRequest.getWsNodes();
    final config = _service.config;
    _service.addSocketListener(listener);
    config.host = res.singleIps.first;
    config.port = 3101;
    config.timeoutSeconds = 15;
    config.heartbeatIntervalSeconds = 5;

    await _service.start(
      userId: UserService.to.uid!,
      completion: (code, message, _) {
        if (code == 0) {
          appLogger.logger.d('连接启动成功');
        } else {
          appLogger.logger.d('连接启动失败: code=$code message=${message ?? ''}');
        }
      },
    );
  }

  Future<void> init() async {
    _connectSocket();
  }

  /// 退出socket
  Future<void> logout() async {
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
    super.onInit();
  }

  @override
  void onClose() {
    logout();
    super.onClose();
  }
}
