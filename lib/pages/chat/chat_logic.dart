import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_sound/flutter_sound.dart' hide PlayerState, AudioSource;
import 'package:get/get.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/error/app_exceptions.dart';
import '../../core/http/request/app.dart' as app_req;
import '../../core/http/request/im.dart' as req;
import '../../core/http/request/album.dart' as album_req;
import '../../core/http/request/gift.dart' as gift_req;
import '../../core/http/request/user.dart' as user_req;
import '../../core/http/request/upload.dart' as upload_req;
import '../../core/logger/app_logger.dart';
import '../../core/permissions/permission_manager.dart';
import '../../data/models/gift_models.dart';
import '../../data/models/im_local_models.dart';
import '../../data/models/im_models.dart' as im;
import '../../data/models/user_models.dart' as um;
import '../../data/models/upload_models.dart';
import '../../features/gift_wall/gift_wall_controller.dart';
import '../../features/gift_wall/gift_wall_coordinator.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/app_config_service.dart';
import '../../services/im_facade.dart';
import '../../services/im_service.dart';
import '../../services/user_service.dart';
import '../../data/repository/im_repository.dart';
import '../user_profile/user_profile_route.dart';
import 'chat_arguments.dart';
import 'chat_feedback_service.dart';
import 'chat_image_registry.dart';
import 'chat_participant.dart';
import 'chat_quick_action.dart';
import 'chat_state.dart';
import 'chat_voice_recorder_controller.dart';
import 'chat_gift_float_constants.dart';
import 'widgets/chat_history_view.dart';
import 'widgets/chat_recording_dialog.dart';
import '../../widgets/gift_selection_sheet.dart';
import '../../widgets/app_confirm_dialog.dart';

/// 对当前用户信息的最小依赖抽象，便于测试与解耦。
abstract class ChatUserProvider {
  int? get uid;
  String? get nick;
  String? get portrait;
}

class _UserServiceAdapter implements ChatUserProvider {
  _UserServiceAdapter(this._service);

  final UserService _service;

  @override
  int? get uid => _service.uid;

  @override
  String? get nick => _service.userInfo?.nick;

  @override
  String? get portrait => _service.userInfo?.portrait;
}

/// 聊天页面的核心业务控制器，负责消息收发、语音录制、快捷操作等。
class ChatLogic extends GetxController implements ChatHistoryController {
  static String buildTag(ChatArguments arguments) =>
      buildPeerTag(arguments.peerUid.toInt());

  static String buildPeerTag(int peerUid) => 'peer_$peerUid';

  ChatLogic(
    this.args, {
    ChatFeedbackService? feedbackService,
    ImService? imService,
    ImFacade? imFacade,
    UserService? userService,
    ChatUserProvider? userProvider,
    ChatVoiceRecorder? voiceRecorder,
  }) : _contactId = args.contactId,
       _giftControllerTag = 'gift_wall_${args.peerUid}',
       feedback = feedbackService ?? const SmartDialogFeedbackService(),
       _voiceRecorder =
           voiceRecorder ?? VoiceRecorderController(FlutterSoundRecorder()),
       _imageRegistry = ChatImageRegistry(
         contactId: (args.contactId ?? -args.peerUid.toInt()).toInt(),
       ),
       _imService = imService ?? ImService.to,
       _imFacade = imFacade ?? ImFacade.to,
       _userProvider =
           userProvider ??
           (userService != null
               ? _UserServiceAdapter(userService)
               : _UserServiceAdapter(UserService.to)) {
    final bool? officialFlag = args.isOfficial;
    if (officialFlag != null) {
      final req.PeerConversationInfo? existing =
          state.peerConversationInfo.value;
      state.peerConversationInfo.value = req.PeerConversationInfo(
        contactId: (_contactId ?? existing?.contactId)?.toInt(),
        lastReadMsgId: existing?.lastReadMsgId,
        isOfficial: officialFlag,
      );
      if (officialFlag) {
        state.quickMessages.clear();
      }
    }
  }

  final ChatArguments args;
  @override
  final ChatState state = ChatState();
  final String _giftControllerTag;
  final ChatFeedbackService feedback;
  num? _contactId;

  final TextEditingController textController = TextEditingController();
  final FocusNode textFocusNode = FocusNode();
  @override
  final ScrollController scrollController = ScrollController();

  final ImagePicker _imagePicker = ImagePicker();
  final AudioPlayer _audioPlayer = AudioPlayer();
  final ChatVoiceRecorder _voiceRecorder;
  final ChatImageRegistry _imageRegistry;
  final ImService _imService;
  final ImFacade _imFacade;
  final ChatUserProvider _userProvider;
  final KeyboardVisibilityController _keyboardVisibilityController =
      KeyboardVisibilityController();
  StreamSubscription<bool>? _keyboardSubscription;
  StreamSubscription<List<LocalMessage>>? _messageSubscription;
  final AppConfigService _appConfigService = AppConfigService.to;
  final TranslationService _translationService = TranslationService.to;
  // 记录已弹出礼物浮窗的消息 ID，防止重复展示。
  final Set<int> _giftMessageIdsSeen = <int>{};
  // 用于区分首屏/历史加载与实时消息，首屏不弹窗。
  bool _messageStreamInitialized = false;

  bool _initialFetched = false;
  bool _hasMoreRemote = true;
  int? _oldestRemoteMsgId;
  bool _quickMessagesRequested = false;
  bool _peerProfileRequested = false;
  bool _peerAlbumRequested = false;
  late final String _contactKey = ImRepository.contactKeyFor(
    peerUid: _peerUid,
    remoteContactId: _contactId,
  );
  late final List<ChatQuickAction> quickActions = _buildQuickActions();
  final Set<String> _runningActions = <String>{};
  static const int _maxGiftFloatCount = kChatGiftFloatMaxCount;
  static const Duration _giftFloatDisplayDuration =
      kChatGiftFloatDisplayDuration;
  final Map<String, Timer> _giftFloatTimers = <String, Timer>{};
  final Map<String, Timer> _giftFloatClosingTimers = <String, Timer>{};
  final Map<String, LocalMessage> _localMessageIndex = <String, LocalMessage>{};
  final ListQueue<_TranslationJob> _translationQueue =
      ListQueue<_TranslationJob>();
  final Set<String> _translationInProgressKeys = <String>{};
  bool _translationWorkerRunning = false;
  static const String _recordingDialogTag = 'chat-recording-dialog';
  bool _recordingDialogVisible = false;
  Worker? _recordingStateWorker;
  static const Set<String> _supportedTranslationLanguages = <String>{
    'en',
    'zh',
    'ar',
    'fr',
    'de',
    'es',
    'pt',
  };

  int? get selfUid => _userProvider.uid;
  String get selfAvatar => _userProvider.portrait ?? '';
  String get selfDisplayName => _userProvider.nick ?? '';
  String get effectiveSelfAvatar =>
      selfAvatar.isNotEmpty ? selfAvatar : _userProvider.portrait ?? '';
  num? get contactId => _contactId;
  int get _peerUid => args.peerUid.toInt();
  @override
  bool get autoTranslateEnabled => _appConfigService.autoTranslateText.value;

