import 'dart:io';
import 'dart:typed_data';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../services/encrypted_asset_loader.dart';

/// 图片源类型
enum AppImageType {
  /// 网络图片
  network,

  /// 本地文件
  file,

  /// Asset 资源
  asset,

  /// 内存图片
  memory,
}

/// 图片形状类型
enum AppImageShape {
  /// 矩形（可带圆角）
  rectangle,

  /// 圆形
  circle,
}

/// 基于 ExtendedImage 封装的通用图片组件
///
/// 特性：
/// - 统一的加载/失败/占位状态处理
/// - 支持网络、本地文件、Asset、内存图片
/// - 支持圆角、圆形形状
/// - 保留 ExtendedImage 原有属性能力
/// - 自动开启网络图片缓存
///
/// 示例：
/// ```dart
/// // 网络图片
/// AppImage.network(
///   url: 'https://example.com/image.jpg',
///   width: 100.w,
///   height: 100.w,
/// )
///
/// // 圆形头像
/// AppImage.network(
///   url: avatarUrl,
///   width: 48.w,
///   height: 48.w,
///   shape: AppImageShape.circle,
/// )
///
/// // Asset 图片
/// AppImage.asset(
///   name: 'assets/images/logo.png',
///   width: 120.w,
/// )
/// ```
class AppImage extends StatelessWidget {
  const AppImage._({
    super.key,
    required this.imageType,
    this.url,
    this.file,
    this.assetName,
    this.bytes,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.shape = AppImageShape.rectangle,
    this.borderRadius,
    this.border,
    this.color,
    this.colorBlendMode,
    this.alignment = Alignment.center,
    this.repeat = ImageRepeat.noRepeat,
    this.matchTextDirection = false,
    this.gaplessPlayback = false,
    this.filterQuality = FilterQuality.medium,
    this.enableMemoryCache = true,
    this.clearMemoryCacheIfFailed = true,
    this.clearMemoryCacheWhenDispose = false,
    this.cacheWidth,
    this.cacheHeight,
    this.compressionRatio,
    this.maxBytes,
    this.cacheKey,
    this.printError = false,
    this.enableLoadState = true,
    this.beforePaintImage,
    this.afterPaintImage,
    this.mode = ExtendedImageMode.none,
    this.initGestureConfigHandler,
    this.onDoubleTap,
    this.enableSlideOutPage = false,
    this.heroBuilderForSlidingPage,
    this.placeholder,
    this.errorWidget,
    this.loadingWidget,
    this.placeholderColor,
    this.placeholderIcon,
    this.placeholderIconSize,
    this.fadeInDuration = const Duration(milliseconds: 200),
    this.fadeOutDuration = const Duration(milliseconds: 100),
    this.retries = 3,
    this.retryDelay = const Duration(milliseconds: 500),
    this.headers,
    this.timeLimit,
    this.timeRetry = const Duration(milliseconds: 100),
    this.cancelToken,
    this.loadStateChanged,
  });

