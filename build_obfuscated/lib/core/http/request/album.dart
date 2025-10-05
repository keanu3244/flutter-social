import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

/// 相册相关接口
class tZcJjOI4i2u {
  static final tYUoGCb9bUFp _faTyAWbYsB3ib = tYUoGCb9bUFp();

  /// 获取相册列表（POST）
  /// 参数：get_uid（可选）
  /// 返回：GetAlbumListResponseData
  static Future<um.tRdQoab4UYjw> getAlbum({int? getUid}) async {
    return _faTyAWbYsB3ib.postDataOrThrow<um.tRdQoab4UYjw>(
      tUu5IYbh5X8s.getAlbum,
      data: {
        if (getUid != null) 'get_uid': getUid,
      },
      fromJson: (pQMRbCbBZzvjb) =>
          um.tRdQoab4UYjw.fromJson(pQMRbCbBZzvjb as Map<String, dynamic>),
    );
  }
}
