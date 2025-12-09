import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../services/encrypted_asset_loader.dart';

/// 全局通用的资源图片提供器：
/// - 对外使用方式与 ImageProvider 一致（可用于 DecorationImage、Image 等）；
/// - 内部通过 EncryptedAssetLoader 从加密资源包解出本地文件，再通过解码回调生成 Codec。
class EncryptedAssetImage extends ImageProvider<EncryptedAssetImage> {
  const EncryptedAssetImage(this.assetPath);

  /// 逻辑资源路径（如 'assets/images/xxx.png'）
  final String assetPath;

  @override
  Future<EncryptedAssetImage> obtainKey(ImageConfiguration configuration) {
    return SynchronousFuture<EncryptedAssetImage>(this);
  }

  @override
  ImageStreamCompleter loadImage(
    EncryptedAssetImage key,
    ImageDecoderCallback decode,
  ) {
    return MultiFrameImageStreamCompleter(
      codec: _loadCodec(key, decode),
      scale: 1.0,
      debugLabel: key.assetPath,
    );
  }

  Future<ui.Codec> _loadCodec(
    EncryptedAssetImage key,
    ImageDecoderCallback decode,
  ) async {
    final File file =
        EncryptedAssetLoader.instance.getCachedFile(key.assetPath);
    final Uint8List bytes = await file.readAsBytes();
    final ui.ImmutableBuffer buffer =
        await ui.ImmutableBuffer.fromUint8List(bytes);
    return decode(buffer);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EncryptedAssetImage && assetPath == other.assetPath;

  @override
  int get hashCode => assetPath.hashCode;

  @override
  String toString() => 'EncryptedAssetImage("$assetPath")';
}
