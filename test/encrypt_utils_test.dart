import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:inke_1v1_demo/core/utils/encrypt/index.dart';

void main() {
  group('Encrypt Utils', () {
    setUp(() {
      // 初始化，内部会生成随机AES_KEY并准备RSA
      encryptUtils.init();
    });

    test('AES roundtrip with default generated key/iv', () {
      const plaintext = 'Hello世界123';
      final encrypted = aesEncrypt(plaintext);
      final decrypted = aesDecrypt(encrypted);
      expect(decrypted, plaintext);
    });

    test('AES roundtrip with custom key/iv (16 chars)', () {
      const key = '1234567890abcdef';
      const plaintext = 'hello custom key';
      final encrypted = aesEncrypt(plaintext, key: key, ivKey: key);
      final decrypted = aesDecrypt(encrypted, key: key, ivKey: key);
      expect(decrypted, plaintext);
    });

    test('AES encrypt object as JSON string', () {
      final data = {'a': 1, 'b': 'str', 'c': true};
      final encrypted = aesEncrypt(data);
      final decrypted = aesDecrypt(encrypted);
      expect(decrypted, jsonEncode(data));
    });

    test('RSA encrypt AES key returns base64 string decodable', () {
      final enc = encryptWithRSA();
      expect(enc, isNotNull);
      // 可被base64正确解码
      final bytes = base64Decode(enc!);
      expect(bytes, isNotEmpty);
    });

    test('Finance RSA encrypt returns hex string', () {
      final hex = encryptDataWithRSA('test-data');
      expect(hex, isNotNull);
      final hexRe = RegExp(r'^[0-9A-Fa-f]+$');
      expect(hexRe.hasMatch(hex!), isTrue);
    });

    // Dart 对大整数原生支持 BigInt，如需按字符串传递可自行处理
  });
}
