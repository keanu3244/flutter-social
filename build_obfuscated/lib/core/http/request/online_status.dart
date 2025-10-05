import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/online_status_models.dart';

/// 在线状态接口请求
class try4fWuikfY {
  static final twC25AbbdGjj _ffuFRmb7YnnU = twC25AbbdGjj();

  /// 刷新在线状态
  ///
  /// 参数：uids - 用户ID列表
  /// 响应：OnlineStatusData 列表
  static Future<List<tYWlzvbHb9J7>> refresh({required List<int> uids}) async {
    return _ffuFRmb7YnnU.postDataOrThrow<List<tYWlzvbHb9J7>>(
      tQ7cW34bpcl.refresh,
      data: {
        'uids': uids,
      },
      fromJson: (pO479umIiSQ) {
        final lzwEdibMVtvB = (pO479umIiSQ as List<dynamic>? ?? const []);
        return lzwEdibMVtvB
            .map((pGcZqWb7SG2h) =>
                tYWlzvbHb9J7.fromJson(pGcZqWb7SG2h as Map<String, dynamic>))
            .toList();
      },
    );
  }
}
