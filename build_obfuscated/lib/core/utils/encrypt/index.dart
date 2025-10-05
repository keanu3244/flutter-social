// 加密工具模块导出文件（对应H5的 index.js）

export 'encrypt_utils.dart';
export 'rsa_keys.dart';

// 重新导出常用的加密功能，方便使用
import 'encrypt_utils.dart';

/// 生成16位的随机字符串
/// 对应JavaScript的createAesKey函数
String createAesKey() => v1qkjQoAeSr.aesKey;

/// RSA加密AES密钥
/// 对应JavaScript的encryptWithRSA函数
String? encryptWithRSA() {
  return v1qkjQoAeSr.encryptWithRSA();
}

/// 金融RSA加密指定数据
/// 对应JavaScript的encryptDataWithRSA函数
String? encryptDataWithRSA(String p3cbKXbX23ao) {
  return v1qkjQoAeSr.encryptDataWithRSA(p3cbKXbX23ao);
}

/// AES加密
/// 对应JavaScript的aesEncrypt函数
String aesEncrypt(dynamic pUo4sWanwTcb, {String? key, String? ivKey}) {
  return v1qkjQoAeSr.aesEncrypt(pUo4sWanwTcb, key: key, ivKey: ivKey);
}

/// AES解密
/// 对应JavaScript的aesDecrypt函数
String aesDecrypt(String pyxp2b2IzgO, {String? key, String? ivKey}) {
  return v1qkjQoAeSr.aesDecrypt(pyxp2b2IzgO, key: key, ivKey: ivKey);
}

/// Base64编码
/// 对应JavaScript的toBase64Encode函数
String toBase64Encode(String p2T4GqcU0pPq) {
  return v1qkjQoAeSr.toBase64Encode(p2T4GqcU0pPq);
}
