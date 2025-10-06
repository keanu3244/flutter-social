import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'rsa_keys.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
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
class t06CTjcQvHzr {
  /// 单例模式
  static final t06CTjcQvHzr _fyDCOTbZ37ycb = t06CTjcQvHzr._internal();
  factory t06CTjcQvHzr() => _fyDCOTbZ37ycb;
  t06CTjcQvHzr._internal();

  /// 生成的AES密钥
  late final String _fBRIHVbD1rtN;
  bool _fEk9YAQIMJt = false;

  /// RSA加密器（默认公钥）
  late final Encrypter _fMyFehceCHAL;

  /// RSA加密器（金融公钥）
  late final Encrypter _fDPmVoccxeFk;

  /// 初始化加密工具
  void init() {
    if (_fEk9YAQIMJt) return;
    // 生成16位随机AES密钥
    _fBRIHVbD1rtN = _m2vaUlmiu7fb();

    // 初始化RSA加密器（与JS保持一致，使用PKCS1）
    final lrDzeybQa0Meb = RSAKeyParser().parse(t23MYAH2P7r.rsaPublicKey);
    _fMyFehceCHAL = Encrypter(
        RSA(publicKey: lrDzeybQa0Meb as dynamic, encoding: RSAEncoding.PKCS1));

    // 初始化金融RSA加密器（与JS保持一致，使用PKCS1）
    final lF5pFjL1lJX = RSAKeyParser().parse(t23MYAH2P7r.yeeRsaPublicKeyFiance);
    _fDPmVoccxeFk = Encrypter(
        RSA(publicKey: lF5pFjL1lJX as dynamic, encoding: RSAEncoding.PKCS1));
    _fEk9YAQIMJt = true;
  }

  /// 获取当前AES密钥
  String get aesKey => _fBRIHVbD1rtN;

  /// 生成16位的随机字符串
  /// 对应JavaScript的createAesKey函数
  String _m2vaUlmiu7fb() {
    const int lYwEfQtitWH = 16;
    String lw5zeRmMv56 = '';

    while (lw5zeRmMv56.length < lYwEfQtitWH) {
      // 生成随机字符串，类似JavaScript的Math.random().toString(36).substr(2)
      final lAHnLxbzSHKI = Random();
      final lpOSCKbMXPet = lAHnLxbzSHKI.nextInt(0x7FFFFFFF).toRadixString(36);
      lw5zeRmMv56 += lpOSCKbMXPet;
    }

    return lw5zeRmMv56.substring(0, lYwEfQtitWH);
  }

  /// RSA加密AES密钥
  /// 对应JavaScript的encryptWithRSA函数
  String? encryptWithRSA() {
    try {
      final lW48y1b66U4s = _fMyFehceCHAL.encrypt(_fBRIHVbD1rtN);
      return lW48y1b66U4s.base64;
    } catch (e) {
      vQN4V4bC0alI.e('RSA加密失败: $e');
      return null;
    }
  }

  /// 金融RSA加密指定数据
  /// 对应JavaScript的encryptDataWithRSA函数
  String? encryptDataWithRSA(String pufKRPwn8Wc) {
    try {
      final lD9qaibTY8z5 = _fDPmVoccxeFk.encrypt(pufKRPwn8Wc);
      return lD9qaibTY8z5.base16; // 返回16进制
    } catch (e) {
      vQN4V4bC0alI.e('金融RSA加密失败: $e');
      return null;
    }
  }

  String rsaUuid(String p9oYhA0m8ty) {
    try {
      final l3q3R8bW3cPi = RSAKeyParser().parse(t23MYAH2P7r.uuidRsaPublicKey);
      final lztAevcCW7hV = Encrypter(
          RSA(publicKey: l3q3R8bW3cPi as dynamic, encoding: RSAEncoding.PKCS1));
      final lTmssmB6UbM = lztAevcCW7hV.encrypt(p9oYhA0m8ty); // UTF-8
      return lTmssmB6UbM.base16;
    } catch (_) {
      return '';
    }
  }

  /// AES加密
  /// 对应JavaScript的aesEncrypt函数
  /// [p6n3jObYKpoB] 待加密数据，支持String、Map、List等类型
  /// [key] 加密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesEncrypt(dynamic p6n3jObYKpoB, {String? key, String? ivKey}) {
    final l8mJajbmfkXcb = key ?? _fBRIHVbD1rtN;
    final lejU9skhD4Z = ivKey ?? _fBRIHVbD1rtN;

