import '../../../data/models/user_models.dart' as um;
import '../http_client.dart';
import '../endpoints.dart';

/// 相册相关接口
class tSzwGKjY3su {
  static final twC25AbbdGjj _fCMe5tbPUWC1 = twC25AbbdGjj();

  /// 获取相册列表（POST）
  /// 参数：get_uid（可选）
  /// 返回：GetAlbumListResponseData
  static Future<um.t5Kp5ebGoVBS> getAlbum({int? getUid}) async {
    return _fCMe5tbPUWC1.postDataOrThrow<um.t5Kp5ebGoVBS>(
      txPxNocvKDfu.getAlbum,
      data: {
        if (getUid != null) 'get_uid': getUid,
      },
      fromJson: (pnV8CccNCnij) =>
          um.t5Kp5ebGoVBS.fromJson(pnV8CccNCnij as Map<String, dynamic>),
    );
  }
}
