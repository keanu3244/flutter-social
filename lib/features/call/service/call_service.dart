import 'dart:async';
import 'dart:collection';

import 'package:audio_session/audio_session.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:inke_1v1_demo/core/utils/track.dart';
import 'package:inke_1v1_demo/core/utils/toast_util.dart';
import 'package:inke_1v1_demo/data/models/im_models.dart' as im;
import 'package:inke_1v1_demo/pages/call/call_incall_logic.dart';
import 'package:inke_1v1_demo/pages/call/call_ringing_logic.dart';
import 'package:inke_1v1_demo/services/event_bus_service.dart';
import 'package:inke_1v1_demo/services/events/call_events.dart';
import 'package:inke_1v1_demo/services/events/im_events.dart';
import 'package:inke_1v1_demo/services/user_service.dart';
import 'package:inke_1v1_demo/services/app_config_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:video_player/video_player.dart';

import '../../../constants/recharge_from.dart';
import '../../../core/error/app_exceptions.dart';
import '../../../core/http/request/link.dart';
import '../../../core/http/request/user.dart' as user_req;
import '../../../core/permissions/permission_manager.dart';
import '../../../data/models/link_models.dart';
import '../../../data/models/user_models.dart' as um;
import '../../../data/models/user_models.dart' show AppI18nShowLangExtension;
import '../../../gen/assets.gen.dart';
import '../../../i18n/translation_keys.dart';
import '../../../services/encrypted_asset_loader.dart';
import '../../../widgets/coin_store_bottom_sheet.dart';
import '../../../widgets/first_charge_dialog.dart';
import '../../../services/goods_service.dart';
import '../../call/domain/call_role.dart';
import '../../call/domain/call_session.dart';
import '../../call/domain/call_state.dart';
import '../../pip/call_overlay_controller.dart';
import '../../pip/pip_service.dart';
import '../coordinator/call_coordinator.dart';
import '../domain/call_end_reason.dart';

export '../domain/call_end_reason.dart';
// permission handling is unified in PermissionManager

/// 通话服务：
/// - 订阅长链媒体事件并维护单会话状态机
/// - 对外提供呼叫/接听/拒绝/挂断等 API
class CallService extends GetxService {
  static CallService get to => Get.find<CallService>();

  final EventBusService _bus = EventBusService.to;

  // 当前会话与状态
  final Rx<CallSession?> _current = Rx<CallSession?>(null);
  final Rx<CallState> _state = CallState.idle.obs;
  final Rx<um.UserInfo?> _peerUser = Rx<um.UserInfo?>(null);

  CallSession? get current => _current.value;

  CallState get state => _state.value;

  um.UserInfo? get peerUser => _peerUser.value;

  Stream<um.UserInfo?> watchPeerUser() => _peerUser.stream;

  Stream<CallState> watchState() => _state.stream;

  /// 响铃音频播放器，仅在响铃阶段使用。
  final AudioPlayer _ringPlayer = AudioPlayer();
  bool _isRinging = false;
  // 标记是否已请求停止铃声（用于处理异步启动期间的停止请求竞态）
  bool _ringtoneStopRequested = false;

  // 呼叫/来电 60s 超时
  static const Duration _ringingTimeout = Duration(seconds: 60);
  // 加白模式假呼叫超时时间（模拟对方未接听）
  static const Duration _fakeCallTimeout = Duration(seconds: 8);
  Timer? _ringingTimer;
  // 假呼叫定时器（加白模式专用）
  Timer? _fakeCallTimer;
  CancelToken? _peerFetchCancel;

  // 标记当前是否为假呼叫模式
  bool _isFakeCall = false;

  // ==================== 机器人通话状态 ====================

  /// 标记当前是否为机器人通话模式
  bool _isRobotCall = false;

  /// 是否正在处理机器人通话（防止重复触发）
  bool _robotCallProcessing = false;

  /// 机器人呼入超时定时器（30 秒）
  Timer? _robotIncomingTimer;

  /// 机器人主动呼叫时自动接听定时器（5 秒）
  Timer? _robotAutoAnswerTimer;

  /// 机器人通话计时定时器
  Timer? _robotCallDurationTimer;

  /// 机器人通话时长（秒）
  final RxInt robotCallSeconds = 0.obs;

  // ==================== 机器人视频播放器（服务层管理，避免小窗/全屏切换时重建） ====================

  /// 机器人视频播放器控制器（通话期间保持活跃）
  VideoPlayerController? _robotVideoController;

  /// 机器人视频是否已初始化
  final RxBool robotVideoInitialized = false.obs;

  /// 防止视频结束事件重复触发
  bool _robotVideoHasTriggeredEnd = false;

  /// 获取机器人视频播放器（供 UI 层使用）
  VideoPlayerController? get robotVideoController => _robotVideoController;

  static const Duration _robotIncomingTimeout = Duration(seconds: 30);
  static const Duration _robotAutoAnswerDelay = Duration(seconds: 5);
  static const Duration _robotMaxCallDuration = Duration(minutes: 300);

  // 去重：已处理过的 (liveId,tp) 组合 + 时间，便于定期清理
  final LinkedHashMap<String, DateTime> _handledMarks = LinkedHashMap<String, DateTime>();

  // 标记是否正在执行结束通话操作（挂断/取消），防止期间处理 media.answer/connected 导致状态紊乱
  bool _isEnding = false;

  // 标记正在处理的来电 liveId（用于处理来电期间收到取消/挂断的竞态）
  String? _pendingIncomingLiveId;

  late final StreamSubscription _subscription;

  /// 最近一次结束通话的原因（仅用于调试与问题分析）。
  CallEndReason? _lastEndReason;

  CallEndReason? get lastEndReason => _lastEndReason;

  // 全局摄像头偏好（默认开），仅在当前会话周期内有效，不做持久化
  final RxBool cameraPreferredOn = true.obs;

  bool get cameraPreferredDefault => cameraPreferredOn.value;

  Future<void> setCameraPreferred(bool on) async {
    cameraPreferredOn.value = on;
    final CallSession? s = _current.value;
    if (s != null) {
      s.cameraOnPreferred = on;
      _current.refresh();
    }
  }

  /// 切换摄像头偏好：优先以当前会话值为基准，否则以全局默认为基准
  void toggleCameraPreferred() {
    final bool base = _current.value?.cameraOnPreferred ?? cameraPreferredOn.value;
    unawaited(setCameraPreferred(!base));
  }

  @override
  void onInit() {
    super.onInit();
    _subscription = _bus.on<ImMediaMessageEvent>().listen(_onMediaEvents);
  }

  @override
  void onClose() {
    _subscription.cancel();
    _cancelTimeout();
    _cancelFakeCallTimeout();
    _cancelRobotTimers();
    // 释放机器人视频播放器
    unawaited(releaseRobotVideo());
    // 释放响铃播放器资源
    try {
      _isRinging = false;
      _ringPlayer.dispose();
    } catch (_) {}
    super.onClose();
  }

