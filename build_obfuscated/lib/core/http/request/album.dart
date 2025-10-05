import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

/// 相册相关接口
class tjeIfzobX13 {
  static final tOesmscLzKxgb _fjaMRPbm3FpD = tOesmscLzKxgb();

  /// 获取相册列表（POST）
  /// 参数：get_uid（可选）
  /// 返回：GetAlbumListResponseData
  static Future<um.t4KQ14OxV0bb> getAlbum({int? getUid}) async {
    return _fjaMRPbm3FpD.postDataOrThrow<um.t4KQ14OxV0bb>(
      tcx0Ycczq1K4.getAlbum,
      data: {
        if (getUid != null) 'get_uid': getUid,
      },
      fromJson: (pLO1bacGgvP3) =>
          um.t4KQ14OxV0bb.fromJson(pLO1bacGgvP3 as Map<String, dynamic>),
    );
  }
}
