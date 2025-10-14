import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';

import '../constants/app.dart';
import '../core/http/request/app.dart';
import '../socket_connection/socket_connection.dart';
import 'user_service.dart';

class MySocketListener extends SocketListener {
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
    appLogger.logger.d('收到消息：cmd=$cmd, payload=${result.responseDict}');
    // 处理消息
    appLogger.logger.i(result.responseDict);
  }
}

class SocketService2 extends GetxService {
  static SocketService2 get to => Get.isRegistered<SocketService2>()
      ? Get.find()
      : Get.put(SocketService2());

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
  logout() async {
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