  /// 发起呼叫（仅在空闲态允许）。
  /// 成功后立即进入"呼叫页（呼出）"，等待 `media.answer`。
  /// 加白模式下执行假呼叫：不调用真实接口，模拟一段时间后自动结束。
  Future<void> callUser({
    required int peerUid,
    im.MediaType mediaType = im.MediaType.video,
    required CallFrom source,
  }) async {
    if (_state.value != CallState.idle) {
      appLogger.logger.w('Call ignored: state=${_state.value} busy');
      ToastUtil.show(TranslationKeys.callBusyNoOperation.tr);
      return;
    }
    final int? selfUid = UserService.to.uid;
    if (selfUid == null || selfUid <= 0) return;

    // 加白模式：执行假呼叫
    if (AppConfigService.to.hasJiaBai) {
      await _startFakeCall(peerUid: peerUid, mediaType: mediaType);
      return;
    }

    try {
      // 1) 申请权限（相机+麦克风），未通过则中断
      final bool granted = await PermissionManager.ensureCallPermissions();
      if (!granted) return;
      // 2) 显示 loading，直到“呼叫成功 + 用户资料获取成功”
      SmartDialog.showLoading();

      // 统一规范后端接收的呼叫来源，避免后端针对部分来源的特殊逻辑导致通话稳定性差异。
      // source 仍用于本地统计/充值入口等，发送给后端的 callFrom 使用归一化后的值。
      final CallFrom backendFrom = _normalizeCallFrom(source);

      // 3) 并发：呼叫接口 + 获取对方资料，同时完成以提升速度
      final results = await Future.wait([
        LinkRequest.call(
          peerId: peerUid,
          mediaType: mediaType.value,
          callFrom: backendFrom,
        ),
        user_req.UserRequest.getUserInfo(peerUid),
      ]);
      final LinkCallResponse res = results[0] as LinkCallResponse;
      final um.UserInfo info = results[1] as um.UserInfo;

      // 以接口返回的 liveId 建立会话；使用资料覆盖昵称/头像
      final CallSession session = CallSession(
        liveId: res.liveId,
        peerUid: peerUid,
        peerNickname: (info.nick.trim().isNotEmpty ? info.nick.trim() : peerUid.toString()),
        peerAvatar: (info.portrait.trim().isNotEmpty ? info.portrait.trim() : ''),
        role: CallRole.caller,
        mediaType: mediaType,
        costUnit: res.costUnit.toInt(),
        cameraOnPreferred: cameraPreferredDefault,
      );
      _peerUser.value = info;
      _enterRinging(session, outgoing: true);
      SmartDialog.dismiss(status: SmartStatus.loading);
    } on ServerException catch (e, s) {
      appLogger.logger.e(
        'callUser failed(server): ${e.message}',
        error: e,
        stackTrace: s,
      );
      SmartDialog.dismiss(status: SmartStatus.loading);
      if (e.statusCode == 20000) {
        // 金币不足：提示服务端文案并拉起金币商店（根据来源映射）
        ToastUtil.show(e.message);
        try {
          await CoinStoreBottomSheet.show(from: _rechargeFromFor(source));
        } catch (_) {}
      } else {
        ToastUtil.show(e.message);
      }
    } catch (e, s) {
      appLogger.logger.e(
        'callUser failed: $e',
        error: e,
        stackTrace: s,
      );
      SmartDialog.dismiss(status: SmartStatus.loading);
      ToastUtil.show(TranslationKeys.requestFailed.tr);
    }
  }

  /// 将呼叫来源映射为充值来源，便于统计来源并展示更贴近的场景
  RechargeFrom _rechargeFromFor(CallFrom src) {
    switch (src) {
      case CallFrom.home:
      case CallFrom.homeAll:
      case CallFrom.homeAsian:
      case CallFrom.homeEnglish:
        return RechargeFrom.videoHome;
      case CallFrom.profile:
        return RechargeFrom.videoProfile;
      case CallFrom.imChat:
      case CallFrom.imCallRecord:
        return RechargeFrom.videoIm;
      case CallFrom.callHistory:
        return RechargeFrom.callHistory;
      case CallFrom.speedEntry:
        return RechargeFrom.speedMatch;
      case CallFrom.intimate:
        return RechargeFrom.intimacyList;
      case CallFrom.other:
        return RechargeFrom.videoHome;
    }
  }

  /// 归一化发送给后端的呼叫来源：
  /// - 为了规避后端针对部分 call_from 的特殊逻辑导致通话稳定性差异，
  ///   这里将“资料页/聊天/其它入口”的呼叫统一归并为与首页一致的来源。
  /// - 本地仍可通过原始 source 做埋点与充值来源统计，不受影响。
  CallFrom _normalizeCallFrom(CallFrom raw) {
    switch (raw) {
      case CallFrom.profile:
      case CallFrom.imChat:
      case CallFrom.callHistory:
      case CallFrom.intimate:
      case CallFrom.other:
        return CallFrom.home;
      default:
        return raw;
    }
  }

  /// 来电接听/拒绝
  /// 约定：不再乐观切到通话页面，等待服务端成功（media.answer/connected）再切。
  Future<void> answerIncoming({required bool accepted}) async {
    final CallSession? s = _current.value;
    if (s == null) return;
    // 接听/拒接仅允许在响铃态触发（避免 UI 乐观后重复触发）
    if (_state.value != CallState.ringingIncoming) return;

    // 机器人通话使用单独的接听逻辑（调用 /api/link/v1/call-session 接口）
    if (s.isRobotCall) {
      await answerRobotIncoming(accepted: accepted);
      return;
    }

    // 真人通话使用 /api/luvcall/v1/link/answer 接口
    try {
      // 接听前必须申请摄像头+麦克风权限
      if (accepted) {
        final bool granted = await PermissionManager.ensureCallPermissions();
        if (!granted) return;
      }
      await LinkRequest.answer(
        peerId: s.peerUid,
        liveId: s.liveId,
        accepted: accepted,
        mediaType: s.mediaType.value,
      );
      if (!accepted) {
        _endAndClose(reason: CallEndReason.answerRejected);
      }
    } on ServerException catch (e, st) {
      appLogger.logger.e(
        'answerIncoming failed: ${e.message}',
        error: e,
        stackTrace: st,
      );
      // 业务码 400：接听失败 → 弹 toast 并关闭来电状态
      if (e.statusCode == 400 && accepted) {
        ToastUtil.show(e.message);
        _endAndClose(reason: CallEndReason.answerFailed);
        return;
      }
      // 业务码 20000：余额不足 → 弹 toast 并拉起金币商店弹窗（来源：接听来电）
      if (e.statusCode == 20000 && accepted) {
        // 业务要求：toast 先弹，再拉起金币商店
        ToastUtil.show(e.message);
        // 确保 toast 先渲染一帧；避免与底部弹窗竞争动画层级
        await Future<void>.delayed(const Duration(milliseconds: 350));
        if (_state.value == CallState.ringingIncoming) {
          // 不使用 await：金币商店是底部弹窗，不影响来电界面显示
          // 用户可以边看商店边等待，关闭商店后来电界面自然还在
          // 避免 await 期间对方挂断导致的状态紊乱
          unawaited(CoinStoreBottomSheet.show(from: RechargeFrom.callAnswer));
        }
        return; // 保持在响铃页，等待用户处理
      }
      // 其他服务端错误：统一 toast
      ToastUtil.show(e.message);
      // 回滚到响铃
      if (accepted) {
        _state.value = CallState.ringingIncoming;
        try {
          CallUiOverlayController.to.showRinging();
        } catch (_) {}
      }
    } catch (e, st) {
      appLogger.logger.e(
        'answerIncoming failed: $e',
        error: e,
        stackTrace: st,
      );
      // 回滚到响铃
      if (accepted) {
        _state.value = CallState.ringingIncoming;
        try {
          CallUiOverlayController.to.showRinging();
        } catch (_) {}
      }
    }
  }

  /// 取消呼出（响铃阶段）
  Future<void> cancelOutgoing() async {
    final CallSession? s = _current.value;
    if (s == null) return;
    if (_state.value != CallState.ringingOutgoing) return;

    // 假呼叫模式：直接结束，不调用接口
    if (_isFakeCall) {
      await cancelFakeCall();
      return;
    }

    // 机器人通话使用单独的取消逻辑（调用 /api/link/v1/call-session 接口）
    // 与 H5 一致：非通话中状态挂断 status=3（拒绝）
    if (s.isRobotCall) {
      await _robotHangup(status: 3); // 3=拒绝
      return;
    }

    // 真人通话使用 /api/luvcall/v1/link/cancel 接口
    _isEnding = true;
    try {
      await LinkRequest.cancelCall(peerId: s.peerUid, liveId: s.liveId);
    } catch (e, st) {
      appLogger.logger.e(
        'cancelOutgoing failed: $e',
        error: e,
        stackTrace: st,
      );
    } finally {
      _isEnding = false;
      _endAndClose(reason: CallEndReason.cancelOutgoing);
    }
  }

