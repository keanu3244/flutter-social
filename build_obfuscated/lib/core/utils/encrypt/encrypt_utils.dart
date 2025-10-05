import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'rsa_keys.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}

/// 加密工具类
/// 提供AES、RSA加密功能，对应JavaScript版本的加密逻辑
class tvO6GZbxuUPt {
  /// 单例模式
  static final tvO6GZbxuUPt _fYOgQPbuhPRm = tvO6GZbxuUPt._internal();
  factory tvO6GZbxuUPt() => _fYOgQPbuhPRm;
  tvO6GZbxuUPt._internal();

  /// 生成的AES密钥
  late final String _f3GoNrc9k1je;
  bool _fUCHGOSfPPgb = false;

  /// RSA加密器（默认公钥）
  late final Encrypter _fquoqkcS0ooC;

  /// RSA加密器（金融公钥）
  late final Encrypter _fAUB5icihU9K;

  /// 初始化加密工具
  void init() {
    if (_fUCHGOSfPPgb) return;
    // 生成16位随机AES密钥
    _f3GoNrc9k1je = _mJDl5jNnMaS();

    // 初始化RSA加密器（与JS保持一致，使用PKCS1）
    final lwUc9scK2gRG = RSAKeyParser().parse(tt5GqV2hc6B.rsaPublicKey);
    _fquoqkcS0ooC = Encrypter(
        RSA(publicKey: lwUc9scK2gRG as dynamic, encoding: RSAEncoding.PKCS1));

    // 初始化金融RSA加密器（与JS保持一致，使用PKCS1）
    final lIvm9LrIXujb =
        RSAKeyParser().parse(tt5GqV2hc6B.yeeRsaPublicKeyFiance);
    _fAUB5icihU9K = Encrypter(
        RSA(publicKey: lIvm9LrIXujb as dynamic, encoding: RSAEncoding.PKCS1));
    _fUCHGOSfPPgb = true;
  }

  /// 获取当前AES密钥
  String get aesKey => _f3GoNrc9k1je;

  /// 生成16位的随机字符串
  /// 对应JavaScript的createAesKey函数
  String _mJDl5jNnMaS() {
    const int lHnhl0SZkr7 = 16;
    String lCdgak4lu6eb = '';

    while (lCdgak4lu6eb.length < lHnhl0SZkr7) {
      // 生成随机字符串，类似JavaScript的Math.random().toString(36).substr(2)
      final ln3YpacC8PzN = Random();
      final la0SmKbhp2YL = ln3YpacC8PzN.nextInt(0x7FFFFFFF).toRadixString(36);
      lCdgak4lu6eb += la0SmKbhp2YL;
    }

    return lCdgak4lu6eb.substring(0, lHnhl0SZkr7);
  }

  /// RSA加密AES密钥
  /// 对应JavaScript的encryptWithRSA函数
  String? encryptWithRSA() {
    try {
      final l1f6kHbW3dTs = _fquoqkcS0ooC.encrypt(_f3GoNrc9k1je);
      return l1f6kHbW3dTs.base64;
    } catch (e) {
      vv2M49bh76Ol.e('RSA加密失败: $e');
      return null;
    }
  }

  /// 金融RSA加密指定数据
  /// 对应JavaScript的encryptDataWithRSA函数
  String? encryptDataWithRSA(String pYaE3jC8Nvg) {
    try {
      final lSFHLqYosgG = _fAUB5icihU9K.encrypt(pYaE3jC8Nvg);
      return lSFHLqYosgG.base16; // 返回16进制
    } catch (e) {
      vv2M49bh76Ol.e('金融RSA加密失败: $e');
      return null;
    }
  }

  String rsaUuid(String puXIPK6ghggb) {
    try {
      final l9YoSLbG5xb0 = RSAKeyParser().parse(tt5GqV2hc6B.uuidRsaPublicKey);
      final lJ4HzfcqyOC5 = Encrypter(
          RSA(publicKey: l9YoSLbG5xb0 as dynamic, encoding: RSAEncoding.PKCS1));
      final lalvJjbAaz1b = lJ4HzfcqyOC5.encrypt(puXIPK6ghggb); // UTF-8
      return lalvJjbAaz1b.base16;
    } catch (_) {
      return '';
    }
  }

