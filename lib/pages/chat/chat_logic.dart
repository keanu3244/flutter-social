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
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../core/error/app_exceptions.dart';
import '../../core/http/request/im.dart' as req;
import '../../core/http/request/gift.dart' as gift_req;
import 'package:dio/dio.dart';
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
import '../../data/repository/user_profile_repository.dart';
import 'models/chat_message_view_model.dart';
import 'models/chat_message_bundle.dart';
import '../user_profile/user_profile_route.dart';
import 'chat_arguments.dart';
import 'chat_feedback_service.dart';
import 'chat_image_registry.dart';
import 'chat_participant.dart';
import 'chat_quick_action.dart';
import 'chat_state.dart';
import 'controllers/chat_gift_float_controller.dart';
import 'controllers/chat_translation_manager.dart';
import 'chat_voice_recorder_controller.dart';
import 'chat_gift_float_constants.dart';
import 'widgets/chat_history_view.dart';
import 'widgets/chat_recording_dialog.dart';
import '../../widgets/gift_selection_sheet.dart';
import '../../widgets/app_confirm_dialog.dart';
import '../../widgets/coin_store_bottom_sheet.dart';
import '../../constants/recharge_from.dart';
import '../../constants/h5_web_link.dart';
import '../h5_web/h5_web_arguments.dart';
import '../../features/call/service/call_service.dart';
import '../../data/models/link_models.dart' as link_models;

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
       _imFacade = imFacade,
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
  final ImFacade? _imFacade;
  ImFacade get _resolvedImFacade => _imFacade ?? ImFacade.to;
  final ChatUserProvider _userProvider;
  final KeyboardVisibilityController _keyboardVisibilityController =
      KeyboardVisibilityController();
  StreamSubscription<bool>? _keyboardSubscription;
  StreamSubscription<List<LocalMessage>>? _messageSubscription;
  final AppConfigService _appConfigService = AppConfigService.to;
  final TranslationService _translationService = TranslationService.to;
  late final ChatTranslationManager _translationManager =
      ChatTranslationManager(
        imFacade: _resolvedImFacade,
        appConfigService: _appConfigService,
        translationService: _translationService,
        states: state.translationStates,
        onManualFailure: () =>
            feedback.showToast(TranslationKeys.chatTranslateFailed.tr),
      );
  late final ChatGiftFloatController _giftFloatController =
      ChatGiftFloatController(
        state: state,
        maxBubbleCount: _maxGiftFloatCount,
        displayDuration: _giftFloatDisplayDuration,
        exitDuration: kChatGiftFloatExitDuration,
      );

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
  static const String _videoCallActionKey = 'video-call';
  static const int _maxGiftFloatCount = kChatGiftFloatMaxCount;
  static const Duration _giftFloatDisplayDuration =
      kChatGiftFloatDisplayDuration;
  static const String _recordingDialogTag = 'chat-recording-dialog';
  bool _recordingDialogVisible = false;
  Worker? _recordingStateWorker;
  Worker? _autoTranslateWorker;
  final UserProfileRepository _profileRepository = UserProfileRepository();
  CancelToken? _peerProfileCancelToken;
  CancelToken? _peerAlbumCancelToken;

  /// 订阅策略：仅监听最近窗口（tail），更早历史按需拉取后放入内存 head。
  /// 这样能明显降低 DB→VM→UI 的重建成本，并保持上拉加载体验。
  static const int _recentWindow = 200;

  /// 内存中的更早历史消息（升序），与 tail 组合渲染。
  final List<LocalMessage> _olderHeadLocals = <LocalMessage>[];

  /// 本会话已上报“可见”的消息键，去重用。
  final Set<String> _reportedVisibleKeys = <String>{};

  /// 同帧聚合可见上报的缓冲区。
  final Set<String> _visibleBuffer = <String>{};

  /// 是否已安排本帧 flush 可见上报。
  bool _visibleFlushScheduled = false;

  int? get selfUid => _userProvider.uid;
  String get selfAvatar => _userProvider.portrait ?? '';
  String get selfDisplayName => _userProvider.nick ?? '';
  String get effectiveSelfAvatar =>
      selfAvatar.isNotEmpty ? selfAvatar : _userProvider.portrait ?? '';
  num? get contactId => _contactId;
  int get _peerUid => args.peerUid.toInt();
  @override
  bool get autoTranslateEnabled => state.autoTranslateEnabled.value;

  @override
  void reportVisibleKeys(List<String> keys) {
    if (keys.isEmpty) return;
    for (final k in keys) {
      if (!_reportedVisibleKeys.contains(k)) {
        _visibleBuffer.add(k);
      }
    }
    if (_visibleFlushScheduled) return;
    _visibleFlushScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _visibleFlushScheduled = false;
      if (_visibleBuffer.isEmpty) return;
      final List<String> fresh = _visibleBuffer
          .where((k) => !_reportedVisibleKeys.contains(k))
          .toList(growable: false);
      _visibleBuffer.clear();
      if (fresh.isEmpty) return;
      _reportedVisibleKeys.addAll(fresh);
      _translationManager.markVisible(fresh);
    });
  }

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
    await _translationManager.translateOnDemand(key);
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
        // 权限由 CallService.callUser 内部统一处理
        concurrencyKey: _videoCallActionKey,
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
    _giftFloatController.enqueueLocalGift(
      gift: resolvedGift,
      quantity: quantity,
      senderName: _resolveGiftSenderName(),
      senderAvatar: effectiveSelfAvatar,
    );
    if (_contactId == null) {
      unawaited(_loadConversationInfoIfNeeded());
    }
    await UserService.to.refreshWalletInfo();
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

  ChatQuickActionIconBuilder _assetIconBuilder(AssetGenImage image) {
    return (BuildContext context, bool enabled) => image.image(
      width: 28.w,
      height: 28.w,
      // color: enabled ? null : const Color(0xFFB3B3B3),
      matchTextDirection: true,
    );
  }

  Future<void> _onTapCallAction() async {
    // 输入区快捷按钮触发，来源标记为 IM 聊天
    await _callUserWithSource(link_models.CallFrom.imChat);
  }

  /// 点击聊天消息中的视频通话提示时触发
  @override
  Future<void> onVideoChatMessageTap() async {
    if (_runningActions.contains(_videoCallActionKey)) return;
    _runningActions.add(_videoCallActionKey);
    try {
      // 消息气泡触发，来源标记为“聊天通话记录”
      await _callUserWithSource(link_models.CallFrom.imCallRecord);
    } finally {
      _runningActions.remove(_videoCallActionKey);
    }
  }

  Future<void> _callUserWithSource(link_models.CallFrom source) async {
    final int peerUid = _peerUid;
    try {
      await CallService.to.callUser(
        peerUid: peerUid,
        source: source,
      );
    } catch (e, s) {
      appLogger.e('发起通话失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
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
        maxWidth: 1920,
        maxHeight: 1920,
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
        // 查看对方资料
        openPeerProfile();
        break;
      case 1:
        // 举报：跳转到 H5 举报页，与资料页入口行为保持一致
        final Uri reportUri = H5WebLink.report.toUri();
        AppRoute.h5web.toNamed(
          arguments: H5WebArguments(
            url: reportUri.toString(),
            isAppendedOriginalParams: true,
          ),
          preventDuplicates: false,
        );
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
    _bindAutoTranslateSetting();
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
    _giftFloatController.dispose(clearBubbles: true);
    _recordingStateWorker?.dispose();
    _autoTranslateWorker?.dispose();
    _translationManager.dispose();
    _hideRecordingDialog();
    GiftWallCoordinator.dispose(_giftControllerTag);
    try {
      _peerProfileCancelToken?.cancel('dispose');
    } catch (_) {}
    // 异步清理过期媒体缓存（不阻塞页面退出）
    unawaited(cleanOldMediaCache());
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
        maxWidth: 1920,
        maxHeight: 1920,
      );
      if (file == null) return;
      await sendImageMessage(file);
    } catch (e, s) {
      appLogger.e('选择图片失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 解析图片尺寸后，立即插入本地数据库并后台上传发送（优化版）。
  Future<void> sendImageMessage(XFile file) async {
    try {
      // 1. 读取图片信息
      final Uint8List bytes = await file.readAsBytes();
      final ui.Image decoded = await decodeImageFromList(bytes);

      // 2. 复制图片到应用文档目录
      final String localPath = await _copyImageToDocuments(file, bytes);

      // 3. 立即插入本地数据库（UI 立即显示本地图片）
      final LocalMessage pending = await _resolvedImFacade.insertLocalImageMessage(
        contactId: _contactKey,
        peerUid: _peerUid,
        localPath: localPath,
        width: decoded.width,
        height: decoded.height,
        peerName: _pickNonEmpty(state.peerUser.value?.nick) ?? args.peerName,
        peerAvatar: _pickNonEmpty(state.peerUser.value?.portrait) ?? args.peerAvatar,
        isOfficial: state.peerConversationInfo.value?.isOfficial ?? false,
      );

      // 4. 后台执行上传和发送（不阻塞 UI）
      unawaited(_uploadAndSendImage(pending, bytes));
      _scrollToBottom();
    } catch (e, s) {
      appLogger.e('发送图片失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 复制图片到应用文档目录，确保文件持久化。
  Future<String> _copyImageToDocuments(XFile file, Uint8List bytes) async {
    final Directory dir = await getApplicationDocumentsDirectory();
    final Directory chatImagesDir = Directory('${dir.path}/chat_images');
    if (!chatImagesDir.existsSync()) {
      chatImagesDir.createSync(recursive: true);
    }

    final String fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(file.path)}';
    final String targetPath = '${chatImagesDir.path}/$fileName';
    await File(targetPath).writeAsBytes(bytes);

    return targetPath;
  }

  /// 清理超过指定天数的媒体缓存（图片和音频）。
  /// 建议在聊天页面退出时调用，异步执行不阻塞 UI。
  static Future<void> cleanOldMediaCache({int days = 7}) async {
    try {
      final Directory dir = await getApplicationDocumentsDirectory();
      final DateTime threshold = DateTime.now().subtract(Duration(days: days));

      // 清理图片缓存
      final Directory chatImagesDir = Directory('${dir.path}/chat_images');
      if (chatImagesDir.existsSync()) {
        await _cleanDirectory(chatImagesDir, threshold);
      }

      // 清理音频缓存
      final Directory chatAudiosDir = Directory('${dir.path}/chat_audios');
      if (chatAudiosDir.existsSync()) {
        await _cleanDirectory(chatAudiosDir, threshold);
      }
    } catch (e, s) {
      appLogger.w('清理媒体缓存失败: $e', e, s);
    }
  }

  static Future<void> _cleanDirectory(Directory dir, DateTime threshold) async {
    await for (final FileSystemEntity entity in dir.list()) {
      if (entity is File) {
        final FileStat stat = await entity.stat();
        if (stat.modified.isBefore(threshold)) {
          await entity.delete();
        }
      }
    }
  }

  /// 复制音频到应用文档目录，确保文件持久化。
  Future<String> _copyAudioToDocuments(String sourcePath) async {
    final Directory dir = await getApplicationDocumentsDirectory();
    final Directory chatAudiosDir = Directory('${dir.path}/chat_audios');
    if (!chatAudiosDir.existsSync()) {
      chatAudiosDir.createSync(recursive: true);
    }

    final String fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(sourcePath)}';
    final String targetPath = '${chatAudiosDir.path}/$fileName';
    await File(sourcePath).copy(targetPath);

    // 删除临时文件
    try {
      await File(sourcePath).delete();
    } catch (_) {}

    return targetPath;
  }

  /// 后台上传图片并发送消息。
  Future<void> _uploadAndSendImage(LocalMessage pending, Uint8List bytes) async {
    try {
      // 上传图片
      final String url = await _uploadImageBytes(bytes, pending.attachmentLocalPath!);

      // 更新远程 URL
      await _resolvedImFacade.updateImageMessageUrl(pending.rowId, url);

      // 发送消息
      await _resolvedImFacade.sendExistingImageMessage(
        rowId: pending.rowId,
        contactId: _contactKey,
        remoteContactId: _contactId,
        peerUid: _peerUid,
        isOfficial: state.peerConversationInfo.value?.isOfficial ?? false,
        from: args.from,
        peerName: _pickNonEmpty(state.peerUser.value?.nick) ?? args.peerName,
        peerAvatar: _pickNonEmpty(state.peerUser.value?.portrait) ?? args.peerAvatar,
      );
      unawaited(UserService.to.refreshWalletInfo());
    } catch (e, s) {
      appLogger.e('上传发送图片失败: $e', e, s);
      // 显式将消息状态更新为 failed，确保用户可以重试
      // (sendExistingImageMessage 内部已处理其自身异常，但上传或 URL 更新失败时需要在此处理)
      try {
        await _resolvedImFacade.updateMessageStatus(
          pending.rowId,
          MessageStatus.failed,
        );
      } catch (_) {
        // 忽略状态更新失败，避免掩盖原始错误
      }
    }
  }

  /// 上传图片字节数据，返回远程 URL。
  Future<String> _uploadImageBytes(Uint8List bytes, String localPath) async {
    final String fileName = localPath.split(RegExp(r'[\\/]')).last;
    final UploadImageResponseData? response = await upload_req.UploadRequest
        .uploadImage(bytes: bytes, fileName: fileName);

    if (response == null) {
      throw ServerException(message: TranslationKeys.requestFailed.tr);
    }

    final String? url = upload_req.UploadRequest.resolveUrl(response);
    if (url == null || url.isEmpty) {
      throw ServerException(message: TranslationKeys.requestFailed.tr);
    }
    return url;
  }

  /// 后台上传音频并发送消息。
  Future<void> _uploadAndSendAudio(LocalMessage pending, Uint8List bytes) async {
    try {
      // 上传音频
      final String fileName = path.basename(pending.attachmentLocalPath!);
      final UploadImageResponseData response =
          await upload_req.UploadRequest.uploadMedia(
            bytes: bytes,
            fileName: fileName.isEmpty ? 'audio.aac' : fileName,
            mimeType: 'audio/aac',
          );
      final String? url = upload_req.UploadRequest.resolveUrl(response);
      if (url == null || url.isEmpty) {
        throw ServerException(message: TranslationKeys.requestFailed.tr);
      }

      // 更新远程 URL
      await _resolvedImFacade.updateAudioMessageUrl(pending.rowId, url);

      // 发送消息
      await _resolvedImFacade.sendExistingAudioMessage(
        rowId: pending.rowId,
        contactId: _contactKey,
        remoteContactId: _contactId,
        peerUid: _peerUid,
        isOfficial: state.peerConversationInfo.value?.isOfficial ?? false,
        from: args.from,
        peerName: _pickNonEmpty(state.peerUser.value?.nick) ?? args.peerName,
        peerAvatar: _pickNonEmpty(state.peerUser.value?.portrait) ?? args.peerAvatar,
      );
      unawaited(UserService.to.refreshWalletInfo());
    } catch (e, s) {
      appLogger.e('上传发送语音失败: $e', e, s);
      try {
        await _resolvedImFacade.updateMessageStatus(
          pending.rowId,
          MessageStatus.failed,
        );
      } catch (_) {}
    }
  }

  /// 重试发送失败的图片消息。
  Future<void> retryImageMessage(LocalMessage message) async {
    final String? localPath = message.attachmentLocalPath;
    final String? existingUrl = message.rawPayload['image_content']?['url'] as String?;

    // 先将状态改为 pending
    await _resolvedImFacade.updateMessageStatus(message.rowId, MessageStatus.pending);

    try {
      if (existingUrl != null && existingUrl.isNotEmpty) {
        // URL 已有，直接重新发送
        await _resolvedImFacade.sendExistingImageMessage(
          rowId: message.rowId,
          contactId: _contactKey,
          remoteContactId: _contactId,
          peerUid: _peerUid,
          isOfficial: state.peerConversationInfo.value?.isOfficial ?? false,
          from: args.from,
          peerName: _pickNonEmpty(state.peerUser.value?.nick) ?? args.peerName,
          peerAvatar: _pickNonEmpty(state.peerUser.value?.portrait) ?? args.peerAvatar,
        );
        unawaited(UserService.to.refreshWalletInfo());
      } else if (localPath != null && File(localPath).existsSync()) {
        // 需要重新上传
        final Uint8List bytes = await File(localPath).readAsBytes();
        await _uploadAndSendImage(message, bytes);
      } else {
        // 本地文件已丢失，无法重试
        await _resolvedImFacade.updateMessageStatus(
          message.rowId,
          MessageStatus.failed,
        );
        feedback.showToast(TranslationKeys.requestFailed.tr);
      }
    } catch (e, s) {
      appLogger.e('重试发送图片失败: $e', e, s);
      // 失败状态已在 repository 中更新
    }
  }

  /// 重试发送失败的语音消息。
  Future<void> retryAudioMessage(LocalMessage message) async {
    final String? localPath = message.attachmentLocalPath;
    final String? existingUrl = message.rawPayload['audio_content']?['url'] as String?;

    // 先将状态改为 pending
    await _resolvedImFacade.updateMessageStatus(message.rowId, MessageStatus.pending);

    try {
      if (existingUrl != null && existingUrl.isNotEmpty) {
        // URL 已有，直接重新发送
        await _resolvedImFacade.sendExistingAudioMessage(
          rowId: message.rowId,
          contactId: _contactKey,
          remoteContactId: _contactId,
          peerUid: _peerUid,
          isOfficial: state.peerConversationInfo.value?.isOfficial ?? false,
          from: args.from,
          peerName: _pickNonEmpty(state.peerUser.value?.nick) ?? args.peerName,
          peerAvatar: _pickNonEmpty(state.peerUser.value?.portrait) ?? args.peerAvatar,
        );
        unawaited(UserService.to.refreshWalletInfo());
      } else if (localPath != null && File(localPath).existsSync()) {
        // 需要重新上传
        final Uint8List bytes = await File(localPath).readAsBytes();
        await _uploadAndSendAudio(message, bytes);
      } else {
        // 本地文件已丢失，无法重试
        await _resolvedImFacade.updateMessageStatus(
          message.rowId,
          MessageStatus.failed,
        );
        feedback.showToast(TranslationKeys.requestFailed.tr);
      }
    } catch (e, s) {
      appLogger.e('重试发送语音失败: $e', e, s);
      // 失败状态已在 repository 中更新
    }
  }

  /// 重试发送失败的消息（实现 ChatHistoryController 接口）。
  @override
  Future<void> retryMessage(ChatMessageViewModel viewModel) async {
    final int? rowId = viewModel.rowId;
    if (rowId == null) {
      feedback.showToast(TranslationKeys.requestFailed.tr);
      return;
    }

    // 直接从数据库查询，避免手动构建 LocalMessage
    final LocalMessage? local = await _resolvedImFacade.getMessageByRowId(rowId);
    if (local == null) {
      feedback.showToast(TranslationKeys.requestFailed.tr);
      return;
    }

    if (local.msgType == im.ContactsMessageType.image) {
      await retryImageMessage(local);
    } else if (local.msgType == im.ContactsMessageType.audio) {
      await retryAudioMessage(local);
    } else {
      // 其他类型消息暂不支持重试
      feedback.showToast(TranslationKeys.requestFailed.tr);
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
  /// 使用"本地先行"模式：消息立即显示，后台异步上传和发送。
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
      // 1. 复制到持久化目录
      final String localPath = await _copyAudioToDocuments(result.path);

      // 2. 读取文件字节
      final Uint8List bytes = await File(localPath).readAsBytes();

      // 3. 计算时长
      final int durationSeconds = math.max(
        1,
        (result.duration.inMilliseconds / 1000).ceil(),
      );

      // 4. 插入本地消息（pending 状态，UI 立即显示）
      final LocalMessage pending = await _resolvedImFacade.insertLocalAudioMessage(
        contactId: _contactKey,
        peerUid: _peerUid,
        localPath: localPath,
        durationSeconds: durationSeconds,
        peerName: _pickNonEmpty(state.peerUser.value?.nick) ?? args.peerName,
        peerAvatar: _pickNonEmpty(state.peerUser.value?.portrait) ?? args.peerAvatar,
        isOfficial: state.peerConversationInfo.value?.isOfficial ?? false,
      );

      // 5. 后台上传发送（不阻塞 UI）
      unawaited(_uploadAndSendAudio(pending, bytes));
      _scrollToBottom();
    } catch (e, s) {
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
      if (error.statusCode == 20000) {
        // IM 送礼余额不足 → 拉起充值弹窗
        CoinStoreBottomSheet.show(from: RechargeFrom.giftIm);
      }
      feedback.showToast(error.message);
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

  void _bindAutoTranslateSetting() {
    state.autoTranslateEnabled.value = _translationManager.autoTranslateEnabled;
    _autoTranslateWorker?.dispose();
    _autoTranslateWorker = ever<bool>(_appConfigService.autoTranslateText, (
      bool enabled,
    ) {
      state.autoTranslateEnabled.value = enabled;
      if (enabled) {
        _translationManager.triggerAutoTranslate();
        _reportRecentVisibleKeys();
      }
    });
    if (state.autoTranslateEnabled.value) {
      _translationManager.triggerAutoTranslate();
      _reportRecentVisibleKeys();
    }
  }

  void _reportRecentVisibleKeys() {
    // 近似“可见”：最近 30 条消息的对方文本
    final List<ChatMessageViewModel> list = state.messages;
    if (list.isEmpty) return;
    const int window = 30;
    final int start = list.length > window ? (list.length - window) : 0;
    final Iterable<String> keys = list
        .getRange(start, list.length)
        .where(
          (vm) =>
              !vm.isMine &&
              (vm.message.msgType ?? im.ContactsMessageType.text) ==
                  im.ContactsMessageType.text,
        )
        .map((vm) => vm.key);
    reportVisibleKeys(keys.toList(growable: false));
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
      await _resolvedImFacade.sendMessage(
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
    } on ServerException catch (e, stack) {
      appLogger.e('发送消息失败: ${e.message}', e, stack);
      // 状态码 20000：余额不足 → 拉起充值弹窗
      if (e.statusCode == 20000) {
        CoinStoreBottomSheet.show(from: RechargeFrom.messageIm);
      }
      // 无论何种服务端错误，都提示文案
      feedback.showToast(e.message);
    } catch (error, stack) {
      appLogger.e('发送消息失败: $error', error, stack);
      final AppException exception = error is AppException
          ? error
          : ExceptionHandler.handleError(error);
      feedback.showToast(exception.message);
    } finally {
      state.sending.value = false;
    }
  }

  void _subscribeMessages() {
    _messageSubscription?.cancel();
    _messageSubscription = _resolvedImFacade
        .watchRecentMessages(_contactKey, limit: _recentWindow)
        .listen(
          (List<LocalMessage> locals) {
            // 记录 tail 的边界（如需扩展可用），当前未使用
            // 过滤 olderHead 中在 tail 内已存在的项，移除重复
            final Set<String> tailKeys = locals
                .map((lm) => _messageKey(_mapLocalMessage(lm)))
                .toSet();
            _olderHeadLocals.removeWhere(
              (h) => tailKeys.contains(_messageKey(_mapLocalMessage(h))),
            );

            final List<LocalMessage> combined = <LocalMessage>[
              ..._olderHeadLocals,
              ...locals,
            ];

            // 记录更新前存在的消息 key，帮助判定新增消息。
            final Set<String> previousKeys = state.messages
                .map((vm) => vm.key)
                .toSet();

            final List<ChatMessageBundle> bundles = <ChatMessageBundle>[];
            final List<ChatMessageViewModel> viewModels = combined
                .map((LocalMessage local) {
                  final im.ContactsMessageData msg = _mapLocalMessage(local);
                  final String key = _messageKey(msg);
                  bundles.add(
                    ChatMessageBundle(key: key, local: local, remote: msg),
                  );
                  final bool isMine =
                      msg.senderUid != null && msg.senderUid == selfUid;
                  return ChatMessageViewModel(
                    key: key,
                    message: msg,
                    status: local.status,
                    isMine: isMine,
                    attachmentLocalPath: local.attachmentLocalPath,
                    rowId: local.rowId,
                  );
                })
                .toList(growable: false);
            state.initialLoading.value = false;
            state.messages.assignAll(viewModels);
            final List<im.ContactsMessageData> remotes = viewModels
                .map((vm) => vm.message)
                .toList(growable: false);
            _imageRegistry.syncMessages(remotes);
            _refreshMessagePointers(remotes);
            state.hasMore.value = _hasMoreRemote;
            _clearUnreadIfIncoming(locals);
            _giftFloatController.handleIncoming(
              bundles: bundles,
              previousKeys: previousKeys,
              loadingMore: state.loadingMore.value,
              selfUid: selfUid,
              fallbackSenderName: _resolveGiftSenderName(),
              fallbackSenderAvatar: effectiveSelfAvatar,
            );
            _translationManager.syncMessages(
              bundles: bundles,
              autoTranslateEnabled: autoTranslateEnabled,
              selfUid: selfUid,
            );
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

  /// 监听消息流，针对对方送礼弹出礼物浮窗。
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
      await _resolvedImFacade.cacheRemoteMessages(
        contactId: _contactKey,
        messages: list,
      );
      // 将插入到 DB 的旧消息读取出来补充到 olderHead（升序）
      final List<int> ids = list
          .map((e) => e.msgId)
          .whereType<int>()
          .toList(growable: false);
      if (ids.isNotEmpty) {
        final fetched = await _resolvedImFacade.loadByRemoteIds(
          _contactKey,
          ids,
        );
        // 仅保留早于当前 tail 的消息，避免与 tail 重合
        final Set<String> tailKeys = state.messages.map((vm) => vm.key).toSet();
        final Iterable<LocalMessage> onlyOlder = fetched.where(
          (lm) => !tailKeys.contains(_messageKey(_mapLocalMessage(lm))),
        );
        _olderHeadLocals.insertAll(0, onlyOlder);
      }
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

  /// 页面展示后清零会话未读数，不阻塞主流程。
  Future<void> _clearConversationUnread() async {
    if ((_contactId ?? 0) > 0) {
      try {
        await _imService.clearConversationUnread(_contactId!);
      } catch (e, s) {
        appLogger.w('清空未读失败: $e', e, s);
      }
    } else {
      unawaited(_resolvedImFacade.markConversationRead(_contactKey));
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
          await req.ImRequest.getQuickMessage(
        peerUid: _peerUid,
        pageType: req.QuickMessagePageType.im,
      );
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

    // 本地优先：若有缓存，先回显
    try {
      final um.UserInfo? cached = await _profileRepository.readCachedUser(
        _peerUid,
      );
      if (cached != null) {
        state.peerUser.value = cached;
        state.peerInfoLoading.value = false;
      }
    } catch (e, s) {
      appLogger.w('读取对端资料缓存失败: $e', e, s);
    }

    // 并行刷新最新数据
    _peerProfileCancelToken?.cancel('restart');
    _peerProfileCancelToken = CancelToken();
    try {
      final um.UserInfo info = await _profileRepository.fetchRemoteUser(
        _peerUid,
        cancelToken: _peerProfileCancelToken,
      );
      state.peerUser.value = info;

      // 同步会话内对端摘要（昵称/头像/官方标记）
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
        await _resolvedImFacade.updatePeerProfile(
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
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        appLogger.w('刷新聊天对象资料失败: ${e.message}', e, e.stackTrace);
      }
    } catch (e, s) {
      appLogger.w('刷新聊天对象资料失败: $e', e, s);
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
      // 本地优先
      try {
        final cached = await _profileRepository.readCachedAlbums(_peerUid);
        final List<um.UserAlbum> approved = cached
            .where((a) => a.state == 1)
            .toList();
        if (approved.isNotEmpty) {
          state.peerAlbums.assignAll(approved.take(6));
          state.albumLoading.value = false;
        }
      } catch (e, s) {
        appLogger.w('读取相册缓存失败: $e', e, s);
      }

      // 并行刷新
      _peerAlbumCancelToken?.cancel('restart');
      _peerAlbumCancelToken = CancelToken();
      final latest = await _profileRepository.fetchRemoteAlbums(
        _peerUid,
        cancelToken: _peerAlbumCancelToken,
      );
      final List<um.UserAlbum> approved = latest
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
    for (final LocalConversation item in _resolvedImFacade.conversations) {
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

  // 余额不足已在 on ServerException 分支直接处理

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

  /// 检查并申请所需权限；失败时用 AppConfirmDialog 引导打开系统设置。
  Future<bool> _ensureUsages(List<PermissionUsage> usages) async {
    return PermissionManager.ensureUsagesWithAppDialog(usages: usages);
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
      await _resolvedImFacade.clearLocalMessages(_contactKey);
      _giftFloatController.dispose(clearBubbles: true);
      state.messages.clear();
      state.hasMore.value = false;
      state.loadingMore.value = false;
      _oldestRemoteMsgId = null;
      _imageRegistry.syncMessages(const <im.ContactsMessageData>[]);
      _translationManager.syncMessages(
        bundles: const [],
        autoTranslateEnabled: autoTranslateEnabled,
        selfUid: selfUid,
      );
      feedback.showToast(TranslationKeys.commonClearChat.tr);
    } catch (e, s) {
      appLogger.e('清空聊天记录失败: $e', e, s);
      feedback.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      feedback.dismissLoading();
    }
  }
}