  /// 来电阶段拒接（调用 answer 接口，accepted 传 false）
  Future<void> rejectIncoming() async {
    final CallSession? s = _current.value;
    if (s == null) return;
    if (_state.value != CallState.ringingIncoming) return;

    // 机器人通话使用单独的拒接逻辑（调用 /api/link/v1/call-session 接口）
    if (s.isRobotCall) {
      await answerRobotIncoming(accepted: false);
      return;
    }

    // 真人通话使用 /api/luvcall/v1/link/answer 接口
    _isEnding = true;
    try {
      await LinkRequest.answer(
        peerId: s.peerUid,
        liveId: s.liveId,
        accepted: false,
        mediaType: s.mediaType.value,
      );
    } catch (e, st) {
      appLogger.logger.e(
        'rejectIncoming failed: $e',
        error: e,
        stackTrace: st,
      );
    } finally {
      _isEnding = false;
      _endAndClose(reason: CallEndReason.rejectIncoming);
    }
  }

  /// 通话中挂断
  Future<void> hangup() async {
    final CallSession? s = _current.value;
    if (s == null) return;
    if (_state.value != CallState.inCall && _state.value != CallState.connecting) {
      return;
    }

    // 机器人通话使用单独的挂断逻辑（调用 /api/link/v1/call-session 接口）
    if (s.isRobotCall) {
      await _robotHangup(status: 2); // 2=挂断
      return;
    }

    // 真人通话使用 /api/luvcall/v1/link/hang-up 接口
    _isEnding = true;
    try {
      await LinkRequest.hangup(liveId: s.liveId);
    } catch (e, st) {
      appLogger.logger.e(
        'hangup failed: $e',
        error: e,
        stackTrace: st,
      );
    } finally {
      _isEnding = false;
      _endAndClose(reason: CallEndReason.manualHangup);
    }
  }

  // ====== 事件处理 ======

  void _onMediaEvents(ImMediaMessageEvent event) {
    for (final im.SocketMediaMessageData msg in event.messages) {
      final im.SocketMediaLongLinkMessageData? link = msg.linkMsg;
      if (link == null) continue;
      final String liveId = link.liveId ?? msg.liveId ?? '';
      final String mark = '$liveId#${link.tp?.value ?? 'unknown'}';
      if (liveId.isEmpty) continue;
      if (_handledMarks.containsKey(mark)) continue; // 幂等去重

      appLogger.logger.i(
        '[CallService] recv ${link.tp?.value} liveId=$liveId accepted=${link.accepted} costUnit=${link.costUnit}',
      );
      _handledMarks[mark] = DateTime.now();
      _shrinkHandledMarks();
      switch (link.tp) {
        case im.MediaLongLinkMsgType.mediaCall:
          // 收到来电 长链，自己呼叫不会触发，只有收到对方来电才会触发这个长链
          // 先拉取用户信息，再展示来电 UI（避免小窗中信息不全）
          unawaited(_handleMediaCall(liveId: liveId, data: link));
          break;
        case im.MediaLongLinkMsgType.mediaAnswer:
          // 应答长链，自己接听或对方接听都会触发
          _handleMediaAnswer(liveId: liveId, data: link);
          break;
        case im.MediaLongLinkMsgType.mediaCancel:
          // 对方取消呼叫会收到这个长链
          _handleMediaCancel(liveId: liveId);
          break;
        case im.MediaLongLinkMsgType.mediaHungUp:
          // 挂断长链，自己挂断或对方挂断都会触发这个长链
          _handleMediaHungUp(liveId: liveId);
          break;
        case im.MediaLongLinkMsgType.mediaConnected:
          // 连线成功 长链，不管是自己呼叫对方还是对方呼叫自己只要连线成功都会触发
          _handleMediaConnected(liveId: liveId);
          break;
        default:
          break;
      }
    }
  }

  /// 在 UI 端需要立刻进入“连接中”表现时调用（例如小窗点击接听）。
  /// 无论当前是否已处于响铃态，都会尝试创建通话逻辑与界面，提升主观响应速度。
  void beginConnectingUiOptimistic() {
    final CallSession? s = _current.value;
    if (s == null) return;
    if (_state.value == CallState.ringingIncoming) {
      _state.value = CallState.connecting;
    }
    try {
      CallCoordinator.to.openInCall(s);
    } catch (_) {}
    try {
      CallUiOverlayController.to.setFullStateHint(
        CallUiOverlayState.connecting,
      );
    } catch (_) {}
  }

  /// 清理过期/过多的去重标记，防止集合无限增长。
  void _shrinkHandledMarks() {
    if (_handledMarks.isEmpty) return;
    final DateTime now = DateTime.now();
    // 时间过期清理（>30 分钟）
    _handledMarks.removeWhere(
      (_, DateTime at) => now.difference(at) > const Duration(minutes: 30),
    );
    // 容量控制（最多 1000），超出则从最早的开始移除
    const int maxSize = 1000;
    while (_handledMarks.length > maxSize) {
      final String firstKey = _handledMarks.keys.first;
      _handledMarks.remove(firstKey);
    }
  }

  Future<void> _handleMediaCall({
    required String liveId,
    required im.SocketMediaLongLinkMessageData data,
  }) async {
    // 只有空闲态接收来电；
    // 正在通话/连接/响铃等忙线状态：直接忽略，不调用任何接口，避免影响当前通话。
    if (_state.value != CallState.idle) {
      appLogger.logger.w(
        '[CallService] Ignore media.call: state=${_state.value} (busy), NO API',
      );
      return;
    }
    // 标记正在处理的来电，用于检测处理期间收到的取消/挂断消息
    _pendingIncomingLiveId = liveId;

    final int myUid = UserService.to.uid ?? 0;
    // senderUid 是对方；receiverUid 可能是我
    final int peerUid = (data.senderUid ?? 0).toInt();
    final String peerNick = data.sendUser?.nick ?? peerUid.toString();
    final String peerAvatar = data.sendUser?.portrait ?? '';
    final im.MediaType mediaType = data.mediaType ?? im.MediaType.video;
    final CallSession session = CallSession(
      liveId: liveId,
      peerUid: peerUid == myUid ? (data.receiverUid ?? 0).toInt() : peerUid,
      peerNickname: peerNick,
      peerAvatar: peerAvatar,
      role: CallRole.callee,
      mediaType: mediaType,
      costUnit: data.costUnit,
      cameraOnPreferred: cameraPreferredDefault,
    );
    appLogger.logger.i(
      '[CallService] incoming call → prepare ringing (fetch peer), liveId=$liveId from=${session.peerUid}',
    );
    // 先拉取对方资料（带超时兜底），再展示来电 UI
    try {
      await _loadPeerInfo(
        session.peerUid,
      ).timeout(const Duration(milliseconds: 1200));
    } catch (e) {
      appLogger.logger.w('peer info fetch timeout/fail before ringing: $e');
    }

    // 检查处理期间是否已被取消/挂断（pending 标记被清除）
    if (_pendingIncomingLiveId != liveId) {
      appLogger.logger.w(
        '[CallService] incoming call cancelled/hungup during fetch, liveId=$liveId',
      );
      return;
    }
    // 清除 pending 标记，正式进入响铃
    _pendingIncomingLiveId = null;
    _enterRinging(session, outgoing: false);
  }

