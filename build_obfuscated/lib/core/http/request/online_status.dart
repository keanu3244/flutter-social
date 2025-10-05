import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/online_status_models.dart';

/// 在线状态接口请求
class t13USAxB3RQ {
  static final tYUoGCb9bUFp _fAA22xbqgmHI = tYUoGCb9bUFp();

  /// 刷新在线状态
  ///
  /// 参数：uids - 用户ID列表
  /// 响应：OnlineStatusData 列表
  static Future<List<twHGGBbxLhFK>> refresh({required List<int> uids}) async {
    return _fAA22xbqgmHI.postDataOrThrow<List<twHGGBbxLhFK>>(
      tSdyN5mIHzdb.refresh,
      data: {
        'uids': uids,
      },
      fromJson: (p5m89bbm3XcZ) {
        final lrpVAL5LaSj = (p5m89bbm3XcZ as List<dynamic>? ?? const []);
        return lrpVAL5LaSj
            .map((pqNFyqc0DF9bb) =>
                twHGGBbxLhFK.fromJson(pqNFyqc0DF9bb as Map<String, dynamic>))
            .toList();
      },
    );
  }
}