  /// AES加密
  /// 对应JavaScript的aesEncrypt函数
  /// [pvYRqmb0xLSdb] 待加密数据，支持String、Map、List等类型
  /// [key] 加密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesEncrypt(dynamic pvYRqmb0xLSdb, {String? key, String? ivKey}) {
    final lUrANUyI01D = key ?? _f3GoNrc9k1je;
    final lHNtupwgqHY = ivKey ?? _f3GoNrc9k1je;

    try {
      // 按CryptoJS一致：使用UTF8字节作为Key/IV，CBC + PKCS7
      final lAN6uZnKsFab = Key.fromUtf8(lUrANUyI01D);
      final lJWl07Zg9heb = IV.fromUtf8(lHNtupwgqHY);
      final l6NAHXb15Bchb = Encrypter(AES(lAN6uZnKsFab,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            121,
            244,
            81,
            97,
            153,
            130,
            196,
            93,
            196,
            134,
            254,
            84
          ], <int>[
            141,
            51,
            185,
            197,
            194
          ], <int>[
            23,
            65,
            83,
            191,
            196,
            126,
            170,
            31,
            75,
            214,
            120,
            240,
            229,
            22,
            104,
            72
          ])));

      final liRbuTbBSQGZ =
          l6NAHXb15Bchb.encrypt(json.encode(pvYRqmb0xLSdb), iv: lJWl07Zg9heb);
      return liRbuTbBSQGZ.base64;
    } catch (e) {
      vv2M49bh76Ol.e('AES加密失败: $e');
      return '';
    }
  }

  /// AES解密
  /// 对应JavaScript的aesDecrypt函数
  /// [pusnd1RV0kN] 待解密数据
  /// [key] 解密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesDecrypt(String pusnd1RV0kN, {String? key, String? ivKey}) {
    final lrB2GscJRLwY = key ?? _f3GoNrc9k1je;
    final ljxQ7vv2bTH = ivKey ?? _f3GoNrc9k1je;

    try {
      final l8wxuLbwGkln = Key.fromUtf8(lrB2GscJRLwY);
      final lVoLMMbPt9zf = IV.fromUtf8(ljxQ7vv2bTH);
      final l2IqenfS636 = Encrypter(AES(l8wxuLbwGkln,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            82,
            80,
            180,
            94,
            138,
            178,
            176,
            71,
            220,
            211,
            23,
            57
          ], <int>[
            232,
            246,
            156,
            130,
            189
          ], <int>[
            92,
            168,
            189,
            116,
            119,
            195,
            199,
            158,
            61,
            28,
            9,
            105,
            172,
            216,
            115,
            88
          ])));

      final lSqgkHCL6sj = Encrypted.fromBase64(pusnd1RV0kN);
      final lNCOw8bmSjlcb = l2IqenfS636.decrypt(lSqgkHCL6sj, iv: lVoLMMbPt9zf);
      return lNCOw8bmSjlcb;
    } catch (e) {
      vv2M49bh76Ol.e('AES解密失败: $e');
      return '';
    }
  }

  /// Base64编码
  /// 对应JavaScript的toBase64Encode函数
  String toBase64Encode(String p2GcnPbMMDP1) {
    try {
      final l0xHiWGXHGv = utf8.encode(p2GcnPbMMDP1);
      return base64.encode(l0xHiWGXHGv);
    } catch (e) {
      vv2M49bh76Ol.e('Base64编码失败: $e');
      return '';
    }
  }

  /// Base64解码
  String base64Decode(String pP7Qgobt2yif) {
    try {
      final lRaRABbiQTTfb = base64.decode(pP7Qgobt2yif);
      return utf8.decode(lRaRABbiQTTfb);
    } catch (e) {
      vv2M49bh76Ol.e('Base64解码失败: $e');
      return '';
    }
  }
}

extension Hexadecimal on List<int> {
  String toHexString() {
    final ltyz6ccMxKNg = StringBuffer();
    for (final byte in this) {
      ltyz6ccMxKNg.write(byte.toRadixString(16).padLeft(
          2,
          _obfStr(<int>[
            144,
            165,
            128,
            194,
            206,
            41,
            222,
            253,
            228,
            69,
            203,
            95
          ], <int>[
            140
          ], <int>[
            78,
            199,
            135,
            246,
            57,
            153,
            156,
            146,
            84,
            131,
            32,
            122,
            142,
            6,
            164,
            191
          ])));
    }
    return ltyz6ccMxKNg.toString();
  }
}

/// 全局加密工具实例
final vAaZAAlurxI = tvO6GZbxuUPt();
