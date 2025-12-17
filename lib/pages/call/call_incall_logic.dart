import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/logger/app_logger.dart';
import 'package:zego_express_engine/zego_express_engine.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_screen_shot/flutter_screen_shot.dart';
import 'package:r_forbidshot/r_forbidshot.dart';
// 无需 rootBundle 与原始 RGBA 送帧（Flutter 3.22.1 暂未公开发送 API）

import '../../constants/recharge_from.dart';
import '../../core/error/app_exceptions.dart';
import '../../core/permissions/permission_manager.dart';
import '../../core/utils/toast_util.dart';
import '../../widgets/coin_store_bottom_sheet.dart';
import '../../i18n/index.dart';
import '../../services/user_service.dart';
import '../../features/call/service/call_service.dart';
import '../../features/call/domain/call_state.dart';
import '../../core/http/request/link.dart';
import '../../core/http/request/im.dart' as im_req;
import '../../data/models/im_models.dart' as im;
import '../../data/models/gift_models.dart';
import '../../core/http/request/gift.dart';
import '../../features/gift_wall/gift_wall_controller.dart';
import '../../features/gift_wall/gift_wall_coordinator.dart';
import '../../widgets/gift_selection_sheet.dart';
import '../../services/event_bus_service.dart';
import '../../services/events/im_events.dart';
import '../../widgets/app_confirm_dialog.dart';
import 'widgets/free_facetime_dialog.dart';
// 翻译与缓存逻辑已迁移至 PublicChatController
import '../../features/public_chat/public_chat_controller.dart';
import '../../gen/assets.gen.dart';
import '../../services/encrypted_asset_loader.dart';
import '../chat/chat_state.dart' as chat;
import '../chat/controllers/chat_gift_float_controller.dart';
import '../chat/controllers/chat_text_float_controller.dart';

/// 远端画布宿主位置（全屏/小窗/无）
enum CanvasHost { none, full, pip }

/// 通话页逻辑（内置 ZEGO 接入，直接在本页完成加入/推拉流/清理）。
class CallInCallLogic extends GetxController with WidgetsBindingObserver {
  final CallService _call = CallService.to;
  CallService get service => _call;

  // ZEGO 相关（由后端下发）
  int? _zegoAppId;
  String? _zegoToken;
  DateTime? _tokenFetchedAt;
  Timer? _tokenRefreshTimer;
  // 断线自动重入房的节流与尝试计数
  DateTime? _lastRejoinAt;
  int _rejoinAttempts = 0;

  String get roomID =>
      service.current?.roomId ?? service.current?.liveId ?? 'live_unknown';
  String get userID => (UserService.to.uid ?? 0).toString();
  String get publishStreamID {
    final s = service.current;
    final sid = s?.selfStreamId;
    if (sid != null && sid.isNotEmpty) return sid;
    return 'call_${userID}_$roomID';
  }

  final RxBool isEngineCreated = false.obs;
  final RxBool isInRoom = false.obs;
  final RxBool isPublishing = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isFrontCamera = true.obs; // 前后摄像头状态
  final RxBool isSpeakerOn = true.obs;
  final RxBool isLoading = false.obs;
  final RxString connectionStatus = ''.obs;

  /// 禁止截屏/录屏插件实例
  final FlutterScreenShot _noScreenshot = FlutterScreenShot.instance;
  bool _screenGuardEnabled = false;

  final RxList<String> playStreamList = <String>[].obs;
  final Rxn<Widget> previewViewWidget = Rxn<Widget>(); // 兼容旧代码，不再使用
  final Rxn<Widget> playViewWidget = Rxn<Widget>(); // 兼容旧代码，不再使用
  int? previewViewID; // 旧预览 ID，向后兼容清理
  int? playViewID; // 旧远端 ID，向后兼容清理
  // 统一远端画布迁移：仅保持一个播放画布
  CanvasHost _remoteHost = CanvasHost.none;
  CanvasHost? _desiredRemoteHost;
  int? _remoteViewID;
  Widget? _remoteWidget;
  final RxInt remoteCanvasTick = 0.obs;

  CanvasHost get currentRemoteHost => _remoteHost;
  Widget? get remoteCanvasWidget => _remoteWidget;

  void _notifyRemoteChanged() {
    remoteCanvasTick.value++;
  }

  // 统一本地预览画布迁移（仅在全屏宿主展示）
  CanvasHost _previewHost = CanvasHost.none;
  int? _previewViewID2;
  Widget? _previewWidget;
  final RxInt previewCanvasTick = 0.obs;
  void _notifyPreviewChanged() => previewCanvasTick.value++;
  Widget? get previewCanvasWidget => _previewWidget;

  // 计时器
  final RxInt callSeconds = 0.obs;
  Timer? _timer;
  Timer? _heartbeatTimer; // 通话心跳定时器（每6秒上报一次）
  StreamSubscription<CallState>? _stateSub;
  StreamSubscription<AudioInterruptionEvent>? _audioInterruptSub;
  StreamSubscription<AudioDevicesChangedEvent>? _audioDevicesSub;

  // 关闭摄像头时的占位图（由 SDK 在推流端自动下发静态图片）
  // 通过 setDummyCaptureImagePath 配置资源路径，enableCamera(false) 后由 SDK 推送该图片。

