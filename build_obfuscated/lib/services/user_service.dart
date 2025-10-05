import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import '../core/logger/app_logger.dart';
import '../core/http/request/user.dart' as req;
import '../core/http/request/finance.dart' as financeReq;
import '../data/models/user_models.dart' as um;

class tbut8icXHKmL extends GetxService {
  static tbut8icXHKmL get to => Get.find();

  final tB9o9qb6xlnZ _fDkPg5u5Bl3 = tB9o9qb6xlnZ();

  final RxnInt _f6jtqTbxed8K = RxnInt();
  final RxnString _fi5k8eSOC9bb = RxnString();
  final Rxn<um.tAZ5r0bEhciV> _f90CWbcbMStv = Rxn<um.tAZ5r0bEhciV>();
  final Rxn<um.tsJv48bJsCjT> _flvLNTJpsKib = Rxn<um.tsJv48bJsCjT>();

  int? get uid => _f6jtqTbxed8K.value;
  String? get session => _fi5k8eSOC9bb.value;
  bool get isLoggedIn =>
      _f6jtqTbxed8K.value != null && (_fi5k8eSOC9bb.value?.isNotEmpty ?? false);
  um.tAZ5r0bEhciV? get userInfo => _f90CWbcbMStv.value;
  um.tsJv48bJsCjT? get walletInfo => _flvLNTJpsKib.value;

  /// 金币显示（从钱包 coinMap.gold 读取，默认 0）
  String get goldDisplay => '${_flvLNTJpsKib.value?.coinMap?.gold ?? 0}';

  @override
  void onInit() {
    final storedUid = _fDkPg5u5Bl3.read<int>(tvlLLhbu0qMS.userUid);
    final storedSession = _fDkPg5u5Bl3.read<String>(tvlLLhbu0qMS.authSession);
    if (storedUid != null) {
      _f6jtqTbxed8K.value = storedUid;
    }
    if (storedSession != null && storedSession.isNotEmpty) {
      _fi5k8eSOC9bb.value = storedSession;
    }
    super.onInit();
  }

  Future<void> setAuth({required int uid, required String session}) async {
    _f6jtqTbxed8K.value = uid;
    _fi5k8eSOC9bb.value = session;
    await _fDkPg5u5Bl3.write(tvlLLhbu0qMS.userUid, uid);
    await _fDkPg5u5Bl3.write(tvlLLhbu0qMS.authSession, session);
  }

  Future<void> clearAuth() async {
    _f6jtqTbxed8K.value = null;
    _fi5k8eSOC9bb.value = null;
    _f90CWbcbMStv.value = null;
    await _fDkPg5u5Bl3.remove(tvlLLhbu0qMS.userUid);
    await _fDkPg5u5Bl3.remove(tvlLLhbu0qMS.authSession);
  }

  /// 刷新并缓存当前用户信息
  /// - 失败抛出异常，由上层根据场景决定是否忽略
  Future<void> refreshUserInfo() async {
    if (!isLoggedIn) return;
    try {
      final lveTJducn1N = await req.t2uOfkc3ptsC.getUserInfo(uid);
      _f90CWbcbMStv.value = lveTJducn1N;
      vnjXehcyxKuH
          .d('用户信息已更新: uid=${lveTJducn1N.uid} nick=${lveTJducn1N.nick}');
    } catch (e, s) {
      vnjXehcyxKuH.e('获取用户信息失败: $e', e, s);
      rethrow;
    }
  }

  /// 刷新并缓存当前用户钱包信息（金币等）
  Future<void> refreshWalletInfo() async {
    if (!isLoggedIn) return;
    try {
      final lenGSEbQmjuk = await financeReq.t2EOKbcTAvpib.getSwapBalance();
      _flvLNTJpsKib.value = lenGSEbQmjuk;
      vnjXehcyxKuH.d(
          '钱包信息已更新: uid=${lenGSEbQmjuk.uid} gold=${lenGSEbQmjuk.coinMap?.gold ?? 0}');
    } catch (e, s) {
      vnjXehcyxKuH.e('获取钱包信息失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshUserInfo();
    await refreshWalletInfo();
  }
}
