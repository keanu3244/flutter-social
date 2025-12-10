import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../data/models/user_models.dart' as um;
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../services/app_config_service.dart';
import '../../services/im_service.dart';
import '../../widgets/app_image.dart';
import '../../widgets/cached_image_helper.dart';
import '../../widgets/global_action_sheet.dart';
import '../../widgets/rtl_mirror.dart';
import 'chat_arguments.dart';
import 'chat_logic.dart';
import 'chat_quick_action.dart';
import 'chat_state.dart';
import 'widgets/chat_emoji_panel.dart';
import 'widgets/chat_gift_float_overlay.dart';
import 'widgets/chat_history_view.dart';

/// Chat 页面主体，拼装 AppBar、历史列表与输入工具栏。
class ChatView extends StatefulWidget {
  const ChatView({super.key, required this.args});

  final ChatArguments args;

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  late final ChatLogic _logic;

  @override
  void initState() {
    super.initState();
    _logic = _ensureChatLogic(widget.args);
  }

  @override
  void dispose() {
    final String tag = ChatLogic.buildTag(widget.args);
    Get.delete<ChatLogic>(tag: tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ChatLogic logic = _logic;
    final TextDirection textDirection = _resolveTextDirection(context);

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leadingWidth: 80.w,
          leading: _ChatAppBarLeading(
            currentPeerUid: widget.args.peerUid,
          ),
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
          elevation: 0,
          shadowColor: Colors.transparent,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.white,
          actions: [
            IconButton(
              onPressed: () {
                GlobalActionSheet.show(
                  context: context,
                  items: [
                    TranslationKeys.commonViewInformation.tr,
                    TranslationKeys.commonReport.tr,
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
            Expanded(
              child: Obx(() {
                // 计算是否显示快捷语栏，此处仍需Obx为了更新ChatHistoryView的底部padding
                final bool emojiVisible = logic.state.emojiPanelVisible.value;
                final bool isOfficial = logic.state.peerConversationInfo.value?.isOfficial ?? false;
                final List<String> quickMessages = logic.state.quickMessages.toList(growable: false);
                final bool quickLoading = logic.state.quickMessagesLoading.value;
                final bool showQuickBar = !emojiVisible && !isOfficial && (quickLoading || quickMessages.isNotEmpty);

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    ChatHistoryView(
                      controller: logic,
                      topWidget: _ChatProfileCard(logic: logic),
                      showQuickBar: showQuickBar,
                    ),
                    // 礼物浮窗 - 细粒度 Obx
                    _ChatGiftFloatOverlayWrapper(logic: logic),
                    // 快捷语栏 - 细粒度 Obx
                    if (showQuickBar)
                      _QuickMessageBarWrapper(
                        logic: logic,
                        quickMessages: quickMessages,
                        quickLoading: quickLoading,
                        isRtl: Directionality.of(context) == TextDirection.rtl,
                      ),
                  ],
                );
              }),
            ),
            _ChatInputBar(logic: logic),
          ],
        ),
      ),
    );
  }

  ChatLogic _ensureChatLogic(ChatArguments args) {
    final String tag = ChatLogic.buildTag(args);
    if (Get.isRegistered<ChatLogic>(tag: tag)) {
      return Get.find<ChatLogic>(tag: tag);
    }
    return Get.put<ChatLogic>(ChatLogic(args), tag: tag);
  }

  TextDirection _resolveTextDirection(BuildContext context) {
    final Locale? locale = Get.locale ?? Localizations.maybeLocaleOf(context);
    if (locale == null) {
      return Directionality.of(context);
    }
    const Set<String> rtlLanguages = <String>{'ar', 'fa', 'he', 'ur', 'ps'};
    final String code = locale.languageCode.toLowerCase();
    if (rtlLanguages.contains(code)) {
      return TextDirection.rtl;
    }
    return TextDirection.ltr;
  }
}

class _ChatProfileCard extends StatelessWidget {
  const _ChatProfileCard({required this.logic});

