import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../constants/asset_crypto_config.dart';

/// 提供对加密资源包的读取能力，避免业务侧感知压缩/加密细节。
class EncryptedAssetLoader {
  EncryptedAssetLoader._();

  static final EncryptedAssetLoader instance = EncryptedAssetLoader._();

  final Map<String, Uint8List> _assetCache = <String, Uint8List>{};
  final Map<String, File> _materializedFiles = <String, File>{};
  bool _initialized = false;
  Future<void>? _initializing;
  Directory? _assetDir;
  Future<Directory>? _assetDirFuture;
  String? _activeVersion;

  /// 读取指定资源的原始字节数据。
  Future<Uint8List> loadBytes(String assetPath) async {
    await _ensureInitialized();
    final normalized = _normalize(assetPath);
    final bytes = _assetCache[normalized];
    if (bytes == null) {
      throw FlutterError('未在加密资源包中找到: $assetPath');
    }
    return bytes;
  }

  /// 预热加密资源，在进入 UI 前完成解包与落盘。
  Future<void> preload({
    bool forceRefresh = false,
    String? bundleVersion,
  }) async {
    if (forceRefresh) {
      _assetCache.clear();
      _materializedFiles.clear();
      _initialized = false;
      _initializing = null;
      _activeVersion = null;
      await _clearPersistentAssets();
    }
    final resolvedVersion = await _resolveBundleVersion(bundleVersion);
    if (_activeVersion != resolvedVersion) {
      final storedVersion = await _loadStoredVersion();
      if (storedVersion == null || storedVersion != resolvedVersion) {
        await _clearPersistentAssets();
      }
      _activeVersion = resolvedVersion;
    }
    await _ensureInitialized();
    await _materializeAllAssets();
    if (_activeVersion != null) {
      await _saveStoredVersion(_activeVersion!);
    }
  }

  /// 同步获取已解包的资源文件，调用方需确保 preload 已执行完成。
  File getCachedFile(String assetPath) {
    final normalized = _normalize(assetPath);
    final cachedFile = _materializedFiles[normalized];
    if (cachedFile != null && cachedFile.existsSync()) {
      return cachedFile;
    }
    final directory = _assetDir;
    if (directory == null) {
      throw FlutterError('EncryptedAssetLoader 尚未预热完成，无法获取: $assetPath');
    }
    final file = File(p.join(directory.path, _generateFileName(normalized)));
    if (!file.existsSync()) {
      throw FlutterError('未找到已解包资源: $assetPath');
    }
    final bytes = _assetCache[normalized];
    if (bytes != null && file.lengthSync() != bytes.length) {
      throw FlutterError('已解包资源校验失败: $assetPath');
    }
    _materializedFiles[normalized] = file;
    return file;
  }

