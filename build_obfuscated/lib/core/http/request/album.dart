import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

/// 相册相关接口
class thYoqx0TvJeb {
  static final tEeY76bzJVcw _f4LPujc6bQes = tEeY76bzJVcw();

  /// 获取相册列表（POST）
  /// 参数：get_uid（可选）
  /// 返回：GetAlbumListResponseData
  static Future<um.tBIruOJ0Ua8> getAlbum({int? getUid}) async {
    return _f4LPujc6bQes.postDataOrThrow<um.tBIruOJ0Ua8>(
      tKnYMlcytei7.getAlbum,
      data: {
        if (getUid != null) 'get_uid': getUid,
      },
      fromJson: (pkOyUrbr0t57) =>
          um.tBIruOJ0Ua8.fromJson(pkOyUrbr0t57 as Map<String, dynamic>),
    );
  }
}
