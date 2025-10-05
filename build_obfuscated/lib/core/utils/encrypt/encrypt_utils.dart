import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'rsa_keys.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    186,
    246,
    25,
    220,
    72,
    223,
    67,
    102,
    48,
    145,
    107,
    150,
    154,
    51,
    181,
    212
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
class ttqCcrcBFA0C {
  /// 单例模式
  static final ttqCcrcBFA0C _fGcGdvb05OhK = ttqCcrcBFA0C._internal();
  factory ttqCcrcBFA0C() => _fGcGdvb05OhK;
  ttqCcrcBFA0C._internal();

  /// 生成的AES密钥
  late final String _fNHlHtbjMFNn;
  bool _fAP2K6TyLFQ = false;

  /// RSA加密器（默认公钥）
  late final Encrypter _fxCGurbliXd4;

  /// RSA加密器（金融公钥）
  late final Encrypter _fET6FfcNr78gb;

  /// 初始化加密工具
  void init() {
    if (_fAP2K6TyLFQ) return;
    // 生成16位随机AES密钥
    _fNHlHtbjMFNn = _mPeygf1lvu7();

    // 初始化RSA加密器（与JS保持一致，使用PKCS1）
    final lyrwn5bRzLQs = RSAKeyParser().parse(tPzptGhjySU.rsaPublicKey);
    _fxCGurbliXd4 = Encrypter(
        RSA(publicKey: lyrwn5bRzLQs as dynamic, encoding: RSAEncoding.PKCS1));

    // 初始化金融RSA加密器（与JS保持一致，使用PKCS1）
    final lPtMJQHC6wj = RSAKeyParser().parse(tPzptGhjySU.yeeRsaPublicKeyFiance);
    _fET6FfcNr78gb = Encrypter(
        RSA(publicKey: lPtMJQHC6wj as dynamic, encoding: RSAEncoding.PKCS1));
    _fAP2K6TyLFQ = true;
  }

  /// 获取当前AES密钥
  String get aesKey => _fNHlHtbjMFNn;

  /// 生成16位的随机字符串
  /// 对应JavaScript的createAesKey函数
  String _mPeygf1lvu7() {
    const int lv7ohXXAyr5 = 16;
    String lSCUhuktxJcb = '';

    while (lSCUhuktxJcb.length < lv7ohXXAyr5) {
      // 生成随机字符串，类似JavaScript的Math.random().toString(36).substr(2)
      final lBBZ7ubstknC = Random();
      final l3BQ73bikBtG = lBBZ7ubstknC.nextInt(0x7FFFFFFF).toRadixString(36);
      lSCUhuktxJcb += l3BQ73bikBtG;
    }

    return lSCUhuktxJcb.substring(0, lv7ohXXAyr5);
  }

  /// RSA加密AES密钥
  /// 对应JavaScript的encryptWithRSA函数
  String? encryptWithRSA() {
    try {
      final lXJvRucaFVYD = _fxCGurbliXd4.encrypt(_fNHlHtbjMFNn);
      return lXJvRucaFVYD.base64;
    } catch (e) {
      vqdF1kc30Sokb.e('RSA加密失败: $e');
      return null;
    }
  }

  /// 金融RSA加密指定数据
  /// 对应JavaScript的encryptDataWithRSA函数
  String? encryptDataWithRSA(String pLgrnrrIFA2) {
    try {
      final l40FwHRy2Ml = _fET6FfcNr78gb.encrypt(pLgrnrrIFA2);
      return l40FwHRy2Ml.base16; // 返回16进制
    } catch (e) {
      vqdF1kc30Sokb.e('金融RSA加密失败: $e');
      return null;
    }
  }

  String rsaUuid(String peTr4SwLyvc) {
    try {
      final lnoG3MbdSWMc = RSAKeyParser().parse(tPzptGhjySU.uuidRsaPublicKey);
      final lU6NAPbKSkvI = Encrypter(
          RSA(publicKey: lnoG3MbdSWMc as dynamic, encoding: RSAEncoding.PKCS1));
      final lho9SeecX3z = lU6NAPbKSkvI.encrypt(peTr4SwLyvc); // UTF-8
      return lho9SeecX3z.base16;
    } catch (_) {
      return '';
    }
  }

