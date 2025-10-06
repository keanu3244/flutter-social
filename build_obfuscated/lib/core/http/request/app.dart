import '../../../data/models/anchor_models.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 应用相关接口
class tntBvbcWz2bp {
  static final tbm2p1bTu93c _f9oKg8WdE9bb = tbm2p1bTu93c();

  static Future<tkvxjqbnhP0T> getActivityConfig(
      {required eawaadcNO6Bv type}) async {
    return _f9oKg8WdE9bb.postDataOrThrow<tkvxjqbnhP0T>(
      tDpQdkb9ooov.activityConfig,
      data: {'type': type.code},
      fromJson: (pc0NNhIp3PA) =>
          tkvxjqbnhP0T.fromJson(pc0NNhIp3PA as Map<String, dynamic>),
    );
  }
}
