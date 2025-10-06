import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

/// 相册相关接口
class tzM5TSt0Bnc {
  static final tbm2p1bTu93c _fQRBYtcbXHcO = tbm2p1bTu93c();

  /// 获取相册列表（POST）
  /// 参数：get_uid（可选）
  /// 返回：GetAlbumListResponseData
  static Future<um.tLKFF4dRkQS> getAlbum({int? getUid}) async {
    return _fQRBYtcbXHcO.postDataOrThrow<um.tLKFF4dRkQS>(
      tCp0MDbUP7Xdb.getAlbum,
      data: {
        if (getUid != null) 'get_uid': getUid,
      },
      fromJson: (pwCxsRbiqwRN) =>
          um.tLKFF4dRkQS.fromJson(pwCxsRbiqwRN as Map<String, dynamic>),
    );
  }
}
