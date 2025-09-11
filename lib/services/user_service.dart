import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import '../core/logger/app_logger.dart';
import '../core/http/request/user.dart' as req;
import '../data/models/user_models.dart' as um;

class UserService extends GetxService {
  static UserService get to => Get.find();

  final StorageService _storage = StorageService();

  final RxnInt _uid = RxnInt();
  final RxnString _session = RxnString();
  final Rxn<um.UserInfo> _userInfo = Rxn<um.UserInfo>();

  int? get uid => _uid.value;
  String? get session => _session.value;
  bool get isLoggedIn =>
      _uid.value != null && (_session.value?.isNotEmpty ?? false);
  um.UserInfo? get userInfo => _userInfo.value;

  @override
  void onInit() {
    final storedUid = _storage.read<int>(StorageKeys.userUid);
    final storedSession = _storage.read<String>(StorageKeys.authSession);
    if (storedUid != null) {
      _uid.value = storedUid;
    }
    if (storedSession != null && storedSession.isNotEmpty) {
      _session.value = storedSession;
    }
    // 应用初始化：若已登录，拉取一次用户资料
    if (isLoggedIn) {
      // 不阻塞 onInit，异步刷新
      Future.microtask(() async {
        try {
          await refreshUserInfo();
        } catch (e, s) {
          appLogger.e('初始化拉取用户信息失败: $e', e, s);
        }
      });
    }
    super.onInit();
  }

  Future<void> setAuth({required int uid, required String session}) async {
    _uid.value = uid;
    _session.value = session;
    await _storage.write(StorageKeys.userUid, uid);
    await _storage.write(StorageKeys.authSession, session);
    // 登录后刷新用户信息
    try {
      await refreshUserInfo();
    } catch (e, s) {
      appLogger.e('设置登录态后拉取用户信息失败: $e', e, s);
    }
  }

  Future<void> clearAuth() async {
    _uid.value = null;
    _session.value = null;
    _userInfo.value = null;
    await _storage.remove(StorageKeys.userUid);
    await _storage.remove(StorageKeys.authSession);
  }

  /// 刷新并缓存当前用户信息
  /// - 失败抛出异常，由上层根据场景决定是否忽略
  Future<void> refreshUserInfo() async {
    if (!isLoggedIn) return;
    try {
      final info = await req.UserRequest.getUserInfo(uid);
      _userInfo.value = info;
      appLogger.d('用户信息已更新: uid=${info.uid} nick=${info.nick}');
    } catch (e, s) {
      appLogger.e('获取用户信息失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshUserInfo();
  }
}
