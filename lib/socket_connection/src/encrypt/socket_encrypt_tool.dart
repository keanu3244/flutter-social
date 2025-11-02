import 'dart:convert';
import 'dart:typed_data';

import 'package:basic_utils/basic_utils.dart';
import 'package:pointycastle/export.dart';

import '../packet/byte_utils.dart';
import 'socket_connection_encrypt.dart';

/// 复刻 Swift 侧的加解密接口，默认实现为纯 Dart 版本。
class SocketEncryptTool {
  SocketEncryptTool._();

  static final SocketEncryptTool instance = SocketEncryptTool._();

  static const String sharedRc4Key = 'ad695b8b';

  static const String _defaultPublicKeyPem = '''
-----BEGIN PUBLIC KEY-----
MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAkUrn9ee26eErfyJkuRLy
dCkE7fclptoxL6fMl4I61r7TsbzcvEjJnYZYWocLcoPulVognPC+cQk9in3u+Qsq
L6lgjPUG0YOuYjfhB1pZBEcHh7PIth8iAKKJUjuOCzi67OO41OXVT1bFVg184aY9
i+q7ANnCFzZV+kcrOPuQrdj3wZusAhPGbc/OdGif0iZ5QTdo+N1H2auPCR/oArtM
EgI6n21N4yrSI0vTtJTvfUCAEMZQT4w667HwjDVv22QY83deXM1wNYarCsl4yta5
ch9CajoZuTdlSS4v3Iyr51SbFEY88yyWwErN8zDeIIpQMoKZC/H0U1L5j2M/tAl0
JQIDAQAB
-----END PUBLIC KEY-----
''';

  SocketConnectionEncrypt? customEncrypt;

  Uint8List rc4(List<int> data, String key) {
    if (customEncrypt != null) {
      return Uint8List.fromList(customEncrypt!.rc4(data, key));
    }
    if (key.isEmpty) {
      return Uint8List.fromList(data);
    }
    final keyBytes = Uint8List.fromList(utf8.encode(key));
    final s = List<int>.generate(256, (index) => index);
    int j = 0;

    for (var i = 0; i < 256; i++) {
      j = (j + s[i] + keyBytes[i % keyBytes.length]) & 0xFF;
      final temp = s[i];
      s[i] = s[j];
      s[j] = temp;
    }

    final output = Uint8List(data.length);
    int i = 0;
    j = 0;

    for (var counter = 0; counter < data.length; counter++) {
      i = (i + 1) & 0xFF;
      j = (j + s[i]) & 0xFF;
      final temp = s[i];
      s[i] = s[j];
      s[j] = temp;
      final t = (s[i] + s[j]) & 0xFF;
      final k = s[t];
      output[counter] = data[counter] ^ k;
    }
    return output;
  }

  Uint8List encryptJson(Map<String, dynamic> payload, String key) {
    final jsonData = utf8.encode(jsonEncode(payload));
    return rc4(jsonData, key);
  }

  Uint8List enb({required int uid, required String rc4Key}) {
    if (customEncrypt != null) {
      final token = '$uid::plkfuyne820icnb8';
      final plain = _generateHandshakeData(rc4Key: rc4Key, token: token);
      final normalizedKey = _defaultPublicKeyPem
          .replaceAll('-----BEGIN PUBLIC KEY-----', '')
          .replaceAll('-----END PUBLIC KEY-----', '')
          .replaceAll('\n', '');
      return Uint8List.fromList(
        customEncrypt!.rsaEncrypt(plain, normalizedKey),
      );
    }
    final token = '$uid::plkfuyne820icnb8';
    final plain = _generateHandshakeData(rc4Key: rc4Key, token: token);
    return _rsaEncrypt(plain);
  }

  Uint8List _generateHandshakeData({
    required String rc4Key,
    required String token,
  }) {
    final tokenHashString = _md5Hex(token);
    final tokenHashBytes = utf8.encode(tokenHashString);
    final keyBytes = utf8.encode(rc4Key);
    final builder = BytesBuilder();
    builder.add(writeUint16(tokenHashBytes.length));
    builder.add(tokenHashBytes);
    builder.add(writeUint16(keyBytes.length));
    builder.add(keyBytes);
    return Uint8List.fromList(builder.toBytes());
  }

  Uint8List _rsaEncrypt(Uint8List data) {
    final RSAPublicKey publicKey = CryptoUtils.rsaPublicKeyFromPem(
      _defaultPublicKeyPem,
    );
    final cipher = PKCS1Encoding(RSAEngine())
      ..init(true, PublicKeyParameter<RSAPublicKey>(publicKey));

    final output = <int>[];
    final blockSize = cipher.inputBlockSize;
    for (var offset = 0; offset < data.length; offset += blockSize) {
      final end = (offset + blockSize < data.length)
          ? offset + blockSize
          : data.length;
      final chunk = data.sublist(offset, end);
      output.addAll(cipher.process(Uint8List.fromList(chunk)));
    }
    return Uint8List.fromList(output);
  }

