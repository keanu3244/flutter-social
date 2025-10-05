import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class tgUaUSbvCxqu {
  static final tYUoGCb9bUFp _frxa7obfLsuO = tYUoGCb9bUFp();

  /// 获取用户钱包信息（金币等）
  /// GET /api/v1/finance/swap/balance
  /// - 拦截器自动附加 uid、sid 等通用参数
  /// - 如需显式传参，可通过 [extraQuery] 追加
  static Future<um.tPy49tbxwdZab> getSwapBalance({
    Map<String, dynamic>? extraQuery,
  }) async {
    return _frxa7obfLsuO.getDataOrThrow<um.tPy49tbxwdZab>(
      tXcF0nbjjWRx.swapBalance,
      queryParameters: extraQuery,
      fromJson: (p0WT1TF4OWS) =>
          um.tPy49tbxwdZab.fromJson(p0WT1TF4OWS as Map<String, dynamic>),
    );
  }
}
