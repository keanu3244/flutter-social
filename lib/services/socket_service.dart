import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../constants/app.dart';
import 'user_service.dart';

class SocketService extends GetxService {
  static SocketService get to => Get.isRegistered<SocketService>() ? Get.find() : Get.put(SocketService());

  IO.Socket? socket;

  String url = "wss://testnode.${AppConstants.domain}";

  /// 连接 socket
  void _connectSocket() {
    if (!UserService.to.isLoggedIn) return;
    socket = IO.io(url, {
      'transports': ["websocket"],
      'autoConnect': true,
      'reconnection': true, // 似乎内部已做重连处理
      "forceNew": true,
    });
    socket?.on('connect', (data) {
      appLogger.i("socket 连接成功");
    });
    socket?.onConnect((_) {
      appLogger.i("socket 连接成功");
    });
    // 事件处理
    socket?.on('responseEvent', (data) {});
    socket?.on('messageEvent', (data) {});

    socket?.onConnectError((data) {
      appLogger.e({"socket 连接错误": data});
    });

    socket?.onDisconnect((_) {
      appLogger.e("socket 断开连接");
    });
  }

  Future<void> init() async {
    // _connectSocket();
  }

  /// 退出socket
  logout() {
    socket?.disconnect();
    socket?.dispose();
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