  /// 关闭键盘并释放焦点，供页面和列表点击空白时调用。
  @override
  void dismissKeyboard() {
    state.emojiPanelVisible.value = false;
    textFocusNode.unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  /// 打开对端用户个人页，需保证 peerUid 有效。
  @override
  void openPeerProfile() {
    if (_peerUid <= 0) return;
    AppRoute.userProfile.toNamed(
      arguments: UserProfileArguments(uid: _peerUid),
    );
  }

  @override
  void openSelfProfile() {
    final int? uid = selfUid;
    if (uid == null || uid <= 0) return;
    AppRoute.userProfile.toNamed(arguments: UserProfileArguments(uid: uid));
  }

  @override
  Future<void> translateTextMessage(im.ContactsMessageData message) async {
    if (message.msgType != im.ContactsMessageType.text) return;
    if (message.senderUid != null && message.senderUid == selfUid) {
      return;
    }
    final String key = _messageKey(message);
    final LocalMessage? local = _localMessageIndex[key];
    if (local == null) return;
    final String targetLang = _resolveTargetLanguage();
    final String? cached = local.translationFor(targetLang);
    if (cached != null && cached.isNotEmpty) {
      state.translationStates[key] = MessageTranslationState(
        languageCode: targetLang,
        translatedText: cached,
      );
      return;
    }
    final MessageTranslationState? current = state.translationStates[key];
    if ((current?.loading ?? false) && current!.languageCode == targetLang) {
      return;
    }
    state.translationStates[key] = MessageTranslationState(
      languageCode: targetLang,
      loading: true,
    );
    _enqueueTranslationJob(
      _TranslationJob(
        messageKey: key,
        local: local,
        remote: message,
        languageCode: targetLang,
        manual: true,
      ),
    );
  }

  /// 构造本地用户的参与者信息，用于 UI 展示。
  @override
  ChatParticipant get selfParticipant => ChatParticipant(
    uid: selfUid ?? 0,
    displayName: selfDisplayName,
    avatarUrl: effectiveSelfAvatar,
    isSelf: true,
  );

  /// 构造聊天对端的参与者信息。
  @override
  ChatParticipant get peerParticipant => ChatParticipant(
    uid: _peerUid,
    displayName: args.peerName,
    avatarUrl: args.peerAvatar,
  );

  /// 图片消息注册表，提供给历史视图使用。
  @override
  ChatImageRegistry get imageRegistry => _imageRegistry;

  /// 统一处理快捷操作的权限校验、并发控制与错误反馈。
  Future<void> executeQuickAction(ChatQuickAction action) async {
    if (action.isEnabled != null && !action.isEnabled!()) {
      final String? hintKey = action.disabledHintKey;
      if (hintKey != null) {
        feedback.showToast(hintKey.tr);
      }
      return;
    }
    final String? key = action.concurrencyKey;
    if (key != null && _runningActions.contains(key)) {
      return;
    }
    if (key != null) {
      _runningActions.add(key);
    }
    try {
      if (action.permissionUsages.isNotEmpty) {
        final bool granted = await _ensureUsages(action.permissionUsages);
        if (!granted) return;
      }
      await action.onExecute();
    } catch (e, s) {
      appLogger.e('快捷操作失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
      if (action.retryOnError) {
        try {
          await action.onExecute();
        } catch (err, stack) {
          appLogger.e('快捷操作重试失败: $err', err, stack);
          feedback.showToast(TranslationKeys.requestFailed.tr);
        }
      }
    } finally {
      if (key != null) {
        _runningActions.remove(key);
      }
    }
  }

  /// 初始化输入栏的快捷操作配置。
  List<ChatQuickAction> _buildQuickActions() {
    return <ChatQuickAction>[
      ChatQuickAction(
        type: ChatQuickActionType.videoCall,
        titleKey: TranslationKeys.chatActionVideo,
        iconBuilder: _assetIconBuilder(Assets.images.chatFaceTimeIco),
        permissionUsages: const <PermissionUsage>[
          PermissionUsage.camera,
          PermissionUsage.microphone,
        ],
        concurrencyKey: 'video-call',
        onExecute: _onTapCallAction,
      ),
      ChatQuickAction(
        type: ChatQuickActionType.gift,
        titleKey: TranslationKeys.chatActionGift,
        iconBuilder: _assetIconBuilder(Assets.images.giftIco),
        onExecute: () async {
          final BuildContext? context = Get.context;
          if (context != null) {
            final GiftWallController giftController =
                GiftWallCoordinator.ensureController(
                  tag: _giftControllerTag,
                  fromType: GiftFromType.im,
                );
            await GiftSelectionSheet.show(
              context,
              controller: giftController,
              onSend: (GiftWallItem gift, int quantity) {
                unawaited(_sendGift(gift, quantity));
              },
            );
          }
        },
        concurrencyKey: 'gift',
      ),
      ChatQuickAction(
        type: ChatQuickActionType.camera,
        titleKey: TranslationKeys.chatActionCamera,
        iconBuilder: _assetIconBuilder(Assets.images.cameraIco),
        permissionUsages: const <PermissionUsage>[PermissionUsage.camera],
        concurrencyKey: 'camera',
        onExecute: () => takePhotoAndSend(requirePermission: false),
      ),
      ChatQuickAction(
        type: ChatQuickActionType.photo,
        titleKey: TranslationKeys.chatActionPhoto,
        iconBuilder: _assetIconBuilder(Assets.images.photoIco),
        permissionUsages: const <PermissionUsage>[PermissionUsage.mediaLibrary],
        concurrencyKey: 'photo',
        onExecute: () => pickImageAndSend(requirePermission: false),
      ),
    ];
  }

  Future<void> _sendGift(GiftWallItem gift, int quantity) async {
    final int? giftId = gift.giftId;
    if (giftId == null) {
      feedback.showToast(TranslationKeys.requestFailed.tr);
      return;
    }
    await _processGiftOrder(
      giftId: giftId,
      quantity: quantity,
      giftItem: gift,
      closeGiftSheetOnFinish: true,
      logContext: '发送礼物',
    );
  }

  Future<void> _submitGiftOrder({
    required int giftId,
    required int quantity,
    GiftWallItem? giftItem,
    im.GiftMessageContentData? giftMessage,
  }) async {
    await gift_req.GiftRequest.payGiftOrder(
      giftId: giftId,
      num: quantity,
      receiverUids: <int>[_peerUid],
      fromType: GiftFromType.im,
      contactId: _contactId,
    );
    final GiftWallItem resolvedGift =
        giftItem ??
        GiftWallItem(
          giftId: giftId,
          giftNameI18n: giftMessage?.giftNameI18N,
          resUrl: giftMessage?.giftPic,
          iconUrl: giftMessage?.giftPic,
        );
    _enqueueGiftFloat(resolvedGift, quantity);
    if (_contactId == null) {
      unawaited(_loadConversationInfoIfNeeded());
    }
    await UserService.to.refreshWalletInfo();
  }

  void _enqueueGiftFloat(GiftWallItem gift, int quantity) {
    final String id =
        'gift_float_${DateTime.now().microsecondsSinceEpoch}_${math.Random().nextInt(1000)}';
    final String userName = _resolveGiftSenderName();
    final String avatar = effectiveSelfAvatar;
    final String giftName = _resolveGiftName(gift);
    final String giftImage = _resolveGiftImageUrl(gift) ?? '';
    final ChatGiftFloatData entry = ChatGiftFloatData(
      id: id,
      userName: userName,
      userAvatar: avatar,
      giftName: giftName,
      giftImageUrl: giftImage,
      quantity: quantity,
      visible: false,
    );

    final List<ChatGiftFloatData> list = state.giftFloatBubbles;
    while (list.length >= _maxGiftFloatCount) {
      final ChatGiftFloatData oldest = list.first;
      final bool wasVisible = oldest.visible;
      _removeGiftFloat(oldest.id);
      if (wasVisible) {
        break;
      }
    }
    list.add(entry);
    _scheduleGiftFloatEntrance(id);

    _giftFloatTimers[id]?.cancel();
    _giftFloatTimers[id] = Timer(_giftFloatDisplayDuration, () {
      _removeGiftFloat(id, cancelTimer: false);
    });
  }

  void _removeGiftFloat(String id, {bool cancelTimer = true}) {
    final Timer? displayTimer = _giftFloatTimers.remove(id);
    if (cancelTimer) {
      displayTimer?.cancel();
    }
    final int index = state.giftFloatBubbles.indexWhere(
      (ChatGiftFloatData item) => item.id == id,
    );
    if (index < 0) return;
    final ChatGiftFloatData data = state.giftFloatBubbles[index];
    if (!data.visible) {
      state.giftFloatBubbles.removeAt(index);
      return;
    }
    state.giftFloatBubbles[index] = data.copyWith(visible: false);
    _giftFloatClosingTimers[id]?.cancel();
    _giftFloatClosingTimers[id] = Timer(kChatGiftFloatExitDuration, () {
      _giftFloatClosingTimers.remove(id);
      state.giftFloatBubbles.removeWhere(
        (ChatGiftFloatData item) => item.id == id,
      );
    });
  }

  void _cancelAllGiftFloatTimers() {
    for (final Timer timer in _giftFloatTimers.values) {
      timer.cancel();
    }
    _giftFloatTimers.clear();
    for (final Timer timer in _giftFloatClosingTimers.values) {
      timer.cancel();
    }
    _giftFloatClosingTimers.clear();
  }

  void _scheduleGiftFloatEntrance(String id) {
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      if (isClosed) return;
      _setGiftFloatVisibility(id, true);
    });
  }

