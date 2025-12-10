// 加密工具使用示例
// 此文件演示如何使用加密工具，对应JavaScript版本的功能

import 'index.dart';
import '../../logger/app_logger.dart';

/// 演示加密工具的使用
void demonstrateEncryptUtils() {
  // 初始化加密工具
  encryptUtils.init();

  // 1. 生成AES密钥并用RSA加密
  final encryptedAesKey = encryptWithRSA();
  appLogger.logger.i('RSA加密的AES密钥: $encryptedAesKey');

  // 2. AES加密文本
  const testData = 'Hello, 这是测试数据';
  final encryptedData = aesEncrypt(testData);
  appLogger.logger.i('AES加密后: $encryptedData');

  // 3. AES解密
  final decryptedData = aesDecrypt(encryptedData);
  appLogger.logger.i('AES解密后: $decryptedData');
  appLogger.logger.i('解密是否正确: ${testData == decryptedData}');

  // 4. AES加密JSON数据
  final jsonData = {
    'userId': 12345,
    'username': 'testUser',
    'timestamp': DateTime.now().millisecondsSinceEpoch,
  };
  final encryptedJson = aesEncrypt(jsonData);
  appLogger.logger.i('JSON加密后: $encryptedJson');

  // 5. 金融RSA加密
  const financeData = 'sensitive financial data';
  final encryptedFinanceData = encryptDataWithRSA(financeData);
  appLogger.logger.i('金融RSA加密后: $encryptedFinanceData');

  // 6. Base64编码
  const originalText = '需要编码的文本';
  final encodedText = toBase64Encode(originalText);
  appLogger.logger.i('Base64编码: $encodedText');

  // 7. 大数字JSON处理示例
  // final bigNumber = BigInt.parse('123456789012345678901234567890');
  // final jsonWithBigInt = {'bigNumber': bigNumber, 'name': 'test'};
  // final bigIntJson = encryptUtils.jsonBigStringify(jsonWithBigInt);
  // print('大数字JSON: $bigIntJson');
}
