import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../core/utils/date/date_time_extensions.dart';
import '../../../../../data/models/im_models.dart' as im;
import '../../../../../data/models/status_models.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../widgets/cached_image_helper.dart';
import '../../../../../widgets/encrypted_asset_image.dart';
import 'conversation_list_controller.dart';

/// 会话列表单项组件
class ConversationTile extends StatefulWidget {
  const ConversationTile({
    super.key,
    required this.conversation,
    required this.controller,
    this.onTap,
    this.onLongPress,
  });

  /// 会话数据
  final im.ContactsData conversation;

  /// 会话列表控制器（用于在线状态管理）
  final ConversationListController controller;

  /// 点击回调
  final VoidCallback? onTap;

  /// 长按回调
  final VoidCallback? onLongPress;

  @override
  State<ConversationTile> createState() => _ConversationTileState();
}

class _ConversationTileState extends State<ConversationTile> {
  int get _peerUid => widget.conversation.peerUser?.uid ?? 0;

  @override
  void initState() {
    super.initState();
    // 列表项挂载时，标记对方 UID 为可见
    widget.controller.updatePeerVisibility(_peerUid, true);
  }

  @override
  void didUpdateWidget(covariant ConversationTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    final int oldUid = oldWidget.conversation.peerUser?.uid ?? 0;
    final int newUid = _peerUid;
    if (oldUid != newUid) {
      // 复用 State 渲染新数据时，移除旧 UID，添加新 UID
      widget.controller.updatePeerVisibility(oldUid, false);
      widget.controller.updatePeerVisibility(newUid, true);
    }
  }

  @override
  void dispose() {
    // 列表项卸载时，移除可见 UID
    widget.controller.updatePeerVisibility(_peerUid, false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final conversation = widget.conversation;
    final peer = conversation.peerUser;
    final unread = conversation.unreadCount ?? 0;
    // 是否显示背景图（置顶或系统消息）
    final showBg = [50, 100].contains(conversation.contactBusType);
    final String subtitle = conversation.showTextContent;
    final avatar = peer?.portrait;
    final title = peer?.nick ?? '';
    // 是否为官方账号（官方账号不显示在线状态）
    final isOfficial = conversation.isOfficial ?? false;

    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: Container(
        height: 80.w,
        decoration: BoxDecoration(
          color: Colors.transparent,
          image: showBg
              ? DecorationImage(
                  image: EncryptedAssetImage(
                    Assets.images.conversationListItemBg.path,
                  ),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 12.w,
            children: [
              // 头像（带在线状态）
              _buildAvatarWithOnlineStatus(avatar, isOfficial),
              // 标题 + 副标题
              Expanded(
                child: _buildContent(title, subtitle, unread),
              ),
              // 右侧：时间 + 未读红点
              _buildTrailing(unread, conversation),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建带在线状态的头像
  Widget _buildAvatarWithOnlineStatus(String? avatar, bool isOfficial) {
    return SizedBox(
      width: 58.w,
      height: 58.w,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 头像
          CachedImageHelper.circleAvatar(
            url: avatar.toString(),
            size: 58.w,
          ),
          // 在线状态指示器（非官方账号才显示）
          if (!isOfficial) _buildOnlineIndicator(),
        ],
      ),
    );
  }

  /// 构建在线状态指示器
  Widget _buildOnlineIndicator() {
    return Obx(() {
      final StatusClientShow? status = widget.controller.statusFor(_peerUid);
      // 仅在线状态显示绿点
      final bool isOnline = status?.status == ClientShowStatus.online;
      if (!isOnline) return const SizedBox.shrink();

      return Positioned(
        top: 0,
        right: 0,
        child: Container(
          width: 14.w,
          height: 14.w,
          decoration: BoxDecoration(
            color: const Color(0xFF00D659),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2.w,
            ),
          ),
        ),
      );
    });
  }

  /// 构建内容区域（标题 + 副标题）
  Widget _buildContent(String title, String subtitle, int unread) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.w,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColor.textColorText9.color,
          ),
        ),
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14.sp,
            color: unread > 0
                ? AppColor.primaryColorPrimary.color
                : AppColor.textColorText7.color,
          ),
        ),
      ],
    );
  }

  /// 构建尾部区域（时间 + 未读徽章）
  Widget _buildTrailing(int unread, im.ContactsData conversation) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 10.w,
      children: [
        Text(
          conversation.updateTimeMs?.toSmartDateString() ?? '',
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColor.textColorText5.color,
          ),
        ),
        _buildUnreadBadge(unread),
      ],
    );
  }

  /// 构建未读徽章
  Widget _buildUnreadBadge(int unread) {
    if (unread <= 0) {
      return const SizedBox.shrink();
    }

    return Container(
      constraints: BoxConstraints(
        minWidth: 22.w,
        minHeight: 22.w,
      ),
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 7.w),
      decoration: BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.circular(11.r),
        border: Border.all(
          width: 2.w,
          color: AppColor.textColorText0.color,
        ),
      ),
      child: Text(
        unread > 99 ? '99+' : '$unread',
        style: TextStyle(
          color: Colors.white,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
