import 'dart:io';

import 'package:archive/archive.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:path/path.dart' as p;

// 不依赖运行时常量，避免初始化顺序问题。

/// 将 `assets/` 目录下的资源压缩并 AES 加密，生成运行时可解密的资源包。
Future<void> main(List<String> args) async {
  final options = _parseArgs(args);
  final inputDirPath = options['input'] ?? 'assets';
  String? outputPath = options['output'];

  // 仅支持 --domain 自动派生 Key/IV，禁止显式传入 key/iv，避免误用。
  final domain = options['domain'];
  if (domain == null || domain.isEmpty) {
    stderr.writeln('缺少必要参数：--domain=<your-domain>');
    stderr.writeln('示例：dart run tool/encrypt_assets.dart --domain=mottomeet.com');
    exitCode = 2;
    return;
  }
  final keyString = _deriveKeyFromDomain(domain);
  final ivString = _deriveIvFromDomain(domain);

  // 需要显式提供应用名用于命名输出文件（或通过 --output 自定义）
  final appName = options['appName'];
  if (outputPath == null) {
    if (appName == null || appName.isEmpty) {
      stderr.writeln('缺少必要参数：--appName=<your-app-name>');
      stderr.writeln('示例：dart run tool/encrypt_assets.dart --domain=mottomeet.com --appName=mottomeet');
      exitCode = 2;
      return;
    }
    outputPath = 'assets_encrypted/${_sanitizeName(appName)}_asset_bundle.enc';
  }

  final inputDir = Directory(inputDirPath);
  if (!inputDir.existsSync()) {
    stderr.writeln('输入目录不存在: ${inputDir.absolute.path}');
    exitCode = 2;
    return;
  }

  if (!_isValidKeyLength(keyString.length)) {
    stderr.writeln('密钥长度必须为 16/24/32 字节：当前长度 ${keyString.length}');
    exitCode = 3;
    return;
  }

  if (ivString.length != 16) {
    stderr.writeln('IV 长度必须为 16 字节：当前长度 ${ivString.length}');
    exitCode = 4;
    return;
  }

  final files = inputDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => !_shouldSkip(file));

  final archive = Archive();
  for (final file in files) {
    final relative = p.relative(file.path, from: inputDir.path);
    final normalized = relative.replaceAll('\\', '/');
    final bytes = file.readAsBytesSync();
    // 保留原始 assets/ 前缀，便于运行时定位。
    final archivePath = 'assets/$normalized';
    archive.addFile(ArchiveFile(archivePath, bytes.length, bytes));
  }

  if (archive.isEmpty) {
    stdout.writeln('未发现可处理的资源，输出文件不会生成。');
    return;
  }

  final encoder = ZipEncoder();
  final zippedBytes = encoder.encode(
    archive,
    level: Deflate.BEST_COMPRESSION,
  );
  if (zippedBytes == null) {
    stderr.writeln('压缩资源时失败');
    exitCode = 5;
    return;
  }

  final key = encrypt.Key.fromUtf8(keyString);
  final iv = encrypt.IV.fromUtf8(ivString);
  final aes = encrypt.Encrypter(
    encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'),
  );
  final encrypted = aes.encryptBytes(zippedBytes, iv: iv);

  final outputFile = File(outputPath);
  outputFile.parent.createSync(recursive: true);
  outputFile.writeAsBytesSync(encrypted.bytes, flush: true);

  stdout.writeln(
    '已将 ${archive.length} 个资源从 ${inputDir.path} 加密输出到 ${outputFile.path}',
  );

  // 额外步骤：自动更新 lib/constants/asset_crypto_config.dart 中的 bundleNamePrefix
  try {
    _updateAssetCryptoConfig(appName: appName, aesKey: keyString, aesIv: ivString);
    stdout.writeln('已更新 lib/constants/asset_crypto_config.dart 中的加密常量');
    _updatePubspecAssets(_relativePath(outputFile.path));
    stdout.writeln('已更新 pubspec.yaml 里的 assets 路径');
  } catch (e) {
    stderr.writeln('更新 asset_crypto_config.dart 失败：$e');
  }
}

Map<String, String> _parseArgs(List<String> args) {
  final map = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (!arg.startsWith('--')) {
      continue;
    }
    final eqIndex = arg.indexOf('=');
    if (eqIndex != -1) {
      final key = arg.substring(2, eqIndex);
      final value = arg.substring(eqIndex + 1);
      map[key] = value;
      continue;
    }
    final key = arg.substring(2);
    if (i + 1 < args.length && !args[i + 1].startsWith('--')) {
      map[key] = args[i + 1];
      i++;
    } else {
      map[key] = 'true';
    }
  }
  return map;
}

bool _isValidKeyLength(int length) => length == 16 || length == 24 || length == 32;

bool _shouldSkip(File file) {
  final name = p.basename(file.path);
  if (name.startsWith('.')) {
    return true;
  }
  if (name.endsWith('.enc')) {
    return true;
  }
  return false;
}

String _sanitizeName(String name) => name.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');

String _deriveFixedLength(String input, int length) {
  if (input.length == length) return input;
  if (input.length > length) return input.substring(0, length);
  return input.padRight(length, '0');
}

String _deriveKeyFromDomain(String domain) => _deriveFixedLength('${domain}_key', 16);
String _deriveIvFromDomain(String domain) => _deriveFixedLength('${domain}_iv', 16);

