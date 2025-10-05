import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

class t2EOKbcTAvpib {
  static final tEeY76bzJVcw _f8yxJacue1nib = tEeY76bzJVcw();

  /// 获取用户钱包信息（金币等）
  /// GET /api/v1/finance/swap/balance
  /// - 拦截器自动附加 uid、sid 等通用参数
  /// - 如需显式传参，可通过 [extraQuery] 追加
  static Future<um.tsJv48bJsCjT> getSwapBalance({
    Map<String, dynamic>? extraQuery,
  }) async {
    return _f8yxJacue1nib.getDataOrThrow<um.tsJv48bJsCjT>(
      tTUmFccgdewu.swapBalance,
      queryParameters: extraQuery,
      fromJson: (pxuUhcbPgsh8) =>
          um.tsJv48bJsCjT.fromJson(pxuUhcbPgsh8 as Map<String, dynamic>),
    );
  }
}