  /// 网络图片构造函数
  factory AppImage.network({
    Key? key,
    required String url,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    AppImageShape shape = AppImageShape.rectangle,
    BorderRadius? borderRadius,
    Border? border,
    Color? color,
    BlendMode? colorBlendMode,
    Alignment alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    FilterQuality filterQuality = FilterQuality.medium,
    bool enableMemoryCache = true,
    bool clearMemoryCacheIfFailed = true,
    bool clearMemoryCacheWhenDispose = false,
    int? cacheWidth,
    int? cacheHeight,
    double? compressionRatio,
    int? maxBytes,
    String? cacheKey,
    bool printError = false,
    bool enableLoadState = true,
    BeforePaintImage? beforePaintImage,
    AfterPaintImage? afterPaintImage,
    ExtendedImageMode mode = ExtendedImageMode.none,
    InitGestureConfigHandler? initGestureConfigHandler,
    DoubleTap? onDoubleTap,
    bool enableSlideOutPage = false,
    HeroBuilderForSlidingPage? heroBuilderForSlidingPage,
    Widget? placeholder,
    Widget? errorWidget,
    Widget? loadingWidget,
    Color? placeholderColor,
    IconData? placeholderIcon,
    double? placeholderIconSize,
    Duration fadeInDuration = const Duration(milliseconds: 200),
    Duration fadeOutDuration = const Duration(milliseconds: 100),
    int retries = 3,
    Duration retryDelay = const Duration(milliseconds: 500),
    Map<String, String>? headers,
    Duration? timeLimit,
    Duration timeRetry = const Duration(milliseconds: 100),
    CancellationToken? cancelToken,
    LoadStateChanged? loadStateChanged,
  }) {
    return AppImage._(
      key: key,
      imageType: AppImageType.network,
      url: url,
      width: width,
      height: height,
      fit: fit,
      shape: shape,
      borderRadius: borderRadius,
      border: border,
      color: color,
      colorBlendMode: colorBlendMode,
      alignment: alignment,
      repeat: repeat,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      filterQuality: filterQuality,
      enableMemoryCache: enableMemoryCache,
      clearMemoryCacheIfFailed: clearMemoryCacheIfFailed,
      clearMemoryCacheWhenDispose: clearMemoryCacheWhenDispose,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      compressionRatio: compressionRatio,
      maxBytes: maxBytes,
      cacheKey: cacheKey,
      printError: printError,
      enableLoadState: enableLoadState,
      beforePaintImage: beforePaintImage,
      afterPaintImage: afterPaintImage,
      mode: mode,
      initGestureConfigHandler: initGestureConfigHandler,
      onDoubleTap: onDoubleTap,
      enableSlideOutPage: enableSlideOutPage,
      heroBuilderForSlidingPage: heroBuilderForSlidingPage,
      placeholder: placeholder,
      errorWidget: errorWidget,
      loadingWidget: loadingWidget,
      placeholderColor: placeholderColor,
      placeholderIcon: placeholderIcon,
      placeholderIconSize: placeholderIconSize,
      fadeInDuration: fadeInDuration,
      fadeOutDuration: fadeOutDuration,
      retries: retries,
      retryDelay: retryDelay,
      headers: headers,
      timeLimit: timeLimit,
      timeRetry: timeRetry,
      cancelToken: cancelToken,
      loadStateChanged: loadStateChanged,
    );
  }

  /// 本地文件图片构造函数
  factory AppImage.file({
    Key? key,
    required File file,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    AppImageShape shape = AppImageShape.rectangle,
    BorderRadius? borderRadius,
    Border? border,
    Color? color,
    BlendMode? colorBlendMode,
    Alignment alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    FilterQuality filterQuality = FilterQuality.medium,
    bool enableMemoryCache = true,
    bool clearMemoryCacheIfFailed = true,
    bool clearMemoryCacheWhenDispose = false,
    int? cacheWidth,
    int? cacheHeight,
    double? compressionRatio,
    int? maxBytes,
    String? cacheKey,
    bool printError = false,
    bool enableLoadState = true,
    BeforePaintImage? beforePaintImage,
    AfterPaintImage? afterPaintImage,
    ExtendedImageMode mode = ExtendedImageMode.none,
    InitGestureConfigHandler? initGestureConfigHandler,
    DoubleTap? onDoubleTap,
    bool enableSlideOutPage = false,
    HeroBuilderForSlidingPage? heroBuilderForSlidingPage,
    Widget? placeholder,
    Widget? errorWidget,
    Widget? loadingWidget,
    Color? placeholderColor,
    IconData? placeholderIcon,
    double? placeholderIconSize,
    Duration fadeInDuration = const Duration(milliseconds: 200),
    Duration fadeOutDuration = const Duration(milliseconds: 100),
    LoadStateChanged? loadStateChanged,
  }) {
    return AppImage._(
      key: key,
      imageType: AppImageType.file,
      file: file,
      width: width,
      height: height,
      fit: fit,
      shape: shape,
      borderRadius: borderRadius,
      border: border,
      color: color,
      colorBlendMode: colorBlendMode,
      alignment: alignment,
      repeat: repeat,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      filterQuality: filterQuality,
      enableMemoryCache: enableMemoryCache,
      clearMemoryCacheIfFailed: clearMemoryCacheIfFailed,
      clearMemoryCacheWhenDispose: clearMemoryCacheWhenDispose,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      compressionRatio: compressionRatio,
      maxBytes: maxBytes,
      cacheKey: cacheKey,
      printError: printError,
      enableLoadState: enableLoadState,
      beforePaintImage: beforePaintImage,
      afterPaintImage: afterPaintImage,
      mode: mode,
      initGestureConfigHandler: initGestureConfigHandler,
      onDoubleTap: onDoubleTap,
      enableSlideOutPage: enableSlideOutPage,
      heroBuilderForSlidingPage: heroBuilderForSlidingPage,
      placeholder: placeholder,
      errorWidget: errorWidget,
      loadingWidget: loadingWidget,
      placeholderColor: placeholderColor,
      placeholderIcon: placeholderIcon,
      placeholderIconSize: placeholderIconSize,
      fadeInDuration: fadeInDuration,
      fadeOutDuration: fadeOutDuration,
      loadStateChanged: loadStateChanged,
    );
  }

