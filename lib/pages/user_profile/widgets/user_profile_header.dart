import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:extended_image/extended_image.dart';

import '../../../data/models/user_models.dart';
import '../../../widgets/image_preview/fullscreen_image_gallery.dart';
import '../../user_profile/user_profile_route.dart';
import 'album_thumbnail_indicator.dart';

/// 顶部头图区域，负责展示相册轮播与头像。
class UserProfileHeader extends StatelessWidget {
  const UserProfileHeader({
    super.key,
    required this.albums,
    required this.portraitUrl,
    required this.pageController,
    required this.currentIndex,
    required this.uid,
    required this.portraitHeroTag,
    required this.onPageChanged,
  });

  /// 相册数据（已过滤空 URL）。
  final List<UserAlbum> albums;

  /// 头像地址，用于兜底。
  final String portraitUrl;

  /// PageView 控制器（由上层统一管理，保证滑动同步）。
  final PageController pageController;

  /// 当前选中的相册索引。
  final int currentIndex;

  /// 用户 ID，用于生成 Hero 标识。
  final int uid;

  /// 头像 Hero tag。
  final Object? portraitHeroTag;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    // 顶部第一张展示头像（如有），其后为相册图片，避免重复。
    final List<String> rawAlbumUrls = albums
        .map((e) => e.pic)
        .where((e) => e.isNotEmpty)
        .toList();
    final bool hasPortrait = portraitUrl.isNotEmpty;
    final List<String> albumUrls = <String>[
      if (hasPortrait) portraitUrl,
      ...rawAlbumUrls.where((e) => !hasPortrait || e != portraitUrl),
    ];
    final bool hasAlbumImages = albumUrls.isNotEmpty;

    final Size screen = MediaQuery.of(context).size;
    final double devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final int decodeW = (screen.width * devicePixelRatio).round();
    final int decodeH = (screen.width * 4 / 3 * devicePixelRatio).round();

    return FlexibleSpaceBar(
      background: hasAlbumImages
          ? Stack(
              children: [
                PageView.builder(
                  controller: pageController,
                  itemCount: albumUrls.length,
                  onPageChanged: onPageChanged,
                  itemBuilder: (context, index) {
                    final String url = albumUrls[index];
                    final bool isPortraitFirst = hasPortrait && index == 0;
                    final Object heroTag = isPortraitFirst
                        ? (portraitHeroTag ?? HeroTagFactory.portrait(uid))
                        : HeroTagFactory.album(
                            uid,
                            hasPortrait ? index - 1 : index,
                          );
                    final provider = ExtendedNetworkImageProvider(
                      url,
                      cache: true,
                    );
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => showFullscreenImageGallery(
                        context: context,
                        config: ImagePreviewConfig(
                          urls: albumUrls,
                          initialIndex: index,
                          heroTagBuilder: (i) {
                            final bool portraitAtFirst = hasPortrait && i == 0;
                            if (portraitAtFirst) {
                              return portraitHeroTag ??
                                  HeroTagFactory.portrait(uid);
                            }
                            return HeroTagFactory.album(
                              uid,
                              hasPortrait ? i - 1 : i,
                            );
                          },
                        ),
                      ),
                      child: Hero(
                        tag: heroTag,
                        child: Image(
                          image: ResizeImage(
                            provider,
                            width: decodeW,
                            // 仅设置宽度，交由解码器按比例适配高度，避免极端比例下像素拉伸
                          ),
                          fit: BoxFit.cover,
                          frameBuilder: (context, child, frame, wasSync) {
                            if (wasSync) return child;
                            return AnimatedOpacity(
                              opacity: frame == null ? 0 : 1,
                              duration: const Duration(milliseconds: 260),
                              curve: Curves.easeOut,
                              child: child,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
                if (albumUrls.length > 1)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 30.h,
                    child: AlbumThumbnailIndicator(
                      images: albumUrls,
                      currentIndex: currentIndex,
                      controller: pageController,
                    ),
                  ),
              ],
            )
          : _buildPortrait(context, decodeW: decodeW, decodeH: decodeH),
    );
  }

  /// 头像兜底，当没有相册时仍可点击预览。
  Widget _buildPortrait(
    BuildContext context, {
    required int decodeW,
    required int decodeH,
  }) {
    if (portraitUrl.isEmpty) {
      return const _ImagePlaceholder();
    }
    final provider = ExtendedNetworkImageProvider(portraitUrl, cache: true);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => showFullscreenImageGallery(
        context: context,
        config: ImagePreviewConfig(
          urls: [portraitUrl],
          heroTagBuilder: (_) =>
              portraitHeroTag ?? HeroTagFactory.portrait(uid),
        ),
      ),
      child: Hero(
        tag: portraitHeroTag ?? HeroTagFactory.portrait(uid),
        child: Image(
          image: ResizeImage(provider, width: decodeW),
          fit: BoxFit.cover,
          frameBuilder: (context, child, frame, wasSync) {
            if (wasSync) return child;
            return AnimatedOpacity(
              opacity: frame == null ? 0 : 1,
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOut,
              child: child,
            );
          },
        ),
      ),
    );
  }
}

/// 图片加载占位组件。
class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(color: const Color(0xFFEFEFEF));
  }
}
