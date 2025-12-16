import 'dart:async' show unawaited;

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../constants/to_user_profile_from.dart';
import '../../../../../../constants/tracking_events.dart';
import '../../../../../../core/utils/track.dart';
import '../../../../../../data/models/anchor_models.dart';
import '../../../../../../data/models/im_models.dart' as im;
import '../../../../../../data/models/link_models.dart' show CallFrom;
import '../../../../../../features/call/domain/call_state.dart';
import '../../../../../../features/call/service/call_service.dart';
import '../../../../../../gen/assets.gen.dart';
import '../../../../../../routes/app_routes.dart';
import '../../../../../../services/app_config_service.dart';
import '../../../../../../widgets/app_image.dart';
import '../../../../../../widgets/rtl_mirror.dart';
import '../../../../../../widgets/svga_player.dart';
import '../../../../../chat/chat_arguments.dart';
import '../../../../../user_profile/user_profile_route.dart';
import '../anchor_list_logic.dart';
import 'status_chip.dart';

/// 主播卡片配置
class AnchorCardConfig {
  const AnchorCardConfig({
    required this.area,
    required this.tabLabel,
    required this.callFrom,
  });

  /// 分区标识（用于埋点）
  final int area;

  /// Tab 标签名称（用于埋点）
  final String tabLabel;

  /// 呼叫来源（用于埋点）
  final CallFrom callFrom;
}

/// 主播卡片包装器：处理可见性追踪和埋点上报
class AnchorCardWrapper extends StatefulWidget {
  const AnchorCardWrapper({
    super.key,
    required this.item,
    required this.logic,
    required this.index,
    required this.config,
  });

  final AnchorItem item;
  final AnchorListLogic logic;
  final int index;
  final AnchorCardConfig config;

  @override
  State<AnchorCardWrapper> createState() => _AnchorCardWrapperState();
}

class _AnchorCardWrapperState extends State<AnchorCardWrapper> {
  @override
  void initState() {
    super.initState();
    widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), true);
    _trackShow();
  }

  void _trackShow() {
    final item = widget.item;
    final int row = (widget.index ~/ 2) + 1;
    // 根据免费视频状态获取正确的 video_type
    final freeInfo = widget.logic.freeVideoMap[item.uid.toInt()];
    final videoType = (freeInfo?.free ?? false) ? VideoType.free : VideoType.paid;
    Track.homeRecommendShow(
      uid: item.uid.toInt(),
      pos: row.toString(),
      area: widget.config.area,
      options: widget.config.tabLabel,
      videoType: videoType,
    );
  }

  @override
  void didUpdateWidget(covariant AnchorCardWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.logic != widget.logic) {
      oldWidget.logic.updateAnchorVisibility(oldWidget.item.uid.toInt(), false);
      widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), true);
      return;
    }
    if (oldWidget.item.uid != widget.item.uid) {
      widget.logic.updateAnchorVisibility(oldWidget.item.uid.toInt(), false);
      widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), true);
    }
  }

  @override
  void dispose() {
    widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnchorCard(
      item: widget.item,
      logic: widget.logic,
      index: widget.index,
      config: widget.config,
    );
  }
}

/// 主播卡片 UI 组件
class AnchorCard extends StatelessWidget {
  const AnchorCard({
    super.key,
    required this.item,
    required this.logic,
    required this.index,
    required this.config,
  });

  final AnchorItem item;
  final AnchorListLogic logic;
  final int index;
  final AnchorCardConfig config;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onCardTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildCoverImage(),
            _buildStatusChip(),
            _buildBottomInfo(),
          ],
        ),
      ),
    );
  }

  void _onCardTap() {
    // 根据免费视频状态获取正确的 video_type
    final freeInfo = logic.freeVideoMap[item.uid.toInt()];
    final videoType = (freeInfo?.free ?? false) ? VideoType.free : VideoType.paid;
    Track.homeRecommendClick(
      toUid: item.uid.toInt(),
      options: config.tabLabel,
      callFrom: config.callFrom,
      videoType: videoType,
      pos: index.toString(),
    );
    AppRoute.userProfile.toNamed(
      arguments: UserProfileArguments(
        uid: item.uid.toInt(),
        from: ToUserProfileFrom.homeAnchorCover,
      ),
    );
  }

  Widget _buildCoverImage() {
    if (item.portrait.isNotEmpty) {
      return AppImage.network(
        url: item.portrait,
        fit: BoxFit.cover,
        loadStateChanged: (state) {
          switch (state.extendedImageLoadState) {
            case LoadState.loading:
            case LoadState.failed:
              return const _ImagePlaceholder();
            case LoadState.completed:
              return null;
          }
        },
      );
    }
    return const _ImagePlaceholder();
  }

  Widget _buildStatusChip() {
    return Positioned(
      top: 8.w,
      left: 8.w,
      child: StatusChip(
        logic: logic,
        uid: item.uid.toInt(),
        fallback: item.clientShow,
      ),
    );
  }

  Widget _buildBottomInfo() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Color.fromARGB(180, 0, 0, 0),
              Color.fromARGB(0, 0, 0, 0),
            ],
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: _buildUserInfo()),
            SizedBox(width: 8.w),
            _ActionButton(
              logic: logic,
              item: item,
              index: index,
              config: config,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfo() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.nick,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 6.h),
        if (item.countryFlag.isNotEmpty)
          Row(
            children: [
              AppImage.network(
                url: item.countryFlag,
                width: 16.w,
                height: 16.w,
                fit: BoxFit.contain,
                borderRadius: BorderRadius.circular(2.r),
                loadStateChanged: (state) {
                  if (state.extendedImageLoadState == LoadState.failed) {
                    return const SizedBox.shrink();
                  }
                  return null;
                },
              ),
            ],
          ),
      ],
    );
  }
}