  /// Asset 图片构造函数
  factory AppImage.asset({
    Key? key,
    required String name,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    AppImageShape shape = AppImageShape.rectangle,
    BorderRadius? borderRadius,
    Border? border,
    Color? color,
    BlendMode? colorBlendMode,
    Alignment alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    FilterQuality filterQuality = FilterQuality.medium,
    bool enableMemoryCache = true,
    bool clearMemoryCacheIfFailed = true,
    bool clearMemoryCacheWhenDispose = false,
    int? cacheWidth,
    int? cacheHeight,
    double? compressionRatio,
    int? maxBytes,
    String? cacheKey,
    bool printError = false,
    bool enableLoadState = true,
    BeforePaintImage? beforePaintImage,
    AfterPaintImage? afterPaintImage,
    ExtendedImageMode mode = ExtendedImageMode.none,
    InitGestureConfigHandler? initGestureConfigHandler,
    DoubleTap? onDoubleTap,
    bool enableSlideOutPage = false,
    HeroBuilderForSlidingPage? heroBuilderForSlidingPage,
    Widget? placeholder,
    Widget? errorWidget,
    Widget? loadingWidget,
    Color? placeholderColor,
    IconData? placeholderIcon,
    double? placeholderIconSize,
    Duration fadeInDuration = const Duration(milliseconds: 200),
    Duration fadeOutDuration = const Duration(milliseconds: 100),
    LoadStateChanged? loadStateChanged,
  }) {
    return AppImage._(
      key: key,
      imageType: AppImageType.asset,
      assetName: name,
      width: width,
      height: height,
      fit: fit,
      shape: shape,
      borderRadius: borderRadius,
      border: border,
      color: color,
      colorBlendMode: colorBlendMode,
      alignment: alignment,
      repeat: repeat,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      filterQuality: filterQuality,
      enableMemoryCache: enableMemoryCache,
      clearMemoryCacheIfFailed: clearMemoryCacheIfFailed,
      clearMemoryCacheWhenDispose: clearMemoryCacheWhenDispose,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      compressionRatio: compressionRatio,
      maxBytes: maxBytes,
      cacheKey: cacheKey,
      printError: printError,
      enableLoadState: enableLoadState,
      beforePaintImage: beforePaintImage,
      afterPaintImage: afterPaintImage,
      mode: mode,
      initGestureConfigHandler: initGestureConfigHandler,
      onDoubleTap: onDoubleTap,
      enableSlideOutPage: enableSlideOutPage,
      heroBuilderForSlidingPage: heroBuilderForSlidingPage,
      placeholder: placeholder,
      errorWidget: errorWidget,
      loadingWidget: loadingWidget,
      placeholderColor: placeholderColor,
      placeholderIcon: placeholderIcon,
      placeholderIconSize: placeholderIconSize,
      fadeInDuration: fadeInDuration,
      fadeOutDuration: fadeOutDuration,
      loadStateChanged: loadStateChanged,
    );
  }

