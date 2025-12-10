import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../constants/app_colors.dart';
import '../../../data/models/im_local_models.dart';
import '../../../data/models/im_models.dart' as im;
import '../../../i18n/index.dart';
import '../chat_image_registry.dart';
import '../chat_layout_config.dart';
import '../chat_participant.dart';
import '../chat_state.dart';
import '../models/chat_message_view_model.dart';
import '../utils/chat_direction.dart';
import 'chat_avatar.dart';
import 'chat_message_bubble.dart';
import 'message_contents/audio_message_content.dart';
import 'message_contents/card_message_content.dart';
import 'message_contents/gift_message_content.dart';
import 'message_contents/image_message_content.dart';
import 'message_contents/text_message_content.dart';
import 'message_contents/tips_message_content.dart';
import 'message_contents/video_chat_message_content.dart';

/// 单条聊天消息的展示组件，负责拼装头像、气泡与时间标签。
class ChatMessageTile extends StatelessWidget {
  const ChatMessageTile({
    super.key,
    required this.state,
    required this.viewModel,
    required this.self,
    required this.peer,
    required this.showTime,
    required this.timeLabel,
    required this.onPlayVoice,
    this.onPreviewImage,
    this.heroTag,
    this.onPeerAvatarTap,
    this.onSelfAvatarTap,
    this.onGiftSend,
    this.onVideoChatTap,
    required this.autoTranslateEnabled,
    this.onTranslateTap,
    this.layoutConfig = const ChatLayoutConfig(),
    required this.translationStates,
    this.onRetry,
  });

  final ChatState state;
  final ChatMessageViewModel viewModel;
  final ChatParticipant self;
  final ChatParticipant peer;
  final bool showTime;
  final String timeLabel;
  final VoidCallback onPlayVoice;
  final VoidCallback? onPreviewImage;
  final Object? heroTag;
  final VoidCallback? onPeerAvatarTap;
  final VoidCallback? onSelfAvatarTap;
  final Future<void> Function(im.GiftMessageContentData content, int quantity)? onGiftSend;
  final VoidCallback? onVideoChatTap;
  final bool autoTranslateEnabled;
  final VoidCallback? onTranslateTap;
  final ChatLayoutConfig layoutConfig;
  final RxMap<String, MessageTranslationState> translationStates;

  /// 点击失败状态图标时的重试回调。
  final VoidCallback? onRetry;

  /// 当前消息是否由本地用户发送。
  bool get isMine => viewModel.isMine;