  void _handleMediaAnswer({
    required String liveId,
    required im.SocketMediaLongLinkMessageData data,
  }) {
    // 结束操作进行中时忽略接听消息，避免状态紊乱
    if (_isEnding) {
      appLogger.logger.w('[CallService] Ignore media.answer: ending in progress, liveId=$liveId');
      return;
    }
    final CallSession? s = _current.value;
    if (s == null || s.liveId != liveId) return;
    // accepted=true -> 进入通话页；否则结束
    if (data.accepted == true) {
      // 对端已接听：停止响铃，进入连接中
      unawaited(_stopRingtone());
      // 补充房间与流信息
      final info = data.liveInfo;
      if (info != null) {
        s.roomId = info.roomId ?? s.liveId;
        final int selfUid = UserService.to.uid ?? -1;
        final int peerUid = s.peerUid;
        final streams = info.stream ?? const <im.SocketMediaStreamUser>[];
        for (final im.SocketMediaStreamUser u in streams) {
          final int uid = (u.uid ?? 0).toInt();
          if (uid == selfUid) {
            s.selfStreamId = u.streamId;
          } else if (uid == peerUid) {
            s.remoteStreamId = u.streamId;
          }
        }
        appLogger.logger.i(
          '[CallService] live_info parsed: liveId=$liveId roomId=${s.roomId} '
          'selfUid=$selfUid selfStreamId=${s.selfStreamId} peerUid=$peerUid remoteStreamId=${s.remoteStreamId} '
          'streams=${streams.map((e) => '${e.uid}:${e.streamId}').toList()}',
        );
        // 系统提示文案
        final tip = data.sysTipsI18n.showLang;
        if (tip.isNotEmpty) {
          s.sysTips = tip;
        }
        _current.refresh();
      }
      _state.value = CallState.connecting;
      appLogger.logger.i('[CallService] answer accepted → connecting, liveId=$liveId');
      // 确保通话逻辑已创建（与路由生命周期解耦）
      if (!Get.isRegistered<CallInCallLogic>()) {
        try {
          Get.put<CallInCallLogic>(CallInCallLogic(), permanent: true);
        } catch (_) {}
      }
      // 切 UI 为“连接中”（由单容器 CallSurface 渲染）
      try {
        CallUiOverlayController.to.state.value = CallUiOverlayState.connecting;
      } catch (_) {}
      // 绑定远端画布（重试几次以应对引擎尚未就绪）
      // 捕获当前 liveId 用于异步任务中校验会话有效性
      final String currentLiveId = liveId;
      Future<void>(() async {
        for (int i = 0; i < 5; i++) {
          await Future<void>.delayed(Duration(milliseconds: i == 0 ? 0 : 120));
          // 校验会话是否仍然有效，避免挂断后继续绑定画布
          if (_current.value?.liveId != currentLiveId) break;
          if (_isEnding || _state.value == CallState.idle || _state.value == CallState.ended) break;
          if (!Get.isRegistered<CallInCallLogic>()) continue;
          final l = Get.find<CallInCallLogic>();
          if (l.remoteCanvasWidget != null) break;
          try {
            await l.attachRemoteTo(CanvasHost.full);
          } catch (_) {}
          if (l.remoteCanvasWidget != null) break;
        }
      });
    } else {
      appLogger.logger.i('[CallService] answer rejected → end, liveId=$liveId');
      _endAndClose();
    }
  }

  void _handleMediaCancel({required String liveId}) {
    // 结束操作进行中时忽略取消消息，避免状态紊乱
    if (_isEnding) {
      appLogger.logger.w('[CallService] Ignore media.cancel: ending in progress, liveId=$liveId');
      return;
    }
    // 检查是否是正在处理中的来电被取消（来电处理期间收到取消）
    if (_pendingIncomingLiveId == liveId) {
      appLogger.logger.i('[CallService] media.cancel for pending incoming, liveId=$liveId');
      _pendingIncomingLiveId = null; // 清除标记，让 _handleMediaCall 退出
      return; // 不需要 _endAndClose，因为还没进入响铃
    }
    final CallSession? s = _current.value;
    if (s == null || s.liveId != liveId) return;
    if (_state.value == CallState.ringingIncoming || _state.value == CallState.ringingOutgoing) {
      appLogger.logger.i('[CallService] media.cancel → end, liveId=$liveId');
      // 延迟显示 Toast，避免 Overlay 还未稳定时调用导致 assertion 错误
      WidgetsBinding.instance.addPostFrameCallback((_) {
        try {
          ToastUtil.show(TranslationKeys.callEnded.tr);
        } catch (_) {}
      });
      _endAndClose(reason: CallEndReason.mediaCancel);
    }
  }

  void _handleMediaHungUp({required String liveId}) {
    // 结束操作进行中时忽略挂断消息，避免状态紊乱
    if (_isEnding) {
      appLogger.logger.w('[CallService] Ignore media.hung-up: ending in progress, liveId=$liveId');
      return;
    }
    // 检查是否是正在处理中的来电被挂断（来电处理期间收到挂断）
    if (_pendingIncomingLiveId == liveId) {
      appLogger.logger.i('[CallService] media.hung-up for pending incoming, liveId=$liveId');
      _pendingIncomingLiveId = null; // 清除标记，让 _handleMediaCall 退出
      return; // 不需要 _endAndClose，因为还没进入响铃
    }
    final CallSession? s = _current.value;
    if (s == null || s.liveId != liveId) return; // 不同会话的挂断忽略
    appLogger.logger.i('[CallService] media.hung-up → end, liveId=$liveId');
    final bool wasInCall = _state.value == CallState.inCall;
    // 先收尾结束当前会话
    _endAndClose(reason: CallEndReason.remoteHungUp);
    // 若是通话中收到挂断，检查余额是否低于当前通话单价，低于则引导充值
    if (wasInCall) {
      try {
        final int have = (UserService.to.walletInfo?.coinMap?.gold ?? 0).toInt();
        final int price = (s.costUnit ?? 0).toInt();
        if (have < price && price > 0) {
          // 弹出金币商店（来源：通话中余额不足）
          Future<void>.delayed(const Duration(milliseconds: 150), () async {
            await CoinStoreBottomSheet.show(from: RechargeFrom.videoCalling);
          });
        }
      } catch (_) {}
    }
  }

  void _handleMediaConnected({required String liveId}) {
    // 结束操作进行中时忽略连接消息，避免状态紊乱
    if (_isEnding) {
      appLogger.logger.w('[CallService] Ignore media.connected: ending in progress, liveId=$liveId');
      return;
    }
    final CallSession? s = _current.value;
    if (s == null || s.liveId != liveId) return;
    if (_state.value == CallState.connecting) {
      _state.value = CallState.inCall;
      appLogger.logger.i('[CallService] media.connected → inCall, liveId=$liveId');
      _cancelTimeout();
      // 根据是否在小窗更新全屏提示状态
      try {
        if (CallPipService.to.isActive.value) {
          CallUiOverlayController.to.setFullStateHint(
            CallUiOverlayState.inCallFull,
          );
        } else {
          CallUiOverlayController.to.showInCallFull();
        }
      } catch (_) {}
      // 确保远端画布已绑定并开始播放
      // 捕获当前 liveId 用于异步任务中校验会话有效性
      final String currentLiveId = liveId;
      Future<void>(() async {
        try {
          for (int i = 0; i < 5; i++) {
            // 校验会话是否仍然有效
            if (_current.value?.liveId != currentLiveId) break;
            if (_isEnding || _state.value == CallState.idle || _state.value == CallState.ended) break;
            if (!Get.isRegistered<CallInCallLogic>()) return;
            final logic = Get.find<CallInCallLogic>();
            if (logic.remoteCanvasWidget != null) break;
            await logic.attachRemoteTo(CanvasHost.full);
            if (logic.remoteCanvasWidget != null) break;
            await Future<void>.delayed(const Duration(milliseconds: 120));
          }
        } catch (_) {}
      });
    }
  }

  // ====== 状态流转与超时 ======

  void _enterRinging(CallSession session, {required bool outgoing}) {
    _current.value = session;
    _state.value = outgoing ? CallState.ringingOutgoing : CallState.ringingIncoming;
    // 仅主叫需要响铃超时；来电不做超时处理
    if (outgoing) {
      _startTimeout();
    } else {
      _cancelTimeout();
    }
    appLogger.logger.i(
      '[CallService] enter ${_state.value} liveId=${session.liveId} peer=${session.peerUid} price=${session.costUnit}',
    );
    // 进入响铃阶段：开始播放铃声（无论呼出/来电）
    unawaited(_startRingtone());
    CallCoordinator.to.openRinging(session);
  }

  void _startTimeout() {
    _cancelTimeout();
    _ringingTimer = Timer(_ringingTimeout, () {
      appLogger.logger.w('[CallService] ringing timeout → auto end');
      final CallSession? s = _current.value;
      // 仅对主叫处理超时；来电不做超时逻辑
      if (s != null && _state.value == CallState.ringingOutgoing) {
        // 机器人通话有自己的超时逻辑，这里跳过
        if (s.isRobotCall) {
          return;
        }
        // 真人通话：通知后端取消
        unawaited(LinkRequest.cancelCall(peerId: s.peerUid, liveId: s.liveId));
      }
      _endAndClose(reason: CallEndReason.ringingTimeout);
    });
  }

