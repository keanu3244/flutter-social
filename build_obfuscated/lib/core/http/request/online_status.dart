import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/online_status_models.dart';

/// 在线状态接口请求
class tRVD4BSlZl7 {
  static final tEeY76bzJVcw _fvZvJscrSAu8 = tEeY76bzJVcw();

  /// 刷新在线状态
  ///
  /// 参数：uids - 用户ID列表
  /// 响应：OnlineStatusData 列表
  static Future<List<tEoriubLK6AS>> refresh({required List<int> uids}) async {
    return _fvZvJscrSAu8.postDataOrThrow<List<tEoriubLK6AS>>(
      tNrAtE1GC4B.refresh,
      data: {
        'uids': uids,
      },
      fromJson: (pJVfvebJvuCS) {
        final lbfuUXgiFp9 = (pJVfvebJvuCS as List<dynamic>? ?? const []);
        return lbfuUXgiFp9
            .map((p3z7XEbpmkiB) =>
                tEoriubLK6AS.fromJson(p3z7XEbpmkiB as Map<String, dynamic>))
            .toList();
      },
    );
  }
}
