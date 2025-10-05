import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'rsa_keys.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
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
class tJN7OqbPDtpt {
  /// 单例模式
  static final tJN7OqbPDtpt _fyDassbQUduQ = tJN7OqbPDtpt._internal();
  factory tJN7OqbPDtpt() => _fyDassbQUduQ;
  tJN7OqbPDtpt._internal();

  /// 生成的AES密钥
  late final String _feDEEZbPgpyA;
  bool _f9KrAM3AYF0 = false;

  /// RSA加密器（默认公钥）
  late final Encrypter _fqmwwicJMKgkb;

  /// RSA加密器（金融公钥）
  late final Encrypter _f2r9qqbqq2KT;

  /// 初始化加密工具
  void init() {
    if (_f9KrAM3AYF0) return;
    // 生成16位随机AES密钥
    _feDEEZbPgpyA = _mGtR2zSubiu();

    // 初始化RSA加密器（与JS保持一致，使用PKCS1）
    final lu8a4bc2A78n = RSAKeyParser().parse(tPnzdbb0cjYZ.rsaPublicKey);
    _fqmwwicJMKgkb = Encrypter(
        RSA(publicKey: lu8a4bc2A78n as dynamic, encoding: RSAEncoding.PKCS1));

    // 初始化金融RSA加密器（与JS保持一致，使用PKCS1）
    final lloSGwQKU1db =
        RSAKeyParser().parse(tPnzdbb0cjYZ.yeeRsaPublicKeyFiance);
    _f2r9qqbqq2KT = Encrypter(
        RSA(publicKey: lloSGwQKU1db as dynamic, encoding: RSAEncoding.PKCS1));
    _f9KrAM3AYF0 = true;
  }

  /// 获取当前AES密钥
  String get aesKey => _feDEEZbPgpyA;

  /// 生成16位的随机字符串
  /// 对应JavaScript的createAesKey函数
  String _mGtR2zSubiu() {
    const int lDYvvnvpFuz = 16;
    String lc28kRiC2WC = '';

    while (lc28kRiC2WC.length < lDYvvnvpFuz) {
      // 生成随机字符串，类似JavaScript的Math.random().toString(36).substr(2)
      final l4YGsKbeO9S9 = Random();
      final l8LGkfcicaqo = l4YGsKbeO9S9.nextInt(0x7FFFFFFF).toRadixString(36);
      lc28kRiC2WC += l8LGkfcicaqo;
    }

    return lc28kRiC2WC.substring(0, lDYvvnvpFuz);
  }

  /// RSA加密AES密钥
  /// 对应JavaScript的encryptWithRSA函数
  String? encryptWithRSA() {
    try {
      final l52Ho4b6n44U = _fqmwwicJMKgkb.encrypt(_feDEEZbPgpyA);
      return l52Ho4b6n44U.base64;
    } catch (e) {
      vSHuVqccsSzm.e('RSA加密失败: $e');
      return null;
    }
  }

  /// 金融RSA加密指定数据
  /// 对应JavaScript的encryptDataWithRSA函数
  String? encryptDataWithRSA(String p6YZDL69pvt) {
    try {
      final lTzkMUmaYEf = _f2r9qqbqq2KT.encrypt(p6YZDL69pvt);
      return lTzkMUmaYEf.base16; // 返回16进制
    } catch (e) {
      vSHuVqccsSzm.e('金融RSA加密失败: $e');
      return null;
    }
  }

  String rsaUuid(String prk4c9AkMrH) {
    try {
      final lCEYRYbMScMC = RSAKeyParser().parse(tPnzdbb0cjYZ.uuidRsaPublicKey);
      final lmPTMPbqOI0B = Encrypter(
          RSA(publicKey: lCEYRYbMScMC as dynamic, encoding: RSAEncoding.PKCS1));
      final liObKNg2BhT = lmPTMPbqOI0B.encrypt(prk4c9AkMrH); // UTF-8
      return liObKNg2BhT.base16;
    } catch (_) {
      return '';
    }
  }

  /// AES加密
  /// 对应JavaScript的aesEncrypt函数
  /// [p78TRtc5SnI8] 待加密数据，支持String、Map、List等类型
  /// [key] 加密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesEncrypt(dynamic p78TRtc5SnI8, {String? key, String? ivKey}) {
    final lloyWbbhRQWp = key ?? _feDEEZbPgpyA;
    final livpYgbwcqdO = ivKey ?? _feDEEZbPgpyA;

