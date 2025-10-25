import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../data/models/user_models.dart';
import '../../data/models/status_models.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../widgets/image_preview/fullscreen_image_gallery.dart';
import 'user_profile_logic.dart';

class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  late final String _tag;
  late final UserProfileLogic _logic;
  final PageController _pageController = PageController();
  int _pageIndex = 0;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Map) {
      _tag = (args['tag'] ?? args['uid'] ?? 'user_profile_default').toString();
    } else {
      _tag = 'user_profile_default';
    }
    _logic = Get.find<UserProfileLogic>(tag: _tag);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final info = _logic.user.value;
        final status = _logic.onlineStatus.value;
        final portrait = info?.portrait ?? '';
        final albums = _logic.albums;
        final screen = MediaQuery.of(context).size;
        final List<UserAlbum> displayAlbums = albums
            .where((album) => album.pic.isNotEmpty)
            .toList();
        final List<String> albumPreviewUrls = displayAlbums
            .map((album) => album.pic)
            .toList();
        final List<Object> albumHeroTags = List<Object>.generate(
          albumPreviewUrls.length,
          (index) => 'user_profile_${_tag}_album_$index',
        );
        final bool hasAlbumImages = albumPreviewUrls.isNotEmpty;
        final int currentPageIndex = hasAlbumImages
            ? _pageIndex.clamp(0, albumPreviewUrls.length - 1)
            : 0;
        final double topHeight = screen.width * 4 / 3; // 比例近似截图
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              // 下拉内容拉伸
              stretch: true,
              // 使 AppBar 与其 bottom 固定在顶部
              pinned: true,
              expandedHeight: topHeight,
              foregroundColor: Colors.white,
              systemOverlayStyle: SystemUiOverlayStyle.light,
              iconTheme: IconThemeData(color: Colors.white, size: 24),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: Assets.images.moreIco.image(
                    width: 24,
                    height: 24,
                    fit: BoxFit.contain,
                    matchTextDirection: true,
                  ),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: hasAlbumImages
                    ? Stack(
                        children: [
                          PageView.builder(
                            controller: _pageController,
                            itemCount: displayAlbums.length,
                            onPageChanged: (i) =>
                                setState(() => _pageIndex = i),
                            itemBuilder: (context, index) {
                              final pic = displayAlbums[index].pic;
                              final heroTag = albumHeroTags[index];
                              return GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => showFullscreenImageGallery(
                                  context: context,
                                  urls: albumPreviewUrls,
                                  initialIndex: index,
                                  heroTags: albumHeroTags,
                                ),
                                child: Hero(
                                  tag: heroTag,
                                  child: ExtendedImage.network(
                                    pic,
                                    fit: BoxFit.cover,
                                    cache: true,
                                    loadStateChanged: (state) {
                                      switch (state.extendedImageLoadState) {
                                        case LoadState.loading:
                                          return const _ImagePlaceholder();
                                        case LoadState.failed:
                                          return const _ImagePlaceholder();
                                        case LoadState.completed:
                                          return null;
                                      }
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                          // 指示器
                          if (displayAlbums.length > 1)
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 30,
                              child: _DotsIndicator(
                                data: displayAlbums,
                                i: currentPageIndex,
                                pageController: _pageController,
                              ),
                            ),
                        ],
                      )
                    : portrait.isEmpty
                    ? const _ImagePlaceholder()
                    : GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => showFullscreenImageGallery(
                          context: context,
                          urls: [portrait],
                          heroTags: <Object>['user_profile_${_tag}_portrait'],
                        ),
                        child: Hero(
                          tag: 'user_profile_${_tag}_portrait',
                          child: ExtendedImage.network(
                            portrait,
                            fit: BoxFit.cover,
                            cache: true,
                            loadStateChanged: (state) {
                              switch (state.extendedImageLoadState) {
                                case LoadState.loading:
                                  return const _ImagePlaceholder();
                                case LoadState.failed:
                                  return const _ImagePlaceholder();
                                case LoadState.completed:
                                  return null;
                              }
                            },
                          ),
                        ),
                      ),
              ),
              // 将“卡片”放在 AppBar 的 bottom 中，并稍微上移以产生重叠
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(140),
                child: Column(
                  children: [
                    Container(
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 0,
                  bottom: 16,
                ),
                child: info != null
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _ProfileInfo(
                            userInfo: info,
                            status: status?.clientShow,
                          ),
                          Container(
                            padding: const EdgeInsets.only(top: 16),
                            child: _Signature(description: info.description),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ],
        );
      }),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 10,
          bottom: 10 + MediaQuery.of(context).padding.bottom,
        ),
        child: Row(
          spacing: 16,
          children: [
            GestureDetector(
              child: Assets.images.chatBtn2.image(
                width: 50,
                height: 50,
                fit: BoxFit.contain,
                matchTextDirection: true,
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.buttonColorPrimaryBtnDefault,
                      AppColors.orangeOrange4,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(48),
                ),
                child: Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.images.callIco.image(
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      matchTextDirection: true,
                    ),
                    Text(
                      TranslationKeys.video.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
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

class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo({required this.userInfo, this.status});
  final UserInfo userInfo;
  final StatusClientShow? status;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: userInfo.nick,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textColorText10,
                ),
              ),
              WidgetSpan(child: SizedBox(width: 5)),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: IntrinsicWidth(
                  child: Container(
                    height: 16,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: userInfo.gender == Gender.female
                          ? AppColors.secondaryColorSecondaryRed
                          : AppColors.v05BuleV05Bule6,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      spacing: 2,
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          userInfo.gender == Gender.female
                              ? Assets.images.femaleIco.path
                              : Assets.images.maleIco.path,
                          width: 12,
                          height: 12,
                          fit: BoxFit.contain,
                          matchTextDirection: true,
                        ),
                        Text(
                          userInfo.age.toString(),
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textColorText0,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              WidgetSpan(child: SizedBox(width: 5)),
              if (userInfo.countryFlag.isNotEmpty)
                WidgetSpan(
                  child: ExtendedImage.network(
                    userInfo.countryFlag,
                    width: 16,
                    fit: BoxFit.contain,
                    cache: true,
                  ),
                ),
            ],
          ),
        ),
        Row(
          spacing: 8,
          children: [
            Container(
              height: 18,
              decoration: BoxDecoration(
                color: AppColors.fillColorFillGrey1,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Row(
                spacing: 3,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColorPrimaryLightDefault,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "ID",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primaryColorPrimary,
                      ),
                    ),
                  ),
                  Text(
                    userInfo.uid.toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textColorText8,
                      height: 1,
                    ),
                  ),
                  SizedBox(width: 6),
                ],
              ),
            ),
            // copy icon
            GestureDetector(
              onTap: () {
                Clipboard.setData(
                  ClipboardData(text: userInfo.uid.toString()),
                ).then((value) {
                  SmartDialog.showToast(
                    TranslationKeys.copySuccess.trParams({
                      'text': userInfo.uid.toString(),
                    }),
                  );
                });
              },
              child: Assets.images.copyIco.image(
                width: 16,
                height: 16,
                fit: BoxFit.contain,
                matchTextDirection: true,
              ),
            ),
            Container(
              width: 2,
              height: 10,
              color: AppColors.fillColorFillGrey3,
            ),
            if (status != null)
              Container(
                height: 16,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: status!.statusBgColor.isEmpty
                      ? const Color(0xFF24C18E)
                      : Color(
                          int.parse(
                            status!.statusBgColor.replaceFirst('#', '0xff'),
                          ),
                        ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  spacing: 3,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _StatusDot(colorHex: status?.statusColor),
                    Text(
                      _statusText,
                      style: TextStyle(
                        fontSize: 12,
                        color: _statusColor,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  String get _statusText {
    final txt = status?.showText;
    if (txt == null || txt.trim().isEmpty) return TranslationKeys.online.tr;
    return txt.trim();
  }

  Color get _statusColor {
    final colorStr = status?.statusColor;
    if (colorStr == null || colorStr.isEmpty) return const Color(0xFF24C18E);
    try {
      final value = int.parse(colorStr.replaceFirst('#', '0xff'));
      return Color(value);
    } catch (_) {
      return const Color(0xFF24C18E);
    }
  }
}

class _Signature extends StatelessWidget {
  const _Signature({required this.description});
  final String description;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          TranslationKeys.personalSignature.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF222222),
          ),
        ),
        Text(
          description.isEmpty ? TranslationKeys.noData.tr : description,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF666666),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({this.colorHex});
  final String? colorHex;
  @override
  Widget build(BuildContext context) {
    Color color;
    if (colorHex == null || colorHex!.isEmpty) {
      color = const Color(0xFF24C18E);
    } else {
      try {
        color = Color(int.parse(colorHex!.replaceFirst('#', '0xff')));
      } catch (_) {
        color = const Color(0xFF24C18E);
      }
    }
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();
  @override
  Widget build(BuildContext context) {
    return Container(color: const Color(0xFFEFEFEF));
  }
}

class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({
    required this.data,
    required this.i,
    required this.pageController,
  });
  final List<UserAlbum> data;
  final int i;
  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 36,
      child: Align(
        alignment: Alignment.centerRight,
        child: ListView.builder(
          itemCount: data.length,
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final active = i == index;
            final double size = 36;
            final double radius = 8;
            final item = data[index];
            final pic = item.pic;
            return GestureDetector(
              onTap: () {
                pageController.jumpToPage(index);
              },
              child: Opacity(
                opacity: active ? 1 : 0.4,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius),
                    border: active
                        ? Border.all(color: Colors.white, width: 2)
                        : null,
                    image: DecorationImage(
                      image: ExtendedNetworkImageProvider(pic, cache: true),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
