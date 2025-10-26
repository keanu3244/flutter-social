import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:audio_session/audio_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_sound/flutter_sound.dart' hide PlayerState;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/http/request/im.dart' as req;
import '../../core/logger/app_logger.dart';
import '../../core/permissions/permission_manager.dart';
import '../../data/models/im_models.dart' as im;
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/im_service.dart';
import '../../services/user_service.dart';
import '../user_profile/user_profile_route.dart';
import 'chat_arguments.dart';
import 'chat_state.dart';

enum ChatQuickAction { videoCall, gift, camera, photo }

class ChatLogic extends GetxController {
  ChatLogic(this.args);

  final ChatArguments args;
  final ChatState state = ChatState();

  final TextEditingController textController = TextEditingController();
  final FocusNode textFocusNode = FocusNode();
  final ScrollController scrollController = ScrollController();

  final ImagePicker _imagePicker = ImagePicker();
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  final ImService _imService = ImService.to;
  final UserService _userService = UserService.to;

  bool _recorderReady = false;
  Timer? _recordTimer;
  DateTime? _recordStartAt;
  String? _recordFilePath;
  int _localSequence = -1;
  bool _initialFetched = false;
  int? _oldestMsgId;

  int? get selfUid => _userService.uid;
  String get selfAvatar => _userService.userInfo?.portrait ?? '';
  String get effectiveSelfAvatar => selfAvatar.isNotEmpty
      ? selfAvatar
      : _userService.userInfo?.portrait ?? '';

