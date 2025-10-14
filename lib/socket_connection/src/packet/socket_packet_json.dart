import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import '../log/socket_logger.dart';
import '../encrypt/socket_encrypt_tool.dart';
import 'byte_utils.dart';
import 'packet_constants.dart';
import 'socket_packet.dart';

class SocketPacketJson extends SocketPacket {
  SocketPacketJson({
    required int mark,
    required int version,
    required int basic,
    required int cmd,
    required int sequence,
    required int uid,
    required int session,
    required int responseCode,
    List<int>? bodyBytes,
    Map<String, dynamic>? header,
    int headerLength = 0,
  })  : mark = mark,
        version = version,
        basic = basic,
        cmd = cmd,
        uid = uid,
        session = session,
        bodyLength = bodyBytes?.length ?? 0,
        headerLength = headerLength,
        header = header ?? <String, dynamic>{},
        body = bodyBytes == null ? null : Uint8List.fromList(bodyBytes),
        super(
          sequence: sequence,
          responseCode: responseCode,
          responseDict: null,
        );

  static const int headerSize = 20;

  int mark;
  int version;
  int basic;
  int cmd;
  int uid;
  int session;
  int bodyLength;
  int headerLength;
  Map<String, dynamic> header;
  Uint8List? body;

  bool get hasHeader => (mark & 0x80) == 0x80;

  factory SocketPacketJson.fromHeader(Uint8List data) {
    if (data.lengthInBytes != headerSize) {
      throw ArgumentError.value(
        data.lengthInBytes,
        'data.lengthInBytes',
        'JSON packet header must be $headerSize bytes',
      );
    }

    var offset = 0;
    final mark = readUint8(data, offset);
    offset += 1;

    final version = readUint16(data, offset);
    offset += 2;

    final basic = readUint8(data, offset);
    offset += 1;

    final cmd = readUint16(data, offset);
    offset += 2;

    final sequence = readUint16(data, offset);
    offset += 2;

    final uid = readUint32(data, offset);
    offset += 4;

    final session = readUint32(data, offset);
    offset += 4;

    final responseCode = readUint16(data, offset);
    offset += 2;

    final bodyLength = readUint16(data, offset);

    return SocketPacketJson(
      mark: mark,
      version: version,
      basic: basic,
      cmd: cmd,
      sequence: sequence,
      uid: uid,
      session: session,
      responseCode: responseCode,
      bodyBytes: null,
    )..bodyLength = bodyLength;
  }

  void fillBody(Uint8List data) {
    body = Uint8List.fromList(data);
    bodyLength = data.lengthInBytes;
  }

  void fillHeaderBytes(Uint8List data) {
    headerLength = data.lengthInBytes;
    try {
      final decoded =
          jsonDecode(utf8.decode(data, allowMalformed: true)) as Map;
      header = decoded.map<String, dynamic>(
        (key, value) => MapEntry(key.toString(), value),
      );
    } catch (error, stackTrace) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'SocketPacketJson',
        'Failed to decode header json',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void setHeader(Map<String, dynamic> map) {
    header = Map<String, dynamic>.from(map);
    headerLength = utf8.encode(jsonEncode(header)).length;
  }

  void setBody(Map<String, dynamic> payload) {
    body = Uint8List.fromList(utf8.encode(jsonEncode(payload)));
    bodyLength = body!.lengthInBytes;
  }

  void prepareHeader() {
    if (hasHeader && header.isNotEmpty) {
      headerLength = utf8.encode(jsonEncode(header)).length;
    }
  }

  String? rc4KeyFromHandshake() {
    final data = body;
    if (data == null || data.isEmpty) {
      return null;
    }
    final decrypted = SocketEncryptTool.instance.rc4(
      data,
      SocketEncryptTool.sharedRc4Key,
    );
    try {
      final json = jsonDecode(utf8.decode(decrypted)) as Map;
      return json['key'] as String?;
    } catch (error, stackTrace) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'SocketPacketJson',
        'Failed to parse handshake body',
        error: error,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  String gidFromLogin(String userRc4Key) {
    final data = body;
    if (data == null || data.isEmpty) {
      return '';
    }
    final decrypted = SocketEncryptTool.instance.rc4(data, userRc4Key);
    final decompressed = _maybeDecompress(decrypted);
    try {
      final json = jsonDecode(utf8.decode(decompressed)) as Map;
      if ((json['retcode'] as int?) == 0) {
        return (json['gid'] as String?) ?? '';
      }
    } catch (error, stackTrace) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'SocketPacketJson',
        'Failed to parse login body',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return '';
  }

  Map<String, dynamic>? responseDictFromBody(String userRc4Key) {
    final data = body;
    if (data == null || data.isEmpty) {
      return null;
    }
    List<int> effective = data;
    if (cmd != CmdType.broadcast.rawValue) {
      effective = SocketEncryptTool.instance.rc4(data, userRc4Key);
    }
    final decompressed = _maybeDecompress(Uint8List.fromList(effective));
    try {
      final json = jsonDecode(utf8.decode(decompressed)) as Map;
      return json.map<String, dynamic>(
        (key, value) => MapEntry(key.toString(), value),
      );
    } catch (error, stackTrace) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'SocketPacketJson',
        'Failed to decode response body',
        error: error,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  @override
  List<int> toBytes() {
    final builder = BytesBuilder();
    builder.add(writeUint8(mark));
    builder.add(writeUint16(version));
    builder.add(writeUint8(basic));
    builder.add(writeUint16(cmd));
    builder.add(writeUint16(sequence));
    builder.add(writeUint32(uid));
    builder.add(writeUint32(session));
    builder.add(writeUint16(responseCode));
    builder.add(writeUint16(body?.lengthInBytes ?? 0));
    if (body != null && body!.isNotEmpty) {
      builder.add(body!);
    }
    if (hasHeader && header.isNotEmpty) {
      final headerData = utf8.encode(jsonEncode(header));
      builder.add(writeUint32(headerData.length));
      builder.add(headerData);
    }
    return builder.toBytes();
  }

  Uint8List _maybeDecompress(Uint8List data) {
    if (_isGzip(data)) {
      try {
        return Uint8List.fromList(gzip.decoder.convert(data));
      } catch (error, stackTrace) {
        SocketLogger.shared.log(
          SocketLogLevel.error,
          'SocketPacketJson',
          'GZip decode failed',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return data;
  }

  bool _isGzip(Uint8List data) {
    return data.lengthInBytes >= 2 && data[0] == 0x1f && data[1] == 0x8b;
  }
}