  /// 内存图片构造函数
  factory AppImage.memory({
    Key? key,
    required Uint8List bytes,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    AppImageShape shape = AppImageShape.rectangle,
    BorderRadius? borderRadius,
    Border? border,
    Color? color,
    BlendMode? colorBlendMode,
    Alignment alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    FilterQuality filterQuality = FilterQuality.medium,
    bool enableMemoryCache = true,
    bool clearMemoryCacheIfFailed = true,
    bool clearMemoryCacheWhenDispose = false,
    int? cacheWidth,
    int? cacheHeight,
    double? compressionRatio,
    int? maxBytes,
    String? cacheKey,
    bool printError = false,
    bool enableLoadState = true,
    BeforePaintImage? beforePaintImage,
    AfterPaintImage? afterPaintImage,
    ExtendedImageMode mode = ExtendedImageMode.none,
    InitGestureConfigHandler? initGestureConfigHandler,
    DoubleTap? onDoubleTap,
    bool enableSlideOutPage = false,
    HeroBuilderForSlidingPage? heroBuilderForSlidingPage,
    Widget? placeholder,
    Widget? errorWidget,
    Widget? loadingWidget,
    Color? placeholderColor,
    IconData? placeholderIcon,
    double? placeholderIconSize,
    Duration fadeInDuration = const Duration(milliseconds: 200),
    Duration fadeOutDuration = const Duration(milliseconds: 100),
    LoadStateChanged? loadStateChanged,
  }) {
    return AppImage._(
      key: key,
      imageType: AppImageType.memory,
      bytes: bytes,
      width: width,
      height: height,
      fit: fit,
      shape: shape,
      borderRadius: borderRadius,
      border: border,
      color: color,
      colorBlendMode: colorBlendMode,
      alignment: alignment,
      repeat: repeat,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      filterQuality: filterQuality,
      enableMemoryCache: enableMemoryCache,
      clearMemoryCacheIfFailed: clearMemoryCacheIfFailed,
      clearMemoryCacheWhenDispose: clearMemoryCacheWhenDispose,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      compressionRatio: compressionRatio,
      maxBytes: maxBytes,
      cacheKey: cacheKey,
      printError: printError,
      enableLoadState: enableLoadState,
      beforePaintImage: beforePaintImage,
      afterPaintImage: afterPaintImage,
      mode: mode,
      initGestureConfigHandler: initGestureConfigHandler,
      onDoubleTap: onDoubleTap,
      enableSlideOutPage: enableSlideOutPage,
      heroBuilderForSlidingPage: heroBuilderForSlidingPage,
      placeholder: placeholder,
      errorWidget: errorWidget,
      loadingWidget: loadingWidget,
      placeholderColor: placeholderColor,
      placeholderIcon: placeholderIcon,
      placeholderIconSize: placeholderIconSize,
      fadeInDuration: fadeInDuration,
      fadeOutDuration: fadeOutDuration,
      loadStateChanged: loadStateChanged,
    );
  }

  // ==================== 图片源参数 ====================

  /// 图片类型
  final AppImageType imageType;

  /// 网络图片 URL
  final String? url;

  /// 本地文件
  final File? file;

  /// Asset 资源名称
  final String? assetName;

  /// 内存图片数据
  final Uint8List? bytes;

  // ==================== 基础显示参数 ====================

  /// 显示宽度
  final double? width;

  /// 显示高度
  final double? height;

  /// 填充方式
  final BoxFit fit;

  /// 图片形状
  final AppImageShape shape;

  /// 圆角（仅矩形形状生效）
  final BorderRadius? borderRadius;

  /// 边框
  final Border? border;

  /// 叠加颜色
  final Color? color;

  /// 颜色混合模式
  final BlendMode? colorBlendMode;

