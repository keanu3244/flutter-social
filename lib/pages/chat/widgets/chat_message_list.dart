import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../data/models/im_models.dart' as im;
import '../../../i18n/index.dart';
import '../../../widgets/image_preview/fullscreen_image_gallery.dart';
import '../../../widgets/keep_alive_wrapper.dart';
import '../chat_logic.dart';
import '../chat_state.dart';
import 'chat_message_bubble.dart';

class ChatMessageList extends StatelessWidget {
  const ChatMessageList({super.key, required this.logic});

  final ChatLogic logic;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final ChatState state = logic.state;
      final List<im.ContactsMessageData> messages = state.messages;
      final bool loading = state.initialLoading.value;
      final bool showLoadMore = state.hasMore.value;
      final bool loadingMore = state.loadingMore.value;

      if (loading && messages.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      if (messages.isEmpty) {
        return Center(
          child: Text(
            TranslationKeys.noConversations.tr,
            style: TextStyle(fontSize: 16.sp, color: Colors.grey),
          ),
        );
      }

      final int totalCount = messages.length + (showLoadMore ? 1 : 0);

      final List<_ImageEntry> imageEntries = <_ImageEntry>[];
      for (int index = 0; index < messages.length; index++) {
        final String? url = messages[index].content?.imageContent?.url;
        if (url != null && url.isNotEmpty) {
          imageEntries.add(_ImageEntry(index: index, url: url));
        }
      }

      final List<String> imageUrls = imageEntries
          .map((entry) => entry.url)
          .toList(growable: false);
      final Map<int, int> imageIndexMap = <int, int>{
        for (int i = 0; i < imageEntries.length; i++) imageEntries[i].index: i,
      };

      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: logic.dismissKeyboard,
        child: Align(
          alignment: Alignment.topCenter,
          child: ListView.builder(
            controller: logic.scrollController,
            reverse: true,
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
            itemCount: totalCount,
            itemBuilder: (BuildContext context, int index) {
              if (showLoadMore && index == totalCount - 1) {
                return _ChatLoadMoreIndicator(loading: loadingMore);
              }

              final int messageCountWithoutExtra = showLoadMore
                  ? totalCount - 1
                  : totalCount;
              final int messageIndex = messageCountWithoutExtra - 1 - index;
              final im.ContactsMessageData message = messages[messageIndex];
              final int previousIndex = messageIndex - 1;
              final DateTime currentTime = _messageTime(message);
              final DateTime? previousTime = previousIndex >= 0
                  ? _messageTime(messages[previousIndex])
                  : null;
              final bool showTime =
                  previousTime == null ||
                  currentTime.difference(previousTime).inMinutes.abs() >= 5;

              final int? imageIndex = imageIndexMap[messageIndex];

              final bool isMine = message.senderUid == logic.selfUid;

              return KeepAliveWrapper(
                child: _ChatMessageListItem(
                  message: message,
                  showTime: showTime,
                  timeLabel: _formatTime(currentTime),
                  isMine: isMine,
                  peerAvatar: logic.args.peerAvatar,
                  selfAvatar: logic.effectiveSelfAvatar,
                  playing: logic.state.playingMessageId.value == message.msgId,
                  onPlayVoice: () => logic.playVoice(message),
                  onPreviewImage: imageIndex != null
                      ? () => showFullscreenImageGallery(
                          context: context,
                          config: ImagePreviewConfig(
                            urls: imageUrls,
                            initialIndex: imageIndex,
                            heroTagBuilder: (idx) => _heroTag(
                              logic.args.contactId,
                              imageEntries[idx].index,
                            ),
                          ),
                        )
                      : null,
                  heroTag: imageIndex != null
                      ? _heroTag(logic.args.contactId, messageIndex)
                      : null,
                  onPeerAvatarTap: isMine
                      ? null
                      : () => logic.openPeerProfile(),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  DateTime _messageTime(im.ContactsMessageData message) {
    final int? ms = message.createTimeMs;
    if (ms != null && ms > 0) {
      return DateTime.fromMillisecondsSinceEpoch(ms);
    }
    final int? ts = message.createTime;
    if (ts != null && ts > 0) {
      return DateTime.fromMillisecondsSinceEpoch(ts * 1000);
    }
    return DateTime.now();
  }

  String _formatTime(DateTime time) {
    final DateTime now = DateTime.now();
    final bool sameDay =
        now.year == time.year && now.month == time.month && now.day == time.day;
    if (sameDay) {
      return '${time.hour.toString().padLeft(2, '0')}:'
          '${time.minute.toString().padLeft(2, '0')}';
    }
    return '${time.month.toString().padLeft(2, '0')}-' // MM
        '${time.day.toString().padLeft(2, '0')} '
        '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }
}

class _ChatMessageListItem extends StatelessWidget {
  const _ChatMessageListItem({
    required this.message,
    required this.showTime,
    required this.timeLabel,
    required this.isMine,
    required this.peerAvatar,
    required this.selfAvatar,
    required this.playing,
    required this.onPlayVoice,
    this.onPreviewImage,
    this.heroTag,
    this.onPeerAvatarTap,
  });

  final im.ContactsMessageData message;
  final bool showTime;
  final String timeLabel;
  final bool isMine;
  final String peerAvatar;
  final String selfAvatar;
  final bool playing;
  final VoidCallback onPlayVoice;
  final VoidCallback? onPreviewImage;
  final Object? heroTag;
  final VoidCallback? onPeerAvatarTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showTime)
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
        ChatMessageBubble(
          message: message,
          isMine: isMine,
          peerAvatar: peerAvatar,
          selfAvatar: selfAvatar,
          playing: playing,
          onPlayVoice: onPlayVoice,
          onPreviewImage: onPreviewImage,
          heroTag: heroTag,
          onPeerAvatarTap: onPeerAvatarTap,
        ),
      ],
    );
  }
}

class _ChatLoadMoreIndicator extends StatelessWidget {
  const _ChatLoadMoreIndicator({required this.loading});

  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Center(
        child: loading
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 16.w,
                    height: 16.w,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    TranslationKeys.chatLoadingHistory.tr,
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                  ),
                ],
              )
            : Text(
                TranslationKeys.chatLoadMore.tr,
                style: TextStyle(fontSize: 12.sp, color: Colors.grey),
              ),
      ),
    );
  }
}

class _ImageEntry {
  const _ImageEntry({required this.index, required this.url});

  final int index;
  final String url;
}

String _heroTag(int contactId, int messageIndex) =>
    'chat-image-$contactId-$messageIndex';
