import 'package:get/get.dart';
import 'dart:async';

import '../../core/logger/app_logger.dart';
import '../../core/http/request/user.dart';
import '../../core/http/request/album.dart';
import '../../core/http/request/online_status.dart';
import '../../constants/to_user_profile_from.dart';
import '../../data/models/user_models.dart' as um;
import '../../data/models/online_status_models.dart' as osm;

class UserProfileLogic extends GetxController {
  final RxnInt uid = RxnInt();
  final Rxn<ToUserProfileFrom> from = Rxn<ToUserProfileFrom>();

  final RxBool loading = false.obs;
  final Rxn<um.UserInfo> user = Rxn<um.UserInfo>();
  final RxList<um.UserAlbum> albums = <um.UserAlbum>[].obs;
  final RxBool albumLoading = false.obs;
  final Rxn<osm.OnlineStatusData> onlineStatus = Rxn<osm.OnlineStatusData>();

  Timer? _statusTimer;

  @override
  void onInit() {
    super.onInit();
    _parseArgs();
    _fetch();
    _fetchAlbum();
    _startStatusTimer();
    _refreshStatus();
  }

  void _parseArgs() {
    final args = Get.arguments;
    if (args is Map) {
      final argUid = args['uid'];
      if (argUid is int)
        uid.value = argUid;
      else if (argUid is num)
        uid.value = argUid.toInt();
      final f = args['from'];
      if (f is ToUserProfileFrom) {
        from.value = f;
      } else if (f is int) {
        from.value = ToUserProfileFrom.fromJson(f);
      }
    }
  }

  Future<void> _fetch() async {
    final id = uid.value;
    if (id == null) return;
    if (loading.value) return;
    loading.value = true;
    try {
      final info = await UserRequest.getUserInfo(id);
      user.value = info;
    } catch (e, s) {
      appLogger.e('Load user info failed: $e', e, s);
    } finally {
      loading.value = false;
    }
  }

  Future<void> _fetchAlbum() async {
    final id = uid.value;
    if (id == null) return;
    if (albumLoading.value) return;
    albumLoading.value = true;
    try {
      final res = await AlbumRequest.getAlbum(getUid: id);
      albums.assignAll(res.albums);
    } catch (e, s) {
      appLogger.e('Load user album failed: $e', e, s);
    } finally {
      albumLoading.value = false;
    }
  }

  Future<void> _refreshStatus() async {
    final id = uid.value;
    if (id == null) return;
    try {
      final list = await OnlineStatusRequest.getStatus(uids: [id]);
      if (list.isNotEmpty) {
        // 取匹配 uid 的项（若后端未保证顺序）
        final item = list.firstWhere(
          (e) => e.uid == id,
          orElse: () => list.first,
        );
        onlineStatus.value = item;
      }
    } catch (e, s) {
      appLogger.e('Load online status failed: $e', e, s);
    }
  }

  void _startStatusTimer() {
    _statusTimer?.cancel();
    _statusTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _refreshStatus(),
    );
  }

  @override
  void onClose() {
    _statusTimer?.cancel();
    super.onClose();
  }
}
