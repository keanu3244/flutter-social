import '../../../data/models/common_models.dart';
import '../../../data/models/self_center_models.dart';
import '../endpoints.dart';
import '../http_client.dart';

/// 个人中心相关接口
class SelfCenterRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 添加相册
  static Future<EmptyResponse> addAlbum({
    required dynamic uid,
    required List<String> urls,
  }) async {
    return _httpClient.postDataOrThrow<EmptyResponse>(
      SelfCenterEndpoints.addAlbum,
      data: {'uid': uid, 'url': urls},
      fromJson: EmptyResponse.fromJson,
    );
  }

  /// 删除相册
  static Future<EmptyResponse> deleteAlbum({
    required int pos,
    required int uid,
  }) async {
    return _httpClient.postDataOrThrow<EmptyResponse>(
      SelfCenterEndpoints.deleteAlbum,
      data: {'pos': pos, 'uid': uid},
      fromJson: EmptyResponse.fromJson,
    );
  }

  /// 更新用户资料
  static Future<UpdateUserInfoResponseData> updateUserInfo({
    required int uid,
    required UpdateInfoPayload info,
  }) async {
    return _httpClient.postDataOrThrow<UpdateUserInfoResponseData>(
      SelfCenterEndpoints.updateUserInfo,
      data: {'uid': uid, 'update_info': info.toJson()},
      fromJson: (d) =>
          UpdateUserInfoResponseData.fromJson(d as Map<String, dynamic>),
    );
  }
}
