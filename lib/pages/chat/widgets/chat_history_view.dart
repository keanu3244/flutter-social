import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/rendering.dart';

import '../../../data/models/im_local_models.dart';
import '../../../data/models/im_models.dart' as im;
import '../../../i18n/index.dart';
import '../../../widgets/image_preview/fullscreen_image_gallery.dart';
import '../chat_image_registry.dart';
import '../chat_layout_config.dart';
import '../chat_participant.dart';
import '../chat_state.dart';
import '../models/chat_message_view_model.dart';
import 'chat_message_tile.dart';

/// ChatHistoryView 依赖的最小控制器接口，便于注入与测试。
abstract class ChatHistoryController {
  ChatState get state;
  ScrollController get scrollController;
  ChatParticipant get selfParticipant;
  ChatParticipant get peerParticipant;
  bool get autoTranslateEnabled;
  ChatImageRegistry get imageRegistry;
  void dismissKeyboard();
  void playVoice(im.ContactsMessageData message);
  void openPeerProfile();
  void openSelfProfile();
  Future<void> loadMore();
  Future<void> sendGiftAgain(im.GiftMessageContentData content, int quantity);
  Future<void> onVideoChatMessageTap();
  Future<void> translateTextMessage(im.ContactsMessageData message);

  /// 上报可见消息keys（批量去重，屏内优先翻译）
  void reportVisibleKeys(List<String> keys);

  /// 重试发送失败的消息。
  Future<void> retryMessage(ChatMessageViewModel viewModel);
}

/// 聊天历史列表组件，处理消息展示、懒加载与图片预览。
class ChatHistoryView extends StatelessWidget {
  const ChatHistoryView({
    super.key,
    required this.controller,
    this.layoutConfig = const ChatLayoutConfig(),
    this.topWidget,
    required this.showQuickBar,
  });

  final ChatHistoryController controller;
  final ChatLayoutConfig layoutConfig;
  final Widget? topWidget;
  final bool showQuickBar;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final ChatState state = controller.state;
      final List<ChatMessageViewModel> messages = state.messages;
      final bool loading = state.initialLoading.value;
      final bool showLoadMore = state.hasMore.value;
      final bool loadingMore = state.loadingMore.value;
      final ChatImageRegistry registry = controller.imageRegistry;

