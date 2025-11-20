import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 本地插件：获取当前应用图标的 PNG 字节，并提供直接可用的图片控件
class AppIconProvider {
  static const MethodChannel _channel = MethodChannel('app_icon_provider');
  static Uint8List? _cache;
  static Future<Uint8List?>? _pending;

  /// 获取应用图标，返回 PNG 字节；取不到返回 null
  static Future<Uint8List?> getAppIconBytes({bool forceRefresh = false}) async {
    if (!forceRefresh && _cache != null) return _cache;
    if (!forceRefresh && _pending != null) return _pending;
    _pending = _fetch();
    final bytes = await _pending;
    _pending = null;
    if (bytes != null) _cache = bytes;
    return bytes;
  }

  static Future<Uint8List?> _fetch() async {
    try {
      return await _channel.invokeMethod<Uint8List>('getAppIcon');
    } on PlatformException {
      return null;
    }
  }

  /// 清理缓存，便于触发重新获取
  static void clearCache() {
    _cache = null;
  }
}

/// 直接展示 App 图标的组件，内部自动调用插件获取并带有占位
class AppIconImage extends StatelessWidget {
  const AppIconImage({
    super.key,
    required this.size,
    this.borderRadius,
    this.fit = BoxFit.cover,
    this.placeholderColor = const Color(0xFFD9D9D9),
    this.placeholder,
    this.forceRefresh = false,
  });

  final double size;
  final BorderRadius? borderRadius;
  final BoxFit fit;
  final Color placeholderColor;
  final Widget? placeholder;
  final bool forceRefresh;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(size * 0.1);
    return FutureBuilder<Uint8List?>(
      future: AppIconProvider.getAppIconBytes(forceRefresh: forceRefresh),
      builder: (context, snapshot) {
        final data = snapshot.data;
        if (data == null || data.isEmpty) {
          return placeholder ??
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: placeholderColor,
                  borderRadius: radius,
                ),
              );
        }
        return ClipRRect(
          borderRadius: radius,
          child: Image.memory(
            data,
            width: size,
            height: size,
            fit: fit,
            gaplessPlayback: true,
          ),
        );
      },
    );
  }
}
