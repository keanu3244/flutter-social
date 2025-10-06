import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class tKnkFoboDdzb {
  static final tbm2p1bTu93c _fUG95Xbux1th = tbm2p1bTu93c();

  /// 获取用户钱包信息（金币等）
  /// GET /api/v1/finance/swap/balance
  /// - 拦截器自动附加 uid、sid 等通用参数
  /// - 如需显式传参，可通过 [extraQuery] 追加
  static Future<um.tmDLvMbXxnbT> getSwapBalance({
    Map<String, dynamic>? extraQuery,
  }) async {
    return _fUG95Xbux1th.getDataOrThrow<um.tmDLvMbXxnbT>(
      tddDMVb2aNnm.swapBalance,
      queryParameters: extraQuery,
      fromJson: (pkLXM6dmp8C) =>
          um.tmDLvMbXxnbT.fromJson(pkLXM6dmp8C as Map<String, dynamic>),
    );
  }
}