      // 首次加载：全局等待指示器
      if (loading && messages.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      final List<String> imageUrls = registry.urls;

      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: controller.dismissKeyboard,
        child: Scrollbar(
          controller: controller.scrollController,
          child: NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification notification) {
              if (notification.depth != 0) return false;
              if (!controller.state.hasMore.value) return false;
              // reverse:true 导致顶部越接近 maxScrollExtent
              final ScrollMetrics metrics = notification.metrics;
              final bool nearTop =
                  metrics.pixels >= metrics.maxScrollExtent - 80;
              final bool idle =
                  notification is ScrollEndNotification ||
                  (notification is UserScrollNotification &&
                      notification.direction == ScrollDirection.forward);
              // 仅在滑动停止或用户继续向前（顶部）拖动时触发加载更多
              if (nearTop && idle) {
                controller.loadMore();
              }
              return false;
            },
            child: CustomScrollView(
              controller: controller.scrollController,
              reverse: true,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.only(
                    left: 16.w,
                    right: 16.w,
                    top: 16.w,
                    bottom: 16.w + 44.w,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((
                      BuildContext context,
                      int index,
                    ) {
                      // 列表按最新在上展示，因此需要将索引转换为实际消息位置
                      final ChatMessageViewModel viewModel = _messageAt(
                        messages,
                        index,
                      );
                      final int messageIndex = messages.length - 1 - index;
                      final im.ContactsMessageData message = viewModel.message;
                      final bool isMine = viewModel.isMine;
                      final DateTime currentTime = _messageTime(message);
                      final im.ContactsMessageData? previous = _previousMessage(
                        messages,
                        index,
                      );
                      // 仅当与上一条消息时间差超过 5 分钟时才显示时间标签
                      final DateTime? previousTime = previous != null
                          ? _messageTime(previous)
                          : null;
                      final bool showTime =
                          previousTime == null ||
                          currentTime
                                  .difference(previousTime)
                                  .inMinutes
                                  .abs() >=
                              5;
                      final String timeLabel = _formatTime(currentTime);
                      final String messageKey = viewModel.key;
                      final int? messageId = message.msgId;
                      final String? messageUrl =
                          message.content?.audioContent?.url;
                      final bool autoTranslateEnabled =
                          !isMine && controller.autoTranslateEnabled;
                      final bool playing = state.isPlayingMessage(
                        messageKey: messageKey,
                        messageId: messageId,
                        messageUrl: messageUrl,
                      );
                      final Object? heroTag = registry.heroTagFor(message);
                      final int? imageIndex = registry.indexOf(message);

                      // 屏内可见 + 邻域预取：仅对方文本消息才上报
                      if (!isMine &&
                          (message.msgType ?? im.ContactsMessageType.text) ==
                              im.ContactsMessageType.text &&
                          controller.autoTranslateEnabled) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          final Set<String> keys = {viewModel.key};
                          // 邻域预取，半径5条
                          const int radius = 5;
                          final int start = (messageIndex - radius) < 0
                              ? 0
                              : (messageIndex - radius);
                          final int end =
                              (messageIndex + radius) >= messages.length
                              ? (messages.length - 1)
                              : (messageIndex + radius);
                          for (int i = start; i <= end; i++) {
                            final vm = messages[i];
                            final mt =
                                vm.message.msgType ??
                                im.ContactsMessageType.text;
                            final bool cand =
                                !vm.isMine && mt == im.ContactsMessageType.text;
                            if (cand) keys.add(vm.key);
                          }
                          controller.reportVisibleKeys(
                            keys.toList(growable: false),
                          );
                        });
                      }

                      return ChatMessageTile(
                        key: ValueKey(
                          'msg-$messageKey-${playing ? 'playing' : 'idle'}-${state.playingMessageUrl.value ?? ''}',
                        ),
                        state: state,
                        viewModel: viewModel,
                        self: controller.selfParticipant,
                        peer: controller.peerParticipant,
                        showTime: showTime,
                        timeLabel: timeLabel,
                        onPlayVoice: () => controller.playVoice(message),
                        onPreviewImage: imageIndex != null
                            ? () => showFullscreenImageGallery(
                                context: context,
                                config: ImagePreviewConfig(
                                  urls: imageUrls,
                                  initialIndex: imageIndex,
                                  heroTagBuilder: (int idx) =>
                                      registry.heroTagByIndex(idx) ??
                                      'chat-image-${registry.contactId}-$idx',
                                ),
                              )
                            : null,
                        heroTag: heroTag,
                        onPeerAvatarTap: isMine
                            ? null
                            : controller.openPeerProfile,
                        onSelfAvatarTap: isMine
                            ? controller.openSelfProfile
                            : null,
                        onGiftSend: controller.sendGiftAgain,
                        onVideoChatTap: controller.onVideoChatMessageTap,
                        autoTranslateEnabled: autoTranslateEnabled,
                        onTranslateTap: isMine
                            ? null
                            : () => controller.translateTextMessage(message),
                        layoutConfig: layoutConfig,
                        translationStates: controller.state.translationStates,
                        onRetry: viewModel.status == MessageStatus.failed && isMine
                            ? () => controller.retryMessage(viewModel)
                            : null,
                      );
                    }, childCount: messages.length),
                  ),
                ),
                if (topWidget != null) SliverToBoxAdapter(child: topWidget),
                SliverToBoxAdapter(
                  child: showLoadMore
                      ? _LoadMoreIndicator(
                          loading: loadingMore,
                          onTap: controller.loadMore,
                        )
                      : SizedBox(height: 12.h),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  /// 根据倒序索引返回实际消息（0 -> 最新消息）。
  ChatMessageViewModel _messageAt(
    List<ChatMessageViewModel> messages,
    int reverseIndex,
  ) {
    final int messageIndex = messages.length - 1 - reverseIndex;
    return messages[messageIndex];
  }

  /// 获取上一条消息，用于判断时间标签。
  im.ContactsMessageData? _previousMessage(
    List<ChatMessageViewModel> messages,
    int reverseIndex,
  ) {
    final int messageIndex = messages.length - 1 - reverseIndex;
    final int previousIndex = messageIndex - 1;
    if (previousIndex < 0) return null;
    return messages[previousIndex].message;
  }

  /// 将消息中的时间戳转换为 [DateTime]，兼容毫秒/秒两种字段。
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

  /// 生成聊天时间标签字符串。
  String _formatTime(DateTime time) {
    final DateTime now = DateTime.now();
    final bool sameDay =
        now.year == time.year && now.month == time.month && now.day == time.day;
    if (sameDay) {
      return '${time.hour.toString().padLeft(2, '0')}:'
          '${time.minute.toString().padLeft(2, '0')}';
    }
    return '${time.month.toString().padLeft(2, '0')}-'
        '${time.day.toString().padLeft(2, '0')} '
        '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }
}

/// 顶部“加载更多”提示条，根据 [loading] 切换不同文案。
class _LoadMoreIndicator extends StatelessWidget {
  const _LoadMoreIndicator({required this.loading, required this.onTap});

  final bool loading;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Center(
        child: GestureDetector(
          onTap: loading ? null : onTap,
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
      ),
    );
  }
}
