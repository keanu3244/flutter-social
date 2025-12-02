import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../core/utils/date/date_time_extensions.dart';
import '../../../../../data/models/im_models.dart' as im;
import '../../../../../gen/assets.gen.dart';
import '../../../../../widgets/cached_image_helper.dart';

/// 会话列表单项组件
class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.conversation,
    this.onTap,
    this.onLongPress,
  });

  /// 会话数据
  final im.ContactsData conversation;

  /// 点击回调
  final VoidCallback? onTap;

  /// 长按回调
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final peer = conversation.peerUser;
    final unread = conversation.unreadCount ?? 0;
    // 是否显示背景图（置顶或系统消息）
    final showBg = [50, 100].contains(conversation.contactBusType);
    final String subtitle = conversation.showTextContent;
    final avatar = peer?.portrait;
    final title = peer?.nick ?? '';

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        height: 80.w,
        decoration: BoxDecoration(
          color: Colors.transparent,
          image: showBg
              ? DecorationImage(
                  image: Assets.images.conversationListItemBg.provider(),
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
              // 头像
              _buildAvatar(avatar),
              // 标题 + 副标题
              Expanded(
                child: _buildContent(title, subtitle, unread),
              ),
              // 右侧：时间 + 未读红点
              _buildTrailing(unread),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建头像
  Widget _buildAvatar(String? avatar) {
    return CachedImageHelper.circleAvatar(
      url: avatar.toString(),
      size: 58.w,
    );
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
  Widget _buildTrailing(int unread) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 10.w,
      children: [
        Text(
          conversation.updateTimeMs!.toSmartDateString(),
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