  /// 便捷访问 message 数据。
  im.ContactsMessageData get message => viewModel.message;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final MessageTranslationState? translationState = translationStates[viewModel.key];
      return _buildContent(context, translationState);
    });
  }

  Widget _buildContent(
    BuildContext context,
    MessageTranslationState? translationState,
  ) {
    final ChatParticipant owner = isMine ? self : peer;
    final Widget avatar = ChatAvatar(url: owner.avatarUrl, size: 36.w);
    final bool alignRight = ChatDirection.alignRight(context, isMine: isMine);
    final im.ContactsMessageType msgType = message.msgType ?? im.ContactsMessageType.text;
    final Widget content = _buildMessageContent(
      type: msgType,
      isMine: isMine,
      translationState: translationState,
    );
    final _BubbleStyle bubbleStyle = _bubbleStyleFor(msgType, isMine);
    final Widget? statusWidget = isMine ? _buildStatusIndicator(viewModel.status, alignRight) : null;

    final Widget bubble = _shouldWrapWithBubble(msgType)
        ? ChatMessageBubble(
            isMine: isMine,
            layoutConfig: layoutConfig,
            padding: bubbleStyle.padding,
            textStyle: bubbleStyle.textStyle,
            applyDefaultTextStyle: bubbleStyle.applyDefaultTextStyle,
            child: content,
          )
        : content;

    final Widget messageBody;
    if (msgType == im.ContactsMessageType.tips) {
      messageBody = Padding(
        padding: EdgeInsets.symmetric(vertical: 6.w),
        child: bubble,
      );
    } else {
      final List<Widget> rowChildren = <Widget>[];
      if (!alignRight) {
        rowChildren.add(
          isMine ? _buildSelfAvatar(avatar) : _buildPeerAvatar(avatar),
        );
      }
      if (statusWidget != null && alignRight) {
        rowChildren.add(statusWidget);
      }
      rowChildren.add(
        Flexible(
          child: Align(
            alignment: alignRight ? Alignment.centerRight : Alignment.centerLeft,
            widthFactor: 1,
            heightFactor: 1,
            child: bubble,
          ),
        ),
      );
      if (statusWidget != null && !alignRight) {
        rowChildren.add(statusWidget);
      }
      if (alignRight) {
        rowChildren.add(
          isMine ? _buildSelfAvatar(avatar) : _buildPeerAvatar(avatar),
        );
      }

      messageBody = Padding(
        padding: EdgeInsets.symmetric(vertical: 4.w),
        child: Row(
          textDirection: TextDirection.ltr,
          mainAxisAlignment: alignRight ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8.w,
          children: rowChildren,
        ),
      );
    }

    final bool translating = translationState?.loading ?? false;
    final bool translated = translationState?.hasResult ?? false;
    final bool showTranslateButton = msgType == im.ContactsMessageType.text && !isMine && !autoTranslateEnabled && !translated;

    final List<Widget> columnChildren = <Widget>[];
    if (showTime) {
      columnChildren.add(
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.w),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              timeLabel,
              style: TextStyle(fontSize: 11.sp, color: Colors.white),
            ),
          ),
        ),
      );
    }
    columnChildren.add(messageBody);
    if (showTranslateButton && onTranslateTap != null) {
      columnChildren.add(
        Padding(
          // 使用视觉绝对方向的边距，确保在 RTL/LTR 下都贴近对应气泡侧
          padding: EdgeInsets.only(
            left: alignRight ? 0 : 48.w,
            right: alignRight ? 42.w : 0,
          ),
          child: Align(
            // 使用绝对对齐，避免 AlignmentDirectional 在 RTL 下反转
            alignment: alignRight ? Alignment.centerRight : Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: translating ? null : onTranslateTap,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                visualDensity: const VisualDensity(
                  horizontal: -4,
                  vertical: -4,
                ),
                foregroundColor: AppColor.secondaryColorSecondaryBule.color,
                textStyle: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              icon: translating
                  ? SizedBox(
                      width: 12.w,
                      height: 12.w,
                      child: CircularProgressIndicator(strokeWidth: 2.w),
                    )
                  : Icon(Icons.g_translate, size: 14.w),
              label: Text(
                translating ? TranslationKeys.chatTranslating.tr : TranslationKeys.chatTranslate.tr,
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: columnChildren,
    );
  }

  Widget _buildPeerAvatar(Widget avatar) {
    return GestureDetector(
      onTap: onPeerAvatarTap,
      behavior: HitTestBehavior.opaque,
      child: avatar,
    );
  }

  Widget _buildSelfAvatar(Widget avatar) {
    if (onSelfAvatarTap == null) {
      return avatar;
    }
    return GestureDetector(
      onTap: onSelfAvatarTap,
      behavior: HitTestBehavior.opaque,
      child: avatar,
    );
  }

  Widget? _buildStatusIndicator(MessageStatus? status, bool alignRight) {
    if (status == null) return null;
    final EdgeInsets padding = alignRight ? EdgeInsets.only(right: 4.w, top: 12.w) : EdgeInsets.only(left: 4.w, top: 12.w);
    switch (status) {
      case MessageStatus.pending:
      case MessageStatus.sending:
        return Padding(
          padding: padding,
          child: SizedBox(
            width: 16.w,
            height: 16.w,
            child: CircularProgressIndicator(strokeWidth: 2.w),
          ),
        );
      case MessageStatus.failed:
        return GestureDetector(
          onTap: onRetry,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: padding,
            child: Icon(Icons.error, color: Colors.redAccent, size: 16.w),
          ),
        );
      default:
        return null;
    }
  }

  bool _shouldWrapWithBubble(im.ContactsMessageType type) {
    return switch (type) {
      im.ContactsMessageType.image => false,
      im.ContactsMessageType.gift => false,
      im.ContactsMessageType.card => false,
      im.ContactsMessageType.tips => false,
      _ => true,
    };
  }

  Widget _buildMessageContent({
    required im.ContactsMessageType type,
    required bool isMine,
    MessageTranslationState? translationState,
  }) {
    switch (type) {
      case im.ContactsMessageType.text:
        return TextMessageContent(
          content: message.content?.textContent,
          isMine: isMine,
          translationState: translationState,
        );
      case im.ContactsMessageType.image:
        final im.ImageMessageContentData? imageContent = message.content?.imageContent;
        // 优先使用远程 URL，其次使用本地路径
        final String? remoteUrl = imageContent?.url;
        final String? displayUrl = (remoteUrl != null && remoteUrl.isNotEmpty) ? remoteUrl : viewModel.attachmentLocalPath;
        return ImageMessageContent(
          url: displayUrl,
          width: imageContent?.width,
          height: imageContent?.height,
          isMine: isMine,
          heroTag: heroTag,
          onPreview: onPreviewImage,
        );
      case im.ContactsMessageType.audio:
        // 优先使用本地路径（自己录制的语音本地文件更可靠，远程 URL 可能过期 404）
        final String? audioLocalPath = viewModel.attachmentLocalPath;
        final String? audioRemoteUrl = message.content?.audioContent?.url;
        final String? audioDisplayUrl = (audioLocalPath != null && audioLocalPath.isNotEmpty)
            ? audioLocalPath
            : audioRemoteUrl;
        return AudioMessageContent(
          state: state,
          messageKey: ChatImageRegistry.buildMessageKey(message),
          messageId: message.msgId,
          messageUrl: audioDisplayUrl,
          durationSeconds: message.content?.audioContent?.duration ?? 0,
          onPlay: onPlayVoice,
          isMine: isMine,
        );
      case im.ContactsMessageType.gift:
        return GiftMessageContent(
          content: message.content?.giftContent,
          isMine: isMine,
          onSend: (int quantity) async {
            final im.GiftMessageContentData? gift = message.content?.giftContent;
            if (gift == null) return;
            final Future<void> Function(im.GiftMessageContentData, int)? callback = onGiftSend;
            if (callback != null) {
              await callback(gift, quantity);
            }
          },
        );
      case im.ContactsMessageType.videoChat:
        return VideoChatMessageContent(
          content: message.content?.textContent,
          isMine: isMine,
          onTap: onVideoChatTap,
        );
      case im.ContactsMessageType.card:
        return CardMessageContent(
          content: message.content?.cardContent,
          isMine: isMine,
        );
      case im.ContactsMessageType.tips:
        return TipsMessageContent(content: message.content?.tipsContent);
      default:
        return TipsMessageContent(
          content: im.TipsMessageContentData(
            tips: TranslationKeys.unsupportedMessageType.tr,
          ),
        );
    }
  }

  _BubbleStyle _bubbleStyleFor(im.ContactsMessageType type, bool isMine) {
    switch (type) {
      case im.ContactsMessageType.audio:
        return _BubbleStyle(
          padding: EdgeInsets.zero,
          applyDefaultTextStyle: false,
        );
      case im.ContactsMessageType.tips:
      case im.ContactsMessageType.videoChat:
      case im.ContactsMessageType.card:
        return _BubbleStyle(
          textStyle: TextStyle(
            fontSize: 14.sp,
            color: isMine ? Colors.white : Colors.black54,
          ),
        );
      default:
        return _BubbleStyle();
    }
  }
}

class _BubbleStyle {
  const _BubbleStyle({
    this.padding,
    this.textStyle,
    this.applyDefaultTextStyle = true,
  });

  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final bool applyDefaultTextStyle;
}
