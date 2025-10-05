// 加密工具模块导出文件（对应H5的 index.js）

export 'encrypt_utils.dart';
export 'rsa_keys.dart';

// 重新导出常用的加密功能，方便使用
import 'encrypt_utils.dart';

/// 生成16位的随机字符串
/// 对应JavaScript的createAesKey函数
String createAesKey() => vAaZAAlurxI.aesKey;

/// RSA加密AES密钥
/// 对应JavaScript的encryptWithRSA函数
String? encryptWithRSA() {
  return vAaZAAlurxI.encryptWithRSA();
}

/// 金融RSA加密指定数据
/// 对应JavaScript的encryptDataWithRSA函数
String? encryptDataWithRSA(String pKX36qb7WL1d) {
  return vAaZAAlurxI.encryptDataWithRSA(pKX36qb7WL1d);
}

/// AES加密
/// 对应JavaScript的aesEncrypt函数
String aesEncrypt(dynamic pjmhNkbul47p, {String? key, String? ivKey}) {
  return vAaZAAlurxI.aesEncrypt(pjmhNkbul47p, key: key, ivKey: ivKey);
}

/// AES解密
/// 对应JavaScript的aesDecrypt函数
String aesDecrypt(String p1YSoovxLJp, {String? key, String? ivKey}) {
  return vAaZAAlurxI.aesDecrypt(p1YSoovxLJp, key: key, ivKey: ivKey);
}

/// Base64编码
/// 对应JavaScript的toBase64Encode函数
String toBase64Encode(String pG3fOKbatiFY) {
  return vAaZAAlurxI.toBase64Encode(pG3fOKbatiFY);
}
