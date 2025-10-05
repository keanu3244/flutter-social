import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class tx9X3Zb0FMGY {
  static final twC25AbbdGjj _fFxLaZbNCD0 = twC25AbbdGjj();

  /// 获取用户钱包信息（金币等）
  /// GET /api/v1/finance/swap/balance
  /// - 拦截器自动附加 uid、sid 等通用参数
  /// - 如需显式传参，可通过 [extraQuery] 追加
  static Future<um.t2Cjdxb2enRn> getSwapBalance({
    Map<String, dynamic>? extraQuery,
  }) async {
    return _fFxLaZbNCD0.getDataOrThrow<um.t2Cjdxb2enRn>(
      trUz6rbs6T97.swapBalance,
      queryParameters: extraQuery,
      fromJson: (psanAibMvWOe) =>
          um.t2Cjdxb2enRn.fromJson(psanAibMvWOe as Map<String, dynamic>),
    );
  }
}
