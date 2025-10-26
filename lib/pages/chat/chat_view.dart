import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../data/models/im_models.dart' as im;
import '../../i18n/index.dart';
import '../../services/user_service.dart';
import '../../gen/assets.gen.dart';
import '../../widgets/global_action_sheet.dart';
import '../../widgets/keep_alive_wrapper.dart';
import 'chat_arguments.dart';
import 'chat_logic.dart';
import 'chat_state.dart';
import 'widgets/chat_message_bubble.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key, required this.args});

  final ChatArguments args;

  @override
  Widget build(BuildContext context) {
    final ChatLogic logic = Get.find<ChatLogic>(tag: args.contactId.toString());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(
          args.peerName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        elevation: 0.5,
        shadowColor: Colors.black12,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              GlobalActionSheet.show(
                context: context,
                items: [
                  TranslationKeys.commonReport.tr,
                  TranslationKeys.commonBlock.tr,
                  TranslationKeys.commonClearChat.tr,
                ],
                onItemTap: logic.handleMenuAction,
              );
            },
            icon: const Icon(Icons.more_horiz),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _MessageList(logic: logic)),
          _ChatInputBar(logic: logic),
        ],
      ),
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({required this.logic});

  final ChatLogic logic;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final ChatState state = logic.state;
      final messages = state.messages;
      final bool loading = state.initialLoading.value;
      final bool showLoadMore = state.hasMore.value;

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

      final int messageCount = messages.length;
      final int totalCount = messageCount + (showLoadMore ? 1 : 0);

      return Stack(
        children: [
          GestureDetector(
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
                itemBuilder: (context, index) {
                  final int messageCountWithoutExtra = showLoadMore
                      ? totalCount - 1
                      : totalCount;

                  if (showLoadMore && index == totalCount - 1) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: Center(
                        child: state.loadingMore.value
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                spacing: 8.w,
                                children: [
                                  SizedBox(
                                    width: 16.w,
                                    height: 16.w,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  Text(
                                    TranslationKeys.chatLoadingHistory.tr,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                TranslationKeys.chatLoadMore.tr,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    );
                  }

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

                  return Column(
                    children: [
                      if (showTime)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              _formatTime(currentTime),
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      KeepAliveWrapper(
                        child: ChatMessageBubble(
                          message: message,
                          isMine: message.senderUid == logic.selfUid,
                          peerAvatar: logic.args.peerAvatar,
                          selfAvatar: logic.selfAvatar.isNotEmpty
                              ? logic.selfAvatar
                              : UserService.to.userInfo?.portrait ?? '',
                          playing:
                              logic.state.playingMessageId.value ==
                              message.msgId,
                          onPlayVoice: () => logic.playVoice(message),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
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
    final now = DateTime.now();
    final bool sameDay =
        now.year == time.year && now.month == time.month && now.day == time.day;
    if (sameDay) {
      return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    }
    return '${time.month.toString().padLeft(2, '0')}-${time.day.toString().padLeft(2, '0')} '
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}

class _ChatInputBar extends StatelessWidget {
  const _ChatInputBar({required this.logic});

  final ChatLogic logic;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final ChatState state = logic.state;
      final bool voiceMode = state.voiceMode.value;
      final bool recording = state.recording.value;
      final bool canSend = state.composerText.value.trim().isNotEmpty;
      final int recordingMs = state.recordingDurationMs.value;

      final List<_ChatActionData> actions = <_ChatActionData>[
        _ChatActionData(
          iconWidget: Assets.images.chatFaceTimeIco.image(
            width: 22.w,
            height: 22.w,
          ),
          label: TranslationKeys.chatActionVideo.tr,
          onTap: () => logic.onTapCallAction(),
        ),
        _ChatActionData(
          iconWidget: Assets.images.giftIco.image(width: 22.w, height: 22.w),
          label: TranslationKeys.chatActionGift.tr,
          onTap: () => SmartDialog.showToast(TranslationKeys.chatActionGift.tr),
        ),
        _ChatActionData(
          iconWidget: Assets.images.cameraIco.image(width: 22.w, height: 22.w),
          label: TranslationKeys.chatActionCamera.tr,
          onTap: () => logic.takePhotoAndSend(),
        ),
        _ChatActionData(
          iconWidget: Assets.images.photoIco.image(width: 22.w, height: 22.w),
          label: TranslationKeys.chatActionPhoto.tr,
          onTap: () => logic.pickImageAndSend(),
        ),
      ];

      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE5E5E5), width: 0.5)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 12.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 0,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: 12.w,
                  children: [
                    _ToolbarButton(
                      size: 28.w,
                      backgroundColor: Colors.transparent,
                      iconWidget: voiceMode
                          ? const Icon(
                              Icons.keyboard_alt_outlined,
                              color: Colors.black54,
                            )
                          : Assets.images.microphoneIco.image(
                              width: 28.w,
                              height: 28.w,
                            ),
                      onTap: () => logic.toggleVoiceMode(),
                    ),
                    Expanded(
                      child: voiceMode
                          ? GestureDetector(
                              onLongPressStart: (_) => logic.startRecording(),
                              onLongPressEnd: (details) {
                                final bool cancel =
                                    details.velocity.pixelsPerSecond.dy < -50;
                                logic.stopRecording(discard: cancel);
                                if (cancel) {
                                  SmartDialog.showToast(
                                    TranslationKeys.chatCancelRecording.tr,
                                  );
                                }
                              },
                              onLongPressUp: () => logic.stopRecording(),
                              child: _RecordButton(
                                recording: recording,
                                durationMs: recordingMs,
                              ),
                            )
                          : ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: 40.w,
                                maxHeight: 120.h,
                              ),
                              child: TextField(
                                controller: logic.textController,
                                focusNode: logic.textFocusNode,
                                textInputAction: TextInputAction.send,
                                onEditingComplete: logic.sendTextMessage,
                                minLines: 1,
                                maxLines: 5,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 6.w,
                                  ),
                                  hintText: TranslationKeys.chatHintSayHello.tr,
                                  hintStyle: TextStyle(
                                    fontSize: 14.sp,
                                    color: const Color(0xFFB3B3B3),
                                  ),
                                  filled: true,
                                  fillColor: const Color(0xFFF5F5F5),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20.w),
                                    borderSide: BorderSide.none,
                                  ),
                                  suffixIcon: Padding(
                                    padding: EdgeInsets.only(right: 4.w),
                                    child: GestureDetector(
                                      onTap: () => SmartDialog.showToast(
                                        'Emoji panel TBD',
                                      ),
                                      child: SizedBox(
                                        width: 40.w,
                                        height: 40.w,
                                        child: Center(
                                          child: Assets.images.emojiIco.image(
                                            width: 28.w,
                                            height: 28.w,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                    ),
                    _SendButton(
                      sending: state.sending.value,
                      enabled: !voiceMode && canSend,
                      onTap: !voiceMode && canSend
                          ? () => logic.sendTextMessage()
                          : null,
                    ),
                  ],
                ),
                if (actions.isNotEmpty) SizedBox(height: 12.h),
                if (actions.isNotEmpty) _ChatActionPanel(actions: actions),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    this.icon,
    this.iconWidget,
    this.size,
    this.backgroundColor = const Color(0xFFF0F0F0),
    required this.onTap,
  });

  final IconData? icon;
  final Widget? iconWidget;
  final double? size;
  final Color backgroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final double visualSize = size ?? 36.w;
    final double containerSize = visualSize > 40.w ? visualSize : 40.w;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: containerSize,
        height: containerSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(containerSize / 2),
        ),
        child: SizedBox(
          width: visualSize,
          height: visualSize,
          child: Center(
            child: iconWidget ?? Icon(icon, size: 20.w, color: Colors.black54),
          ),
        ),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  const _SendButton({
    required this.sending,
    required this.enabled,
    required this.onTap,
  });

  final bool sending;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: !sending && enabled ? onTap : null,
      child: SizedBox(
        width: 40.w,
        height: 40.w,
        child: Center(
          child: Assets.images.sendIco.image(
            width: 28.w,
            height: 28.w,
            color: !enabled || sending ? const Color(0xFFB3B3B3) : null,
          ),
        ),
      ),
    );
  }
}

class _ChatActionData {
  const _ChatActionData({
    this.icon,
    this.iconWidget,
    required this.label,
    required this.onTap,
  });

  final IconData? icon;
  final Widget? iconWidget;
  final String label;
  final VoidCallback onTap;
}

class _ChatActionPanel extends StatelessWidget {
  const _ChatActionPanel({required this.actions});

  final List<_ChatActionData> actions;

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty) return const SizedBox.shrink();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: actions.map((action) {
        return Expanded(
          child: GestureDetector(
            onTap: action.onTap,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48.w,
                  height: 48.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.center,
                  child:
                      action.iconWidget ??
                      Icon(action.icon, size: 22.w, color: Colors.black87),
                ),
                SizedBox(height: 6.h),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    action.label,
                    style: TextStyle(fontSize: 12.sp, color: Colors.black54),
                    textAlign: TextAlign.center,
                    softWrap: true,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _RecordButton extends StatelessWidget {
  const _RecordButton({required this.recording, required this.durationMs});

  final bool recording;
  final int durationMs;

  @override
  Widget build(BuildContext context) {
    final double seconds = durationMs / 1000;
    return Container(
      height: 48.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: recording ? const Color(0xFFFAAD14) : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 2.h,
        children: [
          Text(
            recording
                ? TranslationKeys.chatReleaseToSend.tr
                : TranslationKeys.chatHoldToTalk.tr,
            style: TextStyle(
              fontSize: 15.sp,
              color: recording ? Colors.white : Colors.black87,
            ),
          ),
          if (recording)
            Text(
              '${seconds.toStringAsFixed(1)}s',
              style: TextStyle(fontSize: 11.sp, color: Colors.white70),
            ),
        ],
      ),
    );
  }
}
