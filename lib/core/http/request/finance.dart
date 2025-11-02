import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class FinanceRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取用户钱包信息（金币等）
  /// GET /api/v1/finance/swap/balance
  /// - 拦截器自动附加 uid、sid 等通用参数
  /// - 如需显式传参，可通过 [extraQuery] 追加
  static Future<um.GetUserWalletInfoResponseData> getSwapBalance({
    Map<String, dynamic>? extraQuery,
  }) async {
    return _httpClient.getDataOrThrow<um.GetUserWalletInfoResponseData>(
      FinanceEndpoints.swapBalance,
      queryParameters: extraQuery,
      fromJson: (d) =>
          um.GetUserWalletInfoResponseData.fromJson(d as Map<String, dynamic>),
    );
  }
}
