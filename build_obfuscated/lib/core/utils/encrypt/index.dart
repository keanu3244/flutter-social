// 加密工具模块导出文件（对应H5的 index.js）

export 'encrypt_utils.dart';
export 'rsa_keys.dart';

// 重新导出常用的加密功能，方便使用
import 'encrypt_utils.dart';

/// 生成16位的随机字符串
/// 对应JavaScript的createAesKey函数
String createAesKey() => vF6cXTlJoXcb.aesKey;

/// RSA加密AES密钥
/// 对应JavaScript的encryptWithRSA函数
String? encryptWithRSA() {
  return vF6cXTlJoXcb.encryptWithRSA();
}

/// 金融RSA加密指定数据
/// 对应JavaScript的encryptDataWithRSA函数
String? encryptDataWithRSA(String p96Q24bs2Xvh) {
  return vF6cXTlJoXcb.encryptDataWithRSA(p96Q24bs2Xvh);
}

/// AES加密
/// 对应JavaScript的aesEncrypt函数
String aesEncrypt(dynamic pVyzr3ToYRV, {String? key, String? ivKey}) {
  return vF6cXTlJoXcb.aesEncrypt(pVyzr3ToYRV, key: key, ivKey: ivKey);
}

/// AES解密
/// 对应JavaScript的aesDecrypt函数
String aesDecrypt(String paocxKsXIg8, {String? key, String? ivKey}) {
  return vF6cXTlJoXcb.aesDecrypt(paocxKsXIg8, key: key, ivKey: ivKey);
}

/// Base64编码
/// 对应JavaScript的toBase64Encode函数
String toBase64Encode(String p2KZg2bLCyhZ) {
  return vF6cXTlJoXcb.toBase64Encode(p2KZg2bLCyhZ);
}
