# 加密工具 (Encrypt Utils)

本模块提供了一套完整的加密工具，从JavaScript项目一比一迁移而来，包含 AES、RSA 加密功能。

## 文件结构

```
lib/core/utils/encrypt/
├── index.dart           # 导出文件，提供便捷的函数式API
├── encrypt_utils.dart   # 主要的加密工具类
├── rsa_keys.dart       # RSA公钥常量定义
├── example.dart        # 使用示例
└── README.md           # 本文档
```

## 功能特性

### 1. AES 加密/解密
- 支持字符串、对象、数组等多种数据类型
- 使用CBC模式，PKCS7填充
- 16位随机密钥生成

### 2. RSA 加密
- 默认RSA公钥加密AES密钥
- 金融专用RSA公钥加密敏感数据
- 支持Base64和Hex格式输出

### 3. Base64 编码/解码
- UTF-8字符串的Base64编码
- 安全的Base64解码

### 4. 说明
- Dart 原生支持任意精度整数 `BigInt`，无需像 JS 那样额外处理大数字

## 使用方法

### 基本使用

```dart
import 'package:inke_1v1_demo/core/utils/encrypt/index.dart';

void main() {
  // 初始化加密工具（必须调用）
  encryptUtils.init();
  
  // AES加密
  final encrypted = aesEncrypt('Hello World');
  final decrypted = aesDecrypt(encrypted);
  
  // RSA加密AES密钥
  final rsaEncrypted = encryptWithRSA();
  
  // 金融RSA加密
  final financeEncrypted = encryptDataWithRSA('sensitive data');
  
  // Base64编码
  final encoded = toBase64Encode('text to encode');
}
```

### 高级使用

```dart
import 'package:inke_1v1_demo/core/utils/encrypt/index.dart';

void advancedUsage() {
  encryptUtils.init();
  
  // 使用自定义密钥进行AES加密
  final customKey = 'my16charkey12345';
  final encrypted = aesEncrypt('data', key: customKey, ivKey: customKey);
  
  // Dart 原生支持 BigInt，如需与后端约定可以按字符串传递
  final bigData = {'id': BigInt.parse('123456789012345678901234567890').toString()};
}
```

## API 参考

### 全局函数（来自index.dart）

- `createAesKey()` - 生成16位随机AES密钥
- `encryptWithRSA()` - 使用默认RSA公钥加密AES密钥
- `encryptDataWithRSA(String data)` - 使用金融RSA公钥加密数据
- `aesEncrypt(dynamic message, {String? key, String? ivKey})` - AES加密
- `aesDecrypt(String ciphertext, {String? key, String? ivKey})` - AES解密
- `toBase64Encode(String data)` - Base64编码

### EncryptUtils类方法

- `init()` - 初始化加密工具（必须调用）
- `aesKey` - 获取当前生成的AES密钥
- `base64Decode(String encoded)` - Base64解码
// 已移除专门的大数字处理 API，Dart 内置 BigInt 即可

## 与JavaScript版本的对应关系

| JavaScript函数 | Dart对应函数 | 说明 |
|---|---|---|
| `createAesKey()` | `createAesKey()` | 生成16位随机字符串 |
| `encryptWithRSA()` | `encryptWithRSA()` | RSA加密AES密钥 |
| `encryptDataWithRSA(data)` | `encryptDataWithRSA(data)` | 金融RSA加密 |
| `aesEncrypt(message, key, iv)` | `aesEncrypt(message, key: key, ivKey: iv)` | AES加密 |
| `aesDecrypt(ciphertext, key, iv)` | `aesDecrypt(ciphertext, key: key, ivKey: iv)` | AES解密 |
| `toBase64Encode(res)` | `toBase64Encode(data)` | Base64编码 |
| `JSONbig.stringify()` | - | Dart 内置 BigInt，无需专门处理 |
| `JSONbig.parse()` | - | Dart 内置 BigInt，无需专门处理 |

## 注意事项

1. **必须初始化**: 使用任何加密功能前必须调用 `encryptUtils.init()`
2. **RSA密钥**: RSA公钥已内置在 `rsa_keys.dart` 中，与JavaScript版本完全一致
3. **AES模式**: 使用CBC模式，与JavaScript版本保持一致
4. **大数字**: Dart 已支持 BigInt，无需额外处理
5. **错误处理**: 所有加密函数都包含异常处理，失败时返回空字符串或null

## 依赖项

- `encrypt: 5.0.3` - Flutter加密库
// 无需专门的大数字依赖

## 更新日志

- v1.0.0 - 初始版本，完整迁移JavaScript加密逻辑