  final RxBool isHangupLoading = false.obs;
  // UI 控制
  final RxBool isToolBarVisible = true.obs;
  final RxBool isFullMode = true.obs; // full / small 模式
  final RxList<String> quickMessages = <String>[].obs;
  final RxInt freeCardCountdown = (-1).obs;
  final RxBool quickBarVisible = false.obs; // 底部快捷语栏显隐
  // 真实输入弹层强制显示公屏/工具栏
  final RxBool chatPinnedByInputSheet = false.obs;
  // 聊天区额外底部内边距（键盘/表情面板占位时使用）
  final RxDouble chatBottomInset = 0.0.obs;
  // 文本输入控制
  final TextEditingController textInputController = TextEditingController();
  final FocusNode textInputFocusNode = FocusNode();
  final RxBool isSendingText = false.obs;
  // 公屏聊天区显隐与自动隐藏控制
  final RxBool isPublicChatVisible = true.obs; // 聊天区显隐
  Timer? _publicChatAutoHideTimer; // 5 秒无新消息自动隐藏定时器
  // 预览小窗拖动位置
  final RxDouble previewLeft = 0.0.obs;
  final RxDouble previewTop = 0.0.obs;
  final RxBool previewDragging = false.obs;
  // 挽留弹窗动态剩余秒数
  final RxInt retentionSecondsLeftRx = 0.obs;

  /// 免费通话挽留弹窗显隐

  // 礼物浮窗（复用聊天页的控制器与数据结构）
  final chat.ChatState _giftState = chat.ChatState();
  late final ChatGiftFloatController _giftFloatController =
      ChatGiftFloatController(
        state: _giftState,
        maxBubbleCount: 2,
        displayDuration: const Duration(seconds: 3),
        exitDuration: const Duration(milliseconds: 300),
      );
  StreamSubscription<ImPeerMessageEvent>? _giftSub;

  // 文本消息浮窗
  late final ChatTextFloatController _chatFloatController =
      ChatTextFloatController(
        state: _giftState,
        maxBubbleCount: 3,
        displayDuration: const Duration(seconds: 6),
        exitDuration: const Duration(milliseconds: 220),
      );
  StreamSubscription<ImPeerMessageEvent>? _chatTextSub;
  StreamSubscription<ImMediaMessageEvent>? _chatMediaSub;

  // 对外只读访问浮层数据（RxList用于触发 Obx 监听）
  RxList<chat.ChatTextFloatData> get chatFloatBubblesRx =>
      _giftState.chatFloatBubbles;

  // 公屏控制器（管理消息与翻译）
  late final PublicChatController publicChat = Get.put(
    PublicChatController(),
    tag: 'call_public_chat',
  );

  // 礼物弹窗使用的控制器 tag
  static const String _giftControllerTag = 'call_incall_gift';

  /// 开启通话隐私防护（禁止截屏/录屏）
  Future<void> _enableScreenGuard() async {
    if (_screenGuardEnabled) return;
    try {
      await _noScreenshot.screenshotOff();
      RForbidshot.startForbidshot();
      _screenGuardEnabled = true;
    } catch (e) {
      appLogger.logger.w('开启通话隐私防护失败: $e');
    }
  }

  /// 关闭通话隐私防护
  Future<void> _disableScreenGuard() async {
    if (!_screenGuardEnabled) return;
    try {
      await _noScreenshot.screenshotOn();
      RForbidshot.stopForbidshot();
    } catch (e) {
      appLogger.logger.w('关闭通话隐私防护失败: $e');
    } finally {
      _screenGuardEnabled = false;
    }
  }

  /// 是否为机器人通话模式
  bool get isRobotCall => service.current?.isRobotCall == true;

  @override
  void onInit() {
    super.onInit();
    // 通话期间禁用截屏/录屏
    unawaited(_enableScreenGuard());
    _refreshRetentionSeconds();
    ever<int>(callSeconds, (_) => _refreshRetentionSeconds());
    ever<int>(freeCardCountdown, (_) => _refreshRetentionSeconds());
    // 保持常亮，避免通话中熄屏
    try {
      WakelockPlus.enable();
    } catch (_) {}
    // 监听应用生命周期
    try {
      WidgetsBinding.instance.addObserver(this);
    } catch (_) {}

    // 机器人通话模式：同步使用 CallService 的计时器
    if (isRobotCall) {
      appLogger.logger.i('[InCall] Robot call mode - sync robot timer');
      ever<int>(service.robotCallSeconds, (int sec) {
        callSeconds.value = sec;
      });
    }

    // 初始化摄像头状态按全局偏好，并与之保持同步
    ever<bool>(service.cameraPreferredOn, (bool on) async {
      try {
        if (on) {
          // 开启摄像头：先释放旧画布，再启用摄像头并重建预览画布
          // 这样可以避免残留的旧画布导致黑屏/卡画面
          await _detachPreview();
          await ZegoExpressEngine.instance.enableCamera(true);
          // 短暂延迟确保摄像头启用生效后再绑定预览
          await Future<void>.delayed(const Duration(milliseconds: 50));
          await attachPreviewTo(CanvasHost.full);
        } else {
          // 关闭摄像头：先配置占位图，再关闭摄像头并释放预览画布
          await _applyDummyImagePath();
          await ZegoExpressEngine.instance.enableCamera(false);
          await _detachPreview();
        }
      } catch (e) {
        appLogger.logger.e('sync camera on=$on failed: $e');
      }
    });
    isFrontCamera.value = true;
    // 配置音频会话（通话首选项）
    unawaited(_configureAudioSession());
    _initZegoEngine();
    _bindCallStateTimer();
    // 定时在 19 分钟时刷新一次 token，确保不过期
    _tokenRefreshTimer?.cancel();
    _tokenRefreshTimer = Timer.periodic(const Duration(minutes: 19), (_) async {
      await _fetchTokenIfNeeded(force: true);
    });
    _loadQuickMessages();
    _subscribeGiftFloat();
    try {
      publicChat.attach();
    } catch (_) {}

    // 监听公屏消息变化：有新消息时显示聊天区，并启动/重置 5 秒自动隐藏
    ever(publicChat.messagesRx, (dynamic list) {
      try {
        final int count = (list as List).length;
        if (count > 0) {
          // 任意变化（尤其是新增）均重置可见与计时
          isPublicChatVisible.value = true;
          // 与底部工具栏显隐保持一致
          isToolBarVisible.value = true;
          _schedulePublicChatAutoHide();
        }
      } catch (_) {}
    });
  }

