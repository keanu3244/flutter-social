import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class t81bSHb82yKL {
  static final tOesmscLzKxgb _ffZZRvbo9InP = tOesmscLzKxgb();

  /// 获取用户钱包信息（金币等）
  /// GET /api/v1/finance/swap/balance
  /// - 拦截器自动附加 uid、sid 等通用参数
  /// - 如需显式传参，可通过 [extraQuery] 追加
  static Future<um.tKYJKVbI5pB1> getSwapBalance({
    Map<String, dynamic>? extraQuery,
  }) async {
    return _ffZZRvbo9InP.getDataOrThrow<um.tKYJKVbI5pB1>(
      t8jicAbs55NZ.swapBalance,
      queryParameters: extraQuery,
      fromJson: (pBtYEWxPiO0) =>
          um.tKYJKVbI5pB1.fromJson(pBtYEWxPiO0 as Map<String, dynamic>),
    );
  }
}
