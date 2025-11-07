import 'dart:async';

import 'package:get/get.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import '../../core/http/request/album.dart';
import '../../core/http/request/user.dart';
import '../../core/logger/app_logger.dart';
import '../../core/http/request/anchor.dart';
import '../../core/error/app_exceptions.dart';
import '../../data/models/anchor_models.dart';
import '../../data/models/online_status_models.dart' as osm;
import '../../data/models/user_models.dart' as um;
import '../../data/models/im_models.dart' as im;
import '../../i18n/index.dart';
import '../chat/chat_logic.dart';
import '../../routes/app_routes.dart';
import '../../services/online_status_repository.dart';
import '../../services/user_service.dart';
import '../chat/chat_arguments.dart';
import 'user_profile_route.dart';
import 'user_profile_state.dart';

/// 用户资料页控制器，负责拉取数据并维护细粒度状态。
class UserProfileLogic extends GetxController {
  UserProfileLogic(this.args);

  final UserProfileArguments args;

  /// 状态容器，外部通过 `state.xxx` 访问。
  final UserProfileState state = UserProfileState();

  final OnlineStatusRepository _onlineStatusRepository =
      const OnlineStatusRepository();
  StreamSubscription<osm.OnlineStatusData?>? _statusSubscription;

  @override
  void onInit() {
    super.onInit();
    state.uid.value = args.uid.toInt();
    state.from.value = args.from;
    _fetchUserInfo();
    _fetchAlbums();
    _subscribeOnlineStatus();
    _checkBlockStatus();
  }

  UserProfileSnapshot get snapshot => state.snapshot();

  void updateCurrentAlbumIndex(int index) {
    if (index == state.currentAlbumIndex.value) return;
    state.currentAlbumIndex.value = index;
  }

  Future<void> _fetchUserInfo() async {
    final int targetUid = args.uid.toInt();
    if (state.userLoading.value == ProfileLoadingStatus.loading) return;

    state.userLoading.value = ProfileLoadingStatus.loading;
    try {
      final um.UserInfo info = await UserRequest.getUserInfo(targetUid);
      state.user.value = info;
      state.userLoading.value = ProfileLoadingStatus.success;
    } catch (e, s) {
      appLogger.e('Load user info failed: $e', e, s);
      state.userLoading.value = ProfileLoadingStatus.failure;
    }
  }

  Future<void> _fetchAlbums() async {
    final int targetUid = args.uid.toInt();
    if (state.albumLoading.value == ProfileLoadingStatus.loading) return;

    state.albumLoading.value = ProfileLoadingStatus.loading;
    try {
      final res = await AlbumRequest.getAlbum(getUid: targetUid);
      state.albums.assignAll(res.albums);
      state.albumLoading.value = ProfileLoadingStatus.success;
    } catch (e, s) {
      appLogger.e('Load user album failed: $e', e, s);
      state.albumLoading.value = ProfileLoadingStatus.failure;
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
            appLogger.e('Load online status failed: $error', error, stackTrace);
            state.statusLoading.value = ProfileLoadingStatus.failure;
          },
        );
  }

  /// 进入聊天页面，chat 页初始化时再拉取会话信息。
  Future<void> openChat() async {
    final um.UserInfo? userInfo = state.user.value;
    final int peerUid = userInfo?.uid.toInt() ?? args.uid.toInt();
    if (peerUid <= 0) {
      appLogger.w('无法进入聊天：无效的目标 uid=$peerUid');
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

  @override
  void onClose() {
    _statusSubscription?.cancel();
    super.onClose();
  }

  /// 查询是否已拉黑
  Future<void> _checkBlockStatus() async {
    final int targetUid = args.uid.toInt();
    try {
      final res = await AnchorRequest.checkBlock(targetUid: targetUid);
      state.isBlocked.value = res.isBlack;
    } catch (e, s) {
      appLogger.e('checkBlock failed: $e', e, s);
    }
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
        userBlackOptStatus:
            currentlyBlocked ? BlackOptStatusType.unblock : BlackOptStatusType.block,
      );
      state.isBlocked.value = !currentlyBlocked;
    } on ServerException catch (error, s) {
      appLogger.e('block/unblock server error: ${error.message}', error, s);
      SmartDialog.showToast(error.message);
    } catch (e, s) {
      appLogger.e('block/unblock failed: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      SmartDialog.dismiss(status: SmartStatus.loading);
    }
  }
}