  /// 对齐方式
  final Alignment alignment;

  /// 重复方式
  final ImageRepeat repeat;

  /// 是否跟随文本方向
  final bool matchTextDirection;

  /// 是否无缝播放（切换图片时无闪烁）
  final bool gaplessPlayback;

  /// 过滤质量
  final FilterQuality filterQuality;

  // ==================== 缓存参数 ====================

  /// 是否启用内存缓存
  final bool enableMemoryCache;

  /// 加载失败时是否清除内存缓存
  final bool clearMemoryCacheIfFailed;

  /// 销毁时是否清除内存缓存
  final bool clearMemoryCacheWhenDispose;

  /// 解码缓存宽度（用于优化内存占用）
  final int? cacheWidth;

  /// 解码缓存高度（用于优化内存占用）
  final int? cacheHeight;

  /// 压缩比例
  final double? compressionRatio;

  /// 最大字节数
  final int? maxBytes;

  /// 缓存 Key
  final String? cacheKey;

  /// 是否打印错误
  final bool printError;

  /// 是否启用加载状态
  final bool enableLoadState;

  // ==================== 高级绘制参数 ====================

  /// 绘制前回调
  final BeforePaintImage? beforePaintImage;

  /// 绘制后回调
  final AfterPaintImage? afterPaintImage;

  // ==================== 手势参数 ====================

  /// 图片模式（支持手势缩放等）
  final ExtendedImageMode mode;

  /// 手势配置初始化处理器
  final InitGestureConfigHandler? initGestureConfigHandler;

  /// 双击回调
  final DoubleTap? onDoubleTap;

  // ==================== 滑动页面参数 ====================

  /// 是否启用滑出页面
  final bool enableSlideOutPage;

  /// Hero 动画构建器（用于滑动页面）
  final HeroBuilderForSlidingPage? heroBuilderForSlidingPage;

  // ==================== 状态显示参数 ====================

  /// 自定义占位组件
  final Widget? placeholder;

  /// 自定义错误组件
  final Widget? errorWidget;

  /// 自定义加载组件
  final Widget? loadingWidget;

  /// 占位背景色
  final Color? placeholderColor;

  /// 占位图标
  final IconData? placeholderIcon;

  /// 占位图标大小
  final double? placeholderIconSize;

  /// 淡入动画时长
  final Duration fadeInDuration;

  /// 淡出动画时长
  final Duration fadeOutDuration;

  // ==================== 网络请求参数 ====================

  /// 重试次数
  final int retries;

  /// 重试延迟
  final Duration retryDelay;

  /// 请求头
  final Map<String, String>? headers;

  /// 超时时间
  final Duration? timeLimit;

  /// 超时重试间隔
  final Duration timeRetry;

  /// 取消令牌
  final CancellationToken? cancelToken;

  /// 加载状态变化回调（可完全自定义加载状态 UI）
  final LoadStateChanged? loadStateChanged;

  @override
  Widget build(BuildContext context) {
    // 处理空 URL
    if (imageType == AppImageType.network && (url == null || url!.isEmpty)) {
      return _buildClippedWidget(_buildPlaceholder());
    }

    // 处理不存在的文件
    if (imageType == AppImageType.file && (file == null || !file!.existsSync())) {
      return _buildClippedWidget(_buildPlaceholder());
    }

    Widget image = _buildImage();
    return _buildClippedWidget(image);
  }

