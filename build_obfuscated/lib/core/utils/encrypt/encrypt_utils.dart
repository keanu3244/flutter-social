import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'rsa_keys.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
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
class thiJ9Kb813Sy {
  /// 单例模式
  static final thiJ9Kb813Sy _fnweydcHSCkfb = thiJ9Kb813Sy._internal();
  factory thiJ9Kb813Sy() => _fnweydcHSCkfb;
  thiJ9Kb813Sy._internal();

  /// 生成的AES密钥
  late final String _f5Z5EAbQHZCab;
  bool _fWuYGKIlgtm = false;

  /// RSA加密器（默认公钥）
  late final Encrypter _fGkD1rbwuwln;

  /// RSA加密器（金融公钥）
  late final Encrypter _fQtD3pcqyQGz;

  /// 初始化加密工具
  void init() {
    if (_fWuYGKIlgtm) return;
    // 生成16位随机AES密钥
    _f5Z5EAbQHZCab = _mNYOV0nBFWU();

    // 初始化RSA加密器（与JS保持一致，使用PKCS1）
    final lhFXt4bIA5wO = RSAKeyParser().parse(t27J9yMnwbg.rsaPublicKey);
    _fGkD1rbwuwln = Encrypter(
        RSA(publicKey: lhFXt4bIA5wO as dynamic, encoding: RSAEncoding.PKCS1));

    // 初始化金融RSA加密器（与JS保持一致，使用PKCS1）
    final ljye9VDoBZgb =
        RSAKeyParser().parse(t27J9yMnwbg.yeeRsaPublicKeyFiance);
    _fQtD3pcqyQGz = Encrypter(
        RSA(publicKey: ljye9VDoBZgb as dynamic, encoding: RSAEncoding.PKCS1));
    _fWuYGKIlgtm = true;
  }

  /// 获取当前AES密钥
  String get aesKey => _f5Z5EAbQHZCab;

  /// 生成16位的随机字符串
  /// 对应JavaScript的createAesKey函数
  String _mNYOV0nBFWU() {
    const int lzu2VNkqBiz = 16;
    String lOtK8ebdPG1z = '';

    while (lOtK8ebdPG1z.length < lzu2VNkqBiz) {
      // 生成随机字符串，类似JavaScript的Math.random().toString(36).substr(2)
      final lpP1v9bn0ujJ = Random();
      final li6cyUb13cSY = lpP1v9bn0ujJ.nextInt(0x7FFFFFFF).toRadixString(36);
      lOtK8ebdPG1z += li6cyUb13cSY;
    }

    return lOtK8ebdPG1z.substring(0, lzu2VNkqBiz);
  }

  /// RSA加密AES密钥
  /// 对应JavaScript的encryptWithRSA函数
  String? encryptWithRSA() {
    try {
      final lwLUhocQG5tM = _fGkD1rbwuwln.encrypt(_f5Z5EAbQHZCab);
      return lwLUhocQG5tM.base64;
    } catch (e) {
      vnjXehcyxKuH.e('RSA加密失败: $e');
      return null;
    }
  }

  /// 金融RSA加密指定数据
  /// 对应JavaScript的encryptDataWithRSA函数
  String? encryptDataWithRSA(String pnfqlMAhVYib) {
    try {
      final lHg53rxNaE6 = _fQtD3pcqyQGz.encrypt(pnfqlMAhVYib);
      return lHg53rxNaE6.base16; // 返回16进制
    } catch (e) {
      vnjXehcyxKuH.e('金融RSA加密失败: $e');
      return null;
    }
  }

  String rsaUuid(String p3r1JJT1Giy) {
    try {
      final lJGCgqcuKUPF = RSAKeyParser().parse(t27J9yMnwbg.uuidRsaPublicKey);
      final l9iTgncP4ABw = Encrypter(
          RSA(publicKey: lJGCgqcuKUPF as dynamic, encoding: RSAEncoding.PKCS1));
      final lNpuOYeIPly = l9iTgncP4ABw.encrypt(p3r1JJT1Giy); // UTF-8
      return lNpuOYeIPly.base16;
    } catch (_) {
      return '';
    }
  }