  void _cancelTimeout() {
    _ringingTimer?.cancel();
    _ringingTimer = null;
  }

  /// 主动刷新对方用户资料（用于进入小窗/展示前确保资料完整）。
  Future<void> refreshPeerInfo({
    int? peerUid,
    Duration timeout = const Duration(milliseconds: 1500),
  }) async {
    final int uid = peerUid ?? _current.value?.peerUid ?? 0;
    if (uid <= 0) return;
    try {
      await _loadPeerInfo(uid).timeout(timeout);
    } catch (_) {
      // 忽略失败，UI 将使用已有的 session 兜底字段
    }
  }

  void _endAndClose({CallEndReason reason = CallEndReason.unknown}) {
    // 幂等性保护：已经结束或空闲状态时不重复执行
    if (_state.value == CallState.idle || _state.value == CallState.ended) {
      appLogger.logger.w('[CallService] endAndClose ignored: already ended/idle, reason=$reason');
      return;
    }
    _cancelTimeout();
    // 清理假呼叫定时器（如有）
    _cancelFakeCallTimeout();
    _isFakeCall = false;
    // 清理机器人通话相关资源
    _cancelRobotTimers();
    _isRobotCall = false;
    robotCallSeconds.value = 0;
    // 释放机器人视频播放器
    unawaited(releaseRobotVideo());
    // 结束通话时确保停止响铃
    unawaited(_stopRingtone());
    final CallState prev = _state.value;
    _lastEndReason = reason;
    _state.value = CallState.ended;
    // 通话结束提醒：仅在连接中/通话中结束时提示
    if (prev == CallState.inCall || prev == CallState.connecting) {
      try {
        ToastUtil.show(TranslationKeys.callEnded.tr);
      } catch (_) {}
    }
    appLogger.logger.i(
      '[CallService] endAndClose, reason=$reason liveId=${_current.value?.liveId}',
    );
    // 关闭小窗（如已激活）
    if (Get.isRegistered<CallPipService>()) {
      try {
        CallPipService.to.dismiss();
      } catch (_) {}
    }
    CallCoordinator.to.closeAll();
    // 主动释放通话相关逻辑与引擎资源（在浮层模式下不再依赖页面 onClose）
    try {
      if (Get.isRegistered<CallInCallLogic>()) {
        Get.delete<CallInCallLogic>(force: true);
      }
    } catch (_) {}
    try {
      if (Get.isRegistered<CallRingingLogic>()) {
        Get.delete<CallRingingLogic>(force: true);
      }
    } catch (_) {}
    // 保存当前会话信息用于事件
    final liveId = _current.value?.liveId;
    final peerUid = _peerUser.value?.uid.toInt();

    // 回到空闲，清掉 session
    _current.value = null;
    _peerFetchCancel?.cancel('call ended');
    _peerFetchCancel = null;
    _peerUser.value = null;
    _state.value = CallState.idle;

    // 通话结束后重置摄像头偏好为默认开启
    cameraPreferredOn.value = true;

    // 派发通话结束事件，由订阅方处理后续逻辑（如刷新通话记录）
    EventBusService.to.fire(
      CallEndedEvent(
        reason: reason,
        liveId: liveId,
        peerUid: peerUid,
      ),
    );
  }

  /// 开始播放响铃音效（循环播放），用于来电与呼出响铃阶段。
  Future<void> _startRingtone() async {
    // 已在响铃中则不重复启动
    if (_isRinging) return;
    // 清除停止请求标记，开始新的响铃流程
    _ringtoneStopRequested = false;
    try {
      // 为响铃单独配置一次音频会话，尽量走扬声器播放
      final AudioSession session = await AudioSession.instance;
      await session.configure(
        AudioSessionConfiguration(
          // iOS：采用播放模式，并强制使用扬声器输出
          avAudioSessionCategory: AVAudioSessionCategory.playAndRecord,
          avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.defaultToSpeaker,
          // Android：使用"铃声/提示音"语义，获取短暂音频焦点
          androidAudioAttributes: const AndroidAudioAttributes(
            contentType: AndroidAudioContentType.music,
            usage: AndroidAudioUsage.notificationRingtone,
          ),
          androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
          androidWillPauseWhenDucked: false,
        ),
      );
      await session.setActive(true);
      // 确保之前的播放状态被重置
      await _ringPlayer.stop();
      // 使用解密后的本地文件作为音频源
      final ringFile = EncryptedAssetLoader.instance.getCachedFile(Assets.audio.bgmMediaCallWaiting);
      await _ringPlayer.setFilePath(ringFile.path);
      // 单曲循环播放，直到状态机显式停止
      await _ringPlayer.setLoopMode(LoopMode.one);
      // 在播放前检查是否已请求停止（处理异步配置期间收到的停止请求）
      if (_ringtoneStopRequested) {
        appLogger.logger.i('[CallService] ringtone start cancelled by stop request');
        return;
      }
      // 从此刻起认为处于响铃中，便于外部调用幂等停止
      _isRinging = true;
      await _ringPlayer.play();
      appLogger.logger.i('[CallService] ringtone started');
    } catch (e, st) {
      _isRinging = false;
      // 响铃失败不影响通话主流程，仅记录日志
      appLogger.logger.e(
        '[CallService] start ringtone failed: $e',
        error: e,
        stackTrace: st,
      );
    }
  }

  /// 停止响铃播放。
  Future<void> _stopRingtone() async {
    // 设置停止请求标记，防止异步启动期间的竞态（启动流程会检查此标记）
    _ringtoneStopRequested = true;
    // 无论 _isRinging 状态，都尝试停止播放器，确保铃声被关闭
    try {
      await _ringPlayer.stop();
      if (_isRinging) {
        appLogger.logger.i('[CallService] ringtone stopped');
      }
    } catch (e, st) {
      appLogger.logger.e(
        '[CallService] stop ringtone failed: $e',
        error: e,
        stackTrace: st,
      );
    } finally {
      _isRinging = false;
    }
  }

  // ====== 加白模式假呼叫 ======

  /// 加白模式下的假呼叫：不调用真实接口，显示呼叫页面，模拟一段时间后自动结束。
  Future<void> _startFakeCall({
    required int peerUid,
    im.MediaType mediaType = im.MediaType.video,
  }) async {
    appLogger.logger.i('[CallService] Starting fake call (JiaBai mode) to peerUid=$peerUid');

    try {
      // 1) 申请权限（相机+麦克风），保持与真实呼叫一致的体验
      final bool granted = await PermissionManager.ensureCallPermissions();
      if (!granted) return;

      // 2) 显示 loading
      SmartDialog.showLoading();

      // 3) 获取对方资料（这个接口可以调用，只是不发起真实呼叫）
      um.UserInfo? info;
      try {
        info = await user_req.UserRequest.getUserInfo(peerUid);
      } catch (e) {
        appLogger.logger.w('[CallService] Fake call: failed to fetch peer info: $e');
      }

      // 4) 创建本地会话（使用假 liveId）
      final String fakeLiveId = 'fake_${DateTime.now().millisecondsSinceEpoch}_$peerUid';
      final CallSession session = CallSession(
        liveId: fakeLiveId,
        peerUid: peerUid,
        peerNickname: info?.nick.trim().isNotEmpty == true ? info!.nick.trim() : peerUid.toString(),
        peerAvatar: info?.portrait.trim() ?? '',
        role: CallRole.caller,
        mediaType: mediaType,
        costUnit: 0, // 假呼叫无费用
        cameraOnPreferred: cameraPreferredDefault,
      );

      if (info != null) {
        _peerUser.value = info;
      }

      // 5) 标记为假呼叫并进入响铃状态
      _isFakeCall = true;
      _enterRinging(session, outgoing: true);
      SmartDialog.dismiss(status: SmartStatus.loading);

      // 6) 启动假呼叫超时定时器（模拟对方未接听）
      _startFakeCallTimeout();
    } catch (e, s) {
      appLogger.logger.e(
        '[CallService] Fake call failed: $e',
        error: e,
        stackTrace: s,
      );
      SmartDialog.dismiss(status: SmartStatus.loading);
      _isFakeCall = false;
    }
  }