  /// AES加密
  /// 对应JavaScript的aesEncrypt函数
  /// [pPY3EpbqlJodb] 待加密数据，支持String、Map、List等类型
  /// [key] 加密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesEncrypt(dynamic pPY3EpbqlJodb, {String? key, String? ivKey}) {
    final lVazd33thSc = key ?? _fNHlHtbjMFNn;
    final lESqW0UYIjkb = ivKey ?? _fNHlHtbjMFNn;

    try {
      // 按CryptoJS一致：使用UTF8字节作为Key/IV，CBC + PKCS7
      final luuekabqRV26 = Key.fromUtf8(lVazd33thSc);
      final ltxNVIOBV6eb = IV.fromUtf8(lESqW0UYIjkb);
      final lCoEbtc0YNyab = Encrypter(AES(luuekabqRV26,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            129,
            171,
            133,
            182,
            88,
            137,
            114,
            42,
            16,
            119,
            235,
            140
          ], <int>[
            124,
            77,
            235,
            164,
            80
          ], <int>[
            122,
            173,
            229,
            74,
            137,
            58,
            163,
            204,
            219,
            81,
            175,
            70,
            146,
            114,
            201,
            243
          ])));

      final ljuN1ubJmEkG =
          lCoEbtc0YNyab.encrypt(json.encode(pPY3EpbqlJodb), iv: ltxNVIOBV6eb);
      return ljuN1ubJmEkG.base64;
    } catch (e) {
      vqdF1kc30Sokb.e('AES加密失败: $e');
      return '';
    }
  }

  /// AES解密
  /// 对应JavaScript的aesDecrypt函数
  /// [p562YcY52Y5] 待解密数据
  /// [key] 解密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesDecrypt(String p562YcY52Y5, {String? key, String? ivKey}) {
    final lHzgBtbRGljX = key ?? _fNHlHtbjMFNn;
    final l3sMviHLeOC = ivKey ?? _fNHlHtbjMFNn;

    try {
      final lZHFesc9ZtN7 = Key.fromUtf8(lHzgBtbRGljX);
      final ln0Jysb8f2Ep = IV.fromUtf8(l3sMviHLeOC);
      final lySRico6RvC = Encrypter(AES(lZHFesc9ZtN7,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            194,
            167,
            67,
            218,
            234,
            206,
            203,
            52,
            110,
            212,
            228,
            68
          ], <int>[
            226,
            58,
            120,
            189,
            74
          ], <int>[
            47,
            212,
            211,
            200,
            217,
            148,
            116,
            19,
            62,
            216,
            130,
            157,
            213,
            111,
            142,
            201
          ])));

      final lKRNmebzIKzr = Encrypted.fromBase64(p562YcY52Y5);
      final l5mWA3b1ULfF = lySRico6RvC.decrypt(lKRNmebzIKzr, iv: ln0Jysb8f2Ep);
      return l5mWA3b1ULfF;
    } catch (e) {
      vqdF1kc30Sokb.e('AES解密失败: $e');
      return '';
    }
  }

  /// Base64编码
  /// 对应JavaScript的toBase64Encode函数
  String toBase64Encode(String phyL6bcUg0on) {
    try {
      final lYh4OCPw2Vdb = utf8.encode(phyL6bcUg0on);
      return base64.encode(lYh4OCPw2Vdb);
    } catch (e) {
      vqdF1kc30Sokb.e('Base64编码失败: $e');
      return '';
    }
  }

  /// Base64解码
  String base64Decode(String pJznDecubJMO) {
    try {
      final lSRfLWbS9wkd = base64.decode(pJznDecubJMO);
      return utf8.decode(lSRfLWbS9wkd);
    } catch (e) {
      vqdF1kc30Sokb.e('Base64解码失败: $e');
      return '';
    }
  }
}

extension Hexadecimal on List<int> {
  String toHexString() {
    final lkuBPUbO98L = StringBuffer();
    for (final byte in this) {
      lkuBPUbO98L.write(byte.toRadixString(16).padLeft(
          2,
          _obfStr(<int>[
            133,
            153,
            247,
            62,
            233,
            31,
            179,
            95,
            134,
            76,
            7,
            20
          ], <int>[
            226
          ], <int>[
            105,
            254,
            151,
            57,
            165,
            237,
            93,
            177,
            169,
            91,
            245,
            35,
            152,
            80,
            51,
            223
          ])));
    }
    return lkuBPUbO98L.toString();
  }
}

/// 全局加密工具实例
final vZCcvZxc7R1 = ttqCcrcBFA0C();
