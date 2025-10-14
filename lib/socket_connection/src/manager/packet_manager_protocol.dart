import '../packet/socket_packet.dart';
import '../service/socket_listener.dart';

enum ConnectStatus { none, connected, handshaked, logined }

enum SocketPacketError { none, needHandshake, needLogin, other }

abstract class PacketManagerDelegate {
  void socketDidReceiveMessage(int msgType, SocketPacket packet);

  void socketDidReceiveRawMessage(int seq, int ret);

  void socketDidReceiveError(SocketPacketError error);
}

abstract class PacketManagerProtocol {
  void setListener(SocketListener? listener);

  void setDelegate(PacketManagerDelegate? delegate);

  Future<void> connect();

  Future<void> disconnect();

  Future<void> sendHandshakeMessage();

  Future<void> sendLoginMessage();

  Future<void> sendHeartbeatMessage();

  SocketPacket? sendMessage({required int type, required List<int> data});

  void sendMessageWithCallback({
    required int type,
    required Map<String, dynamic> dict,
    required void Function(SocketPacket packet) completion,
  });

  void requestJoinGroup(String groupId);

  void requestLeaveGroup(String groupId);
}
