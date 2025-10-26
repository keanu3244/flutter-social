import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import '../../gen/assets.gen.dart';
import '../../widgets/global_action_sheet.dart';
import 'chat_arguments.dart';
import 'chat_logic.dart';
import 'chat_state.dart';
import 'widgets/chat_message_list.dart';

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
          Expanded(child: ChatMessageList(logic: logic)),
          _ChatInputBar(logic: logic),
        ],
      ),
    );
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

      final List<_ChatActionConfig> actions = logic.quickActions
          .map(
            (ChatQuickAction action) => _ChatActionConfig(
              icon: _actionIcon(action),
              label: _actionLabel(action),
              onTap: () => logic.handleQuickAction(action),
            ),
          )
          .toList(growable: false);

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

  Widget _actionIcon(ChatQuickAction action) {
    switch (action) {
      case ChatQuickAction.videoCall:
        return Assets.images.chatFaceTimeIco.image(width: 22.w, height: 22.w);
      case ChatQuickAction.gift:
        return Assets.images.giftIco.image(width: 22.w, height: 22.w);
      case ChatQuickAction.camera:
        return Assets.images.cameraIco.image(width: 22.w, height: 22.w);
      case ChatQuickAction.photo:
        return Assets.images.photoIco.image(width: 22.w, height: 22.w);
    }
  }

  String _actionLabel(ChatQuickAction action) {
    switch (action) {
      case ChatQuickAction.videoCall:
        return TranslationKeys.chatActionVideo.tr;
      case ChatQuickAction.gift:
        return TranslationKeys.chatActionGift.tr;
      case ChatQuickAction.camera:
        return TranslationKeys.chatActionCamera.tr;
      case ChatQuickAction.photo:
        return TranslationKeys.chatActionPhoto.tr;
    }
  }
}

class _ChatActionConfig {
  const _ChatActionConfig({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;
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

class _ChatActionPanel extends StatelessWidget {
  const _ChatActionPanel({required this.actions});

  final List<_ChatActionConfig> actions;

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty) return const SizedBox.shrink();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: actions.map((config) {
        return Expanded(
          child: GestureDetector(
            onTap: config.onTap,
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
                  child: config.icon,
                ),
                SizedBox(height: 6.h),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    config.label,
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
