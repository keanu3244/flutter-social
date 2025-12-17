import 'package:get/get.dart';

import '../../constants/to_user_profile_from.dart';
import '../../data/models/online_status_models.dart' as osm;
import '../../data/models/user_models.dart' as um;

/// 数据加载阶段枚举，标识当前模块所处的状态。
enum ProfileLoadingStatus { idle, loading, success, failure }

/// 用户资料页状态容器，内部字段以细粒度 Rx 暴露。
class UserProfileState {
  /// 用户 ID（来自路由参数）。
  final RxnInt uid = RxnInt();

  /// 页面来源，用于追踪入口。
  final Rxn<ToUserProfileFrom> from = Rxn<ToUserProfileFrom>();

  /// 用户信息加载状态。
  final Rx<ProfileLoadingStatus> userLoading = ProfileLoadingStatus.idle.obs;

  /// 相册加载状态。
  final Rx<ProfileLoadingStatus> albumLoading = ProfileLoadingStatus.idle.obs;

  /// 在线状态加载状态。
  final Rx<ProfileLoadingStatus> statusLoading = ProfileLoadingStatus.idle.obs;

  /// 用户详情数据。
  final Rxn<um.UserInfo> user = Rxn<um.UserInfo>();

  /// 相册列表。
  final RxList<um.UserAlbum> albums = <um.UserAlbum>[].obs;

  /// 在线状态数据。
  final Rxn<osm.OnlineStatusData> onlineStatus = Rxn<osm.OnlineStatusData>();

  /// 顶部轮播当前索引。
  final RxInt currentAlbumIndex = 0.obs;

  /// 是否已拉黑（通过接口检查）。
  final RxBool isBlocked = false.obs;

  /// 是否为机器人主播（通过免费视频接口获取）。
  final RxBool isRobot = false.obs;

  /// 是否为免费视频主播（通过免费视频接口获取）。
  ///
  /// 说明：
  /// - 与 H5 的 `anchorType.free` 含义一致，用于控制资料页「免费通话」按钮样式。
  final RxBool isFree = false.obs;

  /// 生成快照，便于一次性读取。
  UserProfileSnapshot snapshot() => UserProfileSnapshot(
    uid: uid.value,
    from: from.value,
    user: user.value,
    albums: List<um.UserAlbum>.unmodifiable(albums),
    onlineStatus: onlineStatus.value,
    userLoading: userLoading.value,
    albumLoading: albumLoading.value,
    statusLoading: statusLoading.value,
    currentAlbumIndex: currentAlbumIndex.value,
  );
}

/// 只读快照结构，结合 UI 组合时更直观。
class UserProfileSnapshot {
  const UserProfileSnapshot({
    required this.uid,
    required this.from,
    required this.user,
    required this.albums,
    required this.onlineStatus,
    required this.userLoading,
    required this.albumLoading,
    required this.statusLoading,
    required this.currentAlbumIndex,
  });

  final int? uid;
  final ToUserProfileFrom? from;
  final um.UserInfo? user;
  final List<um.UserAlbum> albums;
  final osm.OnlineStatusData? onlineStatus;
  final ProfileLoadingStatus userLoading;
  final ProfileLoadingStatus albumLoading;
  final ProfileLoadingStatus statusLoading;
  final int currentAlbumIndex;
}
