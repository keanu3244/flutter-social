import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../core/error/app_exceptions.dart';
import '../../core/http/request/anchor.dart';
// 移除对具体请求层的直接依赖，改用仓储聚合
import '../../core/logger/app_logger.dart';
import '../../core/utils/toast_util.dart';
import '../../data/models/anchor_models.dart';
import '../../data/models/im_models.dart' as im;
import '../../data/models/link_models.dart';
import '../../data/models/online_status_models.dart' as osm;
import '../../data/models/user_models.dart' as um;
import '../../data/repository/user_profile_repository.dart';
import '../../features/call/service/call_service.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/event_bus_service.dart';
import '../../services/events/call_events.dart';
import '../../services/events/payment_events.dart';
import '../../services/online_status_repository.dart';
import '../../services/robot_call_timer_service.dart';
import '../../services/user_service.dart';
import '../chat/chat_arguments.dart';
import '../chat/chat_logic.dart';
import 'user_profile_route.dart';
import 'user_profile_state.dart';
// 通话逻辑后续接入时再引入所需依赖

/// 用户资料页控制器，负责拉取数据并维护细粒度状态。
class UserProfileLogic extends GetxController {
  UserProfileLogic(this.args);

  final UserProfileArguments args;

  /// 状态容器，外部通过 `state.xxx` 访问。
  final UserProfileState state = UserProfileState();

  final OnlineStatusRepository _onlineStatusRepository = const OnlineStatusRepository();
  StreamSubscription<osm.OnlineStatusData?>? _statusSubscription;
  final UserProfileRepository _profileRepository = UserProfileRepository();
  StreamSubscription<CallEndedEvent>? _callEndedSubscription;
  StreamSubscription<IapPaymentSuccessEvent>? _iapSuccessSubscription;

  CancelToken? _userCancelToken;
  CancelToken? _albumCancelToken;

  @override
  void onInit() {
    super.onInit();
    state.uid.value = args.uid.toInt();
    state.from.value = args.from;
    _fetchUserInfo();
    _fetchAlbums();
    _subscribeOnlineStatus();
    _checkBlockStatus();
    _loadAnchorTypeInfo();
    _subscribeAnchorTypeRefresh();
    // 通知机器人定时器服务当前主播页的 uid
    _notifyRobotTimerService();
  }

  UserProfileSnapshot get snapshot => state.snapshot();

  void updateCurrentAlbumIndex(int index) {
    if (index == state.currentAlbumIndex.value) return;
    state.currentAlbumIndex.value = index;
  }

  Future<void> _fetchUserInfo() async {
    final int targetUid = args.uid.toInt();
    if (state.userLoading.value == ProfileLoadingStatus.loading) return;

    // 本地优先：若命中缓存，先回显并标记为 success
    try {
      final um.UserInfo? cached = await _profileRepository.readCachedUser(
        targetUid,
      );
      if (cached != null) {
        state.user.value = cached;
        state.userLoading.value = ProfileLoadingStatus.success;
      } else {
        state.userLoading.value = ProfileLoadingStatus.loading;
      }
    } catch (e, s) {
      appLogger.logger.e(
        'Read cached user failed: $e',
        error: e,
        stackTrace: s,
      );
      state.userLoading.value = ProfileLoadingStatus.loading;
    }

    // 并行刷新最新数据（可取消）
    _userCancelToken?.cancel('restart user request');
    _userCancelToken = CancelToken();
    try {
      final um.UserInfo fresh = await _profileRepository.fetchRemoteUser(
        targetUid,
        cancelToken: _userCancelToken,
      );
      state.user.value = fresh;
      state.userLoading.value = ProfileLoadingStatus.success;
    } catch (e, s) {
      appLogger.logger.e(
        'Load user info failed: $e',
        error: e,
        stackTrace: s,
      );
      if (state.user.value == null) {
        state.userLoading.value = ProfileLoadingStatus.failure;
      }
    }
  }