  String _md5Hex(String source) {
    final bytes = utf8.encode(source);
    final digest = _Md5().convert(bytes);
    final buffer = StringBuffer();
    for (final value in digest) {
      buffer.write(value.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}

/// 轻量级 MD5 实现，避免外部依赖。
class _Md5 {
  static const List<int> _shiftAmounts = <int>[
    7,
    12,
    17,
    22,
    7,
    12,
    17,
    22,
    7,
    12,
    17,
    22,
    7,
    12,
    17,
    22,
    5,
    9,
    14,
    20,
    5,
    9,
    14,
    20,
    5,
    9,
    14,
    20,
    5,
    9,
    14,
    20,
    4,
    11,
    16,
    23,
    4,
    11,
    16,
    23,
    4,
    11,
    16,
    23,
    4,
    11,
    16,
    23,
    6,
    10,
    15,
    21,
    6,
    10,
    15,
    21,
    6,
    10,
    15,
    21,
    6,
    10,
    15,
    21,
  ];

  static const List<int> _constants = <int>[
    0xd76aa478,
    0xe8c7b756,
    0x242070db,
    0xc1bdceee,
    0xf57c0faf,
    0x4787c62a,
    0xa8304613,
    0xfd469501,
    0x698098d8,
    0x8b44f7af,
    0xffff5bb1,
    0x895cd7be,
    0x6b901122,
    0xfd987193,
    0xa679438e,
    0x49b40821,
    0xf61e2562,
    0xc040b340,
    0x265e5a51,
    0xe9b6c7aa,
    0xd62f105d,
    0x02441453,
    0xd8a1e681,
    0xe7d3fbc8,
    0x21e1cde6,
    0xc33707d6,
    0xf4d50d87,
    0x455a14ed,
    0xa9e3e905,
    0xfcefa3f8,
    0x676f02d9,
    0x8d2a4c8a,
    0xfffa3942,
    0x8771f681,
    0x6d9d6122,
    0xfde5380c,
    0xa4beea44,
    0x4bdecfa9,
    0xf6bb4b60,
    0xbebfbc70,
    0x289b7ec6,
    0xeaa127fa,
    0xd4ef3085,
    0x04881d05,
    0xd9d4d039,
    0xe6db99e5,
    0x1fa27cf8,
    0xc4ac5665,
    0xf4292244,
    0x432aff97,
    0xab9423a7,
    0xfc93a039,
    0x655b59c3,
    0x8f0ccc92,
    0xffeff47d,
    0x85845dd1,
    0x6fa87e4f,
    0xfe2ce6e0,
    0xa3014314,
    0x4e0811a1,
    0xf7537e82,
    0xbd3af235,
    0x2ad7d2bb,
    0xeb86d391,
  ];

  List<int> convert(List<int> input) {
    final originalLengthInBits = input.length * 8;
    final paddingLength = _calculatePadding(input.length);

    final padded = Uint8List(input.length + paddingLength + 8)
      ..setAll(0, input);
    padded[input.length] = 0x80;

    final byteData = ByteData.view(padded.buffer);
    byteData.setUint32(
      padded.lengthInBytes - 8,
      originalLengthInBits & 0xFFFFFFFF,
      Endian.little,
    );
    byteData.setUint32(
      padded.lengthInBytes - 4,
      (originalLengthInBits >> 32) & 0xFFFFFFFF,
      Endian.little,
    );

    var a = 0x67452301;
    var b = 0xefcdab89;
    var c = 0x98badcfe;
    var d = 0x10325476;

    for (var offset = 0; offset < padded.lengthInBytes; offset += 64) {
      final chunk = List<int>.generate(16, (i) {
        final start = offset + i * 4;
        return byteData.getUint32(start, Endian.little);
      });

      var aa = a;
      var bb = b;
      var cc = c;
      var dd = d;

      for (var i = 0; i < 64; i++) {
        int f;
        int g;
        if (i < 16) {
          f = (b & c) | ((~b) & d);
          g = i;
        } else if (i < 32) {
          f = (d & b) | ((~d) & c);
          g = (5 * i + 1) % 16;
        } else if (i < 48) {
          f = b ^ c ^ d;
          g = (3 * i + 5) % 16;
        } else {
          f = c ^ (b | (~d));
          g = (7 * i) % 16;
        }

        final temp = d;
        d = c;
        c = b;
        final sum = (a + f + _constants[i] + chunk[g]) & 0xFFFFFFFF;
        final rotated = _leftRotate(sum, _shiftAmounts[i]);
        b = (b + rotated) & 0xFFFFFFFF;
        a = temp;
      }

      a = (a + aa) & 0xFFFFFFFF;
      b = (b + bb) & 0xFFFFFFFF;
      c = (c + cc) & 0xFFFFFFFF;
      d = (d + dd) & 0xFFFFFFFF;
    }

    final result = BytesBuilder();
    for (final value in [a, b, c, d]) {
      final buffer = Uint8List(4);
      final view = ByteData.view(buffer.buffer);
      view.setUint32(0, value, Endian.little);
      result.add(buffer);
    }
    return result.toBytes();
  }

  int _calculatePadding(int length) {
    var padding = 56 - (length % 64);
    if (padding <= 0) {
      padding += 64;
    }
    return padding;
  }

  int _leftRotate(int value, int shift) {
    return ((value << shift) & 0xFFFFFFFF) | (value >> (32 - shift));
  }
}