  /// AES加密
  /// 对应JavaScript的aesEncrypt函数
  /// [poQhedcjrwrc] 待加密数据，支持String、Map、List等类型
  /// [key] 加密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesEncrypt(dynamic poQhedcjrwrc, {String? key, String? ivKey}) {
    final limidQhF1Q = key ?? _f5Z5EAbQHZCab;
    final lVzXtUSOncjb = ivKey ?? _f5Z5EAbQHZCab;

    try {
      // 按CryptoJS一致：使用UTF8字节作为Key/IV，CBC + PKCS7
      final lpgdW1679r = Key.fromUtf8(limidQhF1Q);
      final lKxTyh9hWEp = IV.fromUtf8(lVzXtUSOncjb);
      final lzYUJecdArSS = Encrypter(AES(lpgdW1679r,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            75,
            134,
            2,
            123,
            231,
            125,
            228,
            127,
            222,
            181,
            202,
            168
          ], <int>[
            168,
            245,
            111,
            109,
            102
          ], <int>[
            212,
            145,
            239,
            229,
            165,
            20,
            100,
            169,
            188,
            36,
            138,
            198,
            74,
            98,
            44,
            122
          ])));

      final ljha43bB9B0V =
          lzYUJecdArSS.encrypt(json.encode(poQhedcjrwrc), iv: lKxTyh9hWEp);
      return ljha43bB9B0V.base64;
    } catch (e) {
      vnjXehcyxKuH.e('AES加密失败: $e');
      return '';
    }
  }

  /// AES解密
  /// 对应JavaScript的aesDecrypt函数
  /// [pVGlj1mPjPX] 待解密数据
  /// [key] 解密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesDecrypt(String pVGlj1mPjPX, {String? key, String? ivKey}) {
    final lgSmUobLZA5F = key ?? _f5Z5EAbQHZCab;
    final lf8qUCFlN3V = ivKey ?? _f5Z5EAbQHZCab;

    try {
      final lJAdgWbf578X = Key.fromUtf8(lgSmUobLZA5F);
      final lqm2avbj7pfdb = IV.fromUtf8(lf8qUCFlN3V);
      final l0KEnkbbKls0 = Encrypter(AES(lJAdgWbf578X,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            164,
            5,
            176,
            201,
            224,
            243,
            73,
            18,
            190,
            62,
            12,
            94
          ], <int>[
            24,
            38,
            225,
            90,
            42
          ], <int>[
            17,
            158,
            202,
            9,
            182,
            114,
            134,
            23,
            139,
            171,
            235,
            204,
            193,
            237,
            16,
            94
          ])));

      final lxcACzHyvb = Encrypted.fromBase64(pVGlj1mPjPX);
      final lcVEjzbT8K4w = l0KEnkbbKls0.decrypt(lxcACzHyvb, iv: lqm2avbj7pfdb);
      return lcVEjzbT8K4w;
    } catch (e) {
      vnjXehcyxKuH.e('AES解密失败: $e');
      return '';
    }
  }

  /// Base64编码
  /// 对应JavaScript的toBase64Encode函数
  String toBase64Encode(String p3a8KtbR1InS) {
    try {
      final lILmhPazS9 = utf8.encode(p3a8KtbR1InS);
      return base64.encode(lILmhPazS9);
    } catch (e) {
      vnjXehcyxKuH.e('Base64编码失败: $e');
      return '';
    }
  }

  /// Base64解码
  String base64Decode(String prGN1LbSBHtdb) {
    try {
      final lTaaFnbDC2y7 = base64.decode(prGN1LbSBHtdb);
      return utf8.decode(lTaaFnbDC2y7);
    } catch (e) {
      vnjXehcyxKuH.e('Base64解码失败: $e');
      return '';
    }
  }
}

extension Hexadecimal on List<int> {
  String toHexString() {
    final lTkd3zb7t7PK = StringBuffer();
    for (final byte in this) {
      lTkd3zb7t7PK.write(byte.toRadixString(16).padLeft(
          2,
          _obfStr(<int>[
            16,
            196,
            227,
            172,
            91,
            109,
            96,
            16,
            118,
            100,
            55,
            218
          ], <int>[
            228
          ], <int>[
            99,
            230,
            225,
            200,
            185,
            3,
            102,
            173,
            186,
            124,
            206,
            19,
            105,
            28,
            128,
            104
          ])));
    }
    return lTkd3zb7t7PK.toString();
  }
}

/// 全局加密工具实例
final v1qkjQoAeSr = thiJ9Kb813Sy();