  Future<void> _fetchAlbums() async {
    final int targetUid = args.uid.toInt();
    if (state.albumLoading.value == ProfileLoadingStatus.loading) return;

    // 本地优先
    try {
      final cached = await _profileRepository.readCachedAlbums(targetUid);
      if (cached.isNotEmpty) {
        state.albums.assignAll(cached);
        state.albumLoading.value = ProfileLoadingStatus.success;
      } else {
        state.albumLoading.value = ProfileLoadingStatus.loading;
      }
    } catch (e, s) {
      appLogger.logger.e(
        'Read cached albums failed: $e',
        error: e,
        stackTrace: s,
      );
      state.albumLoading.value = ProfileLoadingStatus.loading;
    }

    // 并行刷新
    _albumCancelToken?.cancel('restart album request');
    _albumCancelToken = CancelToken();
    try {
      final latest = await _profileRepository.fetchRemoteAlbums(
        targetUid,
        cancelToken: _albumCancelToken,
      );
      state.albums.assignAll(latest);
      state.albumLoading.value = ProfileLoadingStatus.success;
    } catch (e, s) {
      appLogger.logger.e(
        'Load user album failed: $e',
        error: e,
        stackTrace: s,
      );
      if (state.albums.isEmpty) {
        state.albumLoading.value = ProfileLoadingStatus.failure;
      }
    }
  }

  void _subscribeOnlineStatus() {
    _statusSubscription?.cancel();
    final int targetUid = args.uid.toInt();

    state.statusLoading.value = ProfileLoadingStatus.loading;
    _statusSubscription = _onlineStatusRepository
        .watchSingle(targetUid)
        .listen(
          (osm.OnlineStatusData? data) {
            state.onlineStatus.value = data;
            state.statusLoading.value = ProfileLoadingStatus.success;
          },
          onError: (Object error, StackTrace stackTrace) {
            appLogger.logger.e(
              'Load online status failed: $error',
              error: error,
              stackTrace: stackTrace,
            );
            state.statusLoading.value = ProfileLoadingStatus.failure;
          },
        );
  }

  /// 进入聊天页面，chat 页初始化时再拉取会话信息。
  Future<void> openChat() async {
    final um.UserInfo? userInfo = state.user.value;
    final int peerUid = userInfo?.uid.toInt() ?? args.uid.toInt();
    if (peerUid <= 0) {
      appLogger.logger.w('无法进入聊天：无效的目标 uid=$peerUid');
      Get.rawSnackbar(message: TranslationKeys.requestFailed.tr);
      return;
    }

    if (UserService.to.uid == null) {
      Get.rawSnackbar(message: TranslationKeys.notLoggedIn.tr);
      return;
    }

    final String peerName = (() {
      final String? raw = userInfo?.nick;
      if (raw != null && raw.trim().isNotEmpty) {
        return raw.trim();
      }
      return peerUid.toString();
    })();

    final ChatArguments navArgs = ChatArguments(
      contactId: null,
      peerUid: peerUid,
      peerName: peerName,
      peerAvatar: userInfo?.portrait ?? '',
      from: im.IMSendMessageFrom.userHome,
      isOfficial: userInfo?.isOfficial,
    );

    if (_canReturnToExistingChat(navArgs)) {
      Get.back();
      return;
    }

    await AppRoute.chat.toNamed(arguments: navArgs, preventDuplicates: false);
  }

  bool _canReturnToExistingChat(ChatArguments args) {
    if (Get.previousRoute != AppRoute.chat.path) {
      return false;
    }
    final String chatTag = ChatLogic.buildTag(args);
    if (!Get.isRegistered<ChatLogic>(tag: chatTag)) {
      return false;
    }
    final ChatLogic logic = Get.find<ChatLogic>(tag: chatTag);
    return logic.args.peerUid.toInt() == args.peerUid.toInt();
  }

  /// 点击"视频通话"按钮
  Future<void> startVideoCall() async {
    final um.UserInfo? userInfo = state.user.value;
    final int peerUid = userInfo?.uid.toInt() ?? args.uid.toInt();
    if (peerUid <= 0) return;

    try {
      final service = Get.find<CallService>();
      // 机器人主播：走机器人视频通话流程
      if (state.isRobot.value) {
        await service.startRobotCall(
          location: 1, // 1=主播个人页
          peerId: peerUid,
        );
      } else {
        // 真人主播：走真人视频通话流程
        // 从"资料页"发起，callFrom 使用强类型枚举
        await service.callUser(peerUid: peerUid, source: CallFrom.profile);
      }
    } catch (_) {
      // 若未注册 CallService（异常场景），忽略
    }
  }