  void _setGiftFloatVisibility(String id, bool visible) {
    final int index = state.giftFloatBubbles.indexWhere(
      (ChatGiftFloatData item) => item.id == id,
    );
    if (index < 0) return;
    final ChatGiftFloatData current = state.giftFloatBubbles[index];
    if (current.visible == visible) return;
    state.giftFloatBubbles[index] = current.copyWith(visible: visible);
  }

  String _resolveGiftSenderName() {
    final String trimmed = selfDisplayName.trim();
    if (trimmed.isNotEmpty) {
      return trimmed;
    }
    final int? uid = selfUid;
    if (uid != null && uid > 0) {
      return TranslationKeys.userWithId.trParams(<String, String>{
        'uid': '$uid',
      });
    }
    return TranslationKeys.chat.tr;
  }

  String _resolveGiftName(GiftWallItem gift) {
    final String resolved = gift.giftNameI18n?.showLang ?? '';
    if (resolved.isNotEmpty) {
      return resolved;
    }
    final int? giftId = gift.giftId;
    if (giftId != null) {
      return '$giftId';
    }
    return TranslationKeys.msgTypeGift.tr;
  }

  String? _resolveGiftImageUrl(GiftWallItem gift) {
    final String? resUrl = gift.resUrl?.trim();
    if (resUrl != null && resUrl.isNotEmpty) {
      return resUrl;
    }
    final String? iconUrl = gift.iconUrl?.trim();
    if (iconUrl != null && iconUrl.isNotEmpty) {
      return iconUrl;
    }
    return null;
  }

  ChatQuickActionIconBuilder _assetIconBuilder(AssetGenImage image) {
    return (BuildContext context, bool enabled) => image.image(
      width: 28.w,
      height: 28.w,
      // color: enabled ? null : const Color(0xFFB3B3B3),
      matchTextDirection: true,
    );
  }

  Future<void> _onTapCallAction() async {
    feedback.showToast(TranslationKeys.call.tr);
  }

