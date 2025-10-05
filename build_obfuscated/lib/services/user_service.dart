import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import '../core/logger/app_logger.dart';
import '../core/http/request/user.dart' as req;
import '../core/http/request/finance.dart' as financeReq;
import '../data/models/user_models.dart' as um;

class tBx8KGbOZXjG extends GetxService {
  static tBx8KGbOZXjG get to => Get.find();

  final tAfhtPb2fPeM _fjLlYebbpDQk = tAfhtPb2fPeM();

  final RxnInt _fc2ECbcc35Tab = RxnInt();
  final RxnString _fcrSGcbR6qqu = RxnString();
  final Rxn<um.tWIu9pcGQhyz> _foQYbXbKHniX = Rxn<um.tWIu9pcGQhyz>();
  final Rxn<um.tPy49tbxwdZab> _f4caTjoUnyW = Rxn<um.tPy49tbxwdZab>();

  int? get uid => _fc2ECbcc35Tab.value;
  String? get session => _fcrSGcbR6qqu.value;
  bool get isLoggedIn =>
      _fc2ECbcc35Tab.value != null &&
      (_fcrSGcbR6qqu.value?.isNotEmpty ?? false);
  um.tWIu9pcGQhyz? get userInfo => _foQYbXbKHniX.value;
  um.tPy49tbxwdZab? get walletInfo => _f4caTjoUnyW.value;

  /// 金币显示（从钱包 coinMap.gold 读取，默认 0）
  String get goldDisplay => '${_f4caTjoUnyW.value?.coinMap?.gold ?? 0}';

  @override
  void onInit() {
    final storedUid = _fjLlYebbpDQk.read<int>(toSJHbbxMjAu.userUid);
    final storedSession = _fjLlYebbpDQk.read<String>(toSJHbbxMjAu.authSession);
    if (storedUid != null) {
      _fc2ECbcc35Tab.value = storedUid;
    }
    if (storedSession != null && storedSession.isNotEmpty) {
      _fcrSGcbR6qqu.value = storedSession;
    }
    super.onInit();
  }

  Future<void> setAuth({required int uid, required String session}) async {
    _fc2ECbcc35Tab.value = uid;
    _fcrSGcbR6qqu.value = session;
    await _fjLlYebbpDQk.write(toSJHbbxMjAu.userUid, uid);
    await _fjLlYebbpDQk.write(toSJHbbxMjAu.authSession, session);
  }

  Future<void> clearAuth() async {
    _fc2ECbcc35Tab.value = null;
    _fcrSGcbR6qqu.value = null;
    _foQYbXbKHniX.value = null;
    await _fjLlYebbpDQk.remove(toSJHbbxMjAu.userUid);
    await _fjLlYebbpDQk.remove(toSJHbbxMjAu.authSession);
  }

  /// 刷新并缓存当前用户信息
  /// - 失败抛出异常，由上层根据场景决定是否忽略
  Future<void> refreshUserInfo() async {
    if (!isLoggedIn) return;
    try {
      final lXOjZmvn7fq = await req.tgrrOxbj6AGw.getUserInfo(uid);
      _foQYbXbKHniX.value = lXOjZmvn7fq;
      vqdF1kc30Sokb
          .d('用户信息已更新: uid=${lXOjZmvn7fq.uid} nick=${lXOjZmvn7fq.nick}');
    } catch (e, s) {
      vqdF1kc30Sokb.e('获取用户信息失败: $e', e, s);
      rethrow;
    }
  }

  /// 刷新并缓存当前用户钱包信息（金币等）
  Future<void> refreshWalletInfo() async {
    if (!isLoggedIn) return;
    try {
      final lxrvdfcH1TMh = await financeReq.tgUaUSbvCxqu.getSwapBalance();
      _f4caTjoUnyW.value = lxrvdfcH1TMh;
      vqdF1kc30Sokb.d(
          '钱包信息已更新: uid=${lxrvdfcH1TMh.uid} gold=${lxrvdfcH1TMh.coinMap?.gold ?? 0}');
    } catch (e, s) {
      vqdF1kc30Sokb.e('获取钱包信息失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshUserInfo();
    await refreshWalletInfo();
  }
}
