import 'dart:math' as math;

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 预览页拖拽关闭阈值（占屏幕高度的比例）。
/// 数值越小，越容易触发关闭。原先约为 0.25（1/4 屏高）。
const double _kSlideDismissFractionOfHeight = 0.18;

/// 预览页“快速上/下滑”关闭的速度阈值（逻辑像素/秒）。
/// 一般轻扫在 900~1300px/s 区间，这里取 1000 较为稳妥。
const double _kSlideDismissVelocity = 1000;

/// 判断纵向滑动是否占优势的系数（避免横向 PageView 误触）。
/// dy 必须明显大于 dx（例如 1.2 倍）才按纵向快速滑动处理。
const double _kVelocityDirectionBias = 1.2;

class ImagePreviewConfig {
  ImagePreviewConfig({
    required this.urls,
    this.initialIndex = 0,
    this.heroTagBuilder,
  }) : assert(urls.isNotEmpty, 'urls must not be empty');

  final List<String> urls;
  final int initialIndex;
  final Object? Function(int index)? heroTagBuilder;
}

/// 基于 ExtendedImage 的全屏图片预览，支持缩放、双击、拖动关闭与索引显示。
Future<void> showFullscreenImageGallery({
  required BuildContext context,
  required ImagePreviewConfig config,
}) async {
  final int start = config.initialIndex.clamp(0, config.urls.length - 1);

  await Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder(
      opaque: false,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 220),
      reverseTransitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (context, animation, secondaryAnimation) =>
          _FullscreenImageGallery(config: config, initialIndex: start),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: child,
        );
      },
    ),
  );
}

class _FullscreenImageGallery extends StatefulWidget {
  const _FullscreenImageGallery({
    required this.config,
    required this.initialIndex,
  });

  final ImagePreviewConfig config;
  final int initialIndex;

  @override
  State<_FullscreenImageGallery> createState() =>
      _FullscreenImageGalleryState();
}

class _FullscreenImageGalleryState extends State<_FullscreenImageGallery> {
  late final ExtendedPageController _pageController = ExtendedPageController(
    initialPage: widget.initialIndex,
  );
  late int _currentIndex = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    final Size pageSize = MediaQuery.of(context).size;

    return ExtendedImageSlidePage(
      slideAxis: SlideAxis.vertical,
      slideType: SlideType.onlyImage,
      slidePageBackgroundHandler: (Offset offset, Size size) {
        final double distance = offset.distance;
        final double ratio = (1 - distance / math.max(1, size.longestSide))
            .clamp(0.0, 1.0);
        final int opacity = (ratio * 255).round();
        return Color.fromARGB(opacity, 0, 0, 0);
      },
      slideEndHandler: (
        Offset offset, {
        ExtendedImageSlidePageState? state,
        ScaleEndDetails? details,
      }) {
        // 关闭判定 = 位移阈值（更短距离即可）
        //        或 速度阈值（快速上/下滑即可）。
        final double height = state?.pageSize.height ?? pageSize.height;

        final bool byDistance =
            offset.dy.abs() > height * _kSlideDismissFractionOfHeight;

        bool byVelocity = false;
        final Velocity? v = details?.velocity;
        if (v != null) {
          final Offset pps = v.pixelsPerSecond;
          final double vy = pps.dy.abs();
          final double vx = pps.dx.abs();
          final bool verticalDominant = vy > vx * _kVelocityDirectionBias;
          byVelocity = verticalDominant && vy > _kSlideDismissVelocity;
        }

        return byDistance || byVelocity;
      },
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            Positioned.fill(
              child: ExtendedImageGesturePageView.builder(
                controller: _pageController,
                itemCount: widget.config.urls.length,
                physics: const BouncingScrollPhysics(),
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) {
                  final String url = widget.config.urls[index];
                  final Object? heroTag = widget.config.heroTagBuilder?.call(
                    index,
                  );

                  Widget image = ExtendedImage.network(
                    url,
                    fit: BoxFit.contain,
                    cache: true,
                    enableSlideOutPage: true,
                    mode: ExtendedImageMode.gesture,
                    initGestureConfigHandler: (_) => GestureConfig(
                      minScale: 1,
                      maxScale: 4,
                      initialScale: 1,
                      cacheGesture: true,
                      inPageView: true,
                    ),
                    heroBuilderForSlidingPage: heroTag != null
                        ? (Widget result) => Hero(tag: heroTag, child: result)
                        : null,
                    onDoubleTap: (state) {
                      final Offset? pointer = state.pointerDownPosition;
                      if (pointer == null) return;
                      final double currentScale =
                          state.gestureDetails?.totalScale ?? 1;
                      final double target = currentScale >= 2 ? 1 : 3;
                      state.handleDoubleTap(
                        scale: target,
                        doubleTapPosition: pointer,
                      );
                    },
                    loadStateChanged: (state) {
                      switch (state.extendedImageLoadState) {
                        case LoadState.loading:
                          return const Center(
                            child: CircularProgressIndicator.adaptive(),
                          );
                        case LoadState.completed:
                          return null;
                        case LoadState.failed:
                          return Center(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 8.h,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xAA000000),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: const Text(
                                '加载失败',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                      }
                    },
                  );

                  image = GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Navigator.of(context).maybePop(),
                    child: image,
                  );

                  return image;
                },
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 12.h,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x66000000),
                    borderRadius: BorderRadius.circular(18.r),
                  ),
                  child: Text(
                    '${_currentIndex + 1}/${widget.config.urls.length}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
