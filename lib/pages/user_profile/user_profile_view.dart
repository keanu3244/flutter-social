import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/h5_web_link.dart';
import '../../data/models/status_models.dart';
import '../../data/models/user_models.dart';
import '../../features/call/domain/call_state.dart';
import '../../features/call/service/call_service.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/app_config_service.dart';
import '../../services/user_service.dart';
import '../../widgets/app_confirm_dialog.dart';
import '../../widgets/app_image.dart';
import '../../widgets/global_action_sheet.dart';
import '../h5_web/h5_web_arguments.dart';
import 'user_profile_logic.dart';
import 'user_profile_route.dart';
import 'user_profile_state.dart';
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

  void _handleChatPressed() {
    _logic.openChat();
  }

  void _handleCallPressed() {
    _logic.startVideoCall();
  }

  void _handleMoreActionTap(int index) {
    switch (index) {
      case 0:
        // 举报：跳转到 H5 举报页，附带原子参数
        final Uri uri = H5WebLink.report.toUri();
        AppRoute.h5web.toNamed(
          arguments: H5WebArguments(
            url: uri.toString(),
            isAppendedOriginalParams: true,
          ),
          preventDuplicates: false,
        );
        break;
      case 1:
        // 拉黑/取消拉黑
        final bool isBlocked = _logic.state.isBlocked.value;
        if (isBlocked) {
          // 已拉黑，直接取消拉黑
          _logic.toggleBlock();
        } else {
          // 未拉黑，弹出确认框
          AppConfirmDialog.show(
            title: TranslationKeys.blockConfirmTitle.tr,
            message: TranslationKeys.blockConfirmMessage.tr,
            confirmText: TranslationKeys.blockConfirmSure.tr,
            closeText: TranslationKeys.blockConfirmClosed.tr,
            onConfirm: () => _logic.toggleBlock(),
          );
        }
        break;
      default:
        break;
    }
  }

  @override
  void initState() {
    super.initState();
    final UserProfileArguments args = Get.arguments as UserProfileArguments;
    final String tag = args.uid.toString();
    _logic = Get.find<UserProfileLogic>(tag: tag);
  }

  @override
  Widget build(BuildContext context) {
    // 如果查看的是本人资料，则隐藏底部操作面板
    final int? selfUid = UserService.to.uid;
    final bool isSelf = selfUid != null && selfUid == _logic.args.uid.toInt();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final userInfo = _logic.state.user.value;
        final status = _logic.state.onlineStatus.value;
        final userLoading = _logic.state.userLoading.value;
        final List<UserAlbum> displayAlbums = _logic.state.albums.where((album) => album.pic.isNotEmpty).toList();
        final int resolvedUid = _logic.args.uid.toInt();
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
              iconTheme: IconThemeData(color: Colors.white, size: 24.r),
              actions: [
                // 自己的资料页显示编辑按钮，他人资料页显示更多按钮
                if (isSelf)
                  IconButton(
                    onPressed: () => AppRoute.profileEdit.toNamed(),
                    icon: AppImage.asset(
                      name: Assets.images.editIco.path,
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.contain,
                      matchTextDirection: true,
                    ),
                  )
                else
                  IconButton(
                    onPressed: () {
                      final bool blocked = _logic.state.isBlocked.value;
                      final List<String> items = <String>[
                        TranslationKeys.commonReport.tr,
                        blocked ? TranslationKeys.commonUnblock.tr : TranslationKeys.commonBlock.tr,
                      ];
                      GlobalActionSheet.show(
                        context: context,
                        items: items,
                        onItemTap: _handleMoreActionTap,
                      );
                    },
                    icon: AppImage.asset(
                      name: Assets.images.moreIco.path,
                      width: 24.w,
                      height: 24.w,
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
                onPageChanged: _logic.updateCurrentAlbumIndex,
              ),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(140.h),
                child: Column(
                  children: [
                    Container(
                      height: 16.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.r),
                          topRight: Radius.circular(16.r),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: userInfo != null
                    ? UserProfileInfoSection(
                        userInfo: userInfo,
                        status: status?.clientShow,
                      )
                    : (userLoading == ProfileLoadingStatus.loading ? const UserProfileInfoSkeleton() : const SizedBox.shrink()),
              ),
            ),
          ],
        );
      }),
      bottomNavigationBar: isSelf
          ? null
          : Obx(() {
              final CallState callState = CallService.to.state;
              final bool isIdle = callState == CallState.idle;
              final s = _logic.state.onlineStatus.value?.clientShow?.status;
              // 加白模式下禁用呼叫按钮
              final bool isJiaBai = AppConfigService.to.hasJiaBai;
              final bool callEnabled = !isJiaBai && isIdle && s == ClientShowStatus.online;
              final bool isFreeCall = _logic.state.isFree.value;
              return UserProfileActionsBar(
                onChatPressed: _handleChatPressed,
                onCallPressed: _handleCallPressed,
                callEnabled: callEnabled,
                isFreeCall: isFreeCall,
              );
            }),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