  /// 启动假呼叫超时定时器
  void _startFakeCallTimeout() {
    _cancelFakeCallTimeout();
    _fakeCallTimer = Timer(_fakeCallTimeout, () {
      appLogger.logger.i('[CallService] Fake call timeout → auto end (simulating no answer)');
      _endFakeCall();
    });
  }

  /// 取消假呼叫超时定时器
  void _cancelFakeCallTimeout() {
    _fakeCallTimer?.cancel();
    _fakeCallTimer = null;
  }

  /// 结束假呼叫
  void _endFakeCall() {
    if (!_isFakeCall) return;
    _cancelFakeCallTimeout();
    _isFakeCall = false;
    // 显示"对方未接听"提示
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        ToastUtil.show(TranslationKeys.callNoAnswer.tr);
      } catch (_) {}
    });
    _endAndClose(reason: CallEndReason.fakeCallTimeout);
  }

  /// 假呼叫模式下的取消操作（用户主动挂断）
  Future<void> cancelFakeCall() async {
    if (!_isFakeCall) return;
    appLogger.logger.i('[CallService] Fake call cancelled by user');
    _cancelFakeCallTimeout();
    _isFakeCall = false;
    _endAndClose(reason: CallEndReason.cancelOutgoing);
  }

  /// 是否处于假呼叫模式
  bool get isFakeCall => _isFakeCall;

  // ==================== 机器人通话方法 ====================

  /// 是否处于机器人通话模式
  bool get isRobotCall => _isRobotCall;

  /// 清理机器人相关定时器
  void _cancelRobotTimers() {
    _robotIncomingTimer?.cancel();
    _robotIncomingTimer = null;
    _robotAutoAnswerTimer?.cancel();
    _robotAutoAnswerTimer = null;
    _robotCallDurationTimer?.cancel();
    _robotCallDurationTimer = null;
  }

  /// 主动拨打机器人视频通话
  ///
  /// [location] 触发页面：1=主播个人页，2=聊天页，3=首页
  /// [peerId] 指定的机器人 uid（可选）
  Future<void> startRobotCall({
    required int location,
    int? peerId,
  }) async {
    if (_state.value != CallState.idle || _robotCallProcessing) {
      appLogger.logger.w('[CallService] Robot call ignored: state=${_state.value} or processing');
      ToastUtil.show(TranslationKeys.callBusyNoOperation.tr);
      return;
    }
    _robotCallProcessing = true;

    try {
      SmartDialog.showLoading();

      // 调用 fixVideo 接口获取机器人视频信息
      final data = await LinkRequest.fixVideo(
        fromType: 1,
        location: location,
        peerId: peerId,
      );

      appLogger.logger.i(
        '[CallService] Robot fixVideo response: uid=${data.uid} recordId=${data.recordId} paid=${data.paid}',
      );

      SmartDialog.dismiss(status: SmartStatus.loading);

      // 检查是否有有效的 recordId
      if (data.recordId <= 0) {
        if (data.paid) {
          // 已付费用户：提示对方已离线（与 H5 文案一致）
          ToastUtil.show(TranslationKeys.cannotCallRobot.tr);
        } else {
          // 未付费用户：弹出充值引导
          final from = _robotRechargeFrom(location);
          await CoinStoreBottomSheet.show(from: from);
        }
        return;
      }

      // 与 H5 保持一致：先拿到 recordId，再申请相机+麦克风权限
      final bool granted = await PermissionManager.ensureCallPermissions();
      if (!granted) return;

      // 有 recordId，进入呼出状态
      _isRobotCall = true;
      final String fakeLiveId = 'robot_${DateTime.now().millisecondsSinceEpoch}_${data.uid}';
      final CallSession session = CallSession(
        liveId: fakeLiveId,
        peerUid: data.uid,
        peerNickname: data.nickname.trim().isNotEmpty ? data.nickname.trim() : data.uid.toString(),
        peerAvatar: data.avatarUrl,
        role: CallRole.caller,
        mediaType: im.MediaType.video,
        costUnit: 0,
        cameraOnPreferred: cameraPreferredDefault,
        isRobotCall: true,
        robotRecordId: data.recordId,
        robotStreamUrl: data.streamUrl,
      );

      _enterRinging(session, outgoing: true);

      // 响铃阶段预加载视频（利用 5 秒等待时间初始化，接听后直接播放）
      final streamUrl = data.streamUrl;
      if (streamUrl.isNotEmpty) {
        unawaited(preloadRobotVideo(streamUrl));
      }

      // 5 秒后自动接听（模拟对方接听）
      _robotAutoAnswerTimer?.cancel();
      _robotAutoAnswerTimer = Timer(_robotAutoAnswerDelay, () {
        if (_isRobotCall && _state.value == CallState.ringingOutgoing) {
          _robotPickUp();
        }
      });
    } catch (e, s) {
      appLogger.logger.e('[CallService] Robot call failed: $e', error: e, stackTrace: s);
      SmartDialog.dismiss(status: SmartStatus.loading);
      _isRobotCall = false;
      ToastUtil.show(TranslationKeys.requestFailed.tr);
    } finally {
      _robotCallProcessing = false;
    }
  }

  /// 机器人呼入（由外部定时器触发）
  ///
  /// [location] 触发页面：1=主播个人页，2=聊天页，3=首页
  /// [peerId] 指定的机器人 uid（用于主播个人页/聊天页）
  Future<void> triggerRobotIncoming({
    required int location,
    int? peerId,
  }) async {
    if (_state.value != CallState.idle || _robotCallProcessing) {
      appLogger.logger.w('[CallService] Robot incoming ignored: state=${_state.value}');
      return;
    }
    _robotCallProcessing = true;

    try {
      // 调用 peerVideo 接口获取机器人来电信息
      final data = await LinkRequest.peerVideo(
        fromType: 1,
        location: location,
        peerId: peerId,
      );

      if (data.uid <= 0 || data.recordId <= 0) {
        appLogger.logger.i('[CallService] Robot incoming: no valid robot data');
        _robotCallProcessing = false;
        return;
      }

      appLogger.logger.i(
        '[CallService] Robot incoming: uid=${data.uid} recordId=${data.recordId} '
        'hasTwoCompleted=${data.hasTwoCompleted} remainingCount=${data.remainingCount}',
      );

      _isRobotCall = true;
      final String fakeLiveId = 'robot_in_${DateTime.now().millisecondsSinceEpoch}_${data.uid}';
      final CallSession session = CallSession(
        liveId: fakeLiveId,
        peerUid: data.uid,
        peerNickname: data.nickname.trim().isNotEmpty ? data.nickname.trim() : data.uid.toString(),
        peerAvatar: data.avatarUrl,
        role: CallRole.callee,
        mediaType: im.MediaType.video,
        costUnit: 0,
        cameraOnPreferred: cameraPreferredDefault,
        isRobotCall: true,
        robotRecordId: data.recordId,
        robotStreamUrl: data.streamUrl,
        robotHasTwoCompleted: data.hasTwoCompleted,
        robotRemainingCount: data.remainingCount,
      );

      _enterRinging(session, outgoing: false);

      // 响铃阶段预加载视频（利用等待接听时间初始化，接听后直接播放）
      final streamUrl = data.streamUrl;
      if (streamUrl.isNotEmpty) {
        unawaited(preloadRobotVideo(streamUrl));
      }

      // 启动 30 秒超时定时器
      _robotIncomingTimer?.cancel();
      _robotIncomingTimer = Timer(_robotIncomingTimeout, () {
        if (_isRobotCall && _state.value == CallState.ringingIncoming) {
          appLogger.logger.i('[CallService] Robot incoming timeout');
          _robotHangup(status: 4); // 4=超时应答
        }
      });
    } catch (e, s) {
      appLogger.logger.e('[CallService] Robot incoming failed: $e', error: e, stackTrace: s);
      _isRobotCall = false;
    } finally {
      _robotCallProcessing = false;
    }
  }

  /// 机器人通话接听
  Future<void> answerRobotIncoming({required bool accepted}) async {
    if (!_isRobotCall) return;
    final CallSession? s = _current.value;
    if (s == null || !s.isRobotCall) return;
    if (_state.value != CallState.ringingIncoming && _state.value != CallState.ringingOutgoing) {
      return;
    }

    if (!accepted) {
      // 拒接
      await _robotHangup(status: 3); // 3=拒绝
      return;
    }

    // 检查今日免费次数是否用完
    // hasTwoCompleted = true 表示今日已完成两次免费视频，需要弹充值弹窗
    // 与 H5 保持一致：只弹窗，不调用 callSession，不关闭来电界面
    // 30 秒后会自动超时挂断
    if (s.robotHasTwoCompleted) {
      appLogger.logger.i('[CallService] Robot call: hasTwoCompleted=true, show recharge dialog');
      // 弹出充值弹窗：首充弹窗优先于普通支付弹窗
      await _showRobotFreeCountExhaustedRechargeDialog();
      return;
    }

    // 申请权限
    final bool granted = await PermissionManager.ensureCallPermissions();
    if (!granted) return;

    await _robotPickUp();
  }

  /// 机器人通话实际接听逻辑
  Future<void> _robotPickUp() async {
    final CallSession? s = _current.value;
    if (s == null || !s.isRobotCall || s.robotRecordId == null) return;

    _cancelRobotTimers();
    _cancelTimeout(); // 取消通用的 60 秒响铃超时定时器，防止通话中被错误结束
    unawaited(_stopRingtone());

    try {
      SmartDialog.showLoading();

      // 调用 callSession 接口通知后端已接通
      await LinkRequest.callSession(
        status: 1, // 1=已接通
        id: s.robotRecordId!,
        peerUid: UserService.to.uid ?? 0,
      );

      SmartDialog.dismiss(status: SmartStatus.loading);

      // 进入通话中状态
      _state.value = CallState.inCall;
      robotCallSeconds.value = 0;

      // 初始化机器人视频播放器（在服务层管理，避免 UI 切换时重建）
      final streamUrl = s.robotStreamUrl;
      if (streamUrl != null && streamUrl.isNotEmpty) {
        unawaited(initRobotVideo(streamUrl));
      }

      // 启动通话计时
      _robotCallDurationTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        robotCallSeconds.value++;
        // 超过 300 分钟自动挂断（与 H5 一致使用 status=4）
        if (robotCallSeconds.value >= _robotMaxCallDuration.inSeconds) {
          _robotHangup(status: 4);
        }
      });

      appLogger.logger.i('[CallService] Robot call connected, recordId=${s.robotRecordId}');

      // 切换 UI 到通话中
      try {
        CallCoordinator.to.openInCall(s);
      } catch (_) {}
      try {
        CallUiOverlayController.to.showInCallFull();
      } catch (_) {}
    } catch (e, st) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      appLogger.logger.e('[CallService] Robot pickUp failed: $e', error: e, stackTrace: st);
      ToastUtil.show(TranslationKeys.requestFailed.tr);
    }
  }

  /// 机器人通话挂断
  ///
  /// [status] 状态码：0=初始化，1=已接通，2=已挂断，3=已拒绝，4=超时应答
  Future<void> _robotHangup({int status = 2}) async {
    final CallSession? s = _current.value;
    if (s == null || !s.isRobotCall) return;

    _cancelRobotTimers();

    try {
      if (s.robotRecordId != null && s.robotRecordId! > 0) {
        SmartDialog.showLoading();
        await LinkRequest.callSession(
          status: status,
          id: s.robotRecordId!,
          peerUid: UserService.to.uid ?? 0,
        );
        SmartDialog.dismiss(status: SmartStatus.loading);
      }
    } catch (e, st) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      appLogger.logger.e('[CallService] Robot hangup API failed: $e', error: e, stackTrace: st);
    }

    // 根据状态决定结束原因
    CallEndReason reason;
    switch (status) {
      case 3:
        reason = CallEndReason.robotRejected;
        break;
      case 4:
        reason = CallEndReason.robotIncomingTimeout;
        break;
      default:
        reason = CallEndReason.robotHangup;
    }

    // 如果是通话中挂断，弹出充值引导
    final bool wasInCall = _state.value == CallState.inCall;

    _isRobotCall = false;
    robotCallSeconds.value = 0;
    _endAndClose(reason: reason);

    if (wasInCall) {
      // 延迟弹出充值弹窗：首充弹窗优先于普通支付弹窗
      Future<void>.delayed(const Duration(milliseconds: 300), () async {
        await _showRobotCallEndRechargeDialog();
      });
    }
  }

  /// 机器人通话结束后展示充值引导弹窗
  /// 逻辑与 H5 一致：首充弹窗优先，首充弹窗关闭后再展示普通支付弹窗
  Future<void> _showRobotCallEndRechargeDialog() async {
    try {
      // 检查是否有首充资格
      if (!Get.isRegistered<GoodsService>()) {
        // GoodsService 未注册，直接弹普通支付弹窗
        await CoinStoreBottomSheet.show(from: RechargeFrom.videoRobotAfter);
        return;
      }

      final GoodsService goods = GoodsService.to;
      final firstChargeFeature = goods.firstChargeFeature;

      // 如果有首充资格，先弹首充弹窗
      if (firstChargeFeature.isAvailable) {
        appLogger.logger.i('[CallService] Robot call end: showing first charge dialog');
        // 显示首充弹窗（用户可能购买或关闭）
        await FirstChargeDialog.show(goods, firstChargeFeature);

        // 首充弹窗关闭后，检查用户是否还有首充资格（如果购买成功则资格消失）
        // 如果首充资格还在，说明用户未购买，继续弹普通支付弹窗
        if (firstChargeFeature.isAvailable) {
          appLogger.logger.i('[CallService] Robot call end: first charge not purchased, showing coin store');
          await CoinStoreBottomSheet.show(from: RechargeFrom.videoRobotAfter);
        } else {
          appLogger.logger.i('[CallService] Robot call end: first charge purchased, skip coin store');
        }
      } else {
        // 无首充资格，直接弹普通支付弹窗
        appLogger.logger.i('[CallService] Robot call end: no first charge, showing coin store');
        await CoinStoreBottomSheet.show(from: RechargeFrom.videoRobotAfter);
      }
    } catch (e, st) {
      appLogger.logger.e('[CallService] Robot call end recharge dialog failed: $e', error: e, stackTrace: st);
    }
  }

  /// 机器人通话免费次数用完时展示充值引导弹窗
  /// 逻辑与 H5 一致：首充弹窗优先，首充弹窗关闭后再展示普通支付弹窗
  Future<void> _showRobotFreeCountExhaustedRechargeDialog() async {
    try {
      // 检查是否有首充资格
      if (!Get.isRegistered<GoodsService>()) {
        // GoodsService 未注册，直接弹普通支付弹窗
        await CoinStoreBottomSheet.show(from: RechargeFrom.videoRobotBefore);
        return;
      }

      final GoodsService goods = GoodsService.to;
      final firstChargeFeature = goods.firstChargeFeature;

      // 如果有首充资格，先弹首充弹窗
      if (firstChargeFeature.isAvailable) {
        appLogger.logger.i('[CallService] Robot free count exhausted: showing first charge dialog');
        // 显示首充弹窗（用户可能购买或关闭）
        await FirstChargeDialog.show(goods, firstChargeFeature);

        // 首充弹窗关闭后，检查用户是否还有首充资格（如果购买成功则资格消失）
        // 如果首充资格还在，说明用户未购买，继续弹普通支付弹窗
        if (firstChargeFeature.isAvailable) {
          appLogger.logger.i('[CallService] Robot free count exhausted: first charge not purchased, showing coin store');
          await CoinStoreBottomSheet.show(from: RechargeFrom.videoRobotBefore);
        } else {
          appLogger.logger.i('[CallService] Robot free count exhausted: first charge purchased, skip coin store');
        }
      } else {
        // 无首充资格，直接弹普通支付弹窗
        appLogger.logger.i('[CallService] Robot free count exhausted: no first charge, showing coin store');
        await CoinStoreBottomSheet.show(from: RechargeFrom.videoRobotBefore);
      }
    } catch (e, st) {
      appLogger.logger.e('[CallService] Robot free count exhausted recharge dialog failed: $e', error: e, stackTrace: st);
    }
  }

  /// 机器人通话用户主动挂断（公开方法）
  Future<void> hangupRobotCall() async {
    if (!_isRobotCall) return;
    appLogger.logger.i('[CallService] Robot call hangup by user');
    await _robotHangup(status: _state.value == CallState.inCall ? 2 : 3);
  }

  /// 取消机器人呼出（响铃阶段）
  /// 注意：推荐使用 cancelOutgoing()，它会自动判断并调用正确的方法
  Future<void> cancelRobotOutgoing() async {
    if (!_isRobotCall) return;
    if (_state.value != CallState.ringingOutgoing) return;
    appLogger.logger.i('[CallService] Robot outgoing cancelled by user');
    // 使用统一的机器人挂断逻辑，确保调用 API 通知后端
    await _robotHangup(status: 3); // 3=拒绝
  }

  /// 根据 location 获取充值来源
  RechargeFrom _robotRechargeFrom(int location) {
    switch (location) {
      case 1:
        return RechargeFrom.robotVideoProfile;
      case 2:
        return RechargeFrom.robotVideoIm;
      case 3:
      default:
        return RechargeFrom.robotVideoHome;
    }
  }

  // ==================== 机器人视频播放器管理方法 ====================

  /// 预加载机器人视频（在响铃阶段调用，只初始化不播放）
  Future<void> preloadRobotVideo(String url) async {
    if (url.isEmpty) {
      appLogger.logger.w('[CallService] preloadRobotVideo: empty url');
      return;
    }

    // 如果已经在加载同一个 URL，跳过
    if (_robotVideoController != null) {
      appLogger.logger.d('[CallService] preloadRobotVideo: already loading/loaded');
      return;
    }

    _robotVideoHasTriggeredEnd = false;

    try {
      appLogger.logger.i('[CallService] preloadRobotVideo: $url');

      _robotVideoController = VideoPlayerController.networkUrl(
        Uri.parse(url),
        videoPlayerOptions: VideoPlayerOptions(
          mixWithOthers: false,
          allowBackgroundPlayback: false,
        ),
      );

      await _robotVideoController!.initialize();

      // 监听播放状态变化（检测视频结束）
      _robotVideoController!.addListener(_onRobotVideoStateChanged);

      // 设置不循环播放
      await _robotVideoController!.setLooping(false);

      // 预加载完成，但不播放
      robotVideoInitialized.value = true;

      appLogger.logger.i('[CallService] preloadRobotVideo: initialized (not playing yet)');
    } catch (e, st) {
      appLogger.logger.e(
        '[CallService] preloadRobotVideo failed: $e',
        error: e,
        stackTrace: st,
      );
      // 预加载失败不影响后续流程，接听时会重新初始化
      await releaseRobotVideo();
    }
  }

  /// 开始播放机器人视频（在接通时调用）
  /// 如果已预加载则直接播放，否则完整初始化后播放
  Future<void> initRobotVideo(String url) async {
    if (url.isEmpty) {
      appLogger.logger.w('[CallService] initRobotVideo: empty url');
      return;
    }

    // 如果已经预加载完成，直接开始播放
    if (_robotVideoController != null && robotVideoInitialized.value) {
      try {
        await _robotVideoController!.play();
        appLogger.logger.i('[CallService] initRobotVideo: started playback (preloaded)');
        return;
      } catch (e) {
        appLogger.logger.w('[CallService] initRobotVideo: play preloaded failed, reinitializing: $e');
        await releaseRobotVideo();
      }
    }

    // 未预加载或预加载失败，完整初始化
    _robotVideoHasTriggeredEnd = false;

    try {
      appLogger.logger.i('[CallService] initRobotVideo: $url');

      _robotVideoController = VideoPlayerController.networkUrl(
        Uri.parse(url),
        videoPlayerOptions: VideoPlayerOptions(
          mixWithOthers: false,
          allowBackgroundPlayback: false,
        ),
      );

      await _robotVideoController!.initialize();

      // 监听播放状态变化（检测视频结束）
      _robotVideoController!.addListener(_onRobotVideoStateChanged);

      // 不循环播放，视频结束后自动挂断（与 H5 行为一致）
      await _robotVideoController!.setLooping(false);
      // 开始播放
      await _robotVideoController!.play();

      robotVideoInitialized.value = true;

      appLogger.logger.i('[CallService] initRobotVideo: playback started');
    } catch (e, st) {
      appLogger.logger.e(
        '[CallService] initRobotVideo failed: $e',
        error: e,
        stackTrace: st,
      );
      robotVideoInitialized.value = false;
    }
  }

  /// 释放机器人视频播放器
  Future<void> releaseRobotVideo() async {
    if (_robotVideoController == null) return;

    try {
      _robotVideoController!.removeListener(_onRobotVideoStateChanged);
      await _robotVideoController!.pause();
      await _robotVideoController!.dispose();
      appLogger.logger.i('[CallService] releaseRobotVideo: disposed');
    } catch (e) {
      appLogger.logger.w('[CallService] releaseRobotVideo error: $e');
    } finally {
      _robotVideoController = null;
      robotVideoInitialized.value = false;
      _robotVideoHasTriggeredEnd = false;
    }
  }

  /// 监听视频播放状态变化，检测播放结束
  void _onRobotVideoStateChanged() {
    if (_robotVideoController == null || _robotVideoHasTriggeredEnd) return;

    final value = _robotVideoController!.value;
    // 检测视频是否播放结束：position >= duration 且非循环模式
    if (value.isInitialized && value.position >= value.duration && value.duration > Duration.zero && !value.isLooping) {
      _robotVideoHasTriggeredEnd = true;
      appLogger.logger.i(
        '[CallService] robot video ended, triggering auto hangup',
      );
      // 机器人视频完播埋点（与 H5 行为一致：在视频结束时上报）
      try {
        final CallSession? s = _current.value;
        if (s != null && s.isRobotCall) {
          Track.robotVideoEnd(<String, dynamic>{
            'uid': UserService.to.uid ?? 0,
            'create_time': DateTime.now().millisecondsSinceEpoch ~/ 1000,
            'robot_id': s.peerUid,
            'video_url': s.robotStreamUrl ?? '',
          });
        }
      } catch (_) {}
      // 视频播放结束，自动挂断机器人通话
      // 使用 addPostFrameCallback 确保在当前帧结束后执行
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_isRobotCall && _state.value == CallState.inCall) {
          hangupRobotCall();
        }
      });
    }
  }
}

