import 'package:get/get.dart';

import '../../core/http/request/im.dart';
import '../../data/models/im_models.dart' as im;

/// 聊天状态容器，隔离可观察字段，便于 GetX 精准更新。
class ChatState {
  ChatState();

  /// 当前会话的消息列表（按时间升序存储）。
  final RxList<im.ContactsMessageData> messages =
      <im.ContactsMessageData>[].obs;

  /// 首屏加载中标记。
  final RxBool initialLoading = true.obs;

  /// 是否还有更多历史消息。
  final RxBool hasMore = true.obs;

  /// 正在向上拉取更多历史消息。
  final RxBool loadingMore = false.obs;

  /// 当前输入模式：true 为语音，false 为文本。
  final RxBool voiceMode = false.obs;

  /// 表情面板是否展示。
  final RxBool emojiPanelVisible = false.obs;

  /// 当前键盘是否展示。
  final RxBool keyboardVisible = false.obs;

  /// 正在录音。
  final RxBool recording = false.obs;

  /// 当前录音时长（毫秒），用于 UI 展示。
  final RxInt recordingDurationMs = 0.obs;

  /// 输入框的当前内容。
  final RxString composerText = ''.obs;

  /// 正在发送消息。
  final RxBool sending = false.obs;

  /// 正在播放语音的消息 ID。
  final RxnInt playingMessageId = RxnInt();

  final Rx<PeerConversationInfo?> peerConversationInfo =
      Rx<PeerConversationInfo?>(null);
}
