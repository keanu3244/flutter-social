import 'dart:typed_data';

Uint8List writeUint8(int value) {
  final data = Uint8List(1);
  data[0] = value & 0xFF;
  return data;
}

Uint8List writeUint16(int value) {
  final data = Uint8List(2);
  final byteData = ByteData.view(data.buffer);
  byteData.setUint16(0, value & 0xFFFF, Endian.big);
  return data;
}

Uint8List writeUint32(int value) {
  final data = Uint8List(4);
  final byteData = ByteData.view(data.buffer);
  byteData.setUint32(0, value & 0xFFFFFFFF, Endian.big);
  return data;
}

Uint8List writeUint64(int value) {
  final data = Uint8List(8);
  final byteData = ByteData.view(data.buffer);
  byteData.setUint64(0, value, Endian.big);
  return data;
}

int readUint8(Uint8List data, int offset) {
  return data[offset];
}

int readUint16(Uint8List data, int offset) {
  final byteData = ByteData.sublistView(
    data,
    offset,
    offset + 2,
  );
  return byteData.getUint16(0, Endian.big);
}

int readUint32(Uint8List data, int offset) {
  final byteData = ByteData.sublistView(
    data,
    offset,
    offset + 4,
  );
  return byteData.getUint32(0, Endian.big);
}

int readUint64(Uint8List data, int offset) {
  final byteData = ByteData.sublistView(
    data,
    offset,
    offset + 8,
  );
  return byteData.getUint64(0, Endian.big);
}
