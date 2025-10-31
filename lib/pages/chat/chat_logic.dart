import 'dart:async';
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
import '../../core/http/request/im.dart' as req;
import '../../core/http/request/album.dart' as album_req;
import '../../core/http/request/gift.dart' as gift_req;
import '../../core/http/request/user.dart' as user_req;
import '../../core/http/request/upload.dart' as upload_req;
import '../../core/logger/app_logger.dart';
import '../../core/permissions/permission_manager.dart';
import '../../data/models/gift_models.dart';
import '../../data/models/im_models.dart' as im;
import '../../data/models/user_models.dart' as um;
import '../../data/models/upload_models.dart';
import '../../features/gift_wall/gift_wall_controller.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/im_service.dart';
import '../../services/user_service.dart';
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
import '../../widgets/gift_selection_sheet.dart';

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
      'peer_${arguments.peerUid}';

  ChatLogic(
    this.args, {
    ChatFeedbackService? feedbackService,
    ImService? imService,
    UserService? userService,
    ChatUserProvider? userProvider,
    ChatVoiceRecorder? voiceRecorder,
  }) : _contactId = args.contactId,
       feedback = feedbackService ?? const SmartDialogFeedbackService(),
       _voiceRecorder =
           voiceRecorder ?? VoiceRecorderController(FlutterSoundRecorder()),
       _imageRegistry = ChatImageRegistry(
         contactId: (args.contactId ?? -args.peerUid.toInt()).toInt(),
       ),
       _imService = imService ?? ImService.to,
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
  final ChatUserProvider _userProvider;
  final KeyboardVisibilityController _keyboardVisibilityController =
      KeyboardVisibilityController();
  StreamSubscription<bool>? _keyboardSubscription;

  int _localSequence = -1;
  bool _initialFetched = false;
  int? _oldestMsgId;
  bool _quickMessagesRequested = false;
  bool _peerProfileRequested = false;
  bool _peerAlbumRequested = false;
  late final List<ChatQuickAction> quickActions = _buildQuickActions();
  final Set<String> _runningActions = <String>{};
  static const int _maxGiftFloatCount = kChatGiftFloatMaxCount;
  static const Duration _giftFloatDisplayDuration =
      kChatGiftFloatDisplayDuration;
  final Map<String, Timer> _giftFloatTimers = <String, Timer>{};
  final Map<String, Timer> _giftFloatClosingTimers = <String, Timer>{};
  static const String _recordingDialogTag = 'chat-recording-dialog';
  bool _recordingDialogVisible = false;
  Worker? _recordingStateWorker;

  int? get selfUid => _userProvider.uid;
  String get selfAvatar => _userProvider.portrait ?? '';
  String get selfDisplayName => _userProvider.nick ?? '';
  String get effectiveSelfAvatar =>
      selfAvatar.isNotEmpty ? selfAvatar : _userProvider.portrait ?? '';
  num? get contactId => _contactId;
  int get _peerUid => args.peerUid.toInt();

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
            final String tag = ChatLogic.buildTag(args);
            final GiftWallController giftController =
                Get.find<GiftWallController>(tag: tag);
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
    feedback.showLoading();
    bool loadingDismissed = false;
    bool sheetClosed = false;
    void dismissLoading() {
      if (loadingDismissed) return;
      loadingDismissed = true;
      feedback.dismissLoading();
    }

    void closeGiftSheet() {
      if (sheetClosed) return;
      sheetClosed = true;
      GiftSelectionSheet.close();
    }
    try {
      await gift_req.GiftRequest.payGiftOrder(
        giftId: giftId,
        num: quantity,
        receiverUids: <int>[_peerUid],
        fromType: GiftFromType.socialIm,
        contactId: _contactId,
      );
      dismissLoading();
      closeGiftSheet();
      await UserService.to.refreshWalletInfo();
      feedback.showToast(TranslationKeys.giftSendButton.tr);
      _enqueueGiftFloat(gift, quantity);
      if (_contactId == null) {
        unawaited(_loadConversationInfoIfNeeded());
      }
    } on ServerException catch (error) {
      dismissLoading();
      appLogger.e('发送礼物失败: $error', error, null);
      if (error.statusCode == 20000) {
        // TODO: 余额不足，打开金币商店弹窗
      } else {
        feedback.showToast(error.message);
      }
    } catch (error, stack) {
      dismissLoading();
      appLogger.e('发送礼物失败: $error', error, stack);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      dismissLoading();
      closeGiftSheet();
    }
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
    final int index = state.giftFloatBubbles
        .indexWhere((ChatGiftFloatData item) => item.id == id);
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
    final WidgetsBinding? binding = WidgetsBinding.instance;
    if (binding != null) {
      binding.addPostFrameCallback((Duration _) {
        if (isClosed) return;
        _setGiftFloatVisibility(id, true);
      });
      return;
    }
    Future.microtask(() {
      if (isClosed) return;
      _setGiftFloatVisibility(id, true);
    });
  }

  void _setGiftFloatVisibility(String id, bool visible) {
    final int index = state.giftFloatBubbles
        .indexWhere((ChatGiftFloatData item) => item.id == id);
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
    textFocusNode.addListener(_handleTextFocusChange);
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
    _recordingStateWorker =
        ever<bool>(state.recording, _handleRecordingStatusChanged);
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
    textController.dispose();
    textFocusNode.dispose();
    scrollController.dispose();
    unawaited(_voiceRecorder.dispose());
    _audioPlayer.dispose();
    GiftSelectionSheet.close();
    _cancelAllGiftFloatTimers();
    _recordingStateWorker?.dispose();
    _hideRecordingDialog();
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
      final res = await req.ImRequest.getMessageList(
        direction: 1,
        contactId: _contactId,
        msgId: 0,
        size: 30,
        peerId: _peerUid,
        from: args.from,
      );

      final list = res.list ?? <im.ContactsMessageData>[];
      _mergeMessages(list, reset: true);
      state.hasMore.value = (res.hasMore ?? 0) == 1;
      _oldestMsgId = state.messages.isNotEmpty
          ? state.messages.first.msgId
          : null;
    } catch (e, s) {
      appLogger.e('加载聊天记录失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
      state.hasMore.value = false;
    } finally {
      state.initialLoading.value = false;
      if (state.messages.isNotEmpty) {
        _scrollToBottom();
      }
    }
  }

  @override
  /// 拉取更早的历史消息，追加到队列前部。
  Future<void> loadMore() async {
    if (!state.hasMore.value || state.loadingMore.value) return;
    final int? msgId = _oldestMsgId;
    if (msgId == null || msgId <= 0) return;

    state.loadingMore.value = true;
    try {
      final res = await req.ImRequest.getMessageList(
        direction: 0,
        contactId: _contactId,
        msgId: msgId,
        size: 20,
        peerId: _peerUid,
        from: args.from,
      );
      final list = res.list ?? <im.ContactsMessageData>[];
      _mergeMessages(list, prepend: true);
      state.hasMore.value = (res.hasMore ?? 0) == 1;
      _oldestMsgId = state.messages.isNotEmpty
          ? state.messages.first.msgId
          : msgId;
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
      maskColor: Colors.transparent,
      clickMaskDismiss: false,
      backDismiss: false,
      keepSingle: true,
      builder: (_) => _ChatRecordingDialog(state: state),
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
      await _sendMessage(
        type: im.ContactsMessageType.audio,
        content: payload,
        localAttachment: _ChatLocalAttachment(
          localPath: result.path,
          duration: result.duration,
        ),
      );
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

  /// 发送消息的通用管道，负责本地回显、失败回滚。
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
      final im.ContactsMessageData remote = await _sendMessageToServer(
        type: type,
        content: content,
      );
      final bool contactUpdated = _updateContactId(remote.contactId);
      if (contactUpdated) {
        _syncPeerConversationContactId(remote.contactId);
      }
      _replaceLocalMessage(local, remote);
      _updateConversation(remote);
      unawaited(UserService.to.refreshWalletInfo());
    } catch (error, stack) {
      appLogger.e('发送消息失败: $error', error, stack);
      final AppException exception = error is AppException
          ? error
          : ExceptionHandler.handleError(error);
      feedback.showToast(exception.message);
      if (exception is ServerException && exception.statusCode == 20000) {
        _handleInsufficientBalance();
      }
      _removeLocalMessage(local);
    } finally {
      state.sending.value = false;
    }
  }

  Future<im.ContactsMessageData> _sendMessageToServer({
    required im.ContactsMessageType type,
    required Map<String, dynamic> content,
  }) {
    final bool isOfficial =
        state.peerConversationInfo.value?.isOfficial ?? false;
    if (isOfficial) {
      return req.ImRequest.sendPeerMessage(
        contactId: _contactId,
        content: content,
        msgType: type,
        receiverUid: _peerUid,
        from: args.from,
      );
    }
    return req.ImRequest.send1v1PeerMessage(
      contactId: _contactId,
      content: content,
      msgType: type.value,
      receiverUid: _peerUid,
      from: args.from.value,
    );
  }

  /// 构建本地临时消息，用于发送前回显与撤回。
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
        final int durationSeconds = attachment.duration == null
            ? 0
            : math.max(1, (attachment.duration!.inMilliseconds / 1000).ceil());
        mergedContent['audio_content'] = <String, dynamic>{
          'url': attachment.localPath,
          'duration': durationSeconds,
        };
      }
    }

    final im.ContactsMessageContentData contentData =
        im.ContactsMessageContentData.fromJson(mergedContent);
    final int nowMs = DateTime.now().millisecondsSinceEpoch;

    return im.ContactsMessageData(
      contactId: _contactId,
      senderUid: selfUid,
      receiverUid: _peerUid,
      msgId: _localSequence--,
      msgType: type,
      createTimeMs: nowMs,
      updateTimeMs: nowMs,
      content: contentData,
      sendUser: im.ContactsSendUserData(
        uid: selfUid,
        nick: selfDisplayName,
        portrait: selfAvatar,
      ),
    );
  }

  /// 服务端返回成功后，用真实消息替换本地占位。
  void _replaceLocalMessage(
    im.ContactsMessageData local,
    im.ContactsMessageData remote,
  ) {
    final String localKey = _messageKey(local);
    final bool wasPlaying =
        state.playingMessageKey.value != null &&
        state.playingMessageKey.value == localKey;
    final List<im.ContactsMessageData> candidates = <im.ContactsMessageData>[
      for (final message in state.messages)
        if (_messageKey(message) != localKey) message,
      remote,
    ];
    _applyMessages(candidates);
    if (wasPlaying) {
      state.playingMessageKey.value = _messageKey(remote);
      state.playingMessageId.value = remote.msgId;
      state.playingMessageUrl.value =
          remote.content?.audioContent?.url ?? state.playingMessageUrl.value;
    }
  }

  /// 发送失败时移除本地占位，并回滚会话列表。
  void _removeLocalMessage(im.ContactsMessageData local) {
    final String localKey = _messageKey(local);
    state.messages.removeWhere((m) => _messageKey(m) == localKey);
    if (state.playingMessageKey.value == localKey) {
      state.playingMessageKey.value = null;
      state.playingMessageId.value = null;
      state.playingMessageUrl.value = null;
    }
    _syncConversationFromMessages();
  }

  /// 合并新消息列表，支持重置、前插等模式。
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

  /// 排序去重后更新状态，并同步图片索引。
  void _applyMessages(List<im.ContactsMessageData> candidates) {
    final List<im.ContactsMessageData> sorted = _sortAndDeduplicate(candidates);
    state.messages.assignAll(sorted);
    _imageRegistry.syncMessages(sorted);
  }

  /// 依据时间戳对消息排序并去重，兼容本地负 msgId。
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

  /// 消息时间比较函数，缺省时视为 0。
  int _messageComparator(im.ContactsMessageData a, im.ContactsMessageData b) {
    final int aTime = a.createTimeMs ?? a.createTime ?? 0;
    final int bTime = b.createTimeMs ?? b.createTime ?? 0;
    return aTime.compareTo(bTime);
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
    if ((_contactId ?? 0) <= 0) return;
    try {
      await _imService.clearConversationUnread(_contactId!);
    } catch (e, s) {
      appLogger.w('清空未读失败: $e', e, s);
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

  /// 更新会话列表（例如消息摘要、未读数），保持与聊天页同步。
  void _updateConversation(im.ContactsMessageData message) {
    final int? resolved = (_contactId ?? message.contactId)?.toInt();
    if (resolved == null || resolved <= 0) {
      return;
    }
    _imService.upsertConversationWithMessage(
      contactId: resolved,
      peerUid: _peerUid,
      peerName: args.peerName,
      peerAvatar: args.peerAvatar,
      message: message,
    );
  }

  /// 用最新一条消息刷新会话列表，通常在删除或替换后调用。
  void _syncConversationFromMessages() {
    if (state.messages.isEmpty) return;
    _updateConversation(state.messages.last);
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

  /// 调用接口清空当前会话消息，并同步本地会话列表。
  Future<void> _clearConversationMessages() async {
    if ((_contactId ?? 0) <= 0) return;
    try {
      await req.ImRequest.clearConversationMessage(contactId: _contactId!);
      state.messages.clear();
      state.hasMore.value = false;
      state.loadingMore.value = false;
      _oldestMsgId = null;

      final int index = _imService.conversations.indexWhere(
        (e) => e.contactId == _contactId,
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

      _imageRegistry.syncMessages(state.messages);
      feedback.showToast(TranslationKeys.commonClearChat.tr);
    } catch (e, s) {
      appLogger.e('清空聊天记录失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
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

class _ChatRecordingDialog extends StatelessWidget {
  const _ChatRecordingDialog({required this.state});

  final ChatState state;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: true,
      child: Obx(() {
        final bool cancelHint = state.recordingCancelHint.value;
        final int durationMs = state.recordingDurationMs.value;
        final Gradient gradient = cancelHint
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  Color(0xFFFB9798),
                  Color(0xFFFE6E6E),
                ],
              )
            : const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  Color(0xFFB4B6C3),
                  Color(0xFF8F8E9C),
                ],
              );
        final String durationText = _formatDuration(durationMs);

        return Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(16.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 8.h,
              children: [
                Text(
                  durationText,
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
                Text(
                  TranslationKeys.chatRecordSlideUpHint.tr,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  String _formatDuration(int milliseconds) {
    if (milliseconds <= 0) {
      return '0:00';
    }
    final int totalSeconds = (milliseconds / 1000).floor();
    final int minutes = totalSeconds ~/ 60;
    final int seconds = totalSeconds % 60;
    final String minutesPart = minutes.toString();
    final String secondsPart = seconds.toString().padLeft(2, '0');
    return '$minutesPart:$secondsPart';
  }
}
