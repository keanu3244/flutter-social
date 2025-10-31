import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../data/models/im_models.dart' as im;
import '../../../gen/assets.gen.dart';
import '../../../i18n/index.dart';
import '../chat_layout_config.dart';
import '../chat_participant.dart';
import '../chat_state.dart';
import '../chat_image_registry.dart';
import 'chat_avatar.dart';
import 'chat_message_bubble.dart';
import 'message_contents/audio_message_content.dart';
import 'message_contents/image_message_content.dart';
import 'message_contents/card_message_content.dart';
import 'message_contents/gift_message_content.dart';
import 'message_contents/label_message_content.dart';
import 'message_contents/text_message_content.dart';
import 'message_contents/video_chat_message_content.dart';
import 'message_contents/tips_message_content.dart';

/// 单条聊天消息的展示组件，负责拼装头像、气泡与时间标签。
class ChatMessageTile extends StatelessWidget {
  const ChatMessageTile({
    super.key,
    required this.state,
    required this.message,
    required this.self,
    required this.peer,
    required this.showTime,
    required this.timeLabel,
    required this.onPlayVoice,
    this.onPreviewImage,
    this.heroTag,
    this.onPeerAvatarTap,
    this.onSelfAvatarTap,
    this.layoutConfig = const ChatLayoutConfig(),
  });

  final ChatState state;
  final im.ContactsMessageData message;
  final ChatParticipant self;
  final ChatParticipant peer;
  final bool showTime;
  final String timeLabel;
  final VoidCallback onPlayVoice;
  final VoidCallback? onPreviewImage;
  final Object? heroTag;
  final VoidCallback? onPeerAvatarTap;
  final VoidCallback? onSelfAvatarTap;
  final ChatLayoutConfig layoutConfig;

  /// 当前消息是否由本地用户发送。
  bool get isMine => message.senderUid == self.uid;

  @override
  Widget build(BuildContext context) {
    final ChatParticipant owner = isMine ? self : peer;
    final Widget avatar = ChatAvatar(url: owner.avatarUrl, size: 36.w);
    final TextDirection direction = Directionality.of(context);
    final bool alignRight =
        direction == TextDirection.ltr ? isMine : !isMine;
    final im.ContactsMessageType msgType =
        message.msgType ?? im.ContactsMessageType.text;
    final Widget content = _buildMessageContent(msgType, isMine);
    final _BubbleStyle bubbleStyle = _bubbleStyleFor(msgType, isMine);

    final Widget bubble = _shouldWrapWithBubble(msgType)
        ? ChatMessageBubble(
            isMine: isMine,
            layoutConfig: layoutConfig,
            padding: bubbleStyle.padding,
            textStyle: bubbleStyle.textStyle,
            applyDefaultTextStyle: bubbleStyle.applyDefaultTextStyle,
            decoration: bubbleStyle.decoration,
            child: content,
          )
        : content;

    final Widget messageBody;
    if (msgType == im.ContactsMessageType.tips) {
      messageBody = Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h),
        child: bubble,
      );
    } else {
      messageBody = Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          textDirection: TextDirection.ltr,
          mainAxisAlignment: alignRight
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8.w,
          children: [
            if (!alignRight)
              (isMine ? _buildSelfAvatar(avatar) : _buildPeerAvatar(avatar)),
            // 气泡主体使用 Flexible 占据剩余宽度，适配文本/图片长短
            Flexible(
              child: Align(
                alignment:
                    alignRight ? Alignment.centerRight : Alignment.centerLeft,
                widthFactor: 1,
                heightFactor: 1,
                child: bubble,
              ),
            ),
            if (alignRight)
              (isMine ? _buildSelfAvatar(avatar) : _buildPeerAvatar(avatar)),
          ],
        ),
      );
    }

    return Column(
      children: [
        if (showTime)
          // 仅在需要时展示的时间提示气泡
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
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
        messageBody,
      ],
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

  bool _shouldWrapWithBubble(im.ContactsMessageType type) {
    return switch (type) {
      im.ContactsMessageType.image => false,
      im.ContactsMessageType.card => false,
      im.ContactsMessageType.tips => false,
      _ => true,
    };
  }

  Widget _buildMessageContent(im.ContactsMessageType type, bool isMine) {
    switch (type) {
      case im.ContactsMessageType.text:
        return TextMessageContent(
          text: message.content?.textContent?.content ?? '',
        );
      case im.ContactsMessageType.image:
        return ImageMessageContent(
          url: message.content?.imageContent?.url,
          width: message.content?.imageContent?.width,
          height: message.content?.imageContent?.height,
          isMine: isMine,
          heroTag: heroTag,
          onPreview: onPreviewImage,
        );
      case im.ContactsMessageType.audio:
        return AudioMessageContent(
          state: state,
          messageKey: ChatImageRegistry.buildMessageKey(message),
          messageId: message.msgId,
          messageUrl: message.content?.audioContent?.url,
          durationSeconds: message.content?.audioContent?.duration ?? 0,
          onPlay: onPlayVoice,
          isMine: isMine,
        );
      case im.ContactsMessageType.gift:
        return GiftMessageContent(
          content: message.content?.giftContent,
          isMine: isMine,
        );
      case im.ContactsMessageType.video:
        return LabelMessageContent(label: TranslationKeys.msgTypeVideo.tr);
      case im.ContactsMessageType.videoChat:
        return VideoChatMessageContent(
          content: message.content?.textContent,
          isMine: isMine,
        );
      case im.ContactsMessageType.shareRoom:
        return LabelMessageContent(label: TranslationKeys.msgTypeShareRoom.tr);
      case im.ContactsMessageType.card:
        return CardMessageContent(
          content: message.content?.cardContent,
          isMine: isMine,
        );
      case im.ContactsMessageType.tips:
        return TipsMessageContent(
          content: message.content?.tipsContent,
        );
      default:
        return LabelMessageContent(label: TranslationKeys.requestFailed.tr);
    }
  }

  _BubbleStyle _bubbleStyleFor(im.ContactsMessageType type, bool isMine) {
    switch (type) {
      case im.ContactsMessageType.audio:
        return _BubbleStyle(
          padding: EdgeInsets.zero,
          applyDefaultTextStyle: false,
        );
      case im.ContactsMessageType.gift:
        return _BubbleStyle(
          padding: EdgeInsets.zero,
          applyDefaultTextStyle: false,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.giftMsgBg3x.provider(),
              fit: BoxFit.cover,
            ),
          ),
        );
      case im.ContactsMessageType.tips:
      case im.ContactsMessageType.video:
      case im.ContactsMessageType.videoChat:
      case im.ContactsMessageType.shareRoom:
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
    this.decoration,
  });

  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final bool applyDefaultTextStyle;
  final BoxDecoration? decoration;
}
