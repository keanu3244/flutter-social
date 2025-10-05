import '../../../data/models/anchor_models.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 应用相关接口
class txrhMLbOtgkb {
  static final tOesmscLzKxgb _fLz2vebQJ1LJ = tOesmscLzKxgb();

  static Future<t8QIu4bQe83gb> getActivityConfig(
      {required eWIOASbRCsQcb type}) async {
    return _fLz2vebQJ1LJ.postDataOrThrow<t8QIu4bQe83gb>(
      t0bCDfbeRXM8.activityConfig,
      data: {'type': type.code},
      fromJson: (pyVfRXbtWg4) =>
          t8QIu4bQe83gb.fromJson(pyVfRXbtWg4 as Map<String, dynamic>),
    );
  }
}
