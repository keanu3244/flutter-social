import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';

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
      height: 36,
      child: Align(
        alignment: Alignment.centerRight,
        child: ListView.builder(
          itemCount: images.length,
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemBuilder: (context, index) {
            final String url = images[index];
            final bool isActive = index == currentIndex;
            final double size = 36;
            final BorderRadius radius = BorderRadius.circular(8);

            Widget thumb = ClipRRect(
              borderRadius: radius,
              child: ExtendedImage.network(url, fit: BoxFit.cover, cache: true),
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
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    borderRadius: radius,
                    border: isActive
                        ? Border.all(color: Colors.white, width: 2)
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
