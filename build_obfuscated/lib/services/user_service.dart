import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import '../core/logger/app_logger.dart';
import '../core/http/request/user.dart' as req;
import '../core/http/request/finance.dart' as financeReq;
import '../data/models/user_models.dart' as um;

class tL4btwbgMsml extends GetxService {
  static tL4btwbgMsml get to => Get.find();

  final tNZ1y4b8xraI _fS0NNfbqpOGN = tNZ1y4b8xraI();

  final RxnInt _fnIvQvb2b8xi = RxnInt();
  final RxnString _fwYqCfbOAX0u = RxnString();
  final Rxn<um.thAeTqcsThO1> _fPv7qNbwz4vC = Rxn<um.thAeTqcsThO1>();
  final Rxn<um.tKYJKVbI5pB1> _fCh5VKzeNCl = Rxn<um.tKYJKVbI5pB1>();

  int? get uid => _fnIvQvb2b8xi.value;
  String? get session => _fwYqCfbOAX0u.value;
  bool get isLoggedIn =>
      _fnIvQvb2b8xi.value != null && (_fwYqCfbOAX0u.value?.isNotEmpty ?? false);
  um.thAeTqcsThO1? get userInfo => _fPv7qNbwz4vC.value;
  um.tKYJKVbI5pB1? get walletInfo => _fCh5VKzeNCl.value;

  /// 金币显示（从钱包 coinMap.gold 读取，默认 0）
  String get goldDisplay => '${_fCh5VKzeNCl.value?.coinMap?.gold ?? 0}';

  @override
  void onInit() {
    final storedUid = _fS0NNfbqpOGN.read<int>(tCs6ozaUm2k.userUid);
    final storedSession = _fS0NNfbqpOGN.read<String>(tCs6ozaUm2k.authSession);
    if (storedUid != null) {
      _fnIvQvb2b8xi.value = storedUid;
    }
    if (storedSession != null && storedSession.isNotEmpty) {
      _fwYqCfbOAX0u.value = storedSession;
    }
    super.onInit();
  }

  Future<void> setAuth({required int uid, required String session}) async {
    _fnIvQvb2b8xi.value = uid;
    _fwYqCfbOAX0u.value = session;
    await _fS0NNfbqpOGN.write(tCs6ozaUm2k.userUid, uid);
    await _fS0NNfbqpOGN.write(tCs6ozaUm2k.authSession, session);
  }

  Future<void> clearAuth() async {
    _fnIvQvb2b8xi.value = null;
    _fwYqCfbOAX0u.value = null;
    _fPv7qNbwz4vC.value = null;
    await _fS0NNfbqpOGN.remove(tCs6ozaUm2k.userUid);
    await _fS0NNfbqpOGN.remove(tCs6ozaUm2k.authSession);
  }

  /// 刷新并缓存当前用户信息
  /// - 失败抛出异常，由上层根据场景决定是否忽略
  Future<void> refreshUserInfo() async {
    if (!isLoggedIn) return;
    try {
      final lU2uzHsvh0s = await req.tuXMw4bDxFxfb.getUserInfo(uid);
      _fPv7qNbwz4vC.value = lU2uzHsvh0s;
      vv2M49bh76Ol
          .d('用户信息已更新: uid=${lU2uzHsvh0s.uid} nick=${lU2uzHsvh0s.nick}');
    } catch (e, s) {
      vv2M49bh76Ol.e('获取用户信息失败: $e', e, s);
      rethrow;
    }
  }

  /// 刷新并缓存当前用户钱包信息（金币等）
  Future<void> refreshWalletInfo() async {
    if (!isLoggedIn) return;
    try {
      final lvM2UpcSgvlP = await financeReq.t81bSHb82yKL.getSwapBalance();
      _fCh5VKzeNCl.value = lvM2UpcSgvlP;
      vv2M49bh76Ol.d(
          '钱包信息已更新: uid=${lvM2UpcSgvlP.uid} gold=${lvM2UpcSgvlP.coinMap?.gold ?? 0}');
    } catch (e, s) {
      vv2M49bh76Ol.e('获取钱包信息失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshUserInfo();
    await refreshWalletInfo();
  }
}
