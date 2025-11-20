import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/logger/app_logger.dart';

/// 统一的网络图片缓存加载工具类
/// 规范化图片加载流程，优化内存占用，避免重复代码
class CachedImageHelper {
  // 私有构造函数，防止实例化
  CachedImageHelper._();

  /// 加载网络图片，支持圆角
  ///
  /// [url] 图片URL，为空时返回占位图
  /// [width] 显示宽度
  /// [height] 显示高度
  /// [fit] 填充方式，默认 BoxFit.cover
  /// [borderRadius] 圆角（可选）
  static Widget networkImage({
    required String url,
    required double width,
    required double height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
  }) {
    // 处理空 URL，返回占位图
    if (url.isEmpty) {
      return _buildPlaceholder(width, height, borderRadius);
    }

    final image = ExtendedImage.network(
      url,
      width: width,
      height: height,
      fit: fit,
      cache: true,
      borderRadius: borderRadius,
    );

    if (borderRadius == null) {
      return image;
    }

    // 使用 ClipRRect 确保圆角裁剪在所有平台生效
    return ClipRRect(
      borderRadius: borderRadius,
      child: image,
    );
  }

  /// 构建占位图
  static Widget _buildPlaceholder(
    double width,
    double height,
    BorderRadius? borderRadius,
  ) {
    // 计算 icon 大小：取宽高中较小值的 40%，避免矩形图片中 icon 被裁剪
    final iconSize = (width < height ? width : height) * 0.4;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: borderRadius,
      ),
      child: Center(
        child: Icon(
          Icons.image,
          color: Colors.grey,
          size: iconSize,
        ),
      ),
    );
  }

  /// 加载圆形头像（简化API）
  ///
  /// [url] 图片URL
  /// [size] 圆形尺寸（直径）
  /// [border] 边框，可选
  static Widget circleAvatar({
    required String url,
    required double size,
    Border? border,
  }) {
    final borderRadius = BorderRadius.circular(size / 2);

    Widget imagePath;
    if (url.isEmpty) {
      imagePath = _buildPlaceholder(size, size, borderRadius);
    } else {
      // 使用 ClipRRect 确保圆形裁剪
      imagePath = ClipRRect(
        borderRadius: borderRadius,
        child: ExtendedImage.network(
          url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          cache: true,
        ),
      );
    }

    if (border == null) {
      return imagePath;
    }

    // 当有 border 时，用 Container 在外层加边框
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        border: border,
        borderRadius: borderRadius,
      ),
      child: imagePath,
    );
  }

  /// 加载矩形图片（常用于消息、动态、视频封面等）
  ///
  /// [url] 图片URL
  /// [width] 显示宽度
  /// [height] 显示高度
  /// [borderRadius] 圆角半径，默认 0
  /// [fit] 填充方式，默认 BoxFit.cover
  static Widget rectangleImage({
    required String url,
    required double width,
    required double height,
    double borderRadius = 0,
    BoxFit fit = BoxFit.cover,
  }) {
    return networkImage(
      url: url,
      width: width,
      height: height,
      fit: fit,
      borderRadius: borderRadius > 0
          ? BorderRadius.circular(borderRadius)
          : null,
    );
  }

  /// 加载方形图片（用于网格布局如相册）
  ///
  /// [url] 图片URL
  /// [size] 正方形尺寸
  /// [borderRadius] 圆角半径，默认 0
  /// [fit] 填充方式，默认 BoxFit.cover
  static Widget squareImage({
    required String url,
    required double size,
    double borderRadius = 0,
    BoxFit fit = BoxFit.cover,
  }) {
    return rectangleImage(
      url: url,
      width: size,
      height: size,
      borderRadius: borderRadius,
      fit: fit,
    );
  }

  /// 预加载图片到缓存
  /// 用于提前加载将要展示的图片，改善用户体验
  ///
  /// [urls] 图片URL列表
  /// [context] 可选的 BuildContext，如果不提供则从 Get.context 获取
  static Future<void> preloadImages({
    required List<String> urls,
    BuildContext? context,
  }) async {
    final ctx = context ?? Get.context;
    if (ctx == null) {
      appLogger.w('Cannot preload images: BuildContext is null');
      return;
    }

    final futures = urls.map((url) async {
      try {
        await precacheImage(
          ExtendedNetworkImageProvider(url, cache: true),
          ctx,
        );
      } catch (e) {
        // 预加载失败不影响主流程
        appLogger.w('Failed to preload image: $url, error: $e');
      }
    });

    await Future.wait(futures);
  }
}

// 为了导入方便，添加简单别名
typedef CachedImage = CachedImageHelper;
