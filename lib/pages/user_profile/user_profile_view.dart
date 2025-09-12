import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../i18n/index.dart';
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
        final portrait = info?.portrait ?? '';
        final albums = _logic.albums;
        final screen = MediaQuery.of(context).size;
        final double topHeight = screen.width * 4 / 3; // 比例近似截图
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              // 下拉内容拉伸
              stretch: true,
              expandedHeight: topHeight,
              flexibleSpace: FlexibleSpaceBar(
                background: albums.isNotEmpty
                    ? Stack(
                        children: [
                          PageView.builder(
                            controller: _pageController,
                            itemCount: albums.length,
                            onPageChanged: (i) =>
                                setState(() => _pageIndex = i),
                            itemBuilder: (context, index) {
                              final pic = albums[index].pic;
                              return ExtendedImage.network(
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
                              );
                            },
                          ),
                          // 指示器
                          if (albums.length > 1)
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 10,
                              child: _DotsIndicator(
                                length: albums.length,
                                index: _pageIndex,
                              ),
                            ),
                        ],
                      )
                    : portrait.isEmpty
                    ? const _ImagePlaceholder()
                    : ExtendedImage.network(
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
            SliverToBoxAdapter(
              child: Transform.translate(
                // 让下方内容向上覆盖一点 SliverAppBar
                offset: const Offset(0, -24),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      _ProfileInfo(
                        userName: info?.nick ?? '',
                        uid: info?.uid.toString() ?? '',
                      ),
                      Container(
                        padding: const EdgeInsets.all(16),
                        child:
                            _Signature(description: info?.description ?? ''),
                      ),
                    ],
                  ),
                ),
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
            _CircleIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              onPressed: Get.back,
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                height: 60,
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
                  spacing: 8,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.video_call, color: Colors.white),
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

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onPressed});
  final IconData icon;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black45,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, color: Colors.white, size: 18),
        ),
      ),
    );
  }
}

class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo({required this.userName, required this.uid});
  final String userName;
  final String uid;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          userName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF222222),
          ),
        ),
        Row(
          spacing: 8,
          children: [
            Text(
              TranslationKeys.idLabel.trParams({'uid': uid}),
              style: const TextStyle(fontSize: 13, color: Color(0xFF666666)),
            ),
            const Text('·', style: TextStyle(color: Color(0xFFDDDDDD))),
            const _OnlineDot(),
            Text(
              TranslationKeys.online.tr,
              style: const TextStyle(fontSize: 13, color: Color(0xFF24C18E)),
            ),
          ],
        ),
      ],
    );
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

class _OnlineDot extends StatelessWidget {
  const _OnlineDot();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Color(0xFF24C18E),
        shape: BoxShape.circle,
      ),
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
  const _DotsIndicator({required this.length, required this.index});
  final int length;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (i) {
        final active = i == index;
        const double dotHeight = 6;
        final double width = active ? dotHeight * 2 : dotHeight;
        final double radius = dotHeight / 2;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: width,
          height: dotHeight,
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.white38,
            borderRadius: BorderRadius.circular(radius),
          ),
        );
      }),
    );
  }
}