  void dismissKeyboard() {
    textFocusNode.unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void openPeerProfile() {
    if (args.peerUid <= 0) return;
    AppRoute.userProfile.toNamed(
      arguments: UserProfileArguments(uid: args.peerUid),
    );
  }

  List<ChatQuickAction> get quickActions => const <ChatQuickAction>[
    ChatQuickAction.videoCall,
    ChatQuickAction.gift,
    ChatQuickAction.camera,
    ChatQuickAction.photo,
  ];

  Future<void> handleQuickAction(ChatQuickAction action) {
    switch (action) {
      case ChatQuickAction.videoCall:
        return onTapCallAction();
      case ChatQuickAction.gift:
        SmartDialog.showToast(TranslationKeys.chatActionGift.tr);
        return Future.value();
      case ChatQuickAction.camera:
        return takePhotoAndSend();
      case ChatQuickAction.photo:
        return pickImageAndSend();
    }
  }

  Future<void> onTapCallAction() async {
    final bool granted = await _ensureUsages(const <PermissionUsage>[
      PermissionUsage.camera,
      PermissionUsage.microphone,
    ]);
    if (!granted) return;
    SmartDialog.showToast(TranslationKeys.call.tr);
  }

  Future<void> takePhotoAndSend() async {
    final bool granted = await _ensureUsages(const <PermissionUsage>[
      PermissionUsage.camera,
    ]);
    if (!granted) return;

    try {
      final XFile? file = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (file == null) return;
      await sendImageMessage(file);
    } catch (e, s) {
      appLogger.e('拍照发送失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  void handleMenuAction(int index) {
    switch (index) {
      case 0:
        SmartDialog.showToast(TranslationKeys.commonReport.tr);
        break;
      case 1:
        SmartDialog.showToast(TranslationKeys.commonBlock.tr);
        break;
      case 2:
        unawaited(_clearConversationMessages());
        break;
      default:
        break;
    }
  }

  @override
  void onInit() {
    super.onInit();
    textController.addListener(_handleComposerChanged);
    scrollController.addListener(_onScroll);
    _initRecorder();
    _listenAudioPlayer();
    fetchInitialMessages();
  }

  @override
  void onReady() {
    super.onReady();
    _clearConversationUnread();
  }

  @override
  void onClose() {
    textController.removeListener(_handleComposerChanged);
    textController.dispose();
    textFocusNode.dispose();
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    _recordTimer?.cancel();
    _recordTimer = null;
    _stopRecorder(force: true);
    _audioPlayer.dispose();
    super.onClose();
  }

  Future<void> fetchInitialMessages() async {
    if (_initialFetched) return;
    _initialFetched = true;
    state.initialLoading.value = true;
    try {
      final res = await req.ImRequest.getMessageList(
        direction: 1,
        contactId: args.contactId,
        msgId: 0,
        size: 30,
        peerId: args.peerUid,
        from: im.IMFrom.imChatList.value,
      );

      final list = res.list ?? <im.ContactsMessageData>[];
      _mergeMessages(list, reset: true);
      state.hasMore.value = (res.hasMore ?? 0) == 1;
      _oldestMsgId = state.messages.isNotEmpty
          ? state.messages.first.msgId
          : null;
    } catch (e, s) {
      appLogger.e('加载聊天记录失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      state.hasMore.value = false;
    } finally {
      state.initialLoading.value = false;
      if (state.messages.isNotEmpty) {
        _scrollToBottom();
      }
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore.value || state.loadingMore.value) return;
    final int? msgId = _oldestMsgId;
    if (msgId == null || msgId <= 0) return;

    state.loadingMore.value = true;
    try {
      final res = await req.ImRequest.getMessageList(
        direction: 0,
        contactId: args.contactId,
        msgId: msgId,
        size: 20,
        peerId: args.peerUid,
        from: im.IMFrom.imChatList.value,
      );
      final list = res.list ?? <im.ContactsMessageData>[];
      _mergeMessages(list, prepend: true);
      state.hasMore.value = (res.hasMore ?? 0) == 1;
      _oldestMsgId = state.messages.isNotEmpty
          ? state.messages.first.msgId
          : msgId;
    } catch (e, s) {
      appLogger.e('加载更多聊天记录失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      state.loadingMore.value = false;
    }
  }

  Future<void> sendTextMessage() async {
    final String text = textController.text.trim();
    if (text.isEmpty) return;

    final Map<String, dynamic> payload = <String, dynamic>{
      'text_content': <String, dynamic>{'content': text},
    };
    textController.clear();
    await _sendMessage(type: im.ContactsMessageType.text, content: payload);
  }

  Future<void> pickImageAndSend() async {
    final bool granted = await _ensureUsages(const <PermissionUsage>[
      PermissionUsage.mediaLibrary,
    ]);
    if (!granted) return;

    try {
      final XFile? file = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (file == null) return;
      await sendImageMessage(file);
    } catch (e, s) {
      appLogger.e('选择图片失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  Future<void> sendImageMessage(XFile file) async {
    try {
      final Uint8List bytes = await file.readAsBytes();
      final ui.Image decoded = await decodeImageFromList(bytes);
      final String url = await _prepareImageUrl(file);
      final Map<String, dynamic> payload = <String, dynamic>{
        'image_content': <String, dynamic>{
          'url': url,
          'width': decoded.width,
          'height': decoded.height,
        },
      };
      await _sendMessage(
        type: im.ContactsMessageType.image,
        content: payload,
        localAttachment: _ChatLocalAttachment(
          localPath: file.path,
          width: decoded.width,
          height: decoded.height,
        ),
      );
    } catch (e, s) {
      appLogger.e('发送图片失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  Future<void> startRecording() async {
    if (!_recorderReady) {
      await _initRecorder();
    }
    if (!_recorderReady) return;

    final bool granted = await _ensureUsages(const <PermissionUsage>[
      PermissionUsage.microphone,
    ]);
    if (!granted) return;

    try {
      final Directory dir = await getTemporaryDirectory();
      final String fileName =
          'chat_${args.contactId}_${DateTime.now().millisecondsSinceEpoch}.aac';
      final String path = '${dir.path}${Platform.pathSeparator}$fileName';
      await _recorder.startRecorder(codec: Codec.aacADTS, toFile: path);
      _recordFilePath = path;
      _recordStartAt = DateTime.now();
      state.recordingDurationMs.value = 0;
      state.recording.value = true;
      _recordTimer?.cancel();
      _recordTimer = Timer.periodic(const Duration(milliseconds: 200), (_) {
        final started = _recordStartAt;
        if (started != null) {
          state.recordingDurationMs.value = DateTime.now()
              .difference(started)
              .inMilliseconds;
        }
      });
    } catch (e, s) {
      appLogger.e('开始录音失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  Future<void> stopRecording({bool discard = false}) async {
    if (!state.recording.value && !_recorder.isRecording) {
      return;
    }
    await _stopRecorder(force: discard);
    if (discard) {
      _recordFilePath = null;
      _recordStartAt = null;
      return;
    }

    final String? path = _recordFilePath;
    final DateTime? startAt = _recordStartAt;
    _recordFilePath = null;
    _recordStartAt = null;

    if (path == null || startAt == null) {
      return;
    }

    final Duration duration = DateTime.now().difference(startAt);
    if (duration.inMilliseconds < 600) {
      try {
        File(path).deleteSync();
      } catch (e) {
        appLogger.w('删除短录音失败: $e');
      }
      SmartDialog.showToast(TranslationKeys.chatRecordTooShort.tr);
      return;
    }

    try {
      final String url = await _prepareAudioUrl(path);
      final Map<String, dynamic> payload = <String, dynamic>{
        'audio_content': <String, dynamic>{
          'url': url,
          'duration': duration.inMilliseconds,
        },
      };
      await _sendMessage(
        type: im.ContactsMessageType.audio,
        content: payload,
        localAttachment: _ChatLocalAttachment(
          localPath: path,
          duration: duration,
        ),
      );
    } catch (e, s) {
      appLogger.e('发送语音失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  Future<void> toggleVoiceMode() async {
    final bool toVoice = !state.voiceMode.value;
    if (toVoice) {
      final bool granted = await _ensureUsages(const <PermissionUsage>[
        PermissionUsage.microphone,
      ]);
      if (!granted) return;
      state.voiceMode.value = true;
      textFocusNode.unfocus();
      return;
    }
    state.voiceMode.value = false;
    textFocusNode.requestFocus();
  }

  void playVoice(im.ContactsMessageData message) async {
    final int? current = state.playingMessageId.value;
    if (current != null && current == message.msgId) {
      await _audioPlayer.stop();
      state.playingMessageId.value = null;
      return;
    }

    final String? url = message.content?.audioContent?.url;
    if (url == null || url.isEmpty) {
      SmartDialog.showToast(TranslationKeys.chatAudioUnavailable.tr);
      return;
    }

    try {
      state.playingMessageId.value = message.msgId;
      if (url.startsWith('http')) {
        await _audioPlayer.setUrl(url);
      } else {
        await _audioPlayer.setFilePath(url);
      }
      await _audioPlayer.play();
    } catch (e, s) {
      appLogger.e('播放语音失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      state.playingMessageId.value = null;
    }
  }

  void _handleComposerChanged() {
    state.composerText.value = textController.text;
  }

  Future<void> _sendMessage({
    required im.ContactsMessageType type,
    required Map<String, dynamic> content,
    _ChatLocalAttachment? localAttachment,
  }) async {
    final im.ContactsMessageData local = _buildLocalMessage(
      type,
      content,
      localAttachment,
    );

    _mergeMessages(<im.ContactsMessageData>[local]);
    _updateConversation(local);
    _scrollToBottom();

    state.sending.value = true;
    try {
      final im.ContactsMessageData remote =
          await req.ImRequest.send1v1PeerMessage(
            contactId: args.contactId,
            content: content,
            msgType: type.value,
            receiverUid: args.peerUid,
            from: im.IMFrom.imChatList.value,
          );
      _replaceLocalMessage(local, remote);
      _updateConversation(remote);
    } catch (e, s) {
      appLogger.e('发送消息失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      _removeLocalMessage(local);
    } finally {
      state.sending.value = false;
    }
  }

  im.ContactsMessageData _buildLocalMessage(
    im.ContactsMessageType type,
    Map<String, dynamic> content,
    _ChatLocalAttachment? attachment,
  ) {
    Map<String, dynamic> mergedContent = Map<String, dynamic>.from(content);
    if (attachment != null) {
      mergedContent = Map<String, dynamic>.from(content);
      if (type == im.ContactsMessageType.image &&
          attachment.localPath != null) {
        mergedContent['image_content'] = <String, dynamic>{
          'url': attachment.localPath,
          'width': attachment.width,
          'height': attachment.height,
        };
      }
      if (type == im.ContactsMessageType.audio &&
          attachment.localPath != null) {
        mergedContent['audio_content'] = <String, dynamic>{
          'url': attachment.localPath,
          'duration': attachment.duration?.inMilliseconds ?? 0,
        };
      }
    }

    final im.ContactsMessageContentData contentData =
        im.ContactsMessageContentData.fromJson(mergedContent);
    final int nowMs = DateTime.now().millisecondsSinceEpoch;

    return im.ContactsMessageData(
      contactId: args.contactId,
      senderUid: _userService.uid,
      receiverUid: args.peerUid,
      msgId: _localSequence--,
      msgType: type,
      createTimeMs: nowMs,
      updateTimeMs: nowMs,
      content: contentData,
      sendUser: im.ContactsSendUserData(
        uid: _userService.uid,
        nick: _userService.userInfo?.nick,
        portrait: _userService.userInfo?.portrait,
      ),
    );
  }

  void _replaceLocalMessage(
    im.ContactsMessageData local,
    im.ContactsMessageData remote,
  ) {
    final String localKey = _messageKey(local);
    final List<im.ContactsMessageData> candidates = <im.ContactsMessageData>[
      for (final message in state.messages)
        if (_messageKey(message) != localKey) message,
      remote,
    ];
    _applyMessages(candidates);
  }

  void _removeLocalMessage(im.ContactsMessageData local) {
    final String localKey = _messageKey(local);
    state.messages.removeWhere((m) => _messageKey(m) == localKey);
    _syncConversationFromMessages();
  }

  void _mergeMessages(
    List<im.ContactsMessageData> list, {
    bool prepend = false,
    bool reset = false,
  }) {
    if (reset) {
      _applyMessages(list);
      return;
    }
    if (list.isEmpty) return;
    final List<im.ContactsMessageData> candidates = prepend
        ? <im.ContactsMessageData>[...list, ...state.messages]
        : <im.ContactsMessageData>[...state.messages, ...list];
    _applyMessages(candidates);
  }

  void _applyMessages(List<im.ContactsMessageData> candidates) {
    state.messages.assignAll(_sortAndDeduplicate(candidates));
  }

  List<im.ContactsMessageData> _sortAndDeduplicate(
    List<im.ContactsMessageData> messages,
  ) {
    final Map<String, im.ContactsMessageData> map =
        <String, im.ContactsMessageData>{};
    for (final im.ContactsMessageData message in messages) {
      map[_messageKey(message)] = message;
    }
    final List<im.ContactsMessageData> sorted = map.values.toList()
      ..sort(_messageComparator);
    return sorted;
  }

  int _messageComparator(im.ContactsMessageData a, im.ContactsMessageData b) {
    final int aTime = a.createTimeMs ?? a.createTime ?? 0;
    final int bTime = b.createTimeMs ?? b.createTime ?? 0;
    return aTime.compareTo(bTime);
  }

  String _messageKey(im.ContactsMessageData data) {
    return '${data.msgId ?? ''}_${data.createTimeMs ?? data.createTime ?? ''}';
  }

  Future<void> _initRecorder() async {
    if (_recorderReady) return;
    try {
      final AudioSession session = await AudioSession.instance;
      await session.configure(
        AudioSessionConfiguration(
          avAudioSessionCategory: AVAudioSessionCategory.playAndRecord,
          avAudioSessionCategoryOptions:
              AVAudioSessionCategoryOptions.allowBluetooth |
              AVAudioSessionCategoryOptions.defaultToSpeaker,
          avAudioSessionMode: AVAudioSessionMode.spokenAudio,
          androidAudioAttributes: const AndroidAudioAttributes(
            contentType: AndroidAudioContentType.speech,
            usage: AndroidAudioUsage.voiceCommunication,
          ),
          androidAudioFocusGainType: AndroidAudioFocusGainType.gain,
        ),
      );
      await _recorder.openRecorder();
      _recorderReady = true;
    } catch (e, s) {
      appLogger.e('初始化录音失败: $e', e, s);
      _recorderReady = false;
    }
  }

  Future<void> _stopRecorder({bool force = false}) async {
    if (!_recorderReady) return;
    try {
      if (_recorder.isStopped) return;
      await _recorder.stopRecorder();
      _recordTimer?.cancel();
      _recordTimer = null;
    } catch (e, s) {
      appLogger.e('结束录音失败: $e', e, s);
    } finally {
      if (force) {
        final String? path = _recordFilePath;
        if (path != null) {
          try {
            File(path).deleteSync();
          } catch (_) {}
        }
      }
      state.recording.value = false;
      state.recordingDurationMs.value = 0;
    }
  }

  Future<String> _prepareImageUrl(XFile file) async {
    // TODO: 接入实际上传服务，这里暂返回本地路径以便 Demo 展示。
    return file.path;
  }

  Future<String> _prepareAudioUrl(String path) async {
    // TODO: 接入实际上传服务，这里暂返回本地路径以便 Demo 展示。
    return path;
  }

  Future<void> _clearConversationUnread() async {
    if (args.contactId <= 0) return;
    try {
      await _imService.clearConversationUnread(args.contactId);
    } catch (e, s) {
      appLogger.w('清空未读失败: $e', e, s);
    }
  }

  void _updateConversation(im.ContactsMessageData message) {
    _imService.upsertConversationWithMessage(
      contactId: args.contactId,
      peerUid: args.peerUid,
      peerName: args.peerName,
      peerAvatar: args.peerAvatar,
      message: message,
    );
  }

  void _syncConversationFromMessages() {
    if (state.messages.isEmpty) return;
    _updateConversation(state.messages.last);
  }

  void _scrollToBottom() {
    if (!scrollController.hasClients) return;
    Future<void>.delayed(const Duration(milliseconds: 100), () {
      if (!scrollController.hasClients) return;
      final position = scrollController.position;
      final double target = position.minScrollExtent;
      scrollController.animateTo(
        target,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  void _listenAudioPlayer() {
    _audioPlayer.playerStateStream.listen((PlayerState state) {
      if (state.processingState == ProcessingState.completed ||
          state.processingState == ProcessingState.idle) {
        this.state.playingMessageId.value = null;
      }
    });
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;
    final ScrollPosition position = scrollController.position;
    if (!position.hasPixels || !position.hasContentDimensions) return;

    final double maxExtent = position.maxScrollExtent;
    if (maxExtent <= 0) return;

    // reverse:true 时，越接近顶部 offset 越接近 maxScrollExtent。
    const double threshold = 80;
    if (position.pixels >= maxExtent - threshold) {
      loadMore();
    }
  }

  Future<bool> _ensureUsages(
    List<PermissionUsage> usages, {
    String? failureMessage,
  }) async {
    final bool granted = await PermissionManager.ensureUsages(usages: usages);
    if (granted) return true;

    SmartDialog.showToast(
      failureMessage ?? TranslationKeys.permissionDialogMessage.tr,
    );
    return false;
  }

  Future<void> _clearConversationMessages() async {
    if (args.contactId <= 0) return;
    try {
      await req.ImRequest.clearConversationMessage(contactId: args.contactId);
      state.messages.clear();
      state.hasMore.value = false;
      state.loadingMore.value = false;
      _oldestMsgId = null;

      final int index = _imService.conversations.indexWhere(
        (e) => e.contactId == args.contactId,
      );
      if (index >= 0) {
        final im.ContactsData existing = _imService.conversations[index];
        _imService.conversations[index] = im.ContactsData(
          contactId: existing.contactId,
          contactType: existing.contactType,
          contactBusType: existing.contactBusType,
          peerUser: existing.peerUser,
          versionId: existing.versionId,
          updateTime: existing.updateTime,
          updateTimeMs: existing.updateTimeMs,
          lastMsg: null,
          unreadGiftCount: existing.unreadGiftCount,
          unreadCount: 0,
          unreadContent: existing.unreadContent,
          isOfficial: existing.isOfficial,
        );
      }

      SmartDialog.showToast(TranslationKeys.commonClearChat.tr);
    } catch (e, s) {
      appLogger.e('清空聊天记录失败: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }
}

class _ChatLocalAttachment {
  const _ChatLocalAttachment({
    this.localPath,
    this.width,
    this.height,
    this.duration,
  });

  final String? localPath;
  final int? width;
  final int? height;
  final Duration? duration;
}
