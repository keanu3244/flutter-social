import 'dart:typed_data';

import '../encrypt/socket_encrypt_tool.dart';
import '../log/socket_logger.dart';
import '../service/socket_service.dart';
import 'byte_utils.dart';
import 'packet_constants.dart';
import 'socket_packet_json.dart';

class JsonPacketBuilder {
  JsonPacketBuilder({required int sequence}) : _sequence = sequence;

  final int _sequence;

  SocketPacketJson handshakePacket() {
    final service = SocketService.shared;
    final builder = BytesBuilder();
    builder.add(writeUint16(1));
    builder.add(writeUint8(0));
    try {
      final rsaData = SocketEncryptTool.instance.enb(
        uid: service.uid,
        rc4Key: SocketEncryptTool.sharedRc4Key,
      );
      if (rsaData.isNotEmpty) {
        builder.add(rsaData);
      }
    } catch (error, stackTrace) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'JsonPacketBuilder',
        'Failed to build handshake encryption payload',
        error: error,
        stackTrace: stackTrace,
      );
    }

    final packet = _basePacket(cmd: CmdType.handshake.rawValue)
      ..fillBody(Uint8List.fromList(builder.toBytes()));
    return packet;
  }

  SocketPacketJson loginPacket({required String userRc4Key}) {
    final service = SocketService.shared;
    final uid = service.uid;
    final loginData = <String, dynamic>{
      'uid': uid,
      'bus_buf': <String, dynamic>{'uid': uid.toString()},
    };

    final encoded = SocketEncryptTool.instance.encryptJson(
      loginData,
      userRc4Key,
    );

    final packet = _basePacket(cmd: CmdType.login.rawValue)
      ..fillBody(Uint8List.fromList(encoded));
    return packet;
  }

  SocketPacketJson heartbeatPacket() {
    return _basePacket(cmd: CmdType.heartbeat.rawValue);
  }

  SocketPacketJson messagePacket({
    required int cmdType,
    required Map<String, dynamic> busObject,
    required String userRc4Key,
    required String gid,
  }) {
    final payload = <String, dynamic>{
      'cmd': cmdType,
      'gid': gid,
      'bus_buf': busObject,
    };

    final data = SocketEncryptTool.instance.encryptJson(payload, userRc4Key);

    final packet = _basePacket(cmd: cmdType)
      ..fillBody(Uint8List.fromList(data));
    return packet;
  }

  SocketPacketJson _basePacket({required int cmd}) {
    final service = SocketService.shared;
    final uid = service.uid;
    final mark = cmd == CmdType.heartbeat.rawValue
        ? MarkType.extend.rawValue
        : MarkType.extend.rawValue;
    return SocketPacketJson(
      mark: mark,
      version: 0,
      basic: 0,
      cmd: cmd,
      sequence: _sequence,
      uid: uid,
      session: 0,
      responseCode: ResCodeType.success.rawValue,
    )..header = <String, dynamic>{};
  }
}