    try {
      // 按CryptoJS一致：使用UTF8字节作为Key/IV，CBC + PKCS7
      final ltVHEyuc45hb = Key.fromUtf8(lloyWbbhRQWp);
      final lq1QgvVI5Cs = IV.fromUtf8(livpYgbwcqdO);
      final lCvVUjcLgi3hb = Encrypter(AES(ltVHEyuc45hb,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            138,
            102,
            125,
            37,
            4,
            165,
            241,
            174,
            85,
            58,
            123,
            40
          ], <int>[
            17,
            1,
            166,
            184,
            138
          ], <int>[
            255,
            105,
            166,
            181,
            110,
            255,
            0,
            140,
            45,
            66,
            173,
            107,
            69,
            18,
            101,
            169
          ])));

      final lKYPBlbkXzXg =
          lCvVUjcLgi3hb.encrypt(json.encode(p78TRtc5SnI8), iv: lq1QgvVI5Cs);
      return lKYPBlbkXzXg.base64;
    } catch (e) {
      vSHuVqccsSzm.e('AES加密失败: $e');
      return '';
    }
  }

  /// AES解密
  /// 对应JavaScript的aesDecrypt函数
  /// [pUUmAZ0OGH4] 待解密数据
  /// [key] 解密密钥，默认使用生成的AES密钥
  /// [ivKey] 初始化向量，默认使用AES密钥
  String aesDecrypt(String pUUmAZ0OGH4, {String? key, String? ivKey}) {
    final lJ7KGhcENbXl = key ?? _feDEEZbPgpyA;
    final lsDXDkbyQ9Uc = ivKey ?? _feDEEZbPgpyA;

    try {
      final lDVJ9sc2vccG = Key.fromUtf8(lJ7KGhcENbXl);
      final lC5nsJbBzPhcb = IV.fromUtf8(lsDXDkbyQ9Uc);
      final lZ5oIPxSiIv = Encrypter(AES(lDVJ9sc2vccG,
          mode: AESMode.cbc,
          padding: _obfStr(<int>[
            38,
            201,
            116,
            118,
            228,
            56,
            43,
            121,
            30,
            226,
            50,
            159
          ], <int>[
            72,
            85,
            57,
            117,
            226
          ], <int>[
            34,
            108,
            22,
            215,
            206,
            125,
            187,
            167,
            57,
            213,
            63,
            122,
            94,
            225,
            91,
            175
          ])));

      final lJQ3Cq9F5Fbb = Encrypted.fromBase64(pUUmAZ0OGH4);
      final lEHeIobHyPK2 = lZ5oIPxSiIv.decrypt(lJQ3Cq9F5Fbb, iv: lC5nsJbBzPhcb);
      return lEHeIobHyPK2;
    } catch (e) {
      vSHuVqccsSzm.e('AES解密失败: $e');
      return '';
    }
  }

  /// Base64编码
  /// 对应JavaScript的toBase64Encode函数
  String toBase64Encode(String pn5gNybAMR7z) {
    try {
      final lscZkqYHM3b = utf8.encode(pn5gNybAMR7z);
      return base64.encode(lscZkqYHM3b);
    } catch (e) {
      vSHuVqccsSzm.e('Base64编码失败: $e');
      return '';
    }
  }

  /// Base64解码
  String base64Decode(String peCXzTbSnQgI) {
    try {
      final lOFeOrbuYPvu = base64.decode(peCXzTbSnQgI);
      return utf8.decode(lOFeOrbuYPvu);
    } catch (e) {
      vSHuVqccsSzm.e('Base64解码失败: $e');
      return '';
    }
  }
}

extension Hexadecimal on List<int> {
  String toHexString() {
    final lmM0i8b854yP = StringBuffer();
    for (final byte in this) {
      lmM0i8b854yP.write(byte.toRadixString(16).padLeft(
          2,
          _obfStr(<int>[
            221,
            171,
            255,
            16,
            173,
            191,
            53,
            99,
            88,
            35,
            87,
            89
          ], <int>[
            176
          ], <int>[
            117,
            24,
            138,
            232,
            194,
            181,
            23,
            32,
            216,
            71,
            152,
            10,
            195,
            200,
            121,
            220
          ])));
    }
    return lmM0i8b854yP.toString();
  }
}

/// 全局加密工具实例
final vF6cXTlJoXcb = tJN7OqbPDtpt();
