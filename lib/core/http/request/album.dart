import '../../../data/models/user_models.dart';
import '../endpoints.dart';
import '../http_client.dart';

/// 相册相关接口
class AlbumRequest {
  static final HttpClient _http = HttpClient();

  /// 获取当前用户相册
  static Future<GetAlbumListResponseData> getAlbumList({
    required int uid,
    CancelToken? cancelToken,
  }) {
    return _http.postDataOrThrow<GetAlbumListResponseData>(
      AlbumEndpoints.getAlbum,
      data: {'get_uid': uid},
      cancelToken: cancelToken,
      fromJson: (d) =>
          GetAlbumListResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 兼容旧仓储调用：`getAlbum(getUid: uid, cancelToken: token)`
  static Future<GetAlbumListResponseData> getAlbum({
    required int getUid,
    CancelToken? cancelToken,
  }) {
    return getAlbumList(uid: getUid, cancelToken: cancelToken);
  }
}