  @override
  void onClose() {
    _statusSubscription?.cancel();
    _callEndedSubscription?.cancel();
    _iapSuccessSubscription?.cancel();
    try {
      _userCancelToken?.cancel('dispose');
      _albumCancelToken?.cancel('dispose');
    } catch (_) {}
    // 清除机器人定时器服务中的主播 uid
    try {
      if (Get.isRegistered<RobotCallTimerService>()) {
        RobotCallTimerService.to.setCurrentProfileUid(null);
      }
    } catch (_) {}
    super.onClose();
  }

  /// 查询是否已拉黑
  Future<void> _checkBlockStatus() async {
    final int targetUid = args.uid.toInt();
    try {
      final res = await AnchorRequest.checkBlock(targetUid: targetUid);
      state.isBlocked.value = res.isBlack;
    } catch (e, s) {
      appLogger.logger.e(
        'checkBlock failed: $e',
        error: e,
        stackTrace: s,
      );
    }
  }

  /// 查询主播类型信息（是否免费/是否机器人），以 H5 逻辑为准。
  Future<void> _loadAnchorTypeInfo() async {
    final int targetUid = args.uid.toInt();
    try {
      final res = await AnchorRequest.getFreeAnchorList(
        anchorList: [targetUid],
        uid: UserService.to.uid,
      );
      final freeInfo = res.freeVideoAnchorMap[targetUid.toString()];
      state.isRobot.value = freeInfo?.robot ?? false;
      state.isFree.value = freeInfo?.free ?? false;
    } catch (e, s) {
      appLogger.logger.e(
        'loadAnchorTypeInfo failed: $e',
        error: e,
        stackTrace: s,
      );
      state.isRobot.value = false;
      state.isFree.value = false;
    }
  }

  /// 监听支付/通话结束事件，刷新主播免费/机器人状态（对齐 H5 行为）。
  void _subscribeAnchorTypeRefresh() {
    _callEndedSubscription?.cancel();
    _callEndedSubscription = EventBusService.to.listen<CallEndedEvent>((event) {
      final int? peerUid = event.peerUid;
      final int targetUid = args.uid.toInt();
      if (peerUid == null || peerUid != targetUid) {
        return;
      }
      unawaited(_loadAnchorTypeInfo());
    });

    _iapSuccessSubscription?.cancel();
    _iapSuccessSubscription = EventBusService.to.listen<IapPaymentSuccessEvent>((_) {
      unawaited(_loadAnchorTypeInfo());
    });
  }

  /// 切换拉黑/取消拉黑
  Future<void> toggleBlock() async {
    final int targetUid = args.uid.toInt();
    final bool currentlyBlocked = state.isBlocked.value;
    final int from = state.from.value?.value ?? 0;
    SmartDialog.showLoading();
    try {
      await AnchorRequest.blockUser(
        from: from,
        targetUidList: <int>[targetUid],
        userBlackOptStatus: currentlyBlocked ? BlackOptStatusType.unblock : BlackOptStatusType.block,
      );
      state.isBlocked.value = !currentlyBlocked;
    } on ServerException catch (error, s) {
      appLogger.logger.e(
        'block/unblock server error: ${error.message}',
        error: error,
        stackTrace: s,
      );
      ToastUtil.show(error.message);
    } catch (e, s) {
      appLogger.logger.e(
        'block/unblock failed: $e',
        error: e,
        stackTrace: s,
      );
      ToastUtil.show(TranslationKeys.requestFailed.tr);
    } finally {
      SmartDialog.dismiss(status: SmartStatus.loading);
    }
  }

  /// 通知机器人定时器服务当前主播页的 uid
  void _notifyRobotTimerService() {
    try {
      if (Get.isRegistered<RobotCallTimerService>()) {
        RobotCallTimerService.to.setCurrentProfileUid(args.uid.toInt());
      }
    } catch (_) {}
  }
}