  Future<void> _materializeAllAssets() async {
    final assetDir = await _ensureAssetDir();
    for (final entry in _assetCache.entries) {
      final normalized = entry.key;
      final file = File(p.join(assetDir.path, _generateFileName(normalized)));
      if (file.existsSync() && file.lengthSync() == entry.value.length) {
        _materializedFiles[normalized] = file;
        continue;
      }
      try {
        await file.create(recursive: true);
        await file.writeAsBytes(entry.value, flush: true);
        _materializedFiles[normalized] = file;
      } catch (error, stackTrace) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stackTrace,
            library: 'EncryptedAssetLoader',
            context: ErrorDescription('预热物料失败: $normalized'),
          ),
        );
      }
    }
  }

  // 忽略未使用告警：保留备用接口以便后续按需落盘单个资源
  // ignore: unused_element
  Future<File> _materializeToFile(String assetPath, Uint8List bytes) async {
    final normalized = _normalize(assetPath);
    final assetDir = await _ensureAssetDir();
    final file = File(p.join(assetDir.path, _generateFileName(normalized)));
    if (!file.existsSync() || file.lengthSync() != bytes.length) {
      await file.create(recursive: true);
      await file.writeAsBytes(bytes, flush: true);
    }
    _materializedFiles[normalized] = file;
    return file;
  }

  Future<void> _ensureInitialized() async {
    if (_initialized) {
      return;
    }
    if (_initializing != null) {
      return _initializing!;
    }
    final completer = Completer<void>();
    _initializing = completer.future;
    try {
      // 直接从当前应用的 assets 中读取加密资源包，路径由脚本写入 AssetCryptoConfig.encryptedBundleAsset。
      final assetKey = AssetCryptoConfig.encryptedBundleAsset;
      final byteData = await rootBundle.load(assetKey);
      final encryptedBytes = byteData.buffer.asUint8List();
      final decryptedBytes = _decrypt(encryptedBytes);
      final archive = ZipDecoder().decodeBytes(decryptedBytes, verify: true);
      for (final file in archive.files) {
        if (!file.isFile) {
          continue;
        }
        final name = _normalize(file.name);
        final content = file.content; // ignore: avoid_dynamic_calls
        if (content is List<int>) {
          _assetCache[name] = Uint8List.fromList(content);
        } else if (content is Uint8List) {
          _assetCache[name] = content;
        }
      }
      _initialized = true;
      completer.complete();
    } catch (error, stackTrace) {
      _assetCache.clear();
      _initialized = false;
      completer.completeError(error, stackTrace);
      rethrow;
    } finally {
      _initializing = null;
    }
  }

  Uint8List _decrypt(Uint8List bytes) {
    final key = encrypt.Key.fromUtf8(AssetCryptoConfig.aesKey);
    final iv = encrypt.IV.fromUtf8(AssetCryptoConfig.aesIv);
    final aes = encrypt.Encrypter(
      encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'),
    );
    final encrypted = encrypt.Encrypted(bytes);
    final decrypted = aes.decryptBytes(encrypted, iv: iv);
    return Uint8List.fromList(decrypted);
  }

  Future<String?> _loadStoredVersion() async {
    final directory = await _ensureAssetDir();
    final metaFile = File(p.join(directory.path, '.metadata.json'));
    if (!metaFile.existsSync()) {
      return null;
    }
    try {
      final content = await metaFile.readAsString();
      final data = jsonDecode(content) as Map<String, dynamic>;
      final version = data['version'];
      return version is String ? version : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> _saveStoredVersion(String version) async {
    final directory = await _ensureAssetDir();
    final metaFile = File(p.join(directory.path, '.metadata.json'));
    final payload = jsonEncode(<String, String>{
      'version': version,
      'updatedAt': DateTime.now().toIso8601String(),
    });
    await metaFile.writeAsString(payload, flush: true);
  }

  Future<void> _clearPersistentAssets() async {
    final baseDir = await getApplicationSupportDirectory();
    final dir = Directory(
      p.join(baseDir.path, '${AssetCryptoConfig.bundleNamePrefix}_assets'),
    );
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
    _assetDir = null;
    _assetDirFuture = null;
    _materializedFiles.clear();
  }

  Future<String> _resolveBundleVersion(String? bundleVersion) async {
    if (bundleVersion != null && bundleVersion.isNotEmpty) {
      return bundleVersion;
    }
    try {
      final info = await PackageInfo.fromPlatform();
      return info.version;
    } catch (_) {
      return 'unknown';
    }
  }

  Future<Directory> _ensureAssetDir() async {
    if (_assetDir != null) {
      return _assetDir!;
    }
    if (_assetDirFuture != null) {
      _assetDir = await _assetDirFuture!;
      return _assetDir!;
    }
    _assetDirFuture = _createAssetDir();
    _assetDir = await _assetDirFuture!;
    _assetDirFuture = null;
    return _assetDir!;
  }

  Future<Directory> _createAssetDir() async {
    final baseDir = await getApplicationSupportDirectory();
    final assetDir = Directory(
      p.join(baseDir.path, '${AssetCryptoConfig.bundleNamePrefix}_assets'),
    );
    if (!assetDir.existsSync()) {
      await assetDir.create(recursive: true);
    }
    return assetDir;
  }

  String _normalize(String assetPath) {
    var normalized = assetPath.replaceAll('\\', '/');
    if (normalized.startsWith('/')) {
      normalized = normalized.substring(1);
    }
    if (!normalized.startsWith('assets/')) {
      normalized = 'assets/$normalized';
    }
    return normalized;
  }

  String _generateFileName(String assetPath) {
    final normalized = _normalize(assetPath);
    final base = p.basename(normalized);
    final safeBase = base.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    final hash = base64UrlEncode(utf8.encode(normalized)).replaceAll('=', '');
    return '${AssetCryptoConfig.bundleNamePrefix}_${hash}_$safeBase';
  }
}
