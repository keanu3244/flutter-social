import 'dart:async';

import '../log/socket_logger.dart';
import '../manager/packet_manager_protocol.dart';
import '../service/socket_listener.dart';
import '../service/socket_service.dart';
import 'json_packet_builder.dart';
import 'packet_constants.dart';
import 'socket_packet.dart';
import 'socket_packet_json.dart';
import '../socket/socket_connector.dart';

class JsonPacketManager
    implements PacketManagerProtocol, SocketConnectorDelegate {
  JsonPacketManager({required int timeoutSeconds})
    : _connector = SocketConnector(timeoutSeconds: timeoutSeconds);

  SocketListener? _listener;
  PacketManagerDelegate? _delegate;
  final SocketConnector _connector;

  String _rc4Key = '';
  String _gid = '';
  int _sequence = 0;
  bool _isDisposed = false;

  int get _nextSequence {
    _sequence = (_sequence + 1) & 0xFFFF;
    if (_sequence == 0) {
      _sequence = 1;
    }
    return _sequence;
  }

  void _resetState() {
    _rc4Key = '';
    _gid = '';
  }

  @override
  void setListener(SocketListener? listener) {
    _listener = listener;
  }

  @override
  void setDelegate(PacketManagerDelegate? delegate) {
    _delegate = delegate;
  }

  @override
  Future<void> connect() async {
    _connector.delegate = this;
    final config = SocketService.shared.config;
    await _connector.connect(
      host: config.host,
      port: config.port,
      timeout: Duration(seconds: config.timeoutSeconds),
    );
  }

  @override
  Future<void> disconnect() async {
    _connector.disconnect();
    _resetState();
    _listener?.connectionDidDisConnect();
  }

  @override
  Future<void> sendHandshakeMessage() async {
    final packet = JsonPacketBuilder(sequence: _nextSequence).handshakePacket();
    _sendPacket(
      packet,
      onSuccess: (SocketPacketJson response) {
        final rc4Key = response.rc4KeyFromHandshake();
        if (rc4Key == null || rc4Key.isEmpty) {
          _delegate?.socketDidReceiveError(SocketPacketError.needHandshake);
          return;
        }
        _rc4Key = rc4Key;
        _listener?.connectionHandshakeSuccess();
      },
    );
  }

  @override
  Future<void> sendLoginMessage() async {
    if (_rc4Key.isEmpty) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'JsonPacketManager',
        'sendLoginMessage called before handshake',
      );
      _delegate?.socketDidReceiveError(SocketPacketError.needHandshake);
      return;
    }
    final packet = JsonPacketBuilder(
      sequence: _nextSequence,
    ).loginPacket(userRc4Key: _rc4Key);
    _sendPacket(
      packet,
      onSuccess: (SocketPacketJson response) {
        _gid = response.gidFromLogin(_rc4Key);
        _listener?.connectionLoginSuccess();
      },
    );
  }

  @override
  Future<void> sendHeartbeatMessage() async {
    final packet = JsonPacketBuilder(sequence: _nextSequence).heartbeatPacket();
    _sendPacket(
      packet,
      onSuccess: (SocketPacketJson response) {
        if (response.responseCode == ResCodeType.success.rawValue) {
          _listener?.connectionDidReceiveHeartbeat();
        }
      },
    );
  }

  @override
  SocketPacket? sendMessage({required int type, required List<int> data}) {
    final packet = JsonPacketBuilder(sequence: _nextSequence).messagePacket(
      cmdType: type,
      busObject: const <String, dynamic>{},
      userRc4Key: _rc4Key,
      gid: _gid,
    );
    _connector.sendPacket(packet);
    return packet;
  }

  @override
  void sendMessageWithCallback({
    required int type,
    required Map<String, dynamic> dict,
    required void Function(SocketPacket packet) completion,
  }) {
    final packet = JsonPacketBuilder(sequence: _nextSequence).messagePacket(
      cmdType: type,
      busObject: dict,
      userRc4Key: _rc4Key,
      gid: _gid,
    );
    _sendPacket(
      packet,
      onSuccess: (SocketPacketJson response) {
        completion(response);
      },
    );
  }

  @override
  void requestJoinGroup(String groupId) {
    _gid = groupId;
    final packet = JsonPacketBuilder(sequence: _nextSequence).heartbeatPacket();
    _sendPacket(
      packet,
      onSuccess: (SocketPacketJson _) {
        _listener?.connectionDidJoinGroupSuccess();
      },
    );
  }

  @override
  void requestLeaveGroup(String groupId) {
    if (_gid == groupId) {
      _gid = '';
    }
    final packet = JsonPacketBuilder(sequence: _nextSequence).heartbeatPacket();
    _sendPacket(
      packet,
      onSuccess: (SocketPacketJson _) {
        _listener?.connectionDidLeaveGroupSuccess();
      },
    );
  }

  void dispose() {
    _isDisposed = true;
    _connector.disconnect();
  }

  void _sendPacket(
    SocketPacketJson packet, {
    required void Function(SocketPacketJson) onSuccess,
  }) {
    if (_isDisposed) {
      return;
    }

    final uid = SocketService.shared.uid;
    packet.header['re-ack'] = 'true';
    packet.header['long-uid'] = uid;
    packet.prepareHeader();

    _connector.sendPacket(
      packet,
      callback: (SocketPacket response) {
        if (response is SocketPacketTimeout) {
          _delegate?.socketDidReceiveError(SocketPacketError.other);
          return;
        }
        if (response is! SocketPacketJson) {
          return;
        }
        if (response.responseCode == ResCodeType.success.rawValue) {
          onSuccess(response);
        } else if (response.responseCode ==
            ResCodeType.needHandshake.rawValue) {
          _delegate?.socketDidReceiveError(SocketPacketError.needHandshake);
        } else if (response.responseCode == ResCodeType.needLogin.rawValue) {
          _delegate?.socketDidReceiveError(SocketPacketError.needLogin);
        } else {
          _delegate?.socketDidReceiveError(SocketPacketError.other);
        }
      },
    );
  }

  @override
  void socketDidConnect(SocketConnector connector) {
    _listener?.connectionDidConnect();
  }

  @override
  void socketDidDisconnect(SocketConnector connector, [Object? error]) {
    _listener?.connectionDidDisConnect();
  }

  @override
  void socketDidReceivePacket(SocketConnector connector, SocketPacket packet) {
    if (packet is! SocketPacketJson) {
      return;
    }

    if (_rc4Key.isNotEmpty) {
      packet.responseDict ??= packet.responseDictFromBody(_rc4Key);
    }

    _delegate?.socketDidReceiveMessage(packet.cmd, packet);

    if (packet.cmd == CmdType.unicast.rawValue && packet.responseDict != null) {
      _listener?.connectionDidReceivePayload(packet.responseDict!);
    }
  }
}