    try {
      // 按CryptoJS一致：使用UTF8字节作为Key/IV，CBC + PKCS7
      final lj29cOlPstk = Key.fromUtf8(l8mJajbmfkXcb);
      final lYuV2xVemIjb = IV.fromUtf8(lejU9skhD4Z);
      final lHjoWEbvrXtv = Encrypter(AES(lj29cOlPstk,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            116,
            35,
            226,
            21,
            14,
            156,
            27,
            123,
            240,
            21,
            119,
            236
          ], <int>[
            148,
            184,
            1,
            21,
            30
          ], <int>[
            35,
            208,
            59,
            179,
            12,
            47,
            139,
            225,
            18,
            142,
            214,
            59,
            30,
            180,
            230,
            205
          ])));

      final lGG6vrcBns7g =
          lHjoWEbvrXtv.encrypt(json.encode(p6n3jObYKpoB), iv: lYuV2xVemIjb);
      return lGG6vrcBns7g.base64;
    } catch (e) {
      vQN4V4bC0alI.e('AES加密失败: $e');
      return '';
    }
  }

  /// AES解密
  /// 对应JavaScript的aesDecrypt函数
  /// [p9Qywk6iGx9] 待解密数据
  /// [key] 解密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesDecrypt(String p9Qywk6iGx9, {String? key, String? ivKey}) {
    final l9YU8wbKHQXD = key ?? _fBRIHVbD1rtN;
    final ljfh3UY8azab = ivKey ?? _fBRIHVbD1rtN;

    try {
      final l85sSHbbrTex = Key.fromUtf8(l9YU8wbKHQXD);
      final lDxm0ocH4KGc = IV.fromUtf8(ljfh3UY8azab);
      final lKOuPUuiIXj = Encrypter(AES(l85sSHbbrTex,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            128,
            226,
            107,
            119,
            44,
            60,
            97,
            55,
            252,
            24,
            128,
            93
          ], <int>[
            42,
            242,
            245,
            104,
            203
          ], <int>[
            238,
            127,
            215,
            102,
            115,
            121,
            178,
            230,
            236,
            137,
            217,
            244,
            93,
            201,
            93,
            143
          ])));

      final lYicm3ywmSS = Encrypted.fromBase64(p9Qywk6iGx9);
      final lCMtbUbOziT5 = lKOuPUuiIXj.decrypt(lYicm3ywmSS, iv: lDxm0ocH4KGc);
      return lCMtbUbOziT5;
    } catch (e) {
      vQN4V4bC0alI.e('AES解密失败: $e');
      return '';
    }
  }

  /// Base64编码
  /// 对应JavaScript的toBase64Encode函数
  String toBase64Encode(String pKPWO6bVC1ko) {
    try {
      final lgT3wJMfn9m = utf8.encode(pKPWO6bVC1ko);
      return base64.encode(lgT3wJMfn9m);
    } catch (e) {
      vQN4V4bC0alI.e('Base64编码失败: $e');
      return '';
    }
  }

  /// Base64解码
  String base64Decode(String p9RGdcc9fkOgb) {
    try {
      final lxRVeoczrhEu = base64.decode(p9RGdcc9fkOgb);
      return utf8.decode(lxRVeoczrhEu);
    } catch (e) {
      vQN4V4bC0alI.e('Base64解码失败: $e');
      return '';
    }
  }
}

extension Hexadecimal on List<int> {
  String toHexString() {
    final lXXGkObTuL2o = StringBuffer();
    for (final byte in this) {
      lXXGkObTuL2o.write(byte.toRadixString(16).padLeft(
          2,
          _obfStr(<int>[
            148,
            207,
            160,
            174,
            128,
            113,
            177,
            226,
            207,
            197,
            188,
            102
          ], <int>[
            71
          ], <int>[
            214,
            182,
            71,
            216,
            228,
            56,
            252,
            208,
            29,
            251,
            185,
            233,
            108,
            39,
            124,
            103
          ])));
    }
    return lXXGkObTuL2o.toString();
  }
}

/// 全局加密工具实例
final viwoQRvcpgc = t06CTjcQvHzr();