  /// 调用系统相机拍照并发送图片消息。
  Future<void> takePhotoAndSend({bool requirePermission = true}) async {
    if (requirePermission) {
      final bool granted = await _ensureUsages(const <PermissionUsage>[
        PermissionUsage.camera,
      ]);
      if (!granted) return;
    }

    try {
      final XFile? file = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (file == null) return;
      await sendImageMessage(file);
    } catch (e, s) {
      appLogger.e('拍照发送失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  void handleMenuAction(int index) {
    switch (index) {
      case 0:
        feedback.showToast(TranslationKeys.commonReport.tr);
        break;
      case 1:
        feedback.showToast(TranslationKeys.commonBlock.tr);
        break;
      case 2:
        _showClearChatConfirmDialog();
        break;
      default:
        break;
    }
  }

  @override
  void onInit() {
    super.onInit();
    GiftWallCoordinator.ensureController(
      tag: _giftControllerTag,
      fromType: GiftFromType.im,
    );
    textController.addListener(_handleComposerChanged);
    textFocusNode.addListener(_handleTextFocusChange);
    _subscribeMessages();
    _listenAudioPlayer();
    state.keyboardVisible.value = _keyboardVisibilityController.isVisible;
    _keyboardSubscription = _keyboardVisibilityController.onChange.listen((
      bool visible,
    ) {
      state.keyboardVisible.value = visible;
      if (visible) {
        state.emojiPanelVisible.value = false;
      }
    });
    _recordingStateWorker = ever<bool>(
      state.recording,
      _handleRecordingStatusChanged,
    );
    unawaited(_loadPeerProfile());
    unawaited(_loadPeerAlbums());
    loadInitialMessages();
  }

  @override
  void onReady() {
    super.onReady();
    _clearConversationUnread();
    _loadConversationInfoIfNeeded();
  }

  @override
  void onClose() {
    textController.removeListener(_handleComposerChanged);
    textFocusNode.removeListener(_handleTextFocusChange);
    _keyboardSubscription?.cancel();
    _messageSubscription?.cancel();
    textController.dispose();
    textFocusNode.dispose();
    scrollController.dispose();
    unawaited(_voiceRecorder.dispose());
    _audioPlayer.dispose();
    GiftSelectionSheet.close();
    _cancelAllGiftFloatTimers();
    _recordingStateWorker?.dispose();
    _translationQueue.clear();
    _translationInProgressKeys.clear();
    _hideRecordingDialog();
    GiftWallCoordinator.dispose(_giftControllerTag);
    super.onClose();
  }

  /// 首次进入页面时拉取最近消息，自动跳转到底部。
  Future<void> loadInitialMessages() async {
    if (_initialFetched) return;
    _initialFetched = true;
    state.initialLoading.value = true;
    try {
      if (_contactId == null) {
        await _loadConversationInfoIfNeeded();
      }
      await _syncMessagesFromRemote(direction: 1, referenceMsgId: 0, size: 30);
    } catch (e, s) {
      appLogger.e('加载聊天记录失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
      state.hasMore.value = false;
    } finally {
      state.initialLoading.value = false;
    }
  }

  @override
  /// 拉取更早的历史消息，追加到队列前部。
  Future<void> loadMore() async {
    if (state.loadingMore.value || !_hasMoreRemote) return;
    final int? msgId = _oldestRemoteMsgId;
    if (msgId == null || msgId <= 0) {
      state.hasMore.value = false;
      return;
    }

    state.loadingMore.value = true;
    try {
      await _syncMessagesFromRemote(
        direction: 0,
        referenceMsgId: msgId,
        size: 20,
      );
    } catch (e, s) {
      appLogger.e('加载更多聊天记录失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      state.loadingMore.value = false;
    }
  }

  /// 发送文本消息，清空输入框并处理本地回显。
  Future<void> sendTextMessage() async {
    final String text = textController.text.trim();
    if (text.isEmpty) return;

    final Map<String, dynamic> payload = <String, dynamic>{
      'text_content': <String, dynamic>{'content': text},
    };
    textController.clear();
    await _sendMessage(type: im.ContactsMessageType.text, content: payload);
  }

  /// 一键发送快捷语，直接走文本发送流程。
  Future<void> sendQuickMessage(String text) async {
    final String value = text.trim();
    if (value.isEmpty) return;
    final Map<String, dynamic> payload = <String, dynamic>{
      'text_content': <String, dynamic>{'content': value},
    };
    await _sendMessage(type: im.ContactsMessageType.text, content: payload);
  }

  void onQuickMessageTap(String text) {
    if (state.sending.value) return;
    state.emojiPanelVisible.value = false;
    textFocusNode.unfocus();
    unawaited(sendQuickMessage(text));
  }

  /// 从相册选择图片并发送。
  Future<void> pickImageAndSend({bool requirePermission = true}) async {
    if (requirePermission) {
      final bool granted = await _ensureUsages(const <PermissionUsage>[
        PermissionUsage.mediaLibrary,
      ]);
      if (!granted) return;
    }

    try {
      final XFile? file = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (file == null) return;
      await sendImageMessage(file);
    } catch (e, s) {
      appLogger.e('选择图片失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 解析图片尺寸后，封装为消息体并触发发送。
  Future<void> sendImageMessage(XFile file) async {
    SmartDialog.showLoading();
    try {
      final Uint8List bytes = await file.readAsBytes();
      final ui.Image decoded = await decodeImageFromList(bytes);
      final String url = await _prepareImageUrl(file, fileBytes: bytes);
      final Map<String, dynamic> payload = <String, dynamic>{
        'image_content': <String, dynamic>{
          'url': url,
          'width': decoded.width,
          'height': decoded.height,
        },
      };
      await _sendMessage(type: im.ContactsMessageType.image, content: payload);
    } catch (e, s) {
      appLogger.e('发送图片失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      SmartDialog.dismiss();
    }
  }

  void updateRecordingCancelHint(bool value) {
    if (!state.recording.value) {
      value = false;
    }
    if (state.recordingCancelHint.value == value) {
      return;
    }
    state.recordingCancelHint.value = value;
  }

  void _handleRecordingStatusChanged(bool isRecording) {
    if (isRecording) {
      updateRecordingCancelHint(false);
      _showRecordingDialog();
      return;
    }
    updateRecordingCancelHint(false);
    _hideRecordingDialog();
  }

  void _showRecordingDialog() {
    if (_recordingDialogVisible) return;
    SmartDialog.show(
      tag: _recordingDialogTag,
      alignment: Alignment.center,
      usePenetrate: true,
      useAnimation: false,
      maskColor: Colors.transparent,
      clickMaskDismiss: false,
      backType: SmartBackType.block,
      keepSingle: true,
      builder: (_) => ChatRecordingDialog(state: state),
    );
    _recordingDialogVisible = true;
  }

  void _hideRecordingDialog() {
    if (!_recordingDialogVisible) return;
    SmartDialog.dismiss(tag: _recordingDialogTag);
    _recordingDialogVisible = false;
  }

  /// 启动语音录制，并通过回调刷新 UI 状态。
  Future<void> startRecording() async {
    final bool granted = await _ensureUsages(const <PermissionUsage>[
      PermissionUsage.microphone,
    ]);
    if (!granted) return;

    final bool ready = await _voiceRecorder.ensureReady();
    if (!ready) {
      feedback.showToast(TranslationKeys.requestFailed.tr);
      return;
    }

    try {
      final Directory dir = await getTemporaryDirectory();
      final String fileName =
          'chat_${_contactId ?? _peerUid}_${DateTime.now().millisecondsSinceEpoch}.aac';
      final String path = '${dir.path}${Platform.pathSeparator}$fileName';
      await _voiceRecorder.start(
        filePath: path,
        callbacks: VoiceRecorderCallbacks(
          onStart: () {
            state.recording.value = true;
            state.recordingDurationMs.value = 0;
            updateRecordingCancelHint(false);
          },
          onProgress: (Duration elapsed) {
            state.recordingDurationMs.value = elapsed.inMilliseconds;
          },
          onCancel: () {
            state.recording.value = false;
            state.recordingDurationMs.value = 0;
            updateRecordingCancelHint(false);
          },
          onComplete: (_) {
            state.recording.value = false;
            updateRecordingCancelHint(false);
          },
          onError: (_) {
            state.recording.value = false;
            state.recordingDurationMs.value = 0;
            updateRecordingCancelHint(false);
          },
        ),
      );
    } catch (e, s) {
      appLogger.e('开始录音失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
      state.recording.value = false;
    }
  }

  /// 停止录制，依据时长决定是否发送或提示过短。
  Future<void> stopRecording({bool discard = false}) async {
    if (!state.recording.value && !discard) {
      return;
    }
    final VoiceRecordingResult? result = await _voiceRecorder.stop(
      discard: discard,
    );

    if (result == null) {
      return;
    }

    state.recordingDurationMs.value = 0;

    if (result.duration.inMilliseconds < 600) {
      try {
        File(result.path).deleteSync();
      } catch (e) {
        appLogger.w('删除短录音失败: $e');
      }
      feedback.showToast(TranslationKeys.chatRecordTooShort.tr);
      return;
    }

    try {
      feedback.showLoading();
      final File audioFile = File(result.path);
      final Uint8List bytes = await audioFile.readAsBytes();
      final String fileName = audioFile.path.split(Platform.pathSeparator).last;
      final UploadImageResponseData response =
          await upload_req.UploadRequest.uploadMedia(
            bytes: bytes,
            fileName: fileName.isEmpty ? 'audio.aac' : fileName,
            mimeType: 'audio/aac',
          );
      feedback.dismissLoading();
      final String? remoteUrl = upload_req.UploadRequest.resolveUrl(response);
      if (remoteUrl == null) {
        feedback.showToast(TranslationKeys.requestFailed.tr);
        return;
      }
      final int durationSeconds = math.max(
        1,
        (result.duration.inMilliseconds / 1000).ceil(),
      );
      final Map<String, dynamic> payload = <String, dynamic>{
        'audio_content': <String, dynamic>{
          'url': remoteUrl,
          'duration': durationSeconds,
        },
      };
      await _sendMessage(type: im.ContactsMessageType.audio, content: payload);
    } catch (e, s) {
      feedback.dismissLoading();
      appLogger.e('发送语音失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 切换表情面板显隐，并与键盘状态互斥。
  void toggleEmojiPanel() {
    final bool willShow = !state.emojiPanelVisible.value;
    state.emojiPanelVisible.value = willShow;
    if (willShow) {
      state.voiceMode.value = false;
      textFocusNode.unfocus();
      FocusManager.instance.primaryFocus?.unfocus();
      _scrollToBottom();
    } else {
      textFocusNode.requestFocus();
    }
  }

  /// 将选中的表情插入输入框。
  void appendEmoji(String emoji) {
    final TextEditingValue value = textController.value;
    final TextSelection selection = value.selection;

    final bool hasSelection = selection.isValid;
    final int start = hasSelection
        ? selection.start.clamp(0, value.text.length)
        : value.text.length;
    final int end = hasSelection
        ? selection.end.clamp(0, value.text.length)
        : value.text.length;
    final String newText = value.text.replaceRange(start, end, emoji);

    textController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: start + emoji.length),
    );
  }

  /// 删除输入框中的最后一个字符（支持表情）。
  void removeEmoji() {
    final TextEditingValue value = textController.value;
    final TextSelection selection = value.selection;

    if (!selection.isValid) {
      textController.selection = TextSelection.collapsed(
        offset: value.text.length,
      );
      removeEmoji();
      return;
    }

    if (value.text.isEmpty) {
      return;
    }

    final List<String> clusters = value.text.characters.toList();
    if (clusters.isEmpty) return;

    if (!selection.isCollapsed) {
      final int start = selection.start;
      final int end = selection.end;
      int offset = 0;
      int collapsedOffset = 0;
      final List<String> retained = <String>[];

      for (final String cluster in clusters) {
        final int nextOffset = offset + cluster.length;
        final bool overlaps = nextOffset > start && offset < end;
        if (!overlaps) {
          retained.add(cluster);
          if (nextOffset <= start) {
            collapsedOffset += cluster.length;
          }
        }
        offset = nextOffset;
      }

      final String newText = retained.join();
      textController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(
          offset: collapsedOffset.clamp(0, newText.length),
        ),
      );
      return;
    }

    final int caret = selection.start;
    if (caret <= 0) {
      return;
    }

    int offset = 0;
    int removeIndex = -1;
    for (int i = 0; i < clusters.length; i++) {
      final int nextOffset = offset + clusters[i].length;
      if (nextOffset >= caret) {
        removeIndex = i;
        break;
      }
      offset = nextOffset;
    }
    if (removeIndex < 0) return;

    clusters.removeAt(removeIndex);
    final String newText = clusters.join();
    textController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: offset),
    );
    return;
  }

  /// 切换语音/文本模式，自动申请麦克风权限。
  Future<void> toggleVoiceMode() async {
    final bool toVoice = !state.voiceMode.value;
    state.emojiPanelVisible.value = false;
    if (toVoice) {
      final bool granted = await _ensureUsages(const <PermissionUsage>[
        PermissionUsage.microphone,
      ]);
      if (!granted) return;
      state.voiceMode.value = true;
      prewarmRecorder();
      textFocusNode.unfocus();
      return;
    }
    state.voiceMode.value = false;
    textFocusNode.requestFocus();
  }

  /// 提前初始化录音器，降低首次启动的延迟。
  void prewarmRecorder() {
    unawaited(_voiceRecorder.ensureReady());
  }

  @override
  Future<void> sendGiftAgain(
    im.GiftMessageContentData content,
    int quantity,
  ) async {
    final int? giftId = content.giftId;
    if (giftId == null || giftId <= 0) {
      feedback.showToast(TranslationKeys.requestFailed.tr);
      return;
    }
    final int count = quantity > 0 ? quantity : 1;
    await _processGiftOrder(
      giftId: giftId,
      quantity: count,
      giftMessage: content,
      logContext: '再次发送礼物',
    );
  }

  Future<void> _processGiftOrder({
    required int giftId,
    required int quantity,
    GiftWallItem? giftItem,
    im.GiftMessageContentData? giftMessage,
    bool closeGiftSheetOnFinish = false,
    String logContext = '发送礼物',
  }) async {
    bool loadingVisible = false;
    try {
      feedback.showLoading();
      loadingVisible = true;
      await _submitGiftOrder(
        giftId: giftId,
        quantity: quantity,
        giftItem: giftItem,
        giftMessage: giftMessage,
      );
      if (loadingVisible) {
        feedback.dismissLoading();
        loadingVisible = false;
      }
      if (closeGiftSheetOnFinish) {
        GiftSelectionSheet.close();
      }
    } on ServerException catch (error) {
      if (closeGiftSheetOnFinish) {
        GiftSelectionSheet.close();
      }
      if (loadingVisible) {
        feedback.dismissLoading();
        loadingVisible = false;
      }
      appLogger.e('$logContext失败: ${error.message}', error, null);
      feedback.showToast(error.message);
      if (error.statusCode == 20000) {
        // TODO: 显示金币商店弹窗
      }
    } catch (error, stack) {
      if (closeGiftSheetOnFinish) {
        GiftSelectionSheet.close();
      }
      if (loadingVisible) {
        feedback.dismissLoading();
        loadingVisible = false;
      }
      appLogger.e('$logContext异常: $error', error, stack);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 控制语音消息播放，支持点击同一条时暂停。
  @override
  void playVoice(im.ContactsMessageData message) async {
    final String key = _messageKey(message);
    final String? currentKey = state.playingMessageKey.value;
    if (currentKey != null && currentKey == key) {
      await _audioPlayer.stop();
      state.playingMessageId.value = null;
      state.playingMessageKey.value = null;
      return;
    }

    final String? url = message.content?.audioContent?.url;
    if (url == null || url.isEmpty) {
      feedback.showToast(TranslationKeys.chatAudioUnavailable.tr);
      return;
    }

    try {
      await _audioPlayer.stop();
      state.playingMessageKey.value = key;
      state.playingMessageId.value = message.msgId;
      state.playingMessageUrl.value = url;
      final AudioSource source = url.startsWith('http')
          ? AudioSource.uri(Uri.parse(url))
          : AudioSource.file(url);
      await _audioPlayer.setAudioSource(source, preload: true);
      await _audioPlayer.play();
    } catch (e, s) {
      appLogger.e('播放语音失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
      state.playingMessageId.value = null;
      state.playingMessageKey.value = null;
      state.playingMessageUrl.value = null;
    }
  }

  /// 文本框获得焦点时自动收起表情面板。
  void _handleTextFocusChange() {
    if (textFocusNode.hasFocus && state.emojiPanelVisible.value) {
      state.emojiPanelVisible.value = false;
    }
  }

  /// 同步输入框文本到状态层，驱动发送按钮状态。
  void _handleComposerChanged() {
    state.composerText.value = textController.text;
  }

  /// 发送消息的通用管道，负责触发 Facade 写入并处理错误提示。
  Future<void> _sendMessage({
    required im.ContactsMessageType type,
    required Map<String, dynamic> content,
  }) async {
    final Map<String, dynamic> payload = Map<String, dynamic>.from(content);

    if (type == im.ContactsMessageType.audio &&
        content['audio_content'] is Map &&
        (content['audio_content']['duration'] == null)) {
      // 兜底时长信息
      content['audio_content']['duration'] = 1;
    }

    state.sending.value = true;
    try {
      final bool isOfficial =
          state.peerConversationInfo.value?.isOfficial ?? false;
      final um.UserInfo? peerInfo = state.peerUser.value;
      final String? resolvedName =
          _pickNonEmpty(peerInfo?.nick) ?? _pickNonEmpty(args.peerName);
      final String? resolvedAvatar =
          _pickNonEmpty(peerInfo?.portrait) ?? _pickNonEmpty(args.peerAvatar);
      await _imFacade.sendMessage(
        contactId: _contactKey,
        remoteContactId: _contactId,
        peerUid: _peerUid,
        msgType: type,
        payload: payload,
        isOfficial: isOfficial,
        from: args.from,
        peerName: resolvedName,
        peerAvatar: resolvedAvatar,
      );
      unawaited(UserService.to.refreshWalletInfo());
      _scrollToBottom();
    } catch (error, stack) {
      appLogger.e('发送消息失败: $error', error, stack);
      final AppException exception = error is AppException
          ? error
          : ExceptionHandler.handleError(error);
      feedback.showToast(exception.message);
      if (exception is ServerException && exception.statusCode == 20000) {
        _handleInsufficientBalance();
      }
    } finally {
      state.sending.value = false;
    }
  }

  void _subscribeMessages() {
    _messageSubscription?.cancel();
    _messageSubscription = _imFacade
        .watchMessages(_contactKey)
        .listen(
          (List<LocalMessage> locals) {
            // 记录更新前存在的消息 key，帮助判定新增消息。
            final Set<String> previousKeys = state.messages
                .map(_messageKey)
                .toSet();
            final Map<String, MessageStatus> statusMap =
                <String, MessageStatus>{};
            final Map<String, LocalMessage> localIndex =
                <String, LocalMessage>{};
            final String targetLang = _resolveTargetLanguage();
            final List<im.ContactsMessageData> mapped = locals
                .map((LocalMessage local) {
                  final im.ContactsMessageData msg = _mapLocalMessage(local);
                  final String key = _messageKey(msg);
                  statusMap[key] = local.status;
                  localIndex[key] = local;
                  _syncTranslationCacheForKey(
                    key: key,
                    local: local,
                    targetLang: targetLang,
                  );
                  return msg;
                })
                .toList(growable: false);
            state.initialLoading.value = false;
            state.messages.assignAll(mapped);
            state.messageStatuses.assignAll(statusMap);
            _localMessageIndex
              ..clear()
              ..addAll(localIndex);
            _pruneObsoleteTranslationStates(localIndex.keys.toSet());
            _imageRegistry.syncMessages(mapped);
            _refreshMessagePointers(mapped);
            state.hasMore.value = _hasMoreRemote;
            _clearUnreadIfIncoming(locals);
            _handleGiftFloats(messages: mapped, previousKeys: previousKeys);
            _enqueueAutoTranslations(mapped);
          },
          onError: (Object error, StackTrace stack) {
            appLogger.e('监听消息流失败: $error', error, stack);
          },
        );
  }

  im.ContactsMessageData _mapLocalMessage(LocalMessage local) {
    final im.ContactsMessageData base = local.toRemoteMessage();
    final bool isSelf = local.senderUid != null && local.senderUid == selfUid;
    final int timestampMs = local.updateTimeMs ?? local.createTimeMs;
    return im.ContactsMessageData(
      contactId: base.contactId ?? _contactId,
      sendUser: im.ContactsSendUserData(
        uid: local.senderUid,
        nick: isSelf ? selfDisplayName : args.peerName,
        portrait: isSelf ? effectiveSelfAvatar : args.peerAvatar,
      ),
      senderUid: local.senderUid,
      receiverUid: local.receiverUid ?? base.receiverUid ?? _userProvider.uid,
      content: base.content,
      meta: base.meta,
      showRewardInfo: base.showRewardInfo,
      diamondPrice: base.diamondPrice,
      liveId: base.liveId,
      createTime: local.createTimeMs ~/ 1000,
      createTimeMs: local.createTimeMs,
      updateTime: timestampMs ~/ 1000,
      updateTimeMs: timestampMs,
      msgId: (base.msgId ?? -local.rowId.abs()),
      msgType: base.msgType ?? im.ContactsMessageType.text,
      peerUid: base.peerUid ?? _peerUid,
    );
  }

  void _refreshMessagePointers(List<im.ContactsMessageData> messages) {
    if (messages.isNotEmpty) {
      final im.ContactsMessageData last = messages.last;
      if (last.contactId != null) {
        if (_updateContactId(last.contactId)) {
          _syncPeerConversationContactId(last.contactId);
        }
      }
    }
    final Iterable<int> remoteIds = messages
        .map((im.ContactsMessageData e) => e.msgId)
        .whereType<int>()
        .where((int id) => id > 0);
    if (remoteIds.isNotEmpty) {
      _oldestRemoteMsgId = remoteIds.reduce(math.min);
    } else {
      _oldestRemoteMsgId = null;
    }
  }

  void _clearUnreadIfIncoming(List<LocalMessage> locals) {
    if (locals.isEmpty) return;
    final int? self = selfUid;
    if (self == null) return;
    final bool hasUnreadFromPeer = locals.any(
      (LocalMessage m) =>
          m.senderUid != null &&
          m.senderUid != self &&
          !m.isRead &&
          m.status != MessageStatus.failed,
    );
    if (hasUnreadFromPeer) {
      unawaited(_clearConversationUnread());
    }
  }

  void _syncTranslationCacheForKey({
    required String key,
    required LocalMessage local,
    required String targetLang,
  }) {
    if (local.senderUid != null && local.senderUid == selfUid) {
      state.translationStates.remove(key);
      return;
    }
    final String? cached = local.translationFor(targetLang);
    final MessageTranslationState? current = state.translationStates[key];
    if (cached != null && cached.isNotEmpty) {
      if (current == null ||
          current.languageCode != targetLang ||
          current.translatedText != cached ||
          current.loading ||
          current.error) {
        state.translationStates[key] = MessageTranslationState(
          languageCode: targetLang,
          translatedText: cached,
        );
      }
      return;
    }
    if (current != null && current.languageCode != targetLang) {
      state.translationStates[key] = MessageTranslationState(
        languageCode: targetLang,
      );
    }
  }

  void _pruneObsoleteTranslationStates(Set<String> activeKeys) {
    if (state.translationStates.isEmpty) return;
    final List<String> obsolete = state.translationStates.keys
        .where((String key) => !activeKeys.contains(key))
        .toList(growable: false);
    for (final String key in obsolete) {
      state.translationStates.remove(key);
    }
  }

  void _enqueueAutoTranslations(List<im.ContactsMessageData> messages) {
    if (!autoTranslateEnabled || messages.isEmpty) return;
    final String targetLang = _resolveTargetLanguage();
    for (final im.ContactsMessageData message in messages) {
      if (message.msgType != im.ContactsMessageType.text) continue;
      if (message.senderUid != null && message.senderUid == selfUid) {
        continue;
      }
      final String key = _messageKey(message);
      final LocalMessage? local = _localMessageIndex[key];
      if (local == null) continue;
      final String? cached = local.translationFor(targetLang);
      if (cached != null && cached.isNotEmpty) continue;
      final MessageTranslationState? current = state.translationStates[key];
      if (current != null) {
        if ((current.loading) && current.languageCode == targetLang) {
          continue;
        }
        if (current.error && current.languageCode == targetLang) {
          continue;
        }
      }
      _enqueueTranslationJob(
        _TranslationJob(
          messageKey: key,
          local: local,
          remote: message,
          languageCode: targetLang,
          manual: false,
        ),
      );
    }
  }

  String _resolveTargetLanguage() {
    final String code = _translationService.currentLanguage.toLowerCase();
    if (_supportedTranslationLanguages.contains(code)) {
      return code;
    }
    return 'en';
  }

  void _enqueueTranslationJob(_TranslationJob job) {
    final String taskKey = _translationTaskKey(
      job.messageKey,
      job.languageCode,
    );
    if (_translationInProgressKeys.contains(taskKey)) {
      return;
    }
    final bool queued = _translationQueue.any(
      (existing) =>
          existing.messageKey == job.messageKey &&
          existing.languageCode == job.languageCode,
    );
    if (queued) {
      if (job.manual) {
        _translationQueue.removeWhere(
          (existing) =>
              existing.messageKey == job.messageKey &&
              existing.languageCode == job.languageCode,
        );
      } else {
        return;
      }
    }
    if (job.manual) {
      _translationQueue.addFirst(job);
    } else {
      _translationQueue.add(job);
    }
    _runTranslationWorker();
  }

  void _runTranslationWorker() {
    if (_translationWorkerRunning) return;
    _translationWorkerRunning = true;
    unawaited(
      _drainTranslationQueue().whenComplete(() {
        _translationWorkerRunning = false;
      }),
    );
  }

  Future<void> _drainTranslationQueue() async {
    while (_translationQueue.isNotEmpty) {
      final _TranslationJob job = _translationQueue.removeFirst();
      final String taskKey = _translationTaskKey(
        job.messageKey,
        job.languageCode,
      );
      if (_translationInProgressKeys.contains(taskKey)) {
        continue;
      }
      _translationInProgressKeys.add(taskKey);
      await _performTranslationJob(job);
      _translationInProgressKeys.remove(taskKey);
    }
  }

  Future<void> _performTranslationJob(_TranslationJob job) async {
    final LocalMessage local = _localMessageIndex[job.messageKey] ?? job.local;
    final im.ContactsMessageData message = job.remote;
    final String languageCode = job.languageCode;
    final String? text = _extractOriginalText(local, message);
    if (text == null || text.trim().isEmpty) {
      state.translationStates[job.messageKey] = MessageTranslationState(
        languageCode: languageCode,
        error: true,
      );
      if (job.manual) {
        feedback.showToast(TranslationKeys.chatTranslateFailed.tr);
      }
      return;
    }
    state.translationStates[job.messageKey] = MessageTranslationState(
      languageCode: languageCode,
      loading: true,
    );
    try {
      final response = await app_req.AppRequest.translate(
        texts: <String>[text],
        targetLang: languageCode,
        msgId: local.msgId?.toString(),
      );
      final String? translated = response.translates.isNotEmpty
          ? response.translates.first
          : null;
      if (translated == null || translated.trim().isEmpty) {
        throw StateError('empty translation');
      }
      final LocalMessage? refreshed = await _imFacade.saveMessageTranslation(
        rowId: local.rowId,
        languageCode: languageCode,
        translation: translated,
      );
      if (refreshed != null) {
        _localMessageIndex[job.messageKey] = refreshed;
      }
      state.translationStates[job.messageKey] = MessageTranslationState(
        languageCode: languageCode,
        translatedText: translated.trim(),
      );
    } catch (error, stack) {
      appLogger.e('翻译消息失败: $error', error, stack);
      state.translationStates[job.messageKey] = MessageTranslationState(
        languageCode: languageCode,
        error: true,
      );
      if (job.manual) {
        feedback.showToast(TranslationKeys.chatTranslateFailed.tr);
      }
    }
  }

  String _translationTaskKey(String messageKey, String languageCode) {
    return '$messageKey|$languageCode';
  }

  String? _extractOriginalText(
    LocalMessage local,
    im.ContactsMessageData remote,
  ) {
    final String? remoteText = remote.content?.textContent?.content;
    if (remoteText != null && remoteText.trim().isNotEmpty) {
      return remoteText;
    }
    final dynamic rawTextContent = local.rawPayload['text_content'];
    if (rawTextContent is Map<String, dynamic>) {
      final Object? value = rawTextContent['content'];
      if (value is String && value.trim().isNotEmpty) {
        return value;
      }
    }
    return null;
  }

  /// 监听消息流，针对对方送礼弹出礼物浮窗。
  void _handleGiftFloats({
    required List<im.ContactsMessageData> messages,
    required Set<String> previousKeys,
  }) {
    final int? self = selfUid;
    if (self == null) return;
    if (!_messageStreamInitialized) {
      // 首次进入时只记录现有礼物消息，避免历史消息弹窗。
      _messageStreamInitialized = true;
      _registerSeenGiftMessages(messages);
      return;
    }
    if (state.loadingMore.value) {
      // 上拉加载历史消息时同样只做记录。
      _registerSeenGiftMessages(messages);
      return;
    }
    for (final im.ContactsMessageData message in messages) {
      if (message.msgType != im.ContactsMessageType.gift) continue;
      final int? msgId = message.msgId;
      if (msgId == null) continue;
      if (_giftMessageIdsSeen.contains(msgId)) continue;
      final String key = _messageKey(message);
      if (previousKeys.contains(key)) continue;
      if (message.senderUid == null || message.senderUid == self) {
        _giftMessageIdsSeen.add(msgId);
        continue;
      }
      final im.GiftMessageContentData? gift = message.content?.giftContent;
      if (gift == null) continue;
      _giftMessageIdsSeen.add(msgId);
      final GiftWallItem giftItem = GiftWallItem(
        giftId: gift.giftId,
        giftNameI18n: gift.giftNameI18N,
        resUrl: gift.giftPic,
        iconUrl: gift.giftPic,
        price: gift.giftPrice,
      );
      final int quantity = gift.num ?? 1;
      _enqueueGiftFloat(giftItem, quantity);
    }
  }

  void _registerSeenGiftMessages(List<im.ContactsMessageData> messages) {
    for (final im.ContactsMessageData message in messages) {
      if (message.msgType != im.ContactsMessageType.gift) continue;
      final int? msgId = message.msgId;
      if (msgId != null) {
        _giftMessageIdsSeen.add(msgId);
      }
    }
  }

  Future<void> _syncMessagesFromRemote({
    required int direction,
    required int referenceMsgId,
    required int size,
  }) async {
    final res = await req.ImRequest.getMessageList(
      direction: direction,
      contactId: _contactId,
      msgId: referenceMsgId,
      size: size,
      peerId: _peerUid,
      from: args.from,
    );
    final List<im.ContactsMessageData> list =
        res.list ?? <im.ContactsMessageData>[];
    if (list.isNotEmpty) {
      await _imFacade.cacheRemoteMessages(
        contactId: _contactKey,
        messages: list,
      );
      final num? remoteContactId = list.first.contactId;
      if (_updateContactId(remoteContactId)) {
        _syncPeerConversationContactId(remoteContactId);
      }
      final Iterable<int> remoteIds = list
          .map((im.ContactsMessageData e) => e.msgId)
          .whereType<int>()
          .where((int id) => id > 0);
      if (remoteIds.isNotEmpty) {
        final int minId = remoteIds.reduce(math.min);
        if (_oldestRemoteMsgId == null || minId < _oldestRemoteMsgId!) {
          _oldestRemoteMsgId = minId;
        }
      }
    }
    _hasMoreRemote = (res.hasMore ?? 0) == 1;
    state.hasMore.value = _hasMoreRemote;
  }

  /// 生成消息唯一键，用于去重比较。
  String _messageKey(im.ContactsMessageData data) {
    return ChatImageRegistry.buildMessageKey(data);
  }

  /// 图片上传占位方法，后续接入上传服务可统一修改。
  Future<String> _prepareImageUrl(XFile file, {Uint8List? fileBytes}) async {
    final Uint8List bytes = fileBytes ?? await file.readAsBytes();
    final String fileName = (file.name.isNotEmpty)
        ? file.name
        : file.path.split(RegExp(r'[\\/]')).last;
    final UploadImageResponseData? response = await upload_req
        .UploadRequest.uploadImage(bytes: bytes, fileName: fileName);
    if (response == null) {
      throw ServerException(message: TranslationKeys.requestFailed.tr);
    }
    final String? url = upload_req.UploadRequest.resolveUrl(response);
    if (url == null || url.isEmpty) {
      throw ServerException(message: TranslationKeys.requestFailed.tr);
    }
    return url;
  }

  /// 页面展示后清零会话未读数，不阻塞主流程。
  Future<void> _clearConversationUnread() async {
    if ((_contactId ?? 0) > 0) {
      try {
        await _imService.clearConversationUnread(_contactId!);
      } catch (e, s) {
        appLogger.w('清空未读失败: $e', e, s);
      }
    } else {
      unawaited(_imFacade.markConversationRead(_contactKey));
    }
  }

  /// 查询关系对话信息
  Future<void> _loadConversationInfoIfNeeded() async {
    try {
      final req.PeerConversationInfo response = await req
          .ImRequest.fetchPeerConversationInfo(uid: selfUid!, peerId: _peerUid);
      state.peerConversationInfo.value = response;
      _updateContactId(response.contactId);
      _maybeLoadQuickMessages();
    } catch (e, s) {
      appLogger.w('查询会话信息失败: $e', e, s);
    }
  }

  void _maybeLoadQuickMessages() {
    final info = state.peerConversationInfo.value;
    if (info?.isOfficial == true) {
      state.quickMessages.clear();
      return;
    }
    if (_quickMessagesRequested) return;
    _quickMessagesRequested = true;
    unawaited(_loadQuickMessages());
  }

  Future<void> _loadQuickMessages() async {
    if (state.quickMessages.isNotEmpty) return;
    state.quickMessagesLoading.value = true;
    try {
      final im.GetQuickMessageResponseData response =
          await req.ImRequest.getQuickMessage(peerUid: _peerUid, pageType: 1);
      final List<String> messages = _resolveQuickMessages(response);
      state.quickMessages.assignAll(messages);
    } catch (e, s) {
      appLogger.w('加载快捷语失败: $e', e, s);
    } finally {
      state.quickMessagesLoading.value = false;
    }
  }

  List<String> _resolveQuickMessages(im.GetQuickMessageResponseData data) {
    return data.showLang;
  }

  Future<void> _loadPeerProfile() async {
    if (_peerProfileRequested) return;
    if (_peerUid <= 0) return;
    _peerProfileRequested = true;
    state.peerInfoLoading.value = true;
    try {
      final um.UserInfo info = await user_req.UserRequest.getUserInfo(_peerUid);
      state.peerUser.value = info;
      final LocalConversation? existing = _findLocalConversation();
      final int peerUid = info.uid.toInt();
      final String? nextName = _pickNonEmpty(info.nick);
      final String? nextAvatar = _pickNonEmpty(info.portrait);
      final bool? nextOfficial =
          existing == null || existing.isOfficial != info.isOfficial
          ? info.isOfficial
          : null;
      final bool nameChanged =
          nextName != null &&
          (existing == null || existing.peerName != nextName);
      final bool avatarChanged =
          nextAvatar != null &&
          (existing == null || existing.peerAvatar != nextAvatar);
      final bool shouldUpdate =
          (existing == null || existing.peerUid != peerUid) ||
          nameChanged ||
          avatarChanged ||
          nextOfficial != null;

      if (shouldUpdate) {
        await _imFacade.updatePeerProfile(
          contactId: _contactKey,
          peerUid: peerUid,
          peerName: nextName,
          peerAvatar: nextAvatar,
          isOfficial: nextOfficial,
        );
      }

      final req.PeerConversationInfo? currentInfo =
          state.peerConversationInfo.value;
      if (currentInfo != null &&
          (currentInfo.isOfficial ?? false) != info.isOfficial) {
        state.peerConversationInfo.value = req.PeerConversationInfo(
          contactId: currentInfo.contactId,
          lastReadMsgId: currentInfo.lastReadMsgId,
          isOfficial: info.isOfficial,
        );
      }
    } catch (e, s) {
      appLogger.w('加载聊天对象资料失败: $e', e, s);
    } finally {
      state.peerInfoLoading.value = false;
    }
  }

  Future<void> _loadPeerAlbums() async {
    if (_peerAlbumRequested) return;
    if (_peerUid <= 0) return;
    _peerAlbumRequested = true;
    state.albumLoading.value = true;
    try {
      final um.GetAlbumListResponseData response =
          await album_req.AlbumRequest.getAlbum(getUid: _peerUid);
      final List<um.UserAlbum> approved = response.albums
          .where((um.UserAlbum album) => album.state == 1)
          .toList();
      state.peerAlbums.assignAll(approved.take(6));
    } catch (e, s) {
      appLogger.w('加载相册失败: $e', e, s);
    } finally {
      state.albumLoading.value = false;
    }
  }

  LocalConversation? _findLocalConversation() {
    for (final LocalConversation item in _imFacade.conversations) {
      if (item.contactId == _contactKey) {
        return item;
      }
    }
    return null;
  }

  /// 缓存服务器返回的会话 ID。
  bool _updateContactId(num? value) {
    if (value == null || value <= 0) {
      return false;
    }
    if (_contactId == value) {
      return false;
    }
    _contactId = value;
    return true;
  }

  void _syncPeerConversationContactId(num? value) {
    if (value == null) return;
    final req.PeerConversationInfo? info = state.peerConversationInfo.value;
    if (info == null) return;
    final int resolved = value.toInt();
    if ((info.contactId ?? 0) == resolved) {
      return;
    }
    state.peerConversationInfo.value = req.PeerConversationInfo(
      contactId: resolved,
      lastReadMsgId: info.lastReadMsgId,
      isOfficial: info.isOfficial,
    );
  }

  void _handleInsufficientBalance() {
    appLogger.w('余额不足，后续接入支付弹窗');
  }

  /// 带动画滚动到列表底部，适配 keyboard 动画。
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

  /// 监听音频播放器状态，播放结束后复位 UI。
  void _listenAudioPlayer() {
    _audioPlayer.playerStateStream.listen((PlayerState state) {
      if (state.processingState == ProcessingState.completed ||
          state.processingState == ProcessingState.idle) {
        this.state.playingMessageId.value = null;
        this.state.playingMessageKey.value = null;
        this.state.playingMessageUrl.value = null;
      }
    });
  }

  String? _pickNonEmpty(String? value) {
    if (value == null) return null;
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// 对外暴露的消息键值，用于界面上做唯一标识。
  @override
  String messageKey(im.ContactsMessageData message) => _messageKey(message);

  /// 检查并申请所需权限，失败时统一弹 Toast。
  Future<bool> _ensureUsages(
    List<PermissionUsage> usages, {
    String? failureMessage,
  }) async {
    final bool granted = await PermissionManager.ensureUsages(usages: usages);
    if (granted) return true;

    feedback.showToast(
      failureMessage ?? TranslationKeys.permissionDialogMessage.tr,
    );
    return false;
  }

  void _showClearChatConfirmDialog() {
    AppConfirmDialog.show(
      message: TranslationKeys.chatClearConfirmMessage.tr,
      confirmText: TranslationKeys.chatClearConfirmButton.tr,
      closeText: TranslationKeys.chatClearCloseButton.tr,
      onConfirm: () => unawaited(_clearConversationMessages()),
    );
  }

  /// 调用接口清空当前会话消息，并同步本地会话列表。
  Future<void> _clearConversationMessages() async {
    try {
      feedback.showLoading();
      if ((_contactId ?? 0) > 0) {
        await req.ImRequest.clearConversationMessage(contactId: _contactId!);
      }
      await _imFacade.clearLocalMessages(_contactKey);
      state.messages.clear();
      state.messageStatuses.clear();
      state.hasMore.value = false;
      state.loadingMore.value = false;
      _oldestRemoteMsgId = null;
      _imageRegistry.syncMessages(state.messages);
      feedback.showToast(TranslationKeys.commonClearChat.tr);
    } catch (e, s) {
      appLogger.e('清空聊天记录失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      feedback.dismissLoading();
    }
  }
}

class _TranslationJob {
  const _TranslationJob({
    required this.messageKey,
    required this.local,
    required this.remote,
    required this.languageCode,
    required this.manual,
  });

  final String messageKey;
  final LocalMessage local;
  final im.ContactsMessageData remote;
  final String languageCode;
  final bool manual;
}
