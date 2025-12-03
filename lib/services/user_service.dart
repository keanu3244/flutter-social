import 'dart:async';

import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import '../core/logger/app_logger.dart';
import '../core/http/request/user.dart' as req;
import '../core/http/request/finance.dart' as finance_request;
import '../data/models/im_models.dart';
import '../data/models/user_models.dart' as um;
import '../data/repository/im_repository.dart';
import 'event_bus_service.dart';
import 'events/im_events.dart';

class UserService extends GetxService {
  static UserService get to => Get.find();
  static const int _maxInitRetry = 3;

  final StorageService _storage = StorageService();
  StreamSubscription<ImGlobalClientMessageEvent>? _globalClientSub;

  final RxnInt _uid = RxnInt();
  final RxnString _session = RxnString();
  final Rxn<um.UserInfo> _userInfo = Rxn<um.UserInfo>();
  final Rxn<um.GetUserWalletInfoResponseData> _walletInfo =
      Rxn<um.GetUserWalletInfoResponseData>();

  /// 登录状态（响应式），外部可直接监听：ever(UserService.to.isLoggedIn, ...)
  final RxBool isLoggedIn = false.obs;

  int? get uid => _uid.value;
  String? get session => _session.value;
  RxnInt get uidNotifier => _uid;
  um.UserInfo? get userInfo => _userInfo.value;
  um.GetUserWalletInfoResponseData? get walletInfo => _walletInfo.value;
  Rxn<um.GetUserWalletInfoResponseData> get walletInfoRx => _walletInfo;

  /// 金币显示（从钱包 coinMap.gold 读取，默认 0）
  String get goldDisplay => '${_walletInfo.value?.coinMap?.gold ?? 0}';

  /// 计算并更新登录状态（自动被 ever 触发，无需手动调用）
  void _updateLoginState() {
    final newState =
        _uid.value != null && (_session.value?.isNotEmpty ?? false);
    if (isLoggedIn.value != newState) {
      isLoggedIn.value = newState;
      appLogger.d('登录状态变更: $newState (uid=${_uid.value})');
    }
  }

  @override
  void onInit() {
    // 自动监听 uid 和 session 变化，无论谁修改都会触发登录状态更新
    ever(_uid, (_) => _updateLoginState());
    ever(_session, (_) => _updateLoginState());

    // 从本地存储恢复登录态
    final storedUid = _storage.read<int>(StorageKey.userUid);
    final storedSession = _storage.read<String>(StorageKey.authSession);
    if (storedUid != null) {
      _uid.value = storedUid;
    }
    if (storedSession != null && storedSession.isNotEmpty) {
      _session.value = storedSession;
    }
    // 初始化时计算一次（此时 ever 可能还未生效）
    _updateLoginState();

    // 监听全局客户端事件（金币更新等）
    _globalClientSub = EventBusService.to
        .on<ImGlobalClientMessageEvent>()
        .listen(_onGlobalClientEvent);

    super.onInit();
  }

  void _onGlobalClientEvent(ImGlobalClientMessageEvent event) {
    for (final msg in event.linkMsgs) {
      if (msg.tp == GlobalClientLinkMsgType.goldCoinUpdate) {
        appLogger.d('收到金币更新通知，刷新钱包信息');
        refreshWalletInfo();
      }
    }
  }

  @override
  void onClose() {
    _globalClientSub?.cancel();
    super.onClose();
  }

  Future<void> setAuth({required int uid, required String session}) async {
    _uid.value = uid;
    _session.value = session;
    // 无需手动调用 _updateLoginState()，ever 会自动触发
    await _storage.write(StorageKey.userUid, uid);
    await _storage.write(StorageKey.authSession, session);
  }

  Future<void> clearAuth() async {
    _uid.value = null;
    _session.value = null;
    // 无需手动调用 _updateLoginState()，ever 会自动触发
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
    if (!isLoggedIn.value) return;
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
    if (!isLoggedIn.value) return;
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
