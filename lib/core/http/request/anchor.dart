import '../../../data/models/anchor_models.dart';
import '../../../services/user_service.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 主播相关接口
class AnchorRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取主播推荐列表
  /// [page] 页码，从 0 开始
  /// [uid] 访问用户的 uid
  /// [area] 区域: 0 默认、1 英语、2 阿语（可选）
  static Future<GetRecommendListResponseData> getRecommendList({
    required int page,
    int? area,
  }) async {
    return _httpClient.postDataOrThrow<GetRecommendListResponseData>(
      AnchorEndpoints.recommendList,
      data: {
        'page': page,
        'uid': UserService.to.uid,
        if (area != null) 'area': area,
      },
      fromJson: (d) =>
          GetRecommendListResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 发起搭讪
  static Future<String> sendGreet({
    required int fromUid,
    required int toUid,
  }) async {
    return _httpClient.postDataOrThrow<String>(
      AnchorEndpoints.sendGreet,
      data: {'from_uid': fromUid, 'to_uid': toUid},
      fromJson: (d) => (d ?? '').toString(),
    );
  }

  /// 打招呼语列表（GET）
  static Future<GetGreetListResponseData> getGreetList({
    required int uid,
    required String cv,
  }) async {
    return _httpClient.getDataOrThrow<GetGreetListResponseData>(
      AnchorEndpoints.greetList,
      queryParameters: {'uid': uid, 'cv': cv},
      fromJson: (d) =>
          GetGreetListResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 拉黑/取消拉黑用户
  static Future<dynamic> blockUser({
    required int from,
    required List<int> targetUidList,
    required BlackOptStatusType userBlackOptStatus,
  }) async {
    return _httpClient.postDataOrThrow<dynamic>(
      AnchorEndpoints.blockUser,
      data: {
        'from': from,
        'target_uid_list': targetUidList,
        'user_black_opt_status': userBlackOptStatus.code,
      },
      fromJson: (d) => d,
    );
  }

  /// 检查是否被拉黑
  static Future<CheckBlockResponse> checkBlock({required int targetUid}) async {
    return _httpClient.postDataOrThrow<CheckBlockResponse>(
      AnchorEndpoints.checkBlock,
      data: {'target_uid': targetUid},
      fromJson: (d) => CheckBlockResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 获取免费视频主播列表
  static Future<GetFreeAnchorListResponseData> getFreeAnchorList({
    required List<int> anchorList,
    int? uid,
  }) async {
    return _httpClient.postDataOrThrow<GetFreeAnchorListResponseData>(
      AnchorEndpoints.freeAnchorList,
      data: {'anchor_list': anchorList, if (uid != null) 'uid': uid},
      fromJson: (d) =>
          GetFreeAnchorListResponseData.fromJson(d as Map<String, dynamic>),
    );
  }
}