  final ChatLogic logic;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool loading = logic.state.peerInfoLoading.value;
      final um.UserInfo? peer = logic.state.peerUser.value;
      final List<um.UserAlbum> albums = logic.state.peerAlbums;
      if (peer == null) {
        return loading ? SizedBox(height: 12.h) : const SizedBox.shrink();
      }
      final bool isRtl = Directionality.of(context) == TextDirection.rtl;

      return Padding(
        padding: EdgeInsets.fromLTRB(16.w, 12.w, 16.w, 8.w),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.w),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: logic.openPeerProfile,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16.w,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 12.w,
                    children: [
                      peer.portrait.isNotEmpty
                          ? CachedImageHelper.circleAvatar(
                              url: peer.portrait,
                              size: 44.w,
                            )
                          : Container(
                              width: 44.w,
                              height: 44.w,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE5E5E5),
                                borderRadius: BorderRadius.circular(22.w),
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                Icons.person,
                                size: 32.w,
                                color: Colors.white,
                              ),
                            ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 2.w,
                          children: [
                            Text(
                              peer.nick,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColor.textColorText10.color,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Row(
                              spacing: 6.w,
                              children: [
                                Expanded(
                                  child: Row(
                                    spacing: 6.w,
                                    children: [
                                      if (peer.age > 0 && peer.gender != null)
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 4.w,
                                            vertical: 1.w,
                                          ),
                                          decoration: BoxDecoration(
                                            color: peer.gender?.color,
                                            borderRadius: BorderRadius.circular(
                                              12.w,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            spacing: 2.w,
                                            children: [
                                              AppImage.asset(
                                                name: peer.gender!.icon.path,
                                                width: 12.w,
                                                height: 12.w,
                                                color: Colors.white,
                                                matchTextDirection: true,
                                              ),
                                              Text(
                                                '${peer.age.toInt()}',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if ((peer.countryFlag ?? '').isNotEmpty)
                                        CachedImageHelper.squareImage(
                                          url: peer.countryFlag!,
                                          size: 20.w,
                                          borderRadius: 4.w,
                                          fit: BoxFit.contain,
                                        ),
                                      if ((peer.countryFlag ?? '').isNotEmpty && (peer.countryName ?? '').isNotEmpty)
                                        Container(
                                          width: 2.w,
                                          height: 2.w,
                                          decoration: ShapeDecoration(
                                            color: AppColor.textColorText7.color,
                                            shape: OvalBorder(),
                                          ),
                                        ),
                                      if ((peer.countryName ?? '').isNotEmpty)
                                        Flexible(
                                          child: Text(
                                            peer.countryName ?? '',
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: AppColor.textColorText8.color,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                RtlMirror(
                                  child: Icon(
                                    Icons.chevron_right,
                                    color: AppColor.textColorText4.color,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (albums.isNotEmpty)
                    SizedBox(
                      height: 64.w,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        reverse: isRtl,
                        itemCount: albums.length,
                        separatorBuilder: (BuildContext context, int _) => SizedBox(width: 8.w),
                        itemBuilder: (BuildContext context, int index) {
                          final um.UserAlbum album = albums[index];
                          return CachedImageHelper.squareImage(
                            url: album.pic,
                            size: 64.w,
                            borderRadius: 12.w,
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class _QuickMessageBar extends StatelessWidget {
  const _QuickMessageBar({
    required this.messages,
    required this.loading,
    required this.isRtl,
    required this.onTap,
  });

  final List<String> messages;
  final bool loading;
  final bool isRtl;
  final ValueChanged<String> onTap;

  static const double _barHeight = 44;

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: _barHeight.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        reverse: isRtl,
        itemCount: messages.length,
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.w),
        separatorBuilder: (BuildContext context, int _) => SizedBox(width: 8.w),
        itemBuilder: (BuildContext context, int index) {
          final String text = messages[index];
          return _QuickMessageChip(text: text, onTap: () => onTap(text));
        },
      ),
    );
  }
}

class _QuickMessageChip extends StatelessWidget {
  const _QuickMessageChip({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.bgColorBg5.color,
      borderRadius: BorderRadius.circular(8.w),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.w),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColor.textColorText7.color,
            ),
          ),
        ),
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
      final bool isOfficial = state.peerConversationInfo.value?.isOfficial ?? false;
      final bool hasJiaBai = AppConfigService.to.hasJiaBai;
      List<ChatQuickAction> visibleActions = actions;
      if (isOfficial) {
        // 官方账号：隐藏视频通话和礼物
        visibleActions = actions
            .where((action) => action.type != ChatQuickActionType.videoCall && action.type != ChatQuickActionType.gift)
            .toList(growable: false);
      } else if (hasJiaBai) {
        // 加白模式：仅隐藏礼物
        visibleActions = actions
            .where((action) => action.type != ChatQuickActionType.gift)
            .toList(growable: false);
      }

      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE5E5E5), width: 0.5)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 0,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(12.w, 9.w, 12.w, 9.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: 12.w,
                  children: [
                    _ToolbarButton(
                      size: 28.w,
                      backgroundColor: Colors.transparent,
                      icon: voiceMode
                          ? AppImage.asset(
                              name: Assets.images.keyboardIco.path,
                              width: 28.w,
                              height: 28.w,
                              color: AppColor.textColorText9.color,
                              matchTextDirection: true,
                            )
                          : AppImage.asset(
                              name: Assets.images.microphoneIco.path,
                              width: 28.w,
                              height: 28.w,
                              color: AppColor.textColorText9.color,
                              matchTextDirection: true,
                            ),
                      onTap: () => logic.toggleVoiceMode(),
                    ),
                    Expanded(
                      child: voiceMode
                          // 语音模式：按住即可录音，上滑取消。
                          ? _VoiceRecordPad(
                              logic: logic,
                              recording: recording,
                              durationMs: recordingMs,
                            )
                          // 文本模式：普通输入框 + 表情占位按钮
                          : ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: 40.w,
                                maxHeight: 120.w,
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
                                              : AppImage.asset(
                                                  name: Assets.images.emojiIco.path,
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
                      onTap: !voiceMode && canSend ? () => logic.sendTextMessage() : null,
                    ),
                  ],
                ),
              ),
              if (emojiVisible)
                Padding(
                  padding: EdgeInsets.only(top: 12.w),
                  child: ChatEmojiPanel(
                    onEmojiSelected: logic.appendEmoji,
                    onBackspace: logic.removeEmoji,
                  ),
                ),
              if (!emojiVisible && !keyboardVisible && visibleActions.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(bottom: 12.w),
                  child: _ChatActionPanel(
                    logic: logic,
                    actions: visibleActions,
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }
}

/// 输入栏左侧小圆形按钮的通用封装。
class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    required this.icon,
    this.size,
    this.backgroundColor = const Color(0xFFF0F0F0),
    required this.onTap,
  });

  final Widget icon;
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
          child: Center(child: icon),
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
          child: AppImage.asset(
            name: Assets.images.sendIco.path,
            width: 28.w,
            height: 28.w,
            color: !enabled || sending ? const Color(0xFFB3B3B3) : null,
            matchTextDirection: true,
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
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double maxWidth = constraints.hasBoundedWidth && constraints.maxWidth.isFinite ? constraints.maxWidth : MediaQuery.sizeOf(context).width;
        final double itemWidth = maxWidth / 4;

        return SizedBox(
          width: maxWidth,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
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
                  width: itemWidth,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4.w,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      action.buildIcon(context, enabled: enabled),
                      Text(
                        action.titleKey.tr,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: enabled ? Colors.black54 : Colors.black26,
                        ),
                        softWrap: true,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

/// 语音录制手势封装，支持按住录音与上滑取消。
class _VoiceRecordPad extends StatefulWidget {
  const _VoiceRecordPad({
    required this.logic,
    required this.recording,
    required this.durationMs,
  });

  final ChatLogic logic;
  final bool recording;
  final int durationMs;

  @override
  State<_VoiceRecordPad> createState() => _VoiceRecordPadState();
}

class _VoiceRecordPadState extends State<_VoiceRecordPad> {
  static const Duration _startDelay = Duration(milliseconds: 150);
  static const double _cancelDistance = 60;

  Timer? _startTimer;
  Offset? _downPosition;
  bool _recordingStarted = false;
  bool _shouldCancel = false;

  @override
  void dispose() {
    _startTimer?.cancel();
    super.dispose();
  }

  void _handlePanDown(DragDownDetails details) {
    _downPosition = details.localPosition;
    if (_shouldCancel && mounted) {
      setState(() => _shouldCancel = false);
    } else {
      _shouldCancel = false;
    }
    widget.logic.updateRecordingCancelHint(false);
    _recordingStarted = false;
    _startTimer?.cancel();
    widget.logic.prewarmRecorder();
    _startTimer = Timer(_startDelay, () {
      _recordingStarted = true;
      unawaited(widget.logic.startRecording());
    });
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    final Offset? origin = _downPosition;
    if (origin == null) return;
    final double delta = origin.dy - details.localPosition.dy;
    final bool cancel = delta > _cancelDistance;
    if (cancel != _shouldCancel && mounted) {
      setState(() => _shouldCancel = cancel);
    }
    widget.logic.updateRecordingCancelHint(cancel);
  }

  void _handlePanEnd(DragEndDetails details) {
    _finish();
  }

  void _handlePanCancel() {
    _finish(cancelled: true);
  }

  void _finish({bool cancelled = false}) {
    _startTimer?.cancel();
    _startTimer = null;
    _downPosition = null;
    final bool started = _recordingStarted;
    final bool notifyCancel = _shouldCancel;
    final bool discard = cancelled || notifyCancel;
    _recordingStarted = false;

    if (!started) {
      if (mounted && _shouldCancel) {
        setState(() => _shouldCancel = false);
      } else {
        _shouldCancel = false;
      }
      widget.logic.updateRecordingCancelHint(false);
      return;
    }

    if (mounted && _shouldCancel) {
      setState(() => _shouldCancel = false);
    } else {
      _shouldCancel = false;
    }
    widget.logic.updateRecordingCancelHint(false);

    unawaited(widget.logic.stopRecording(discard: discard));
    if (notifyCancel) {
      widget.logic.feedback.showToast(TranslationKeys.chatCancelRecording.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanDown: _handlePanDown,
      onPanUpdate: _handlePanUpdate,
      onPanEnd: _handlePanEnd,
      onPanCancel: _handlePanCancel,
      child: _RecordButton(
        recording: widget.recording,
        durationMs: widget.durationMs,
        cancelHint: _shouldCancel,
      ),
    );
  }
}

/// 语音录制按钮，负责展示录制提示与时长。
class _RecordButton extends StatelessWidget {
  const _RecordButton({
    required this.recording,
    required this.durationMs,
    this.cancelHint = false,
  });

  final bool recording;
  final int durationMs;
  final bool cancelHint;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: cancelHint
            ? AppColor.textColorText3.color
            : recording
            ? AppColor.textColorText3.color
            : AppColor.textColorText2.color,
        borderRadius: BorderRadius.circular(20.w),
      ),
      child: Text(
        cancelHint
            ? TranslationKeys.chatCancelRecording.tr
            : recording
            ? TranslationKeys.chatReleaseToSend.tr
            : TranslationKeys.chatHoldToTalk.tr,
        style: TextStyle(
          fontSize: 14.sp,
          color: AppColor.textColorText9.color,
          fontWeight: FontWeight.w500,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
      ),
    );
  }
}

/// 礼物浮窗包装组件 - 细粒度响应式更新
/// 仅在礼物浮窗数据变化时重建，避免与其他UI状态耦合
class _ChatGiftFloatOverlayWrapper extends StatelessWidget {
  const _ChatGiftFloatOverlayWrapper({required this.logic});

  final ChatLogic logic;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final List<ChatGiftFloatData> giftFloats = logic.state.giftFloatBubbles.toList(growable: false);
      if (giftFloats.isEmpty) {
        return const SizedBox.shrink();
      }
      return Positioned.fill(
        child: IgnorePointer(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: 16.w,
                top: 16.w,
              ),
              child: ChatGiftFloatOverlay(entries: giftFloats),
            ),
          ),
        ),
      );
    });
  }
}

/// 快捷语栏包装组件 - 细粒度响应式更新
/// 仅在快捷语栏数据变化时重建，避免与其他UI状态耦合
class _QuickMessageBarWrapper extends StatelessWidget {
  const _QuickMessageBarWrapper({
    required this.logic,
    required this.quickMessages,
    required this.quickLoading,
    required this.isRtl,
  });

  final ChatLogic logic;
  final List<String> quickMessages;
  final bool quickLoading;
  final bool isRtl;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: _QuickMessageBar(
        messages: quickMessages,
        loading: quickLoading,
        isRtl: isRtl,
        onTap: logic.onQuickMessageTap,
      ),
    );
  }
}

/// 聊天页面 AppBar 左侧组件：返回按钮 + 未读数徽章
class _ChatAppBarLeading extends StatelessWidget {
  const _ChatAppBarLeading({required this.currentPeerUid});

  /// 当前聊天对象的 UID，用于计算排除当前会话后的未读数
  final num currentPeerUid;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: 16.w),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 2.w,
        children: [
          // 返回按钮 - 使用项目图标资源
          GestureDetector(
            onTap: () => Get.back(),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 26.w,
              height: 44.w,
              child: Center(
                child: RtlMirror(
                  child: AppImage.asset(
                    name: Assets.images.leftArrowIco.path,
                    width: 8.w,
                    height: 13.w,
                    color: AppColor.textColorText10.color,
                    matchTextDirection: true,
                  ),
                ),
              ),
            ),
          ),
          // 未读数徽章
          Obx(() {
            // 获取总未读数
            final int totalUnread = ImService.to.totalUnread.value;
            // 获取当前会话的未读数并排除
            final int currentUnread = _getCurrentConversationUnread();
            final int displayUnread = (totalUnread - currentUnread).clamp(0, 999);

            if (displayUnread <= 0) {
              return const SizedBox.shrink();
            }

            return _UnreadBadge(count: displayUnread);
          }),
        ],
      ),
    );
  }

  /// 获取当前会话的未读数
  int _getCurrentConversationUnread() {
    final conversations = ImService.to.conversations;
    for (final conv in conversations) {
      if (conv.peerUser?.uid == currentPeerUid) {
        return conv.unreadCount ?? 0;
      }
    }
    return 0;
  }
}

/// 未读数徽章组件
/// 设计规格：
/// - 1-9: 18x18 圆形
/// - 10-99: 自适应宽度胶囊形，高度固定 18
/// - 99+: 自适应宽度胶囊形，高度固定 18
class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final String displayText = count > 99 ? '99+' : '$count';
    // 根据文本长度判断是否为圆形：单字符为圆形，多字符为胶囊形
    final bool isCircle = displayText.length == 1;

    return Container(
      height: 18.w,
      constraints: BoxConstraints(minWidth: 18.w),
      padding: isCircle ? EdgeInsets.zero : EdgeInsets.symmetric(horizontal: 6.w),
      decoration: BoxDecoration(
        color: AppColor.secondaryColorSecondaryRed.color,
        borderRadius: BorderRadius.circular(9.w),
      ),
      alignment: Alignment.center,
      child: Text(
        displayText,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          height: 1,
        ),
      ),
    );
  }
}
