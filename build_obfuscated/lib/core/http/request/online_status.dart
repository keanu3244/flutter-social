import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/online_status_models.dart';

/// 在线状态接口请求
class t9dqEVTIPjib {
  static final tOesmscLzKxgb _fMIh4NbE2tzy = tOesmscLzKxgb();

  /// 刷新在线状态
  ///
  /// 参数：uids - 用户ID列表
  /// 响应：OnlineStatusData 列表
  static Future<List<txraizbAJYxR>> refresh({required List<int> uids}) async {
    return _fMIh4NbE2tzy.postDataOrThrow<List<txraizbAJYxR>>(
      tIeAmqAhyVg.refresh,
      data: {
        'uids': uids,
      },
      fromJson: (pV0mD5L9cSN) {
        final lyB2yVGufnQ = (pV0mD5L9cSN as List<dynamic>? ?? const []);
        return lyB2yVGufnQ
            .map((pL5QksbMN3tY) =>
                txraizbAJYxR.fromJson(pL5QksbMN3tY as Map<String, dynamic>))
            .toList();
      },
    );
  }
}