/// 操作按钮（呼叫/聊天）
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.logic,
    required this.item,
    required this.index,
    required this.config,
  });

  final AnchorListLogic logic;
  final AnchorItem item;
  final int index;
  final AnchorCardConfig config;

  /// 获取当前主播的视频类型（免费/付费）
  VideoType _getVideoType() {
    final freeInfo = logic.freeVideoMap[item.uid.toInt()];
    return (freeInfo?.free ?? false) ? VideoType.free : VideoType.paid;
  }

  /// 判断当前主播是否为机器人
  bool _isRobotAnchor() {
    final freeInfo = logic.freeVideoMap[item.uid.toInt()];
    return freeInfo?.robot ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final CallService callService = Get.find<CallService>();
    return Obx(() {
      final bool isIdle = callService.state == CallState.idle;
      final status = logic.statusFor(item.uid.toInt())?.status ?? item.clientShow?.status;
      final bool isJiaBai = AppConfigService.to.hasJiaBai;
      final bool showCall = !isJiaBai && isIdle && status == ClientShowStatus.online;
      final videoType = _getVideoType();

      return InkWell(
        onTap: () => _onTap(callService),
        child: SizedBox(
          width: 40.w,
          height: 40.w,
          child: Center(
            child: showCall ? _buildCallButton(videoType) : _buildChatButton(),
          ),
        ),
      );
    });
  }

  void _onTap(CallService callService) {
    final status = logic.statusFor(item.uid.toInt())?.status ?? item.clientShow?.status;
    final bool isJiaBai = AppConfigService.to.hasJiaBai;
    final bool canCall = !isJiaBai && callService.state == CallState.idle && status == ClientShowStatus.online;
    final videoType = _getVideoType();
    final bool isRobot = _isRobotAnchor();

    // 上报点击埋点（根据免费视频状态传递正确的 video_type）
    Track.homeRecommendClick(
      toUid: item.uid.toInt(),
      options: config.tabLabel,
      callFrom: config.callFrom,
      videoType: videoType,
      pos: index.toString(),
    );

    if (canCall) {
      // 机器人主播：走机器人视频通话流程
      if (isRobot) {
        unawaited(
          callService.startRobotCall(
            location: 3, // 3=首页
            peerId: item.uid.toInt(),
          ),
        );
      } else {
        // 真人主播：走真人视频通话流程
        unawaited(
          callService.callUser(peerUid: item.uid.toInt(), source: config.callFrom),
        );
      }
    } else {
      _navigateToChat();
    }
  }

  void _navigateToChat() {
    final int peerUid = item.uid.toInt();
    final String peerName = item.nick.trim().isNotEmpty ? item.nick.trim() : peerUid.toString();
    final ChatArguments args = ChatArguments(
      contactId: null,
      peerUid: peerUid,
      peerName: peerName,
      peerAvatar: item.portrait,
      from: im.IMSendMessageFrom.home,
      isOfficial: item.isOfficial,
    );
    AppRoute.chat.toNamed(arguments: args, preventDuplicates: false);
  }

  Widget _buildCallButton(VideoType videoType) {
    // 免费视频显示静态图标，付费视频显示 SVGA 动画
    if (videoType == VideoType.free) {
      return AppImage.asset(
        name: Assets.images.freeVideoIcon.path,
        width: 40.w,
        height: 40.w,
        matchTextDirection: true,
      );
    }
    return SizedBox(
      width: 40.w,
      height: 40.w,
      child: RtlMirror(
        child: SvgaPlayer(
          source: SvgaSource.asset(Assets.images.callBtnSvga),
        ),
      ),
    );
  }

  Widget _buildChatButton() {
    return AppImage.asset(
      name: Assets.images.chatBtn.path,
      width: 40.w,
      height: 40.w,
      matchTextDirection: true,
    );
  }
}

/// 图片占位符
class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: Center(
        child: AppImage.asset(
          name: Assets.images.emptyIco.path,
          width: 32.w,
          height: 32.w,
        ),
      ),
    );
  }
}