/// 将 int 还原为后端定义的 CallFrom（用于发起呼叫的来源打点/路由）
// 说明：CallFrom 的解析已直接使用 data/models/link_models.dart 中的
// CallFrom.fromCode，不再需要额外适配类。

extension _CallServicePeer on CallService {
  Future<void> _loadPeerInfo(int peerUid) async {
    _peerFetchCancel?.cancel('restart peer fetch');
    _peerFetchCancel = CancelToken();
    try {
      final um.UserInfo info = await user_req.UserRequest.getUserInfo(
        peerUid,
        cancelToken: _peerFetchCancel,
      );
      _peerUser.value = info;
      final CallSession? s = _current.value;
      if (s != null) {
        final String rawNick = info.nick;
        final String newNick = rawNick.trim().isNotEmpty ? rawNick.trim() : s.peerNickname;
        final String rawAvatar = info.portrait;
        final String newAvatar = rawAvatar.trim().isNotEmpty ? rawAvatar.trim() : s.peerAvatar;
        if (newNick != s.peerNickname || newAvatar != s.peerAvatar) {
          s.peerNickname = newNick;
          s.peerAvatar = newAvatar;
          _current.refresh();
        }
      }
    } catch (e, st) {
      appLogger.logger.e(
        '[CallService] load peer user failed: $e',
        error: e,
        stackTrace: st,
      );
    }
  }
}
