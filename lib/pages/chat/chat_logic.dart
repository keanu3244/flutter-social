import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/flutter_sound.dart' hide PlayerState, AudioSource;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

import '../../constants/h5_web_link.dart';
import '../../constants/app_colors.dart';
import '../../constants/recharge_from.dart';
import '../../core/error/app_exceptions.dart';
import '../../core/http/request/anchor.dart';
import '../../core/http/request/gift.dart' as gift_req;
import '../../core/http/request/im.dart' as req;
import '../../core/logger/app_logger.dart';
import '../../core/permissions/permission_manager.dart';
import '../../core/utils/toast_util.dart';
import '../../data/models/gift_models.dart';
import '../../data/models/im_local_models.dart';
import '../../data/models/im_models.dart' as im;
import '../../data/models/link_models.dart' as link_models;
import '../../data/models/user_models.dart' as um;
import '../../data/repository/im_repository.dart';
import '../../data/repository/user_profile_repository.dart';
import '../../features/call/domain/call_state.dart';
import '../../features/call/service/call_service.dart';
import '../../features/gift_wall/gift_wall_controller.dart';
import '../../features/gift_wall/gift_wall_coordinator.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/app_config_service.dart';
import '../../services/event_bus_service.dart';
import '../../services/events/call_events.dart';
import '../../services/events/payment_events.dart';
import '../../services/im_facade.dart';
import '../../services/im_service.dart';
import '../../services/robot_call_timer_service.dart';
import '../../services/user_service.dart';
import '../../widgets/app_confirm_dialog.dart';
import '../../widgets/app_image.dart';
import '../../widgets/coin_store_bottom_sheet.dart';
import '../../widgets/gift_selection_sheet.dart';
import '../h5_web/h5_web_arguments.dart';
import '../user_profile/user_profile_route.dart';
import 'chat_arguments.dart';
import 'chat_feedback_service.dart';
import 'chat_gift_float_constants.dart';
import 'chat_image_registry.dart';
import 'chat_participant.dart';
import 'chat_quick_action.dart';
import 'chat_state.dart';
import 'chat_voice_recorder_controller.dart';
import 'controllers/chat_audio_message_controller.dart';
import 'controllers/chat_gift_float_controller.dart';
import 'controllers/chat_image_message_controller.dart';
import 'controllers/chat_peer_info_controller.dart';
import 'controllers/chat_translation_manager.dart';
import 'models/chat_message_bundle.dart';
import 'models/chat_message_view_model.dart';
import 'widgets/chat_history_view.dart';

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
  static String buildTag(ChatArguments arguments) => buildPeerTag(arguments.peerUid.toInt());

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
       _voiceRecorder = voiceRecorder ?? VoiceRecorderController(FlutterSoundRecorder()),
       _imageRegistry = ChatImageRegistry(
         contactId: (args.contactId ?? -args.peerUid.toInt()).toInt(),
       ),
       _imService = imService ?? ImService.to,
       _imFacade = imFacade,
       _userProvider = userProvider ?? (userService != null ? _UserServiceAdapter(userService) : _UserServiceAdapter(UserService.to)) {
    final bool? officialFlag = args.isOfficial;
    if (officialFlag != null) {
      final req.PeerConversationInfo? existing = state.peerConversationInfo.value;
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
  final KeyboardVisibilityController _keyboardVisibilityController = KeyboardVisibilityController();
  StreamSubscription<bool>? _keyboardSubscription;
  StreamSubscription<List<LocalMessage>>? _messageSubscription;
  StreamSubscription<CallEndedEvent>? _callEndedSubscription;
  StreamSubscription<IapPaymentSuccessEvent>? _iapSuccessSubscription;
  final AppConfigService _appConfigService = AppConfigService.to;
  final TranslationService _translationService = TranslationService.to;
  late final ChatTranslationManager _translationManager = ChatTranslationManager(
    imFacade: _resolvedImFacade,
    appConfigService: _appConfigService,
    translationService: _translationService,
    states: state.translationStates,
    onManualFailure: () => feedback.showToast(TranslationKeys.chatTranslateFailed.tr),
  );
  late final ChatGiftFloatController _giftFloatController = ChatGiftFloatController(
    state: state,
    maxBubbleCount: _maxGiftFloatCount,
    displayDuration: _giftFloatDisplayDuration,
    exitDuration: kChatGiftFloatExitDuration,
  );

  /// 图片消息控制器
  late final ChatImageMessageController _imageMessageController = ChatImageMessageController(
    imFacade: _resolvedImFacade,
    feedback: feedback,
    state: state,
    args: args,
    contactKey: _contactKey,
    peerUid: _peerUid,
    getContactId: () => _contactId,
    ensureUsages: _ensureUsages,
    scrollToBottom: _scrollToBottom,
    imagePicker: _imagePicker,
  );

  /// 语音消息控制器
  late final ChatAudioMessageController _audioMessageController = ChatAudioMessageController(
    imFacade: _resolvedImFacade,
    feedback: feedback,
    state: state,
    args: args,
    contactKey: _contactKey,
    peerUid: _peerUid,
    getContactId: () => _contactId,
    ensureUsages: _ensureUsages,
    scrollToBottom: _scrollToBottom,
    messageKeyBuilder: _messageKey,
    voiceRecorder: _voiceRecorder,
    audioPlayer: _audioPlayer,
  );

  /// 对端信息控制器
  late final ChatPeerInfoController _peerInfoController = ChatPeerInfoController(
    imFacade: _resolvedImFacade,
    imService: _imService,
    profileRepository: UserProfileRepository(),
    state: state,
    contactKey: _contactKey,
    peerUid: _peerUid,
    getSelfUid: () => selfUid,
    getContactId: () => _contactId,
    updateContactId: (value) {
      if (value != null && value > 0 && _contactId != value) {
        _contactId = value;
      }
    },
  );

  bool _initialFetched = false;
  bool _hasMoreRemote = true;
  int? _oldestRemoteMsgId;
  late final String _contactKey = ImRepository.contactKeyFor(
    peerUid: _peerUid,
    remoteContactId: _contactId,
  );
  late final List<ChatQuickAction> quickActions = _buildQuickActions();
  final Set<String> _runningActions = <String>{};
  static const String _videoCallActionKey = 'video-call';
  static const int _maxGiftFloatCount = kChatGiftFloatMaxCount;
  static const Duration _giftFloatDisplayDuration = kChatGiftFloatDisplayDuration;
  Worker? _autoTranslateWorker;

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

  String get effectiveSelfAvatar => selfAvatar.isNotEmpty ? selfAvatar : _userProvider.portrait ?? '';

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
      final List<String> fresh = _visibleBuffer.where((k) => !_reportedVisibleKeys.contains(k)).toList(growable: false);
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
      appLogger.logger.e(
        '快捷操作失败: $e',
        error: e,
        stackTrace: s,
      );
      feedback.showToast(TranslationKeys.requestFailed.tr);
      if (action.retryOnError) {
        try {
          await action.onExecute();
        } catch (err, stack) {
          appLogger.logger.e(
            '快捷操作重试失败: $err',
            error: err,
            stackTrace: stack,
          );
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
        iconBuilder: _videoCallIconBuilder(Assets.images.chatFaceTimeIco),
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
            final GiftWallController giftController = GiftWallCoordinator.ensureController(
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
      unawaited(_peerInfoController.loadConversationInfoIfNeeded());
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
    return (BuildContext context, bool enabled) => AppImage.asset(
      name: image.path,
      width: 28.w,
      height: 28.w,
      // color: enabled ? null : const Color(0xFFB3B3B3),
      matchTextDirection: true,
      fit: .contain,
    );
  }

  /// 聊天页视频通话入口图标（对齐 H5：免费主播显示角标）。
  ChatQuickActionIconBuilder _videoCallIconBuilder(AssetGenImage image) {
    final ChatQuickActionIconBuilder baseBuilder = _assetIconBuilder(image);
    return (BuildContext context, bool enabled) => Obx(() {
      final Widget baseIcon = baseBuilder(context, enabled);
      if (!state.peerIsFree.value) {
        return baseIcon;
      }
      return Stack(
        clipBehavior: Clip.none,
        children: [
          baseIcon,
          PositionedDirectional(
            top: -10.w,
            end: -26.w,
            child: _buildFreeCornerMark(),
          ),
        ],
      );
    });
  }

  Widget _buildFreeCornerMark() {
    return Container(
      width: 34.w,
      height: 15.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.freeCallGradientStart.color,
            AppColor.freeCallGradientEnd.color,
          ],
        ),
        // 与 H5 角标图片一致：左下角无圆角
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(999.r),
          topRight: Radius.circular(999.r),
          bottomRight: Radius.circular(999.r),
          bottomLeft: Radius.zero,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            TranslationKeys.callFreeText.tr,
            maxLines: 1,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              color: AppColor.freeCallTextColor.color,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onTapCallAction() async {
    // 输入区快捷按钮触发，来源标记为 IM 聊天
    if (state.peerIsRobot.value) {
      await CallService.to.startRobotCall(
        location: 2, // 2=聊天页
        peerId: _peerUid,
      );
      return;
    }
    await _callUserWithSource(link_models.CallFrom.imChat);
  }

  /// 查询当前聊天对象类型信息（是否免费/是否机器人，与 H5 行为保持一致）。
  Future<void> _checkPeerRobotStatus() async {
    final int peerUid = _peerUid;
    if (peerUid <= 0) return;
    try {
      final res = await AnchorRequest.getFreeAnchorList(
        anchorList: <int>[peerUid],
        uid: UserService.to.uid,
      );
      final freeInfo = res.freeVideoAnchorMap[peerUid.toString()];
      state.peerIsRobot.value = freeInfo?.robot ?? false;
      state.peerIsFree.value = freeInfo?.free ?? false;
    } catch (e, s) {
      appLogger.logger.e(
        '查询聊天对象主播类型信息失败: $e',
        error: e,
        stackTrace: s,
      );
      state.peerIsRobot.value = false;
      state.peerIsFree.value = false;
    }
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
      appLogger.logger.e(
        '发起通话失败: $e',
        error: e,
        stackTrace: s,
      );
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 调用系统相机拍照并发送图片消息。
  Future<void> takePhotoAndSend({bool requirePermission = true}) async {
    // 通话中禁止拍照
    if (CallService.to.state != CallState.idle) {
      ToastUtil.show(TranslationKeys.callBusyNoOperation.tr);
      return;
    }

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
      appLogger.logger.e(
        '拍照发送失败: $e',
        error: e,
        stackTrace: s,
      );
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
    _subscribeCallEndedEvents();
    _subscribePaymentSuccessEvents();
    _audioMessageController.init();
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
    unawaited(_peerInfoController.loadPeerProfile());
    unawaited(_peerInfoController.loadPeerAlbums());
    unawaited(_checkPeerRobotStatus());
    loadInitialMessages();
    // 通知机器人定时器服务当前聊天页的 peerUid
    _notifyRobotTimerService();
  }

  @override
  void onReady() {
    super.onReady();
    unawaited(_peerInfoController.clearConversationUnread());
    unawaited(_peerInfoController.loadConversationInfoIfNeeded());
  }

  @override
  void onClose() {
    textController.removeListener(_handleComposerChanged);
    textFocusNode.removeListener(_handleTextFocusChange);
    _keyboardSubscription?.cancel();
    _messageSubscription?.cancel();
    _callEndedSubscription?.cancel();
    _iapSuccessSubscription?.cancel();
    textController.dispose();
    textFocusNode.dispose();
    scrollController.dispose();
    GiftSelectionSheet.close();
    _giftFloatController.dispose(clearBubbles: true);
    _autoTranslateWorker?.dispose();
    _translationManager.dispose();
    GiftWallCoordinator.dispose(_giftControllerTag);
    _imageMessageController.dispose();
    _audioMessageController.dispose();
    _peerInfoController.dispose();
    // 清除机器人定时器服务中的聊天页 peerUid
    try {
      if (Get.isRegistered<RobotCallTimerService>()) {
        RobotCallTimerService.to.setCurrentChatPeerUid(null);
      }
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
        await _peerInfoController.loadConversationInfoIfNeeded();
      }
      await _syncMessagesFromRemote(direction: 1, referenceMsgId: 0, size: 30);
    } catch (e, s) {
      appLogger.logger.e(
        '加载聊天记录失败: $e',
        error: e,
        stackTrace: s,
      );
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
      appLogger.logger.e(
        '加载更多聊天记录失败: $e',
        error: e,
        stackTrace: s,
      );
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
  Future<void> pickImageAndSend({bool requirePermission = true}) => _imageMessageController.pickImageAndSend(requirePermission: requirePermission);

  /// 解析图片尺寸后，立即插入本地数据库并后台上传发送。
  Future<void> sendImageMessage(XFile file) => _imageMessageController.sendImageMessage(file);

  /// 通知机器人定时器服务当前聊天页的 peerUid
  void _notifyRobotTimerService() {
    try {
      if (Get.isRegistered<RobotCallTimerService>()) {
        RobotCallTimerService.to.setCurrentChatPeerUid(args.peerUid.toInt());
      }
    } catch (_) {}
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
      appLogger.logger.w(
        '清理媒体缓存失败: $e',
        error: e,
        stackTrace: s,
      );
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

  /// 重试发送失败的图片消息。
  Future<void> retryImageMessage(LocalMessage message) => _imageMessageController.retryImageMessage(message);

  /// 重试发送失败的语音消息。
  Future<void> retryAudioMessage(LocalMessage message) => _audioMessageController.retryAudioMessage(message);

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

  /// 更新录音取消提示状态
  void updateRecordingCancelHint(bool value) => _audioMessageController.updateRecordingCancelHint(value);

  /// 启动语音录制
  Future<void> startRecording() => _audioMessageController.startRecording();

  /// 停止录制
  Future<void> stopRecording({bool discard = false}) => _audioMessageController.stopRecording(discard: discard);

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
    final int start = hasSelection ? selection.start.clamp(0, value.text.length) : value.text.length;
    final int end = hasSelection ? selection.end.clamp(0, value.text.length) : value.text.length;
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
    // 通话中禁止切换到语音模式
    if (!state.voiceMode.value && CallService.to.state != CallState.idle) {
      ToastUtil.show(TranslationKeys.callBusyNoOperation.tr);
      return;
    }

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
  void prewarmRecorder() => _audioMessageController.prewarmRecorder();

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
      appLogger.logger.e(
        '$logContext失败: ${error.message}',
        error: error,
      );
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
      appLogger.logger.e(
        '$logContext异常: $error',
        error: error,
        stackTrace: stack,
      );
      feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 控制语音消息播放，支持点击同一条时暂停。
  @override
  void playVoice(im.ContactsMessageData message, {String? localPath}) {
    _audioMessageController.playVoice(message, localPath: localPath);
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
          (vm) => !vm.isMine && (vm.message.msgType ?? im.ContactsMessageType.text) == im.ContactsMessageType.text,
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

    if (type == im.ContactsMessageType.audio && content['audio_content'] is Map && (content['audio_content']['duration'] == null)) {
      // 兜底时长信息
      content['audio_content']['duration'] = 1;
    }

    state.sending.value = true;
    try {
      final bool isOfficial = state.peerConversationInfo.value?.isOfficial ?? false;
      final um.UserInfo? peerInfo = state.peerUser.value;
      final String? resolvedName = _pickNonEmpty(peerInfo?.nick) ?? _pickNonEmpty(args.peerName);
      final String? resolvedAvatar = _pickNonEmpty(peerInfo?.portrait) ?? _pickNonEmpty(args.peerAvatar);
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
      appLogger.logger.e(
        '发送消息失败: ${e.message}',
        error: e,
        stackTrace: stack,
      );
      // 状态码 20000：余额不足 → 拉起充值弹窗
      if (e.statusCode == 20000) {
        dismissKeyboard();
        CoinStoreBottomSheet.show(from: RechargeFrom.messageIm);
      }
      // 无论何种服务端错误，都提示文案
      feedback.showToast(e.message);
    } catch (error, stack) {
      appLogger.logger.e(
        '发送消息失败: $error',
        error: error,
        stackTrace: stack,
      );
      final AppException exception = error is AppException ? error : ExceptionHandler.handleError(error);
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
            final Set<String> tailKeys = locals.map((lm) => _messageKey(_mapLocalMessage(lm))).toSet();
            _olderHeadLocals.removeWhere(
              (h) => tailKeys.contains(_messageKey(_mapLocalMessage(h))),
            );

            final List<LocalMessage> combined = <LocalMessage>[
              ..._olderHeadLocals,
              ...locals,
            ];

            // 记录更新前存在的消息 key，帮助判定新增消息。
            final Set<String> previousKeys = state.messages.map((vm) => vm.key).toSet();

            final List<ChatMessageBundle> bundles = <ChatMessageBundle>[];
            final List<ChatMessageViewModel> viewModels = combined
                .map((LocalMessage local) {
                  final im.ContactsMessageData msg = _mapLocalMessage(local);
                  final String key = _messageKey(msg);
                  bundles.add(
                    ChatMessageBundle(key: key, local: local, remote: msg),
                  );
                  final bool isMine = msg.senderUid != null && msg.senderUid == selfUid;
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
            final List<im.ContactsMessageData> remotes = viewModels.map((vm) => vm.message).toList(growable: false);
            _imageRegistry.syncMessages(remotes);
            _refreshMessagePointers(remotes);
            state.hasMore.value = _hasMoreRemote;
            _clearUnreadIfIncoming(locals);
            _giftFloatController.handleIncoming(
              bundles: bundles,
              previousKeys: previousKeys,
              loadingMore: state.loadingMore.value,
              selfUid: selfUid,
            );
            _translationManager.syncMessages(
              bundles: bundles,
              autoTranslateEnabled: autoTranslateEnabled,
              selfUid: selfUid,
            );
          },
          onError: (Object error, StackTrace stack) {
            appLogger.logger.e(
              '监听消息流失败: $error',
              error: error,
              stackTrace: stack,
            );
          },
        );
  }

  /// 订阅通话结束事件：
  /// - 场景：自己作为主叫在聊天页发起呼叫并在响铃阶段取消。
  /// - 由于该场景长链不会下发 IM 通话记录消息，这里在通话结束后
  ///   主动拉取当前会话的最新消息并写入本地数据库，依赖现有消息流驱动 UI 刷新。
  void _subscribeCallEndedEvents() {
    _callEndedSubscription?.cancel();
    _callEndedSubscription = EventBusService.to.listen<CallEndedEvent>((CallEndedEvent event) {
      final int? peerUid = event.peerUid;
      if (peerUid == null || peerUid != _peerUid) {
        return;
      }
      // 通话结束后刷新主播类型（免费/机器人），用于更新「免费」角标
      unawaited(_checkPeerRobotStatus());
      if (event.reason != CallEndReason.cancelOutgoing) {
        return;
      }
      // 仅在当前会话已建立消息监听时才刷新，避免无意义的接口调用。
      if (_messageSubscription == null) {
        return;
      }
      unawaited(_refreshLatestMessagesAfterCall());
    });
  }

  /// 订阅支付成功事件：支付完成后刷新主播类型（对齐 H5 的 `app.purchase.success`）。
  void _subscribePaymentSuccessEvents() {
    _iapSuccessSubscription?.cancel();
    _iapSuccessSubscription = EventBusService.to.listen<IapPaymentSuccessEvent>((_) {
      unawaited(_checkPeerRobotStatus());
    });
  }

  /// 通话取消后主动拉取最新消息：
  /// - 以当前已知的最大 msgId 为基准向前拉取，减少重复。
  /// - 服务端如返回通话记录类消息，将被写入本地并通过监听刷新 UI。
  Future<void> _refreshLatestMessagesAfterCall() async {
    try {
      final Iterable<int> remoteIds = state.messages.map((ChatMessageViewModel vm) => vm.message.msgId).whereType<int>().where((int id) => id > 0);
      final int referenceMsgId = remoteIds.isNotEmpty ? remoteIds.reduce(math.max) : 0;
      await _syncMessagesFromRemote(
        direction: 1,
        referenceMsgId: referenceMsgId,
        size: 20,
      );
    } catch (e, s) {
      appLogger.logger.e(
        '刷新通话后聊天消息失败: $e',
        error: e,
        stackTrace: s,
      );
    }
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
          _peerInfoController.syncPeerConversationContactId(last.contactId);
        }
      }
    }
    final Iterable<int> remoteIds = messages.map((im.ContactsMessageData e) => e.msgId).whereType<int>().where((int id) => id > 0);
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
      (LocalMessage m) => m.senderUid != null && m.senderUid != self && !m.isRead && m.status != MessageStatus.failed,
    );
    if (hasUnreadFromPeer) {
      unawaited(_peerInfoController.clearConversationUnread());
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
    final List<im.ContactsMessageData> list = res.list ?? <im.ContactsMessageData>[];
    if (list.isNotEmpty) {
      await _resolvedImFacade.cacheRemoteMessages(
        contactId: _contactKey,
        messages: list,
      );
      // 将插入到 DB 的旧消息读取出来补充到 olderHead（升序）
      final List<int> ids = list.map((e) => e.msgId).whereType<int>().toList(growable: false);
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
        _peerInfoController.syncPeerConversationContactId(remoteContactId);
      }
      final Iterable<int> remoteIds = list.map((im.ContactsMessageData e) => e.msgId).whereType<int>().where((int id) => id > 0);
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
      appLogger.logger.e(
        '清空聊天记录失败: $e',
        error: e,
        stackTrace: s,
      );
      feedback.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      feedback.dismissLoading();
    }
  }
}
