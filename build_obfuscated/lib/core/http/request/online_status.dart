import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/online_status_models.dart';

/// 在线状态接口请求
class t0rPcG58fIq {
  static final tbm2p1bTu93c _fwBNxEbOKIEE = tbm2p1bTu93c();

  /// 刷新在线状态
  ///
  /// 参数：uids - 用户ID列表
  /// 响应：OnlineStatusData 列表
  static Future<List<t7r84tcQon3ib>> refresh({required List<int> uids}) async {
    return _fwBNxEbOKIEE.postDataOrThrow<List<t7r84tcQon3ib>>(
      tQVrY36MHTW.refresh,
      data: {
        'uids': uids,
      },
      fromJson: (pihCqeb5DsyA) {
        final lQ6b0fYj40n = (pihCqeb5DsyA as List<dynamic>? ?? const []);
        return lQ6b0fYj40n
            .map((peRpBHboRbBg) =>
                t7r84tcQon3ib.fromJson(peRpBHboRbBg as Map<String, dynamic>))
            .toList();
      },
    );
  }
}
