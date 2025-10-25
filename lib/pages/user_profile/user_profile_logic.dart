import 'dart:async';

import 'package:get/get.dart';

import '../../core/http/request/album.dart';
import '../../core/http/request/user.dart';
import '../../core/logger/app_logger.dart';
import '../../data/models/online_status_models.dart' as osm;
import '../../data/models/user_models.dart' as um;
import '../../services/online_status_repository.dart';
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
    _initStateFromArgs();
    _fetchUserInfo();
    _fetchAlbums();
    _subscribeOnlineStatus();
  }

  UserProfileSnapshot get snapshot => state.snapshot();

  void updateCurrentAlbumIndex(int index) {
    if (index == state.currentAlbumIndex.value) return;
    state.currentAlbumIndex.value = index;
  }

  void _initStateFromArgs() {
    state.uid.value = args.uid;
    state.from.value = args.from;
  }

  Future<void> _fetchUserInfo() async {
    final int targetUid = state.uid.value ?? 0;
    if (targetUid == 0) return;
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
    final int targetUid = state.uid.value ?? 0;
    if (targetUid == 0) return;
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
    final int targetUid = state.uid.value ?? 0;
    if (targetUid == 0) return;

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

  @override
  void onClose() {
    _statusSubscription?.cancel();
    super.onClose();
  }
}
