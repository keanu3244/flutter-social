import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'rsa_keys.dart';

/// 加密工具类
/// 提供AES、RSA加密功能，对应JavaScript版本的加密逻辑
class EncryptUtils {
  /// 单例模式
  static final EncryptUtils _instance = EncryptUtils._internal();
  factory EncryptUtils() => _instance;
  EncryptUtils._internal();

  /// 生成的AES密钥
  late final String _aesKey;
  bool _initialized = false;

  /// RSA加密器（默认公钥）
  late final Encrypter _rsaEncrypter;

  /// RSA加密器（金融公钥）
  late final Encrypter _yeeRsaEncrypter;

  /// 初始化加密工具
  void init() {
    if (_initialized) return;
    // 生成16位随机AES密钥
    _aesKey = _createAesKey();

    // 初始化RSA加密器（与JS保持一致，使用PKCS1）
    final rsaKey = RSAKeyParser().parse(RSAKeys.rsaPublicKey);
    _rsaEncrypter = Encrypter(
      RSA(publicKey: rsaKey as dynamic, encoding: RSAEncoding.PKCS1),
    );

    // 初始化金融RSA加密器（与JS保持一致，使用PKCS1）
    final yeeRsaKey = RSAKeyParser().parse(RSAKeys.yeeRsaPublicKeyFiance);
    _yeeRsaEncrypter = Encrypter(
      RSA(publicKey: yeeRsaKey as dynamic, encoding: RSAEncoding.PKCS1),
    );
    _initialized = true;
  }

  /// 获取当前AES密钥
  String get aesKey => _aesKey;

  /// 生成16位的随机字符串
  /// 对应JavaScript的createAesKey函数
  String _createAesKey() {
    const int expect = 16;
    String str = '';

    while (str.length < expect) {
      // 生成随机字符串，类似JavaScript的Math.random().toString(36).substr(2)
      final random = Random();
      final randomStr = random.nextInt(0x7FFFFFFF).toRadixString(36);
      str += randomStr;
    }

    return str.substring(0, expect);
  }

  /// RSA加密AES密钥
  /// 对应JavaScript的encryptWithRSA函数
  String? encryptWithRSA() {
    try {
      final encrypted = _rsaEncrypter.encrypt(_aesKey);
      return encrypted.base64;
    } catch (e) {
      appLogger.logger.e('RSA加密失败: $e');
      return null;
    }
  }

  /// 金融RSA加密指定数据
  /// 对应JavaScript的encryptDataWithRSA函数
  String? encryptDataWithRSA(String data) {
    try {
      final encrypted = _yeeRsaEncrypter.encrypt(data);
      return encrypted.base16; // 返回16进制
    } catch (e) {
      appLogger.logger.e('金融RSA加密失败: $e');
      return null;
    }
  }

  String rsaUuid(String uuid) {
    try {
      final publicKey = RSAKeyParser().parse(RSAKeys.uuidRsaPublicKey);
      final encrypter = Encrypter(
        RSA(publicKey: publicKey as dynamic, encoding: RSAEncoding.PKCS1),
      );
      final encrypted = encrypter.encrypt(uuid); // UTF-8
      return encrypted.base16;
    } catch (_) {
      return '';
    }
  }

  /// AES加密
  /// 对应JavaScript的aesEncrypt函数
  /// [message] 待加密数据，支持String、Map、List等类型
  /// [key] 加密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesEncrypt(dynamic message, {String? key, String? ivKey}) {
    final encryptKey = key ?? _aesKey;
    final encryptIv = ivKey ?? _aesKey;

    try {
      // 按CryptoJS一致：使用UTF8字节作为Key/IV，CBC + PKCS7
      final keyBytes = Key.fromUtf8(encryptKey);
      final iv = IV.fromUtf8(encryptIv);
      final encrypter = Encrypter(
        AES(keyBytes, mode: AESMode.cbc, padding: 'PKCS7'),
      );

      final encrypted = encrypter.encrypt(json.encode(message), iv: iv);
      return encrypted.base64;
    } catch (e) {
      appLogger.logger.e('AES加密失败: $e');
      return '';
    }
  }

  /// AES解密
  /// 对应JavaScript的aesDecrypt函数
  /// [ciphertext] 待解密数据
  /// [key] 解密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesDecrypt(String ciphertext, {String? key, String? ivKey}) {
    final decryptKey = key ?? _aesKey;
    final decryptIv = ivKey ?? _aesKey;

    try {
      final keyBytes = Key.fromUtf8(decryptKey);
      final iv = IV.fromUtf8(decryptIv);
      final encrypter = Encrypter(
        AES(keyBytes, mode: AESMode.cbc, padding: 'PKCS7'),
      );

      final encrypted = Encrypted.fromBase64(ciphertext);
      final decrypted = encrypter.decrypt(encrypted, iv: iv);
      return decrypted;
    } catch (e) {
      appLogger.logger.e('AES解密失败: $e');
      return '';
    }
  }

  /// Base64编码
  /// 对应JavaScript的toBase64Encode函数
  String toBase64Encode(String data) {
    try {
      final bytes = utf8.encode(data);
      return base64.encode(bytes);
    } catch (e) {
      appLogger.logger.e('Base64编码失败: $e');
      return '';
    }
  }

  /// Base64解码
  String base64Decode(String encoded) {
    try {
      final bytes = base64.decode(encoded);
      return utf8.decode(bytes);
    } catch (e) {
      appLogger.logger.e('Base64解码失败: $e');
      return '';
    }
  }
}

extension Hexadecimal on List<int> {
  String toHexString() {
    final buffer = StringBuffer();
    for (final byte in this) {
      buffer.write(byte.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}

/// 全局加密工具实例
final encryptUtils = EncryptUtils();
