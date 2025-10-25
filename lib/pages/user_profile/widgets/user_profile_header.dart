import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    final bool hasAlbumImages = albums.isNotEmpty;
    final List<String> albumUrls = albums.map((e) => e.pic).toList();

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
                    final Object? heroTag = HeroTagFactory.album(uid, index);
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => showFullscreenImageGallery(
                        context: context,
                        config: ImagePreviewConfig(
                          urls: albumUrls,
                          initialIndex: index,
                          heroTagBuilder: (i) => HeroTagFactory.album(uid, i),
                        ),
                      ),
                      child: Hero(
                        tag: heroTag ?? '${uid}_album_$index',
                        child: ExtendedImage.network(
                          url,
                          fit: BoxFit.cover,
                          cache: true,
                          loadStateChanged: _buildLoadState,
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
          : _buildPortrait(context),
    );
  }

  /// 加载失败/加载中的占位逻辑。
  Widget? _buildLoadState(ExtendedImageState state) {
    switch (state.extendedImageLoadState) {
      case LoadState.loading:
        return const _ImagePlaceholder();
      case LoadState.failed:
        return const _ImagePlaceholder();
      case LoadState.completed:
        return null;
    }
  }

  /// 头像兜底，当没有相册时仍可点击预览。
  Widget _buildPortrait(BuildContext context) {
    if (portraitUrl.isEmpty) {
      return const _ImagePlaceholder();
    }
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
        child: ExtendedImage.network(
          portraitUrl,
          fit: BoxFit.cover,
          cache: true,
          loadStateChanged: _buildLoadState,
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
