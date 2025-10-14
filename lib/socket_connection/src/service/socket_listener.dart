import 'socket_send_message_result.dart';

abstract class SocketListener {
  void connectionDidConnect() {}

  void connectionDidDisConnect() {}

  void connectionHandshakeSuccess() {}

  void connectionLoginSuccess() {}

  void connectionDidReceiveHeartbeat() {}

  void connectionDidReceiveMessage(
    int cmd,
    SocketSendMessageResult result,
  ) {}

  void connectionDidReceivePayload(Map<String, dynamic> payload) {}

  void connectionDidJoinGroupSuccess() {}

  void connectionDidLeaveGroupSuccess() {}
}