  @override
  void onClose() {
    // 关闭可能残留的挽留弹窗
    unawaited(_dismissRetentionDialog());
    // 恢复截屏/录屏能力
    unawaited(_disableScreenGuard());
    _timer?.cancel();
    _heartbeatTimer?.cancel(); // 清理心跳定时器
    _stateSub?.cancel();
    _tokenRefreshTimer?.cancel();
    _cleanupResources();
    _giftSub?.cancel();
    _chatTextSub?.cancel();
    _chatMediaSub?.cancel();
    try {
      _publicChatAutoHideTimer?.cancel();
    } catch (_) {}
    // 通话结束时清空并销毁公屏控制器，避免下次通话残留上次消息与内存占用
    try {
      publicChat.reset();
      publicChat.detach();
      if (Get.isRegistered<PublicChatController>(tag: 'call_public_chat')) {
        Get.delete<PublicChatController>(tag: 'call_public_chat');
      }
    } catch (_) {}
    // 释放通话页专用礼物墙控制器，避免长期保留 gift 列表与状态
    try {
      GiftWallCoordinator.dispose(_giftControllerTag);
    } catch (_) {}
    _giftFloatController.dispose(clearBubbles: true);
    _chatFloatController.dispose(clear: true);
    try {
      WakelockPlus.disable();
    } catch (_) {}
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {}
    try {
      _audioInterruptSub?.cancel();
    } catch (_) {}
    try {
      _audioDevicesSub?.cancel();
    } catch (_) {}
    try {
      textInputController.dispose();
      textInputFocusNode.dispose();
    } catch (_) {}
    super.onClose();
  }

