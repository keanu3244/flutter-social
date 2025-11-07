import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

/// 相册相关接口
class AlbumRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取相册列表（POST）
  /// 参数：get_uid（可选）
  /// 返回：GetAlbumListResponseData
  static Future<um.GetAlbumListResponseData> getAlbum({
    int? getUid,
    CancelToken? cancelToken,
  }) async {
    return _httpClient.postDataOrThrow<um.GetAlbumListResponseData>(
      AlbumEndpoints.getAlbum,
      data: {if (getUid != null) 'get_uid': getUid},
      cancelToken: cancelToken,
      fromJson: (d) =>
          um.GetAlbumListResponseData.fromJson(d as Map<String, dynamic>),
    );
  }
}
