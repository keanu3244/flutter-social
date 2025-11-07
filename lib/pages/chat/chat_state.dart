import 'package:get/get.dart';

import '../../core/http/request/im.dart';
import '../../data/models/im_local_models.dart';
import '../../data/models/im_models.dart' as im;
import '../../data/models/user_models.dart' as um;

/// 聊天状态容器，隔离可观察字段，便于 GetX 精准更新。
class ChatState {
  ChatState();

  /// 当前会话的消息列表（按时间升序存储）。
  final RxList<im.ContactsMessageData> messages =
      <im.ContactsMessageData>[].obs;

  /// 消息状态（发送中/失败等），key 为消息唯一 key。
  final RxMap<String, MessageStatus> messageStatuses =
      <String, MessageStatus>{}.obs;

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

  /// 是否处于录音取消提示状态。
  final RxBool recordingCancelHint = false.obs;

  /// 当前录音时长（毫秒），用于 UI 展示。
  final RxInt recordingDurationMs = 0.obs;

  /// 输入框的当前内容。
  final RxString composerText = ''.obs;

  /// 正在发送消息。
  final RxBool sending = false.obs;

  /// 正在播放语音的消息 ID。
  final RxnInt playingMessageId = RxnInt();
  final RxnString playingMessageKey = RxnString();
  final RxnString playingMessageUrl = RxnString();

  bool isPlayingMessage({
    String? messageKey,
    int? messageId,
    String? messageUrl,
  }) {
    if (messageId != null && playingMessageId.value != null) {
      if (playingMessageId.value == messageId) {
        return true;
      }
    }
    if (messageKey != null && playingMessageKey.value == messageKey) {
      return true;
    }
    if (messageUrl != null &&
        playingMessageUrl.value != null &&
        playingMessageUrl.value == messageUrl) {
      return true;
    }
    return false;
  }

  final Rx<PeerConversationInfo?> peerConversationInfo =
      Rx<PeerConversationInfo?>(null);

  /// 对端用户资料
  final Rxn<um.UserInfo> peerUser = Rxn<um.UserInfo>();

  /// 对端用户相册（审核通过）
  final RxList<um.UserAlbum> peerAlbums = <um.UserAlbum>[].obs;

  /// 是否正在加载用户资料
  final RxBool peerInfoLoading = false.obs;

  /// 是否正在加载相册
  final RxBool albumLoading = false.obs;

  /// 快捷语集合
  final RxList<String> quickMessages = <String>[].obs;

  /// 快捷语加载标记
  final RxBool quickMessagesLoading = false.obs;

  /// 礼物浮窗队列
  final RxList<ChatGiftFloatData> giftFloatBubbles = <ChatGiftFloatData>[].obs;

  /// 消息翻译状态缓存，key 为消息唯一 key。
  final RxMap<String, MessageTranslationState> translationStates =
      <String, MessageTranslationState>{}.obs;
}

/// 礼物浮窗展示数据
class ChatGiftFloatData {
  const ChatGiftFloatData({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.giftName,
    required this.giftImageUrl,
    required this.quantity,
    required this.visible,
  });

  final String id;
  final String userName;
  final String userAvatar;
  final String giftName;
  final String giftImageUrl;
  final int quantity;
  final bool visible;

  ChatGiftFloatData copyWith({
    String? id,
    String? userName,
    String? userAvatar,
    String? giftName,
    String? giftImageUrl,
    int? quantity,
    bool? visible,
  }) {
    return ChatGiftFloatData(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      giftName: giftName ?? this.giftName,
      giftImageUrl: giftImageUrl ?? this.giftImageUrl,
      quantity: quantity ?? this.quantity,
      visible: visible ?? this.visible,
    );
  }
}

/// 文本消息翻译状态
class MessageTranslationState {
  const MessageTranslationState({
    required this.languageCode,
    this.translatedText,
    this.loading = false,
    this.error = false,
  });

  final String languageCode;
  final String? translatedText;
  final bool loading;
  final bool error;

  bool get hasResult => (translatedText != null && translatedText!.isNotEmpty);

  MessageTranslationState copyWith({
    String? languageCode,
    String? translatedText,
    bool? loading,
    bool? error,
  }) {
    return MessageTranslationState(
      languageCode: languageCode ?? this.languageCode,
      translatedText: translatedText ?? this.translatedText,
      loading: loading ?? this.loading,
      error: error ?? this.error,
    );
  }
}
