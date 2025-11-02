import 'dart:typed_data';

import '../log/socket_logger.dart';
import '../packet/socket_packet.dart';
import '../packet/socket_packet_json.dart';

typedef PacketConsumer = void Function(SocketPacket packet);

enum _ReadStep { header, body, tailHeaderLength, tailHeader }

class SocketPacketReader {
  SocketPacketReader({required this.onPacket});

  final PacketConsumer onPacket;

  _ReadStep _step = _ReadStep.header;
  final List<int> _buffer = <int>[];
  SocketPacketJson? _currentPacket;
  int _expected = SocketPacketJson.headerSize;

  void addData(Uint8List data) {
    _buffer.addAll(data);
    _consume();
  }

  void reset() {
    _buffer.clear();
    _currentPacket = null;
    _step = _ReadStep.header;
    _expected = SocketPacketJson.headerSize;
  }

  void _consume() {
    while (_buffer.length >= _expected) {
      switch (_step) {
        case _ReadStep.header:
          final headerBytes = Uint8List.fromList(_buffer.sublist(0, _expected));
          _buffer.removeRange(0, _expected);
          try {
            _currentPacket = SocketPacketJson.fromHeader(headerBytes);
          } catch (error, stackTrace) {
            SocketLogger.shared.log(
              SocketLogLevel.error,
              'SocketPacketReader',
              'Failed to parse header',
              error: error,
              stackTrace: stackTrace,
            );
            _resetToHeader();
            continue;
          }
          final bodyLength = _currentPacket!.bodyLength;
          if (bodyLength > 0) {
            _step = _ReadStep.body;
            _expected = bodyLength;
          } else if (_currentPacket!.hasHeader) {
            _step = _ReadStep.tailHeaderLength;
            _expected = 4;
          } else {
            _emitPacket();
          }
          break;
        case _ReadStep.body:
          final bodyBytes = Uint8List.fromList(_buffer.sublist(0, _expected));
          _buffer.removeRange(0, _expected);
          _currentPacket?.fillBody(bodyBytes);
          if (_currentPacket?.hasHeader == true) {
            _step = _ReadStep.tailHeaderLength;
            _expected = 4;
          } else {
            _emitPacket();
          }
          break;
        case _ReadStep.tailHeaderLength:
          final headerLengthBytes = Uint8List.fromList(_buffer.sublist(0, 4));
          _buffer.removeRange(0, 4);
          final headerLength = ByteData.sublistView(
            headerLengthBytes,
          ).getUint32(0, Endian.big);
          if (headerLength > 0) {
            _step = _ReadStep.tailHeader;
            _expected = headerLength;
          } else {
            _emitPacket();
          }
          break;
        case _ReadStep.tailHeader:
          final headerBytes = Uint8List.fromList(_buffer.sublist(0, _expected));
          _buffer.removeRange(0, _expected);
          _currentPacket?.fillHeaderBytes(headerBytes);
          _emitPacket();
          break;
      }
    }
  }

  void _emitPacket() {
    final packet = _currentPacket;
    if (packet != null) {
      onPacket(packet);
    }
    _resetToHeader();
  }

  void _resetToHeader() {
    _currentPacket = null;
    _step = _ReadStep.header;
    _expected = SocketPacketJson.headerSize;
  }
}