void _updateAssetCryptoConfig({String? appName, required String aesKey, required String aesIv}) {
  final sanitized = appName == null || appName.isEmpty ? null : _sanitizeName(appName);
  final file = File('lib/constants/asset_crypto_config.dart');
  if (!file.existsSync()) {
    throw StateError('未找到 lib/constants/asset_crypto_config.dart');
  }
  var content = file.readAsStringSync();
  // 更新 bundleNamePrefix
  if (sanitized != null) {
    final regPrefix = RegExp(r"static const String bundleNamePrefix = '([^']*)';");
    if (regPrefix.hasMatch(content)) {
      content = content.replaceAll(regPrefix, "static const String bundleNamePrefix = '$sanitized';");
    } else {
      // 若常量不存在，则尝试插入到类定义中
      final insertReg = RegExp(r'class\s+AssetCryptoConfig\s*\{');
      final match = insertReg.firstMatch(content);
      if (match == null) {
        throw StateError('未能定位 AssetCryptoConfig 类定义');
      }
      final insertPos = match.end;
      content = "${content.substring(0, insertPos)}\n  static const String bundleNamePrefix = '$sanitized';\n${content.substring(insertPos)}";
    }
  }
  // 更新 aesKey
  final regKey = RegExp(r"static const String aesKey = '([^']*)';");
  if (regKey.hasMatch(content)) {
    content = content.replaceAll(regKey, "static const String aesKey = '$aesKey';");
  }
  // 更新 aesIv
  final regIv = RegExp(r"static const String aesIv = '([^']*)';");
  if (regIv.hasMatch(content)) {
    content = content.replaceAll(regIv, "static const String aesIv = '$aesIv';");
  }
  file.writeAsStringSync(content);
}

void _updatePubspecAssets(String targetAsset) {
  final pubspec = File('pubspec.yaml');
  if (!pubspec.existsSync()) {
    throw StateError('未找到 pubspec.yaml');
  }
  final lines = pubspec.readAsLinesSync();

  // 定位 flutter: 区块范围
  int flutterStart = -1;
  for (int i = 0; i < lines.length; i++) {
    if (lines[i].startsWith('flutter:')) {
      flutterStart = i;
      break;
    }
  }
  final newLines = List<String>.from(lines);

  if (flutterStart == -1) {
    // 追加 flutter: 节点和 assets 块
    newLines.add('flutter:');
    newLines.add('  assets:');
    newLines.add('    - $targetAsset');
    pubspec.writeAsStringSync('${newLines.join('\n')}\n');
    return;
  }

  // 计算 flutter: 区块结束位置（下一个顶级键）
  int flutterEnd = newLines.length;
  for (int i = flutterStart + 1; i < newLines.length; i++) {
    final l = newLines[i];
    if (l.isEmpty) continue;
    if (!l.startsWith(' ') && !l.trim().startsWith('#')) {
      flutterEnd = i;
      break;
    }
  }

  // 先移除 flutter 区块之外出现的 assets: 块（如误插到了 dependencies 下）
  {
    int i = 0;
    while (i < newLines.length) {
      if (i >= flutterStart && i < flutterEnd) {
        i++;
        continue;
      }
      final l = newLines[i];
      if (RegExp(r'^\s*assets:\s*$').hasMatch(l)) {
        final indent = _leadingSpaces(l);
        int j = i + 1;
        while (j < newLines.length) {
          final lj = newLines[j];
          if (lj.startsWith(' ' * (indent + 1))) {
            j++;
            continue;
          }
          break;
        }
        newLines.removeRange(i, j);
        // 更新 flutterStart/flutterEnd 索引
        if (i < flutterStart) {
          final removed = j - i;
          flutterStart -= removed;
          flutterEnd -= removed;
          continue;
        } else if (i >= flutterEnd) {
          continue;
        }
      }
      i++;
    }
  }

  // 在 flutter 区块内查找 assets: 块
  int assetsStart = -1;
  int assetsEnd = -1;
  for (int k = flutterStart + 1; k < flutterEnd; k++) {
    final l = newLines[k];
    if (l.trim() == 'assets:') {
      assetsStart = k;
      int j = k + 1;
      while (j < flutterEnd && newLines[j].startsWith('    ')) {
        j++;
      }
      assetsEnd = j;
      break;
    }
  }

  if (assetsStart == -1) {
    // 插入 assets 块到 flutter: 尾部（flutterEnd 之前）
    newLines.insert(flutterEnd, '  assets:');
    newLines.insert(flutterEnd + 1, '    - $targetAsset');
  } else {
    // 重写 entries：保留非 .enc 的既有条目
    final entries = <String>[];
    for (int j = assetsStart + 1; j < assetsEnd; j++) {
      final raw = newLines[j];
      final trimmed = raw.trimLeft();
      if (!trimmed.startsWith('- ')) continue;
      final path = trimmed.substring(2).trim();
      if (path.endsWith('.enc') || path == 'assets_encrypted/') {
        continue;
      }
      entries.add(path);
    }
    if (!entries.contains(targetAsset)) {
      entries.add(targetAsset);
    }
    // 回写
    newLines.removeRange(assetsStart + 1, assetsEnd);
    int insertPos = assetsStart + 1;
    for (final e in entries) {
      newLines.insert(insertPos++, '    - $e');
    }
  }

  pubspec.writeAsStringSync('${newLines.join('\n')}\n');
}

int _leadingSpaces(String s) {
  int i = 0;
  while (i < s.length && s[i] == ' ') {
    i++;
  }
  return i;
}

String _relativePath(String absOrRel) {
  // 简化处理：当前工作目录即仓库根，若为绝对路径则去掉前缀
  final pwd = Directory.current.uri;
  final uri = File(absOrRel).uri;
  if (uri.path.startsWith(pwd.path)) {
    return uri.path.substring(pwd.path.length);
  }
  return absOrRel;
}
