import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/im_models.dart' as im;
import '../../../i18n/index.dart';
import '../chat_image_registry.dart';
import '../chat_state.dart';
import 'message_contents/audio_message_content.dart';
import 'message_contents/image_message_content.dart';
import 'message_contents/label_message_content.dart';
import 'message_contents/text_message_content.dart';

/// 根据消息类型构建对应内容组件的工厂类。
class ChatBubbleFactory {
  const ChatBubbleFactory({
    required this.state,
    required this.onPlayVoice,
    this.onPreviewImage,
    this.heroTag,
  });

  final ChatState state;
  final VoidCallback onPlayVoice;
  final VoidCallback? onPreviewImage;
  final Object? heroTag;

  /// 根据消息类型返回对应的内容组件。
  Widget build(im.ContactsMessageData message, bool isMine) {
    return switch (message.msgType) {
      im.ContactsMessageType.text => TextMessageContent(
        text: message.content?.textContent?.content ?? '',
      ),
      im.ContactsMessageType.image => ImageMessageContent(
        url: message.content?.imageContent?.url,
        width: message.content?.imageContent?.width,
        height: message.content?.imageContent?.height,
        isMine: isMine,
        heroTag: heroTag,
        onPreview: onPreviewImage,
      ),
      im.ContactsMessageType.audio => AudioMessageContent(
        state: state,
        messageKey: ChatImageRegistry.buildMessageKey(message),
        messageId: message.msgId,
        messageUrl: message.content?.audioContent?.url,
        durationSeconds: message.content?.audioContent?.duration ?? 0,
        onPlay: onPlayVoice,
        isMine: isMine,
      ),
      im.ContactsMessageType.gift => LabelMessageContent(
        label: TranslationKeys.msgTypeGift.tr,
      ),
      im.ContactsMessageType.video => LabelMessageContent(
        label: TranslationKeys.msgTypeVideo.tr,
      ),
      im.ContactsMessageType.videoChat => LabelMessageContent(
        label: TranslationKeys.msgTypeVideoChat.tr,
      ),
      im.ContactsMessageType.shareRoom => LabelMessageContent(
        label: TranslationKeys.msgTypeShareRoom.tr,
      ),
      im.ContactsMessageType.card => LabelMessageContent(
        label: TranslationKeys.msgTypeCard.tr,
      ),
      im.ContactsMessageType.tips => LabelMessageContent(
        label: TranslationKeys.msgTypeTips.tr,
      ),
      _ => LabelMessageContent(
        label: TranslationKeys.requestFailed.tr,
      ),
    };
  }
}
