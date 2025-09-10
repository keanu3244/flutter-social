import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/index.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';

class UserService extends GetxService {
  static UserService get to => Get.find();

  final StorageService _storage = StorageService();

  final RxnInt _uid = RxnInt();
  final RxnString _session = RxnString();

  int? get uid => _uid.value;
  String? get session => _session.value;
  bool get isLoggedIn =>
      _uid.value != null && (_session.value?.isNotEmpty ?? false);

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
    super.onInit();
  }

  Future<void> setAuth({required int uid, required String session}) async {
    _uid.value = uid;
    _session.value = session;
    await _storage.write(StorageKeys.userUid, uid);
    await _storage.write(StorageKeys.authSession, session);
  }

  Future<void> clearAuth() async {
    _uid.value = null;
    _session.value = null;
    await _storage.remove(StorageKeys.userUid);
    await _storage.remove(StorageKeys.authSession);
  }
}
