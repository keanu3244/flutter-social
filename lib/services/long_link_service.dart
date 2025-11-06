import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';

import '../core/http/request/app.dart';
import '../data/models/im_models.dart';
import '../data/repository/im_repository.dart';
import '../socket_connection/socket_connection.dart';
import 'im_facade.dart';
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
          if (data.ms != null) {
            unawaited(_handleImPeerMessages(data.ms!));
          }
        }
        if (message.b?.ev == SocketEvent.media) {
          // 处理多媒体消息
          final data = SocketMessageData<SocketMediaMessageData>.fromJson(
            result.responseDict!,
            parseMs: (json) => SocketMediaMessageData.fromJson(json),
          );
          onMedia(data.ms!);
        }
      }
    }
  }

  Future<void> _handleImPeerMessages(List<SocketImPeerMessageData> data) async {
    if (!Get.isRegistered<ImFacade>()) return;
    final ImFacade facade = ImFacade.to;
    final int? selfUid = Get.isRegistered<UserService>()
        ? UserService.to.uid
        : null;
    final Map<String, List<ContactsMessageData>> grouped =
        <String, List<ContactsMessageData>>{};

    for (final SocketImPeerMessageData item in data) {
      final SocketImPeerLinkMsg? linkMsg = item.linkMsg;
      if (linkMsg == null || linkMsg.tp != ImPeerLinkMsgType.msg) {
        continue;
      }
      final ContactsMessageData? info = linkMsg.info;
      if (info == null) continue;
      final int? peerUid = _resolvePeerUid(info, selfUid);
      final String contactKey = ImRepository.contactKeyFor(
        peerUid: peerUid,
        remoteContactId: info.contactId,
      );
      if (contactKey == 'unknown') continue;
      grouped.putIfAbsent(contactKey, () => <ContactsMessageData>[]).add(info);
    }

    for (final MapEntry<String, List<ContactsMessageData>> entry
        in grouped.entries) {
      if (entry.value.isEmpty) continue;
      try {
        await facade.cacheRemoteMessages(
          contactId: entry.key,
          messages: entry.value,
        );
      } catch (error, stack) {
        appLogger.e('缓存长链消息失败: $error', error, stack);
      }
    }
  }

  int? _resolvePeerUid(ContactsMessageData info, int? selfUid) {
    if (info.peerUid != null && info.peerUid != 0) {
      return info.peerUid;
    }
    if (selfUid == null) {
      return info.senderUid ?? info.receiverUid;
    }
    return info.senderUid == selfUid ? info.receiverUid : info.senderUid;
  }

  void onMedia(List<SocketMediaMessageData> data) {
    appLogger.logger.i('收到多媒体消息: $data');
    // 在这里处理多媒体消息逻辑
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