  /// 构建裁剪后的组件
  Widget _buildClippedWidget(Widget child) {
    // 计算裁剪形状
    BorderRadius effectiveRadius;
    if (shape == AppImageShape.circle) {
      final double size = width ?? height ?? 0;
      effectiveRadius = BorderRadius.circular(size / 2);
    } else {
      effectiveRadius = borderRadius ?? BorderRadius.zero;
    }

    // 应用裁剪
    Widget result = ClipRRect(
      borderRadius: effectiveRadius,
      child: child,
    );

    // 应用边框
    if (border != null) {
      result = Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          border: border,
          borderRadius: effectiveRadius,
        ),
        child: result,
      );
    }

    return result;
  }

  /// 构建图片组件
  Widget _buildImage() {
    switch (imageType) {
      case AppImageType.network:
        return ExtendedImage.network(
          url!,
          width: width,
          height: height,
          fit: fit,
          color: color,
          colorBlendMode: colorBlendMode,
          alignment: alignment,
          repeat: repeat,
          matchTextDirection: matchTextDirection,
          gaplessPlayback: gaplessPlayback,
          filterQuality: filterQuality,
          cache: true,
          clearMemoryCacheIfFailed: clearMemoryCacheIfFailed,
          clearMemoryCacheWhenDispose: clearMemoryCacheWhenDispose,
          cacheWidth: cacheWidth,
          cacheHeight: cacheHeight,
          compressionRatio: compressionRatio,
          maxBytes: maxBytes,
          cacheKey: cacheKey,
          printError: printError,
          enableLoadState: enableLoadState,
          beforePaintImage: beforePaintImage,
          afterPaintImage: afterPaintImage,
          mode: mode,
          initGestureConfigHandler: initGestureConfigHandler,
          onDoubleTap: onDoubleTap,
          enableSlideOutPage: enableSlideOutPage,
          heroBuilderForSlidingPage: heroBuilderForSlidingPage,
          retries: retries,
          timeLimit: timeLimit,
          timeRetry: timeRetry,
          cancelToken: cancelToken,
          headers: headers,
          loadStateChanged: loadStateChanged ?? _defaultLoadStateChanged,
        );
      case AppImageType.file:
        return ExtendedImage.file(
          file!,
          width: width,
          height: height,
          fit: fit,
          color: color,
          colorBlendMode: colorBlendMode,
          alignment: alignment,
          repeat: repeat,
          matchTextDirection: matchTextDirection,
          gaplessPlayback: gaplessPlayback,
          filterQuality: filterQuality,
          clearMemoryCacheIfFailed: clearMemoryCacheIfFailed,
          clearMemoryCacheWhenDispose: clearMemoryCacheWhenDispose,
          cacheWidth: cacheWidth,
          cacheHeight: cacheHeight,
          compressionRatio: compressionRatio,
          maxBytes: maxBytes,
          enableLoadState: enableLoadState,
          beforePaintImage: beforePaintImage,
          afterPaintImage: afterPaintImage,
          mode: mode,
          initGestureConfigHandler: initGestureConfigHandler,
          onDoubleTap: onDoubleTap,
          enableSlideOutPage: enableSlideOutPage,
          heroBuilderForSlidingPage: heroBuilderForSlidingPage,
          loadStateChanged: loadStateChanged ?? _defaultLoadStateChanged,
        );
      case AppImageType.asset:
        // 使用加密资源包解出的本地文件进行显示，如出现异常则退回占位图。
        try {
          final encryptedFile =
              EncryptedAssetLoader.instance.getCachedFile(assetName!);
          return ExtendedImage.file(
            encryptedFile,
            width: width,
            height: height,
            fit: fit,
            color: color,
            colorBlendMode: colorBlendMode,
            alignment: alignment,
            repeat: repeat,
            matchTextDirection: matchTextDirection,
            gaplessPlayback: gaplessPlayback,
            filterQuality: filterQuality,
            clearMemoryCacheIfFailed: clearMemoryCacheIfFailed,
            clearMemoryCacheWhenDispose: clearMemoryCacheWhenDispose,
            cacheWidth: cacheWidth,
            cacheHeight: cacheHeight,
            compressionRatio: compressionRatio,
            maxBytes: maxBytes,
            enableLoadState: enableLoadState,
            beforePaintImage: beforePaintImage,
            afterPaintImage: afterPaintImage,
            mode: mode,
            initGestureConfigHandler: initGestureConfigHandler,
            onDoubleTap: onDoubleTap,
            enableSlideOutPage: enableSlideOutPage,
            heroBuilderForSlidingPage: heroBuilderForSlidingPage,
            loadStateChanged: loadStateChanged ?? _defaultLoadStateChanged,
          );
        } catch (_) {
          return _buildPlaceholder();
        }
      case AppImageType.memory:
        return ExtendedImage.memory(
          bytes!,
          width: width,
          height: height,
          fit: fit,
          color: color,
          colorBlendMode: colorBlendMode,
          alignment: alignment,
          repeat: repeat,
          matchTextDirection: matchTextDirection,
          gaplessPlayback: gaplessPlayback,
          filterQuality: filterQuality,
          clearMemoryCacheIfFailed: clearMemoryCacheIfFailed,
          clearMemoryCacheWhenDispose: clearMemoryCacheWhenDispose,
          cacheWidth: cacheWidth,
          cacheHeight: cacheHeight,
          compressionRatio: compressionRatio,
          maxBytes: maxBytes,
          enableLoadState: enableLoadState,
          beforePaintImage: beforePaintImage,
          afterPaintImage: afterPaintImage,
          mode: mode,
          initGestureConfigHandler: initGestureConfigHandler,
          onDoubleTap: onDoubleTap,
          enableSlideOutPage: enableSlideOutPage,
          heroBuilderForSlidingPage: heroBuilderForSlidingPage,
          loadStateChanged: loadStateChanged ?? _defaultLoadStateChanged,
        );
    }
  }

  /// 默认加载状态处理
  Widget? _defaultLoadStateChanged(ExtendedImageState state) {
    switch (state.extendedImageLoadState) {
      case LoadState.loading:
        return loadingWidget ?? _buildLoading();
      case LoadState.completed:
        // 返回 null 表示使用默认的图片显示
        // 添加淡入动画
        if (fadeInDuration != Duration.zero) {
          return AnimatedOpacity(
            opacity: 1.0,
            duration: fadeInDuration,
            child: ExtendedRawImage(
              image: state.extendedImageInfo?.image,
              width: width,
              height: height,
              fit: fit,
              color: color,
              colorBlendMode: colorBlendMode,
              alignment: alignment,
              repeat: repeat,
              matchTextDirection: matchTextDirection,
              filterQuality: filterQuality,
            ),
          );
        }
        return null;
      case LoadState.failed:
        return errorWidget ?? _buildError(state);
    }
  }

  /// 构建加载中组件
  Widget _buildLoading() {
    return Container(
      width: width,
      height: height,
      color: placeholderColor ?? AppColor.fillColorFillGrey1.color,
      alignment: Alignment.center,
      child: SizedBox(
        width: _calculateIconSize() * 0.6,
        height: _calculateIconSize() * 0.6,
        child: const CircularProgressIndicator.adaptive(
          strokeWidth: 2,
        ),
      ),
    );
  }

  /// 构建错误组件
  Widget _buildError(ExtendedImageState state) {
    return GestureDetector(
      onTap: () => state.reLoadImage(),
      child: Container(
        width: width,
        height: height,
        color: placeholderColor ?? AppColor.fillColorFillGrey1.color,
        alignment: Alignment.center,
        child: Icon(
          Icons.broken_image_outlined,
          color: AppColor.textColorText5.color,
          size: _calculateIconSize(),
        ),
      ),
    );
  }

  /// 构建占位组件
  Widget _buildPlaceholder() {
    if (placeholder != null) return placeholder!;

    final double iconSize = _calculateIconSize();

    return Container(
      width: width,
      height: height,
      color: placeholderColor ?? AppColor.fillColorFillGrey1.color,
      alignment: Alignment.center,
      child: Icon(
        placeholderIcon ?? Icons.image_outlined,
        color: AppColor.textColorText5.color,
        size: placeholderIconSize ?? iconSize,
      ),
    );
  }

  /// 计算图标大小（基于组件尺寸）
  double _calculateIconSize() {
    final double w = width ?? 100;
    final double h = height ?? 100;
    final double minSize = w < h ? w : h;
    return (minSize * 0.35).clamp(16.0, 48.0);
  }
}
