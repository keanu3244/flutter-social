import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import '../core/logger/app_logger.dart';
import '../core/http/request/user.dart' as req;
import '../core/http/request/finance.dart' as financeReq;
import '../data/models/user_models.dart' as um;

class tM1PembQ6SFA extends GetxService {
  static tM1PembQ6SFA get to => Get.find();

  final tqHDOpcEBrUD _fON2KYRhqB = tqHDOpcEBrUD();

  final RxnInt _fNDqJ1b7H2zI = RxnInt();
  final RxnString _fJJYwuEQrDs = RxnString();
  final Rxn<um.tfsDHRbSDiIH> _fg66FVb10398 = Rxn<um.tfsDHRbSDiIH>();
  final Rxn<um.tmDLvMbXxnbT> _fX1hUSEPncb = Rxn<um.tmDLvMbXxnbT>();

  int? get uid => _fNDqJ1b7H2zI.value;
  String? get session => _fJJYwuEQrDs.value;
  bool get isLoggedIn =>
      _fNDqJ1b7H2zI.value != null && (_fJJYwuEQrDs.value?.isNotEmpty ?? false);
  um.tfsDHRbSDiIH? get userInfo => _fg66FVb10398.value;
  um.tmDLvMbXxnbT? get walletInfo => _fX1hUSEPncb.value;

  /// 金币显示（从钱包 coinMap.gold 读取，默认 0）
  String get goldDisplay => '${_fX1hUSEPncb.value?.coinMap?.gold ?? 0}';

  @override
  void onInit() {
    final storedUid = _fON2KYRhqB.read<int>(tqnIo2C5JLy.userUid);
    final storedSession = _fON2KYRhqB.read<String>(tqnIo2C5JLy.authSession);
    if (storedUid != null) {
      _fNDqJ1b7H2zI.value = storedUid;
    }
    if (storedSession != null && storedSession.isNotEmpty) {
      _fJJYwuEQrDs.value = storedSession;
    }
    super.onInit();
  }

  Future<void> setAuth({required int uid, required String session}) async {
    _fNDqJ1b7H2zI.value = uid;
    _fJJYwuEQrDs.value = session;
    await _fON2KYRhqB.write(tqnIo2C5JLy.userUid, uid);
    await _fON2KYRhqB.write(tqnIo2C5JLy.authSession, session);
  }

  Future<void> clearAuth() async {
    _fNDqJ1b7H2zI.value = null;
    _fJJYwuEQrDs.value = null;
    _fg66FVb10398.value = null;
    await _fON2KYRhqB.remove(tqnIo2C5JLy.userUid);
    await _fON2KYRhqB.remove(tqnIo2C5JLy.authSession);
  }

  /// 刷新并缓存当前用户信息
  /// - 失败抛出异常，由上层根据场景决定是否忽略
  Future<void> refreshUserInfo() async {
    if (!isLoggedIn) return;
    try {
      final lGV5hwquVD8 = await req.tCzfcucj9Ecl.getUserInfo(uid);
      _fg66FVb10398.value = lGV5hwquVD8;
      vQN4V4bC0alI
          .d('用户信息已更新: uid=${lGV5hwquVD8.uid} nick=${lGV5hwquVD8.nick}');
    } catch (e, s) {
      vQN4V4bC0alI.e('获取用户信息失败: $e', e, s);
      rethrow;
    }
  }

  /// 刷新并缓存当前用户钱包信息（金币等）
  Future<void> refreshWalletInfo() async {
    if (!isLoggedIn) return;
    try {
      final lj2Z2pcaGYGN = await financeReq.tKnkFoboDdzb.getSwapBalance();
      _fX1hUSEPncb.value = lj2Z2pcaGYGN;
      vQN4V4bC0alI.d(
          '钱包信息已更新: uid=${lj2Z2pcaGYGN.uid} gold=${lj2Z2pcaGYGN.coinMap?.gold ?? 0}');
    } catch (e, s) {
      vQN4V4bC0alI.e('获取钱包信息失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshUserInfo();
    await refreshWalletInfo();
  }
}
