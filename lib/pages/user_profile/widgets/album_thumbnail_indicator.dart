import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:extended_image/extended_image.dart';

/// 顶部轮播的缩略图指示器，点击可快速跳转。
class AlbumThumbnailIndicator extends StatelessWidget {
  const AlbumThumbnailIndicator({
    super.key,
    required this.images,
    required this.currentIndex,
    required this.controller,
  });

  /// 缩略图地址列表。
  final List<String> images;

  /// 当前选中的索引。
  final int currentIndex;

  /// PageView 控制器，用于跳转到指定页。
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    if (images.length <= 1) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 36.w,
      child: Align(
        alignment: Alignment.centerRight,
        child: ListView.builder(
          itemCount: images.length,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          itemBuilder: (context, index) {
            final String url = images[index];
            final bool isActive = index == currentIndex;
            final double width = 36.w;
            final double height = 36.w;
            final BorderRadius radius = BorderRadius.circular(8.r);

            final double logical = 36.w;
            final double dpr = MediaQuery.of(context).devicePixelRatio;
            final int decode = (logical * dpr).round();
            final provider = ExtendedNetworkImageProvider(url, cache: true);
            Widget thumb = ClipRRect(
              borderRadius: radius,
              child: Image(
                // 仅设置解码宽度，保持原图纵横比，避免解码阶段拉伸
                image: ResizeImage(provider, width: decode),
                fit: BoxFit.cover,
                frameBuilder: (context, child, frame, wasSync) {
                  if (wasSync) return child;
                  return AnimatedOpacity(
                    opacity: frame == null ? 0 : 1,
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOut,
                    child: child,
                  );
                },
              ),
            );

            return GestureDetector(
              onTap: () => controller.animateToPage(
                index,
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeInOut,
              ),
              child: AnimatedOpacity(
                opacity: isActive ? 1 : 0.4,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 3.w),
                  width: width,
                  height: height,
                  decoration: BoxDecoration(
                    borderRadius: radius,
                    border: isActive
                        ? Border.all(color: Colors.white, width: 2.w)
                        : null,
                  ),
                  child: thumb,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
