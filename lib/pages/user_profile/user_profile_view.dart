import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../data/models/user_models.dart';
import '../../gen/assets.gen.dart';
import 'user_profile_logic.dart';
import 'user_profile_route.dart';
import 'widgets/user_profile_actions.dart';
import 'widgets/user_profile_header.dart';
import 'widgets/user_profile_info_section.dart';

/// 用户资料页面，负责组合 UI 结构并绑定控制器状态。
class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  late final UserProfileLogic _logic;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    String? tag;
    if (args is Map) {
      if (args['tag'] != null) {
        tag = args['tag'].toString();
      } else if (args['uid'] != null) {
        tag = args['uid'].toString();
      }
    } else if (args is UserProfileArguments) {
      tag = args.uid.toString();
    }
    _logic = tag != null
        ? Get.find<UserProfileLogic>(tag: tag)
        : Get.find<UserProfileLogic>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final userInfo = _logic.state.user.value;
        final status = _logic.state.onlineStatus.value;
        final List<UserAlbum> displayAlbums = _logic.state.albums
            .where((album) => album.pic.isNotEmpty)
            .toList();
        final int resolvedUid =
            _logic.state.uid.value ?? (userInfo?.uid.toInt() ?? 0);
        final List<Object> albumHeroTags = List<Object>.generate(
          displayAlbums.length,
          (index) => HeroTagFactory.album(resolvedUid, index),
        );
        final Object portraitHeroTag = HeroTagFactory.portrait(resolvedUid);
        final Size screen = MediaQuery.of(context).size;
        final double topHeight = screen.width * 4 / 3;

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              stretch: true,
              pinned: true,
              expandedHeight: topHeight,
              foregroundColor: Colors.white,
              systemOverlayStyle: SystemUiOverlayStyle.light,
              iconTheme: const IconThemeData(color: Colors.white, size: 24),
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
              flexibleSpace: UserProfileHeader(
                albums: displayAlbums,
                portraitUrl: userInfo?.portrait ?? '',
                pageController: _pageController,
                currentIndex: _logic.state.currentAlbumIndex.value,
                uid: resolvedUid,
                portraitHeroTag: portraitHeroTag,
                albumHeroTags: albumHeroTags,
                onPageChanged: _logic.updateCurrentAlbumIndex,
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(140),
                child: Column(
                  children: [
                    Container(
                      height: 16,
                      decoration: const BoxDecoration(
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: userInfo != null
                    ? UserProfileInfoSection(
                        userInfo: userInfo,
                        status: status?.clientShow,
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ],
        );
      }),
      bottomNavigationBar: const UserProfileActionsBar(),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
