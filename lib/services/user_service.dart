import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import '../core/logger/app_logger.dart';
import '../core/http/request/user.dart' as req;
import '../core/http/request/finance.dart' as finance_request;
import '../data/models/user_models.dart' as um;
import '../data/repository/im_repository.dart';

class UserService extends GetxService {
  static UserService get to => Get.find();
  static const int _maxInitRetry = 3;

  final StorageService _storage = StorageService();

  final RxnInt _uid = RxnInt();
  final RxnString _session = RxnString();
  final Rxn<um.UserInfo> _userInfo = Rxn<um.UserInfo>();
  final Rxn<um.GetUserWalletInfoResponseData> _walletInfo =
      Rxn<um.GetUserWalletInfoResponseData>();

  int? get uid => _uid.value;
  String? get session => _session.value;
  bool get isLoggedIn =>
      _uid.value != null && (_session.value?.isNotEmpty ?? false);
  RxnInt get uidNotifier => _uid;
  um.UserInfo? get userInfo => _userInfo.value;
  um.GetUserWalletInfoResponseData? get walletInfo => _walletInfo.value;
  Rxn<um.GetUserWalletInfoResponseData> get walletInfoRx => _walletInfo;

  /// 金币显示（从钱包 coinMap.gold 读取，默认 0）
  String get goldDisplay => '${_walletInfo.value?.coinMap?.gold ?? 0}';

  @override
  void onInit() {
    final storedUid = _storage.read<int>(StorageKey.userUid);
    final storedSession = _storage.read<String>(StorageKey.authSession);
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
    await _storage.write(StorageKey.userUid, uid);
    await _storage.write(StorageKey.authSession, session);
  }

  Future<void> clearAuth() async {
    _uid.value = null;
    _session.value = null;
    _userInfo.value = null;
    await _storage.remove(StorageKey.userUid);
    await _storage.remove(StorageKey.authSession);
    if (Get.isRegistered<ImRepository>()) {
      await Get.find<ImRepository>().clearAll();
    }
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

  /// 刷新并缓存当前用户钱包信息（金币等）
  Future<void> refreshWalletInfo() async {
    if (!isLoggedIn) return;
    try {
      final data = await finance_request.FinanceRequest.getSwapBalance();
      _walletInfo.value = data;
      appLogger.d('钱包信息已更新: uid=${data.uid} gold=${data.coinMap?.gold ?? 0}');
    } catch (e, s) {
      appLogger.e('获取钱包信息失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init({int retry = 0}) async {
    try {
      await Future.wait([refreshUserInfo(), refreshWalletInfo()]);
    } catch (error, stack) {
      if (retry >= _maxInitRetry) {
        appLogger.e('用户服务初始化失败，已超过最大重试次数: $error', error, stack);
        rethrow;
      }
      final backoff = Duration(milliseconds: 500 * (retry + 1));
      appLogger.w('用户服务初始化失败，准备第${retry + 1}次重试: $error', error, stack);
      await Future.delayed(backoff);
      return init(retry: retry + 1);
    }
  }
}
