import 'package:get/get.dart';

import '../constants/storage_keys.dart';
import '../core/storage/storage_service.dart';
import '../core/logger/app_logger.dart';
import '../core/http/request/user.dart' as req;
import '../core/http/request/finance.dart' as financeReq;
import '../data/models/user_models.dart' as um;

class tGzFj3bvSc8k extends GetxService {
  static tGzFj3bvSc8k get to => Get.find();

  final tVzoNlcSXj4Z _fhOiHiboojdk = tVzoNlcSXj4Z();

  final RxnInt _f5fsw3bjNC7I = RxnInt();
  final RxnString _flv5AbbGe8Njb = RxnString();
  final Rxn<um.tvgsvvbO9lMhb> _fbLcSFbKrTTr = Rxn<um.tvgsvvbO9lMhb>();
  final Rxn<um.t2Cjdxb2enRn> _fMR3ndbJzf2I = Rxn<um.t2Cjdxb2enRn>();

  int? get uid => _f5fsw3bjNC7I.value;
  String? get session => _flv5AbbGe8Njb.value;
  bool get isLoggedIn =>
      _f5fsw3bjNC7I.value != null &&
      (_flv5AbbGe8Njb.value?.isNotEmpty ?? false);
  um.tvgsvvbO9lMhb? get userInfo => _fbLcSFbKrTTr.value;
  um.t2Cjdxb2enRn? get walletInfo => _fMR3ndbJzf2I.value;

  /// 金币显示（从钱包 coinMap.gold 读取，默认 0）
  String get goldDisplay => '${_fMR3ndbJzf2I.value?.coinMap?.gold ?? 0}';

  @override
  void onInit() {
    final storedUid = _fhOiHiboojdk.read<int>(tWBQUPs5X7j.userUid);
    final storedSession = _fhOiHiboojdk.read<String>(tWBQUPs5X7j.authSession);
    if (storedUid != null) {
      _f5fsw3bjNC7I.value = storedUid;
    }
    if (storedSession != null && storedSession.isNotEmpty) {
      _flv5AbbGe8Njb.value = storedSession;
    }
    super.onInit();
  }

  Future<void> setAuth({required int uid, required String session}) async {
    _f5fsw3bjNC7I.value = uid;
    _flv5AbbGe8Njb.value = session;
    await _fhOiHiboojdk.write(tWBQUPs5X7j.userUid, uid);
    await _fhOiHiboojdk.write(tWBQUPs5X7j.authSession, session);
  }

  Future<void> clearAuth() async {
    _f5fsw3bjNC7I.value = null;
    _flv5AbbGe8Njb.value = null;
    _fbLcSFbKrTTr.value = null;
    await _fhOiHiboojdk.remove(tWBQUPs5X7j.userUid);
    await _fhOiHiboojdk.remove(tWBQUPs5X7j.authSession);
  }

  /// 刷新并缓存当前用户信息
  /// - 失败抛出异常，由上层根据场景决定是否忽略
  Future<void> refreshUserInfo() async {
    if (!isLoggedIn) return;
    try {
      final lHWKkZgRxbqUrl = await req.tehbqEbJQ2fn.getUserInfo(uid);
      _fbLcSFbKrTTr.value = lHWKkZgRxbqUrl;
      vSHuVqccsSzm
          .d('用户信息已更新: uid=${lHWKkZgRxbqUrl.uid} nick=${lHWKkZgRxbqUrl.nick}');
    } catch (e, s) {
      vSHuVqccsSzm.e('获取用户信息失败: $e', e, s);
      rethrow;
    }
  }

  /// 刷新并缓存当前用户钱包信息（金币等）
  Future<void> refreshWalletInfo() async {
    if (!isLoggedIn) return;
    try {
      final lICrlMbO9rCH = await financeReq.tx9X3Zb0FMGY.getSwapBalance();
      _fMR3ndbJzf2I.value = lICrlMbO9rCH;
      vSHuVqccsSzm.d(
          '钱包信息已更新: uid=${lICrlMbO9rCH.uid} gold=${lICrlMbO9rCH.coinMap?.gold ?? 0}');
    } catch (e, s) {
      vSHuVqccsSzm.e('获取钱包信息失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> init() async {
    await refreshUserInfo();
    await refreshWalletInfo();
  }
}