  /// 配置音频会话，确保获得语音通信的音频焦点与外放首选项。
  Future<void> _configureAudioSession() async {
    try {
      final session = await AudioSession.instance;
      await session.configure(
        AudioSessionConfiguration(
          avAudioSessionCategory: AVAudioSessionCategory.playAndRecord,
          avAudioSessionCategoryOptions:
              AVAudioSessionCategoryOptions.allowBluetooth |
              AVAudioSessionCategoryOptions.defaultToSpeaker,
          avAudioSessionMode: AVAudioSessionMode.voiceChat,
          androidAudioAttributes: const AndroidAudioAttributes(
            contentType: AndroidAudioContentType.speech,
            usage: AndroidAudioUsage.voiceCommunication,
          ),
          androidAudioFocusGainType: AndroidAudioFocusGainType.gain,
          androidWillPauseWhenDucked: false,
        ),
      );
      await session.setActive(true);
      // 订阅中断（来电/系统打断等）与设备变更（耳机插拔）
      _audioInterruptSub?.cancel();
      _audioInterruptSub = session.interruptionEventStream.listen((
        event,
      ) async {
        if (event.begin) {
          // 系统中断开始：可按需暂时隐藏工具栏/停止预览以省电
          unawaited(_detachPreview());
        } else {
          // 中断结束：尽量恢复预览
          if (isInRoom.value) {
            unawaited(attachPreviewTo(CanvasHost.full));
          }
        }
      });
      _audioDevicesSub?.cancel();
      _audioDevicesSub = session.devicesChangedEventStream.listen((
        event,
      ) async {
        // 设备输出变更（耳机/蓝牙）时，重置扬声器路由偏好
        try {
          await ZegoExpressEngine.instance.setAudioRouteToSpeaker(
            isSpeakerOn.value,
          );
        } catch (_) {}
      });
    } catch (e) {
      if (kDebugMode) {
        debugPrint('AudioSession configure failed: $e');
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        // 回到前台：如在房间，恢复预览画布
        if (isInRoom.value) {
          unawaited(attachPreviewTo(CanvasHost.full));
        }
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        // 退到后台：释放预览画布以降低 GPU 消耗（不影响推流）
        unawaited(_detachPreview());
        break;
      case AppLifecycleState.detached:
        break;
    }
  }

  Future<void> openGiftSheet() async {
    final BuildContext? context = Get.context;
    final s = service.current;
    if (context == null || s == null) return;
    final GiftWallController giftController =
        GiftWallCoordinator.ensureController(
          tag: _giftControllerTag,
          fromType: GiftFromType.im,
        );
    await GiftSelectionSheet.show(
      context,
      controller: giftController,
      onSend: (GiftWallItem gift, int quantity) async {
        final int? gid = gift.giftId;
        if (gid == null) return;
        try {
          await GiftRequest.payGiftOrder(
            giftId: gid,
            num: quantity,
            receiverUids: <int>[s.peerUid],
            fromType: GiftFromType.audioVideo,
            liveId: s.liveId,
          );
          // 本地即时弹出礼物浮窗（对端礼物由长链事件驱动）
          final String senderName = UserService.to.userInfo?.nick ?? '';
          final String senderAvatar = UserService.to.userInfo?.portrait ?? '';
          _giftFloatController.enqueueLocalGift(
            gift: gift,
            quantity: quantity,
            senderName: senderName,
            senderAvatar: senderAvatar,
          );
          // 发送成功后关闭礼物弹窗
          GiftSelectionSheet.close();
          // 刷新金币余额
          unawaited(UserService.to.refreshWalletInfo());
        } on ServerException catch (e) {
          // 状态码 20000：余额不足 → 显示服务端文案并拉起金币商店
          if (e.statusCode == 20000) {
            ToastUtil.show(e.message);
            CoinStoreBottomSheet.show(from: RechargeFrom.videoCallingGift);
          } else {
            ToastUtil.show(e.message);
          }
          appLogger.logger.e('payGiftOrder failed: ${e.message}', error: e);
        } catch (e, st) {
          ToastUtil.show(TranslationKeys.requestFailed.tr);
          appLogger.logger.e('payGiftOrder failed: $e', error: e, stackTrace: st);
        }
      },
    );
  }

  void _bindCallStateTimer() {
    _stateSub = service.watchState().listen((CallState s) {
      if (s == CallState.inCall) {
        _startTimer();
      } else if (s == CallState.ended) {
        _stopTimer();
      }
    });
  }

  void _startTimer() {
    _stopTimer();
    callSeconds.value = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      callSeconds.value++;
    });
    // 启动心跳上报
    _startHeartbeat();
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
    // 停止心跳上报
    _stopHeartbeat();
  }

  /// 启动通话心跳上报（每6秒一次）
  void _startHeartbeat() {
    _stopHeartbeat();
    // 立即上报一次
    _reportHeartbeat();
    // 每6秒上报一次
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 6), (_) {
      _reportHeartbeat();
    });
  }

  /// 停止通话心跳上报
  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }

  /// 执行心跳上报
  Future<void> _reportHeartbeat() async {
    final s = service.current;
    final int? uid = UserService.to.uid;
    if (s == null || uid == null || uid <= 0) return;
    try {
      await LinkRequest.heartbeat(uid: uid, liveId: s.liveId);
      appLogger.logger.d('[InCall] heartbeat reported, liveId=${s.liveId}');
    } catch (e) {
      // 心跳失败不影响通话，仅记录日志
      appLogger.logger.w('[InCall] heartbeat failed: $e');
    }
  }

  bool _shouldShowRetentionModal() {
    final int secInMinute = callSeconds.value % 60;
    // 每分钟前 40 秒触发挽留弹窗
    return secInMinute <= 40;
  }

  int _retentionSecondsLeft() {
    // 若业务层已下发免费卡倒计时，则优先使用；否则取本分钟剩余秒数
    if (freeCardCountdown.value >= 0) return freeCardCountdown.value;
    final int secInMinute = callSeconds.value % 60;
    final int left = 60 - secInMinute;
    return left == 60 ? 0 : left; // 防止取整为 60 时文案显示不变
  }

  void _refreshRetentionSeconds() {
    retentionSecondsLeftRx.value = _retentionSecondsLeft();
  }

  Future<void> _dismissRetentionDialog() async {
    await FreeFacetimeDialog.dismiss();
  }

  Future<void> _showHangupConfirm({required bool isRetention}) async {
    if (isRetention) {
      await FreeFacetimeDialog.show(
        secondsRx: retentionSecondsLeftRx,
        onContinue: () {},
        onHangup: _executeHangup,
      );
      return;
    }
    await AppConfirmDialog.show(
      message: TranslationKeys.callHangupConfirm.tr,
      confirmText: TranslationKeys.callHangup.tr,
      closeText: TranslationKeys.commonCancel.tr,
      barrierDismissible: true,
      onConfirm: () {
        // 二次确认后再执行挂断，避免误触
        unawaited(_executeHangup());
      },
    );
  }

  Future<void> onHangup() async {
    if (isHangupLoading.value) return;
    _refreshRetentionSeconds();
    if (_shouldShowRetentionModal()) {
      await _showHangupConfirm(isRetention: true);
      return;
    }
    await _showHangupConfirm(isRetention: false);
  }

  Future<void> _executeHangup() async {
    if (isHangupLoading.value) return;
    isHangupLoading.value = true;
    try {
      await _dismissRetentionDialog();
      // 机器人通话使用专用挂断方法
      if (isRobotCall) {
        await _call.hangupRobotCall();
      } else {
        await _call.hangup();
      }
    } finally {
      if (Get.isRegistered<CallInCallLogic>()) {
        isHangupLoading.value = false;
      }
    }
  }

  Future<void> _requestPermissions() async {
    final bool granted = await PermissionManager.ensureUsages(
      usages: const [PermissionUsage.camera, PermissionUsage.microphone],
    );
    if (!granted) {
      throw Exception(TranslationKeys.permissionDialogMessage.tr);
    }
  }

  Future<void> _initZegoEngine() async {
    if (isEngineCreated.value) return;
    try {
      await _requestPermissions();
      await _fetchTokenIfNeeded(force: true);

      // 重要：使用 Texture 渲染而非 PlatformView，以便小窗层（手势/按钮）可叠加与可点击
      final profile = ZegoEngineProfile(
        _zegoAppId!,
        ZegoScenario.StandardVideoCall,
        enablePlatformView: false,
      );
      await ZegoExpressEngine.createEngineWithProfile(profile);
      _setupCallbacks();
      isEngineCreated.value = true;
      connectionStatus.value = '引擎已创建';
      // 配置“关闭摄像头时推送的静态图片”路径（根据语言选择阿语或默认）
      unawaited(_applyDummyImagePath());
      await joinRoom();
    } catch (e) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      appLogger.logger.e('init zego engine failed: $e');
    }
  }

  /// 设置关闭摄像头时所推送的静态图片路径
  Future<void> _applyDummyImagePath() async {
    try {
      final String lang = (Get.locale?.languageCode ?? '').toLowerCase();
      final String assetPath = lang == 'ar'
          ? Assets.images.noVideoBgAr.path
          : Assets.images.noVideoBg.path;
      // 从加密资源包获取解密后的本地文件路径
      final file = EncryptedAssetLoader.instance.getCachedFile(assetPath);
      // ZEGO SDK 要求绝对路径添加 file: 前缀
      final String filePath = 'file:${file.path}';
      final params = ZegoDummyCaptureImageParams(
        filePath,
        ZegoDummyCaptureImageMode.Manual,
      );
      await ZegoExpressEngine.instance.setDummyCaptureImageParams(
        params,
        ZegoPublishChannel.Main,
      );
      appLogger.logger.i('[InCall] dummy image configured: $filePath');
    } catch (e) {
      appLogger.logger.w('setDummyCaptureImagePath failed: $e');
    }
  }

  void _setupCallbacks() {
    ZegoExpressEngine.onRoomStateUpdate =
        (
          String roomID,
          ZegoRoomState state,
          int errorCode,
          Map<String, dynamic> extendedData,
        ) {
          appLogger.logger.i(
            '[InCall] onRoomStateUpdate room=$roomID state=$state err=$errorCode',
          );
          if (state == ZegoRoomState.Connected) {
            isInRoom.value = true;
            connectionStatus.value = '已连接房间';
            // 确保连上房间后有一次补发推流与拉流尝试
            unawaited(() async {
              try {
                if (!isPublishing.value) {
                  await ZegoExpressEngine.instance.enableCamera(
                    service.cameraPreferredOn.value,
                  );
                  await _startPublishing();
                }
                _rebindRemoteIfNeeded();
              } catch (_) {}
            }());
          } else if (state == ZegoRoomState.Disconnected) {
            isInRoom.value = false;
            connectionStatus.value = '已断开连接';
            // 兜底：通话过程中断线，尝试拉新 token 并重登房间（限次）
            final now = DateTime.now();
            if (_lastRejoinAt == null ||
                now.difference(_lastRejoinAt!) > const Duration(seconds: 10)) {
              _rejoinAttempts = 0;
            }
            if (_rejoinAttempts < 3) {
              _rejoinAttempts += 1;
              _lastRejoinAt = now;
              unawaited(() async {
                try {
                  await _fetchTokenIfNeeded(force: true);
                  await joinRoom();
                } catch (_) {}
              }());
            }
          }
        };

    ZegoExpressEngine.onRoomStreamUpdate =
        (
          String roomID,
          ZegoUpdateType updateType,
          List<ZegoStream> streamList,
          Map<String, dynamic> extendedData,
        ) {
          if (updateType == ZegoUpdateType.Add) {
            for (final ZegoStream stream in streamList) {
              if (stream.streamID != publishStreamID) {
                playStreamList.add(stream.streamID);
              }
            }
            _rebindRemoteIfNeeded();
          } else if (updateType == ZegoUpdateType.Delete) {
            for (final ZegoStream stream in streamList) {
              playStreamList.remove(stream.streamID);
              _stopPlayingStream(stream.streamID);
            }
            // 若移除的是当前画布对应流，则清空并按需重绑定
            if (_remoteHost != CanvasHost.none) {
              _detachRemote();
              _rebindRemoteIfNeeded();
            }
          }
        };

    ZegoExpressEngine.onPublisherStateUpdate =
        (
          String streamID,
          ZegoPublisherState state,
          int errorCode,
          Map<String, dynamic> extendedData,
        ) {
          isPublishing.value = state == ZegoPublisherState.Publishing;
          appLogger.logger.i(
            '[InCall] onPublisherStateUpdate stream=$streamID state=$state err=$errorCode',
          );
        };

    ZegoExpressEngine.onPlayerStateUpdate =
        (
          String streamID,
          ZegoPlayerState state,
          int errorCode,
          Map<String, dynamic> extendedData,
        ) {
          isPlaying.value = state == ZegoPlayerState.Playing;
          appLogger.logger.i(
            '[InCall] onPlayerStateUpdate stream=$streamID state=$state err=$errorCode',
          );
        };

    ZegoExpressEngine.onPublisherDummyCaptureImagePathError =
        (int errorCode, String path, ZegoPublishChannel channel) {
          appLogger.logger.w(
            '[InCall] dummy image path error, code=$errorCode path=$path channel=$channel',
          );
        };

    // 可选：SDK 支持时监听房间 token 将过期，动态续期
    try {
      // ignore: avoid_dynamic_calls
      (ZegoExpressEngine as dynamic).onRoomTokenWillExpire =
          (String roomID, int remainTimeInSecond) async {
            try {
              await _fetchTokenIfNeeded(force: true);
              final String? tk = _zegoToken;
              if (tk != null && tk.isNotEmpty) {
                try {
                  // ignore: avoid_dynamic_calls
                  await (ZegoExpressEngine.instance as dynamic).renewToken(
                    roomID,
                    tk,
                  );
                  appLogger.logger.i('[InCall] renewToken success for room=$roomID');
                } catch (e) {
                  appLogger.logger.w(
                    '[InCall] renewToken not available or failed: $e',
                  );
                }
              }
            } catch (_) {}
          };
    } catch (_) {
      // 当前插件版本可能不支持该回调，忽略
    }
  }

  // 旧创建预览/播放视图的逻辑已被统一画布迁移替代。

  Future<void> joinRoom() async {
    if (!isEngineCreated.value || isInRoom.value) return;
    isLoading.value = true;
    connectionStatus.value = '正在加入房间...';
    try {
      final user = ZegoUser.id(userID);
      final config = ZegoRoomConfig.defaultConfig();
      config.isUserStatusNotify = true;
      // 将后端下发的 token 透传到房间登录
      // 加入前尽量刷新一次 token（如已接近过期 `_fetchTokenIfNeeded` 会返回已有）
      await _fetchTokenIfNeeded();
      if (_zegoToken != null && _zegoToken!.isNotEmpty) {
        config.token = _zegoToken!;
      }
      await ZegoExpressEngine.instance.loginRoom(roomID, user, config: config);
      // 入房后统一设置外放路由为当前偏好
      try {
        await ZegoExpressEngine.instance.setAudioRouteToSpeaker(
          isSpeakerOn.value,
        );
      } catch (_) {}
      // 同步本地摄像头首选项 + 绑定预览（全屏宿主），等待 UI 可见时即渲染
      await ZegoExpressEngine.instance.enableCamera(
        service.cameraPreferredOn.value,
      );
      unawaited(attachPreviewTo(CanvasHost.full));
      // 开始推流
      await _startPublishing();
      // 按需绑定远端画布
      _rebindRemoteIfNeeded();
    } catch (e) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      appLogger.logger.e('loginRoom failed: $e');
      connectionStatus.value = '加入房间失败';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _fetchTokenIfNeeded({bool force = false}) async {
    final now = DateTime.now();
    final bool expired =
        _tokenFetchedAt == null ||
        now.difference(_tokenFetchedAt!).inMinutes >= 20;
    if (!force && !expired && _zegoAppId != null && _zegoToken != null) return;
    final int selfUid = UserService.to.uid ?? 0;
    final tokenRes = await LinkRequest.getZegoToken(userId: selfUid);
    _zegoAppId = tokenRes.appId;
    _zegoToken = tokenRes.token;
    _tokenFetchedAt = now;
  }

  Future<void> leaveRoom() async {
    if (!isInRoom.value) return;
    isLoading.value = true;
    connectionStatus.value = '正在离开房间...';
    try {
      await _stopPublishing();
      for (final sid in playStreamList) {
        await _stopPlayingStream(sid);
      }
      playStreamList.clear();
      // 优先释放远端/预览画布，避免在登出房间后残留 Canvas 句柄
      try {
        await _detachRemote();
      } catch (_) {}
      try {
        await _detachPreview();
      } catch (_) {}
      await ZegoExpressEngine.instance.logoutRoom(roomID);
    } catch (e) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      appLogger.logger.e('logoutRoom failed: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _startPublishing() async {
    if (isPublishing.value) return;
    try {
      appLogger.logger.i(
        '[InCall] startPublishing stream=$publishStreamID room=$roomID',
      );
      await ZegoExpressEngine.instance.startPublishingStream(publishStreamID);
    } catch (e) {
      appLogger.logger.e(
        '[InCall] 开始推流失败: $e',
        error: e,
      );
      ToastUtil.show(TranslationKeys.requestFailed.tr);
    }
  }

  Future<void> _stopPublishing() async {
    if (!isPublishing.value) return;
    try {
      await ZegoExpressEngine.instance.stopPublishingStream();
      await ZegoExpressEngine.instance.stopPreview();
    } catch (e) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      appLogger.logger.e('stopPublishing/stopPreview failed: $e');
    }
  }

  // 旧的“每处创建一块播放画布”逻辑已废弃，统一迁移到 attachRemoteTo()

  /// 将远端播放画布挂载到指定宿主（全屏/小窗），保证同一时刻只有一个画布。
  Future<Widget?> attachRemoteTo(CanvasHost host) async {
    try {
      _desiredRemoteHost = host;
      if (!isEngineCreated.value) return null;
      final String? streamID = service.current?.remoteStreamId;
      if (streamID == null || streamID.isEmpty) {
        return null; // 等待流信息到达，由 _rebindRemoteIfNeeded 处理
      }
      // 幂等：如已存在并宿主一致，直接返回
      if (_remoteHost == host && _remoteWidget != null) {
        return _remoteWidget;
      }
      // 如已存在但宿主不同，为避免闪烁，不销毁画布，仅更新宿主标记
      if (_remoteWidget != null && _remoteViewID != null) {
        _remoteHost = host;
        _notifyRemoteChanged();
        return _remoteWidget;
      }
      // 不存在则创建新画布并开始拉流
      _remoteWidget = await ZegoExpressEngine.instance.createCanvasView((
        int viewID,
      ) async {
        _remoteViewID = viewID;
        final canvas = ZegoCanvas.view(_remoteViewID!);
        // 远端画面填充父容器，避免留黑边
        canvas.viewMode = ZegoViewMode.AspectFill;
        await ZegoExpressEngine.instance.startPlayingStream(
          streamID,
          canvas: canvas,
        );
      });
      _remoteHost = host;
      _notifyRemoteChanged();
      return _remoteWidget;
    } catch (_) {
      return null;
    }
  }

  Future<void> _detachRemote() async {
    try {
      final String? streamID = service.current?.remoteStreamId;
      if (_remoteViewID != null) {
        if (streamID != null && streamID.isNotEmpty) {
          await ZegoExpressEngine.instance.stopPlayingStream(streamID);
        }
        await ZegoExpressEngine.instance.destroyCanvasView(_remoteViewID!);
      }
    } catch (_) {}
    _remoteViewID = null;
    _remoteWidget = null;
    _remoteHost = CanvasHost.none;
    _notifyRemoteChanged();
  }

  void _rebindRemoteIfNeeded() {
    if (_remoteWidget != null) return;
    if (_desiredRemoteHost == null) return;
    final String? streamID = service.current?.remoteStreamId;
    if (!isEngineCreated.value) return;
    String? sid = streamID;
    if (sid == null || sid.isEmpty) {
      // 回退到已知的对方流列表
      if (playStreamList.isNotEmpty) {
        try {
          final candidate = playStreamList.firstWhere(
            (e) => e != publishStreamID,
            orElse: () => '',
          );
          if (candidate.isNotEmpty) sid = candidate;
        } catch (_) {}
      }
    }
    if (sid == null || sid.isEmpty) return;
    unawaited(attachRemoteTo(_desiredRemoteHost!));
  }

  // 预览画布：仅在全屏宿主展示；PiP 不展示本地预览
  Future<Widget?> attachPreviewTo(CanvasHost host) async {
    try {
      if (host == CanvasHost.pip) {
        // 小窗不展示预览，直接释放
        await _detachPreview();
        return null;
      }
      if (_previewHost == host && _previewWidget != null) return _previewWidget;
      await _detachPreview();
      _previewWidget = await ZegoExpressEngine.instance.createCanvasView((
        int viewID,
      ) async {
        _previewViewID2 = viewID;
        final canvas = ZegoCanvas.view(_previewViewID2!);
        // 本地预览也使用填充模式，在小窗/全屏都保持铺满
        canvas.viewMode = ZegoViewMode.AspectFill;
        await ZegoExpressEngine.instance.startPreview(canvas: canvas);
      });
      _previewHost = host;
      _notifyPreviewChanged();
      return _previewWidget;
    } catch (_) {
      return null;
    }
  }

  Future<void> _detachPreview() async {
    try {
      if (_previewViewID2 != null) {
        await ZegoExpressEngine.instance.stopPreview();
        await ZegoExpressEngine.instance.destroyCanvasView(_previewViewID2!);
      }
    } catch (_) {}
    _previewViewID2 = null;
    _previewWidget = null;
    _previewHost = CanvasHost.none;
    _notifyPreviewChanged();
  }

  Future<void> _stopPlayingStream(String streamID) async {
    try {
      await ZegoExpressEngine.instance.stopPlayingStream(streamID);
    } catch (e) {
      // 停止拉流失败通常为幂等或已被释放的正常场景，避免打扰用户，仅记录日志
      appLogger.logger.w('stopPlayingStream failed (ignored): $e');
    }
  }

  Future<void> toggleCamera() async {
    final bool next = !service.cameraPreferredOn.value;
    await service.setCameraPreferred(next);
  }

  Future<void> switchCamera() async {
    try {
      final bool next = !isFrontCamera.value;
      await ZegoExpressEngine.instance.useFrontCamera(next);
      isFrontCamera.value = next;
    } catch (e) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      appLogger.logger.e('useFrontCamera failed: $e');
    }
  }

  Future<void> toggleSpeaker() async {
    isSpeakerOn.value = !isSpeakerOn.value;
    try {
      // 优先使用路由到外放（若 SDK 提供），不同平台名称可能不同
      await ZegoExpressEngine.instance.setAudioRouteToSpeaker(
        isSpeakerOn.value,
      );
    } catch (e) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      appLogger.logger.e('setAudioRouteToSpeaker failed: $e');
      isSpeakerOn.value = !isSpeakerOn.value;
    }
  }

  void toggleToolbar() {
    if (!isFullMode.value) return;
    // 工具栏与聊天区显隐一致：以聊天区为单一数据源
    isPublicChatVisible.value = !isPublicChatVisible.value;
    isToolBarVisible.value = isPublicChatVisible.value;
  }

  /// 全屏点击：切换工具栏与聊天区显隐（满足“点击屏幕可隐藏/显示聊天区”）
  void onScreenTap() {
    // 统一入口：以聊天区的显隐为主导，同时驱动工具栏
    togglePublicChatVisibility();
  }

  void toggleMode() {
    isFullMode.value = !isFullMode.value;
    if (!isFullMode.value) {
      isToolBarVisible.value = false;
      isPublicChatVisible.value = false;
    } else {
      isToolBarVisible.value = true;
      isPublicChatVisible.value = true;
      _schedulePublicChatAutoHide();
    }
  }

  // 第三方 Flutter 画中画（in-app）方案接入后，这里将改为触发插件。
  // 目前先保留站内小窗切换逻辑，待插件选型确定后替换。
  Future<void> onEnterInAppPipFallback() async {
    toggleMode();
  }

  void setQuickMessages(List<String> items) {
    quickMessages.assignAll(items);
  }

  void setFreeCardCountdown(int seconds) {
    freeCardCountdown.value = seconds;
  }

  void toggleQuickBar() {
    final bool next = !quickBarVisible.value;
    quickBarVisible.value = next;
    if (next && quickMessages.isEmpty) {
      // 首次展开且尚未加载，尝试加载一次
      unawaited(_loadQuickMessages());
    }
  }

  /// 手动切换公屏聊天区显隐；显示时同时启动 5 秒自动隐藏计时。
  void togglePublicChatVisibility() {
    isPublicChatVisible.value = !isPublicChatVisible.value;
    // 与底部工具栏显隐保持一致
    isToolBarVisible.value = isPublicChatVisible.value;
    if (isPublicChatVisible.value) {
      _schedulePublicChatAutoHide();
    } else {
      try {
        _publicChatAutoHideTimer?.cancel();
      } catch (_) {}
    }
  }

  /// 输入弹层打开时：强制展示公屏与工具栏，并暂停自动隐藏计时
  void onInputSheetOpened() {
    chatPinnedByInputSheet.value = true;
    isPublicChatVisible.value = true;
    isToolBarVisible.value = true;
    try {
      _publicChatAutoHideTimer?.cancel();
    } catch (_) {}
  }

  /// 输入弹层关闭后：恢复自动隐藏逻辑（5 秒无新消息则隐藏）
  void onInputSheetClosed() {
    chatPinnedByInputSheet.value = false;
    chatBottomInset.value = 0.0;
    _schedulePublicChatAutoHide();
  }

  void setChatBottomInset(double inset) {
    chatBottomInset.value = inset;
  }

  /// 启动或重置“5 秒内无新消息则隐藏聊天区”的计时器。
  void _schedulePublicChatAutoHide() {
    if (chatPinnedByInputSheet.value) return; // 输入弹层打开时不自动隐藏
    try {
      _publicChatAutoHideTimer?.cancel();
    } catch (_) {}
    // 基于当前消息条目数做一次性校验，避免与后续新消息冲突
    final int scheduledCount = publicChat.messagesRx.length;
    _publicChatAutoHideTimer = Timer(const Duration(seconds: 5), () {
      // 若在 5 秒内消息条数未变化，则隐藏；否则视为有新消息抵达（已有新的定时器接管）
      if (!Get.isRegistered<CallInCallLogic>()) return;
      if (publicChat.messagesRx.length == scheduledCount) {
        isPublicChatVisible.value = false;
        isToolBarVisible.value = false; // 一致隐藏
      }
    });
  }

  // 供视图读取礼物浮层列表
  List<chat.ChatGiftFloatData> get giftFloatBubbles =>
      _giftState.giftFloatBubbles;

  int get retentionSecondsLeft => _retentionSecondsLeft();

  Future<void> confirmHangup() => _executeHangup();

  Future<void> _loadQuickMessages() async {
    try {
      final int peerUid = service.current?.peerUid ?? 0;
      if (peerUid <= 0) return;
      final im.GetQuickMessageResponseData resp =
          await im_req.ImRequest.getQuickMessage(
        peerUid: peerUid,
        pageType: im_req.QuickMessagePageType.video,
      );
      final List<String> items = resp.showLang;
      if (items.isNotEmpty) quickMessages.assignAll(items.take(10));
    } catch (e) {
      // 静默失败
    }
  }

  Future<void> sendQuickMessage(String text) async {
    final s = service.current;
    if (s == null) return;
    final String value = text.trim();
    if (value.isEmpty) return;
    // 视频通话内的公屏消息：通过视频 IM 专用接口发送
    final Map<String, dynamic> content = <String, dynamic>{
      'text_content': <String, dynamic>{'content': value},
    };
    try {
      await im_req.ImRequest.sendVideoMessage(
        msgType: 1, // 文本消息
        content: content,
        receiverUid: s.peerUid,
        from: 1, // 1 表示来自视频通话
        liveId: s.liveId,
      );
    } catch (_) {}
  }

  /// 真实输入框发送文本消息
  Future<bool> sendTypedMessage() async {
    final s = service.current;
    if (s == null) return false;
    final String value = textInputController.text.trim();
    if (value.isEmpty) return false;
    if (isSendingText.value) return false;
    isSendingText.value = true;
    try {
      final Map<String, dynamic> content = <String, dynamic>{
        'text_content': <String, dynamic>{'content': value},
      };
      await im_req.ImRequest.sendVideoMessage(
        msgType: 1,
        content: content,
        receiverUid: s.peerUid,
        from: 1,
        liveId: s.liveId,
      );
      textInputController.clear();
      return true;
    } catch (e) {
      ToastUtil.show(TranslationKeys.requestFailed.tr);
      return false;
    } finally {
      if (Get.isRegistered<CallInCallLogic>()) {
        isSendingText.value = false;
      }
    }
  }

  void _subscribeGiftFloat() {
    _giftSub?.cancel();
    _giftSub = EventBusService.to.on<ImPeerMessageEvent>().listen((event) {
      final s = service.current;
      if (s == null) return;
      final int peerUid = s.peerUid;
      for (final im.SocketImPeerMessageData m in event.socketMessages) {
        final im.ContactsMessageData? msg = m.linkMsg?.info;
        if (msg == null) continue;
        if (msg.msgType != im.ContactsMessageType.gift) continue;
        if (msg.senderUid == null) continue;
        final int sender = (msg.senderUid ?? 0).toInt();
        if (sender != peerUid) continue; // 只展示对方送礼
        final im.GiftMessageContentData? gift = msg.content?.giftContent;
        if (gift == null) continue;
        final giftItem = GiftWallItem(
          giftId: gift.giftId,
          giftNameI18n: gift.giftNameI18N,
          resUrl: gift.giftPic,
          iconUrl: gift.giftPic,
          price: gift.giftPrice,
        );
        // 发送人信息来自消息体 info.send_user，而不是 link_msg
        final String senderName = msg.sendUser?.nick ?? s.peerNickname;
        final String senderAvatar = msg.sendUser?.portrait ?? s.peerAvatar;
        _giftFloatController.enqueueLocalGift(
          gift: giftItem,
          quantity: gift.num ?? 1,
          senderName: senderName,
          senderAvatar: senderAvatar,
        );
      }
    });
  }

  // 公屏监听由 PublicChatController.attach/detach 负责

  // 旧的公屏与翻译逻辑已迁移到 PublicChatController

  Future<void> _cleanupResources() async {
    try {
      // 先尝试释放远端/预览画布（新方案）
      try {
        await _detachRemote();
      } catch (_) {}
      try {
        await _detachPreview();
      } catch (_) {}
      // 向后兼容：清理旧方案中的画布 ID
      if (previewViewID != null) {
        await ZegoExpressEngine.instance.destroyCanvasView(previewViewID!);
        previewViewID = null;
        previewViewWidget.value = null;
      }
      if (playViewID != null) {
        await ZegoExpressEngine.instance.destroyCanvasView(playViewID!);
        playViewID = null;
        playViewWidget.value = null;
      }
      if (isInRoom.value) {
        await leaveRoom();
      }
      if (isEngineCreated.value) {
        await ZegoExpressEngine.destroyEngine();
        isEngineCreated.value = false;
      }
    } catch (e) {
      debugPrint('清理资源失败: $e');
    }
  }
}
