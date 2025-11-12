import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/logger/app_logger.dart';
import 'package:zego_express_engine/zego_express_engine.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
// 无需 rootBundle 与原始 RGBA 送帧（Flutter 3.22.1 暂未公开发送 API）

import '../../core/permissions/permission_manager.dart';
import '../../i18n/index.dart';
import '../../services/user_service.dart';
import '../../features/call/service/call_service.dart';
import '../../features/call/domain/call_state.dart';
import '../../core/http/request/link.dart';
import '../../core/http/request/im.dart' as im_req;
import '../../data/repository/im_repository.dart';
import '../../services/im_facade.dart';
import '../../data/models/im_models.dart' as im;
import '../../data/models/gift_models.dart';
import '../../core/http/request/gift.dart';
import '../../features/gift_wall/gift_wall_controller.dart';
import '../../features/gift_wall/gift_wall_coordinator.dart';
import '../../widgets/gift_selection_sheet.dart';
import '../../services/event_bus_service.dart';
import '../../services/events/im_events.dart';
import '../../services/app_config_service.dart';
// TranslationService 已由 i18n/index.dart 导出，无需重复导入
import '../../data/local/database/translation_cache_local_data_source.dart';
import '../../core/http/request/app.dart';
import '../../gen/assets.gen.dart';
import '../chat/chat_state.dart' as chat;
import '../chat/controllers/chat_gift_float_controller.dart';
import '../chat/controllers/chat_text_float_controller.dart';
import 'models/call_public_message.dart';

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
  // 预览小窗拖动位置
  final RxDouble previewLeft = 0.0.obs;
  final RxDouble previewTop = 0.0.obs;
  final RxBool previewDragging = false.obs;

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

  // 公屏消息（持久列表）
  final RxList<CallPublicMessage> publicMessages = <CallPublicMessage>[].obs;
  // 兼容视图层访问（部分分析器缓存问题）：提供同义 getter
  RxList<CallPublicMessage> get publicMessagesRx => publicMessages;

  // 文本翻译缓存（原文 + 目标语言 → 译文），避免重复请求
  static final LinkedHashMap<String, String> _translationCache =
      LinkedHashMap<String, String>();
  static const int _translationCacheMax = 500; // 简易 LRU 上限

  String? _getCachedTranslation(String lang, String text) {
    final String key = '$lang|$text';
    final String? val = _translationCache.remove(key);
    if (val != null) {
      // 触发最近使用：移除再插入末尾
      _translationCache[key] = val;
    }
    return val;
  }

  void _saveTranslationCache(String lang, String text, String translated) {
    final String key = '$lang|$text';
    _translationCache.remove(key);
    _translationCache[key] = translated;
    while (_translationCache.length > _translationCacheMax) {
      _translationCache.remove(_translationCache.keys.first);
    }
  }

  // 礼物弹窗使用的控制器 tag
  static const String _giftControllerTag = 'call_incall_gift';

  @override
  void onInit() {
    super.onInit();
    // 保持常亮，避免通话中熄屏
    try {
      WakelockPlus.enable();
    } catch (_) {}
    // 监听应用生命周期
    try {
      WidgetsBinding.instance.addObserver(this);
    } catch (_) {}
    // 初始化摄像头状态按全局偏好，并与之保持同步
    ever<bool>(service.cameraPreferredOn, (bool on) async {
      try {
        await ZegoExpressEngine.instance.enableCamera(on);
        if (on) {
          unawaited(attachPreviewTo(CanvasHost.full));
        } else {
          unawaited(_applyDummyImagePath());
          await _detachPreview();
        }
      } catch (e) {
        appLogger.e('sync camera on=$on failed: $e');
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
    _subscribeChatFloat();
    _subscribeChatFloatFromMedia();

    // 监听自动翻译开关变化：打开后对最近消息尝试补翻译；关闭后恢复“翻译”按钮。
    ever<bool>(AppConfigService.to.autoTranslateText, (bool enabled) {
      if (enabled) {
        int processed = 0;
        for (final CallPublicMessage m in publicMessages.reversed) {
          if (processed >= 20) break; // 限制批量请求数量，避免瞬时压力
          if (!m.isMine && (m.translatedText == null || m.translatedText!.isEmpty) && !m.isTranslating) {
            processed++;
            unawaited(_translatePublicMessage(m));
          }
        }
      } else {
        // 关闭自动翻译后，不做批量操作；按钮显隐由视图根据翻译状态计算
        publicMessages.refresh();
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    _stateSub?.cancel();
    _tokenRefreshTimer?.cancel();
    _cleanupResources();
    _giftSub?.cancel();
    _chatTextSub?.cancel();
    _chatMediaSub?.cancel();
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
        } catch (e) {
          SmartDialog.showToast(TranslationKeys.requestFailed.tr);
          appLogger.e('payGiftOrder failed: $e');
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
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> onHangup() async {
    if (isHangupLoading.value) return;
    isHangupLoading.value = true;
    try {
      await _call.hangup();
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
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      appLogger.e('init zego engine failed: $e');
    }
  }

  /// 设置关闭摄像头时所推送的静态图片路径
  Future<void> _applyDummyImagePath() async {
    try {
      final String lang = (Get.locale?.languageCode ?? '').toLowerCase();
      final String assetPath = lang == 'ar'
          ? Assets.images.noVideoBgAr.path
          : Assets.images.noVideoBg.path;
      // Flutter 侧使用 flutter-asset:// 前缀
      final String filePath = 'flutter-asset://$assetPath';
      final params = ZegoDummyCaptureImageParams(
        filePath,
        ZegoDummyCaptureImageMode.Manual,
      );
      await ZegoExpressEngine.instance.setDummyCaptureImageParams(
        params,
        ZegoPublishChannel.Main,
      );
      appLogger.i('[InCall] dummy image configured: $filePath');
    } catch (e) {
      appLogger.w('setDummyCaptureImagePath failed: $e');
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
          appLogger.i(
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
          appLogger.i(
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
          appLogger.i(
            '[InCall] onPlayerStateUpdate stream=$streamID state=$state err=$errorCode',
          );
        };

    ZegoExpressEngine.onPublisherDummyCaptureImagePathError =
        (int errorCode, String path, ZegoPublishChannel channel) {
          appLogger.w(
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
                  appLogger.i('[InCall] renewToken success for room=$roomID');
                } catch (e) {
                  appLogger.w(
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
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      appLogger.e('loginRoom failed: $e');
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
      await ZegoExpressEngine.instance.logoutRoom(roomID);
    } catch (e) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      appLogger.e('logoutRoom failed: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _startPublishing() async {
    if (isPublishing.value) return;
    try {
      appLogger.i(
        '[InCall] startPublishing stream=$publishStreamID room=$roomID',
      );
      await ZegoExpressEngine.instance.startPublishingStream(publishStreamID);
    } catch (e) {
      appLogger.e('[InCall] 开始推流失败: $e', e, null);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  Future<void> _stopPublishing() async {
    if (!isPublishing.value) return;
    try {
      await ZegoExpressEngine.instance.stopPublishingStream();
      await ZegoExpressEngine.instance.stopPreview();
    } catch (e) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      appLogger.e('stopPublishing/stopPreview failed: $e');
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
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      appLogger.e('stopPlayingStream failed: $e');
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
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      appLogger.e('useFrontCamera failed: $e');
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
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      appLogger.e('setAudioRouteToSpeaker failed: $e');
      isSpeakerOn.value = !isSpeakerOn.value;
    }
  }

  void toggleToolbar() {
    if (!isFullMode.value) return;
    isToolBarVisible.value = !isToolBarVisible.value;
  }

  void toggleMode() {
    isFullMode.value = !isFullMode.value;
    if (!isFullMode.value) {
      isToolBarVisible.value = false;
    } else {
      isToolBarVisible.value = true;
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
    quickBarVisible.value = !quickBarVisible.value;
  }

  // 供视图读取礼物浮层列表
  List<chat.ChatGiftFloatData> get giftFloatBubbles =>
      _giftState.giftFloatBubbles;

  Future<void> _loadQuickMessages() async {
    try {
      final int peerUid = service.current?.peerUid ?? 0;
      if (peerUid <= 0) return;
      final im.GetQuickMessageResponseData resp =
          await im_req.ImRequest.getQuickMessage(peerUid: peerUid, pageType: 1);
      final List<String> items = resp.showLang;
      if (items.isNotEmpty) quickMessages.assignAll(items.take(10));
    } catch (e) {
      // 静默失败
    }
  }

  Future<void> sendQuickMessage(String text) async {
    final s = service.current;
    if (s == null) return;
    final String contactKey = ImRepository.contactKeyFor(peerUid: s.peerUid);
    try {
      await ImFacade.to.sendTextMessage(
        contactId: contactKey,
        peerUid: s.peerUid,
        text: text,
        peerName: s.peerNickname,
        peerAvatar: s.peerAvatar,
      );
      final String? selfAvatar = UserService.to.userInfo?.portrait;
      _appendPublic(
        text: text,
        isMine: true,
        senderName: UserService.to.userInfo?.nick,
        avatarUrl: selfAvatar,
      );
    } catch (_) {}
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

  void _subscribeChatFloat() {
    _chatTextSub?.cancel();
    _chatTextSub = EventBusService.to.on<ImPeerMessageEvent>().listen((event) {
      final s = service.current;
      if (s == null) return;
      // final int peerUid = s.peerUid; // 不再需要，使用 myUid 判定 isMine
      for (final im.SocketImPeerMessageData m in event.socketMessages) {
        final im.ContactsMessageData? msg = m.linkMsg?.info;
        if (msg == null) continue;
        if (msg.msgType == im.ContactsMessageType.text) {
          final int sender = (msg.senderUid ?? 0).toInt();
          final int myUid = UserService.to.uid ?? 0;
          final String text = msg.content?.textContent?.content?.trim() ?? '';
          if (text.isEmpty) continue;
          _appendPublic(
            text: text,
            isMine: sender == myUid,
            senderName: msg.sendUser?.nick,
            avatarUrl: msg.sendUser?.portrait,
          );
        }
      }
    });
  }

  /// 从多媒体长链事件中抽取通话内文本消息（msg_1v1）并显示到公屏
  void _subscribeChatFloatFromMedia() {
    _chatMediaSub?.cancel();
    _chatMediaSub = EventBusService.to.on<ImMediaMessageEvent>().listen((
      event,
    ) {
      final s = service.current;
      if (s == null) return;
      // no need for peerUid here; using myUid to determine ownership
      for (final im.SocketMediaMessageData m in event.messages) {
        final im.SocketMediaLongLinkMessageData? link = m.linkMsg;
        if (link == null) continue;
        if (link.tp != im.MediaLongLinkMsgType.msg1v1) continue;
        final int sender = (link.senderUid ?? 0).toInt();
        final int myUid = UserService.to.uid ?? 0;
        final String text = link.content?.textContent?.content?.trim() ?? '';
        if (text.isEmpty) continue;
        _appendPublic(
          text: text,
          isMine: sender == myUid,
          senderName: link.sendUser?.nick,
          avatarUrl: link.sendUser?.portrait,
        );
      }
    });
  }

  void _appendPublic({
    required String text,
    required bool isMine,
    String? senderName,
    String? avatarUrl,
  }) {
    final msg = CallPublicMessage(
      id: 'cpm_${DateTime.now().microsecondsSinceEpoch}',
      text: text,
      isMine: isMine,
      senderName: senderName,
      avatarUrl: avatarUrl,
      timestamp: DateTime.now(),
    );
    publicMessages.add(msg);
    // 自动翻译：对非本人消息先查缓存，命中则直接展示，否则请求
    if (!isMine && AppConfigService.to.autoTranslateText.value) {
      final String lang = TranslationService.to.currentLanguage.toLowerCase();
      final String? mem = _getCachedTranslation(lang, msg.text);
      if (mem != null && mem.isNotEmpty) {
        msg.translatedText = mem;
        publicMessages.refresh();
      } else {
        // 尝试命中本地持久化缓存
        unawaited(() async {
          try {
            final ds = Get.find<TranslationCacheLocalDataSource>();
            final String? local = await ds.getTranslation(lang: lang, text: msg.text);
            if (local != null && local.isNotEmpty) {
              _saveTranslationCache(lang, msg.text, local);
              msg.translatedText = local;
              publicMessages.refresh();
            } else {
              // 未命中再走网络
              await _translatePublicMessage(msg);
            }
          } catch (_) {
            await _translatePublicMessage(msg);
          }
        }());
      }
    }
  }

  /// 翻译通话公屏消息（最小干扰：失败只记日志，不弹 Toast）。
  Future<void> _translatePublicMessage(CallPublicMessage msg) async {
    if (msg.isTranslating || (msg.translatedText != null && msg.translatedText!.isNotEmpty)) {
      return;
    }
    msg.isTranslating = true;
    publicMessages.refresh();
    try {
      final String target = TranslationService.to.currentLanguage.toLowerCase();
      if (target.isEmpty) {
        return;
      }
      // 先查缓存
      final String? mem = _getCachedTranslation(target, msg.text);
      if (mem != null && mem.isNotEmpty) {
        msg.translatedText = mem;
        return;
      }
      // Drift 命中直接返回
      try {
        final ds = Get.find<TranslationCacheLocalDataSource>();
        final String? local = await ds.getTranslation(lang: target, text: msg.text);
        if (local != null && local.isNotEmpty) {
          _saveTranslationCache(target, msg.text, local);
          msg.translatedText = local;
          return;
        }
      } catch (_) {}
      final resp = await AppRequest.translate(texts: <String>[msg.text], targetLang: target);
      if (resp.translates.isNotEmpty) {
        final String t = resp.translates.first.trim();
        if (t.isNotEmpty) {
          msg.translatedText = t;
          _saveTranslationCache(target, msg.text, t);
          // 写入持久化缓存
          try {
            final ds = Get.find<TranslationCacheLocalDataSource>();
            await ds.putTranslation(lang: target, text: msg.text, translation: t);
          } catch (_) {}
        }
      }
    } catch (e, s) {
      // 仅打印日志，遵循“最小干扰”
      appLogger.e('[InCall] translate public msg failed: $e', e, s);
    } finally {
      msg.isTranslating = false;
      publicMessages.refresh();
    }
  }

  // 提供给视图调用的公开方法（避免跨文件访问私有方法）。
  Future<void> translatePublicMessage(CallPublicMessage msg) =>
      _translatePublicMessage(msg);

  Future<void> _cleanupResources() async {
    try {
      if (isInRoom.value) {
        await leaveRoom();
      }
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
      if (isEngineCreated.value) {
        await ZegoExpressEngine.destroyEngine();
        isEngineCreated.value = false;
      }
    } catch (e) {
      debugPrint('清理资源失败: $e');
    }
  }
}
