import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/gift_controller.dart';
import '../../i18n/index.dart';
import '../../gen/assets.gen.dart';
import '../../widgets/global_action_sheet.dart';
import 'chat_arguments.dart';
import 'chat_logic.dart';
import 'chat_state.dart';
import 'chat_quick_action.dart';
import 'widgets/chat_emoji_panel.dart';
import 'widgets/chat_history_view.dart';

/// Chat 页面主体，拼装 AppBar、历史列表与输入工具栏。
class ChatView extends StatefulWidget {
  const ChatView({super.key, required this.args});

  final ChatArguments args;

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  @override
  void dispose() {
    Get.delete<ChatLogic>(tag: ChatLogic.buildTag(widget.args));
    Get.delete<GiftController>(tag: ChatLogic.buildTag(widget.args));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ChatLogic logic = Get.find<ChatLogic>(
      tag: ChatLogic.buildTag(widget.args),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(
          widget.args.peerName,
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
          Expanded(child: ChatHistoryView(controller: logic)),
          _ChatInputBar(logic: logic),
        ],
      ),
    );
  }
}

/// 输入栏组件，负责文本/语音模式切换以及快捷操作面板。
class _ChatInputBar extends StatelessWidget {
  const _ChatInputBar({required this.logic});

  final ChatLogic logic;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final ChatState state = logic.state;
      final bool voiceMode = state.voiceMode.value;
      final bool emojiVisible = state.emojiPanelVisible.value;
      final bool keyboardVisible = state.keyboardVisible.value;
      final bool recording = state.recording.value;
      final bool canSend = state.composerText.value.trim().isNotEmpty;
      final int recordingMs = state.recordingDurationMs.value;
      // 快捷操作列表由逻辑层动态给出，便于后续增删
      final List<ChatQuickAction> actions = logic.quickActions;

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
                          // 语音模式：长按开始录音，松开放手发送或取消
                          ? GestureDetector(
                              onLongPressStart: (_) => logic.startRecording(),
                              onLongPressEnd: (details) {
                                final bool cancel =
                                    details.velocity.pixelsPerSecond.dy < -50;
                                logic.stopRecording(discard: cancel);
                                if (cancel) {
                                  logic.feedback.showToast(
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
                          // 文本模式：普通输入框 + 表情占位按钮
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
                                    padding: EdgeInsetsDirectional.only(
                                      end: 4.w,
                                    ),
                                    child: GestureDetector(
                                      onTap: logic.toggleEmojiPanel,
                                      child: SizedBox(
                                        width: 40.w,
                                        height: 40.w,
                                        child: Center(
                                          child: emojiVisible
                                              ? Icon(
                                                  Icons.keyboard_alt_outlined,
                                                  size: 24.w,
                                                  color: Colors.black54,
                                                )
                                              : Assets.images.emojiIco.image(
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
                if (emojiVisible)
                  Padding(
                    padding: EdgeInsets.only(top: 12.h),
                    child: ChatEmojiPanel(
                      onEmojiSelected: logic.appendEmoji,
                      onBackspace: logic.removeEmoji,
                    ),
                  ),
                if (!emojiVisible && !keyboardVisible && actions.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 12.h),
                    child: _ChatActionPanel(logic: logic, actions: actions),
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

/// 输入栏左侧小圆形按钮的通用封装。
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

/// 发送按钮，根据输入状态灰显/启用。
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

/// 输入栏下方的快捷操作面板，支持动态禁用与提示。
class _ChatActionPanel extends StatelessWidget {
  const _ChatActionPanel({required this.logic, required this.actions});

  final ChatLogic logic;
  final List<ChatQuickAction> actions;

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 16.w,
      runSpacing: 12.h,
      alignment: WrapAlignment.start,
      children: actions.map((ChatQuickAction action) {
        final bool enabled = action.isEnabled?.call() ?? true;
        return GestureDetector(
          onTap: () {
            if (enabled) {
              logic.executeQuickAction(action);
            } else if (action.disabledHintKey != null) {
              logic.feedback.showToast(action.disabledHintKey!.tr);
            }
          },
          child: SizedBox(
            width: 72.w,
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
                  child: action.buildIcon(context, enabled: enabled),
                ),
                SizedBox(height: 6.h),
                Text(
                  action.titleKey.tr,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: enabled ? Colors.black54 : Colors.black26,
                  ),
                  textAlign: TextAlign.center,
                  softWrap: true,
                  maxLines: 2,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// 语音录制按钮，负责展示录制提示与时长。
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
