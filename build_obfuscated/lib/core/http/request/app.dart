import '../../../data/models/anchor_models.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 应用相关接口
class tjfWvjcfl3T1 {
  static final tYUoGCb9bUFp _fX3YPbbLjkcb = tYUoGCb9bUFp();

  static Future<tPRBLkcAoTgD> getActivityConfig(
      {required ezV95ubunbnd type}) async {
    return _fX3YPbbLjkcb.postDataOrThrow<tPRBLkcAoTgD>(
      tiknykD4Ael.activityConfig,
      data: {'type': type.code},
      fromJson: (p7tB4dyv5Qgb) =>
          tPRBLkcAoTgD.fromJson(p7tB4dyv5Qgb as Map<String, dynamic>),
    );
  }
}
