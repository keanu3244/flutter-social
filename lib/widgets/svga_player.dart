import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:svgaplayer_flutter_rhr/svgaplayer_flutter.dart';

import '../services/encrypted_asset_loader.dart';
import 'rtl_mirror.dart';

/// SVGA 通用播放器，统一支持网络、资产、本地文件三种来源。
///
/// - 网络：`SvgaSource.network(url)`
/// - 资产：`SvgaSource.asset('assets/xxx.svga')`
/// - 文件：`SvgaSource.file(filePath)`，内部自动读取 bytes 解码
class SvgaPlayer extends StatefulWidget {
  const SvgaPlayer({
    super.key,
    required this.source,
    this.placeholder,
    this.errorBuilder,
    this.autoplay = true,
    this.loop = true,
    this.mirrorInRtl = false,
    this.onComplete,
  });

  /// 动画来源
  final SvgaSource source;

  /// 加载中的占位，可为空
  final Widget? placeholder;

  /// 加载失败时的自定义构建
  final Widget Function(BuildContext context, Object error)? errorBuilder;

  /// 是否自动播放
  final bool autoplay;

  /// 是否循环播放（若为 false，播放完成后触发 [onComplete]）
  final bool loop;

  /// RTL 场景下是否镜像显示
  final bool mirrorInRtl;

  /// 单次播放完成回调（只在 loop=false 时触发）
  final VoidCallback? onComplete;

  @override
  State<SvgaPlayer> createState() => _SvgaPlayerState();
}

class _SvgaPlayerState extends State<SvgaPlayer>
    with SingleTickerProviderStateMixin {
  late final SVGAAnimationController _controller;
  Object? _error;
  bool _loading = false;
  Object _loadToken = Object();

  @override
  void initState() {
    super.initState();
    _controller = SVGAAnimationController(vsync: this);
    _controller.addStatusListener(_handleStatus);
    _decode();
  }

  @override
  void didUpdateWidget(covariant SvgaPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source != widget.source ||
        oldWidget.autoplay != widget.autoplay ||
        oldWidget.loop != widget.loop) {
      _decode();
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_handleStatus);
    _controller.dispose();
    super.dispose();
  }

  void _handleStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onComplete?.call();
      if (widget.loop) {
        _controller.repeat();
      }
    }
  }

  Future<void> _decode() async {
    final Object currentToken = Object();
    _loadToken = currentToken;
    _error = null;
    setState(() => _loading = true);

    try {
      final MovieEntity movie = await _loadMovie(widget.source);
      if (!mounted || _loadToken != currentToken) {
        movie.dispose();
        return;
      }

      _controller.videoItem = movie;
      if (widget.autoplay) {
        if (widget.loop) {
          _controller.repeat();
        } else {
          _controller.forward();
        }
      }
    } catch (e, stack) {
      if (_loadToken != currentToken) return;
      _error = e;
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: e,
          stack: stack,
          library: 'svga player wrapper',
          informationCollector: () sync* {
            yield ErrorSummary('加载 SVGA 失败');
            yield StringProperty('sourceType', widget.source.type.toString());
            yield StringProperty('path', widget.source.path);
          },
        ),
      );
    } finally {
      if (mounted && _loadToken == currentToken) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (_error != null) {
      content =
          widget.errorBuilder?.call(context, _error!) ??
          (widget.placeholder ?? const SizedBox.shrink());
    } else if (_loading && widget.placeholder != null) {
      content = widget.placeholder!;
    } else {
      content = SVGAImage(_controller);
    }

    if (widget.mirrorInRtl) {
      content = RtlMirror(child: content);
    }
    return content;
  }

  Future<MovieEntity> _loadMovie(SvgaSource source) {
    switch (source.type) {
      case SvgaSourceType.network:
        return SVGAParser.shared.decodeFromURL(source.path);
      case SvgaSourceType.asset:
        return _loadFromEncryptedAsset(source.path);
      case SvgaSourceType.file:
        return File(
          source.path,
        ).readAsBytes().then(SVGAParser.shared.decodeFromBuffer);
    }
  }

  /// 通过加密资源加载器获取 SVGA 文件，如失败则回退到直接从 assets 加载。
  Future<MovieEntity> _loadFromEncryptedAsset(String assetPath) async {
    final file = EncryptedAssetLoader.instance.getCachedFile(assetPath);
    final bytes = await file.readAsBytes();
    return SVGAParser.shared.decodeFromBuffer(bytes);
  }
}

/// SVGA 资源封装，便于区分数据来源
class SvgaSource {
  const SvgaSource._(this.type, this.path);

  factory SvgaSource.network(String url) =>
      SvgaSource._(SvgaSourceType.network, url);

  factory SvgaSource.asset(String assetPath) =>
      SvgaSource._(SvgaSourceType.asset, assetPath);

  factory SvgaSource.file(String filePath) =>
      SvgaSource._(SvgaSourceType.file, filePath);

  final SvgaSourceType type;
  final String path;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SvgaSource &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          path == other.path;

  @override
  int get hashCode => type.hashCode ^ path.hashCode;
}

/// 数据源枚举
enum SvgaSourceType { network, asset, file }
