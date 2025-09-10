import '../../../data/models/api_response.dart';
import '../../../data/models/anchor_models.dart';
import '../../../services/user_service.dart';
import '../http_client.dart';

/// 主播相关接口
class AnchorRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取主播推荐列表
  /// POST /api/v1/recommend/index/list
  static const String recommendListApi = '/api/v1/recommend/index/list';

  /// 发起搭讪
  static const String sendGreetApi = '/api/accompany_reply/send_greeting';

  /// 打招呼语列表（JS 为 GET）
  static const String greetListApi = '/api/accompany_reply/list';

  /// 拉黑或取消拉黑用户
  static const String blockUserApi = '/api/relation/v1/user_set_black';

  /// 检查对方是否自己被拉黑
  static const String checkBlockApi = '/api/relation/v1/check_black_target';

  /// 获取主播推荐列表
  /// [page] 页码，从 0 开始
  /// [uid] 访问用户的 uid
  /// [area] 区域: 0 默认、1 英语、2 阿语（可选）
  static Future<ApiResponse<GetRecommendListResponseData>> getRecommendList({
    required int page,
    int? area,
  }) async {
    final response = await _httpClient.post(
      recommendListApi,
      data: {
        'page': page,
        'uid': UserService.to.uid,
        if (area != null) 'area': area,
      },
    );

    return ApiResponse.fromJson(
      response.data,
      (data) =>
          GetRecommendListResponseData.fromJson(data as Map<String, dynamic>),
    );
  }

  /// 发起搭讪
  static Future<ApiResponse<String>> sendGreet({
    required int fromUid,
    required int toUid,
  }) async {
    final response = await _httpClient.post(
      sendGreetApi,
      data: {'from_uid': fromUid, 'to_uid': toUid},
    );
    return ApiResponse.fromJson(
      response.data,
      (data) => (data ?? '').toString(),
    );
  }

  /// 打招呼语列表（GET）
  static Future<ApiResponse<GetGreetListResponseData>> getGreetList({
    required int uid,
    required String cv,
  }) async {
    final response = await _httpClient.get(
      greetListApi,
      queryParameters: {'uid': uid, 'cv': cv},
    );
    return ApiResponse.fromJson(
      response.data,
      (data) => GetGreetListResponseData.fromJson(data as Map<String, dynamic>),
    );
  }

  /// 拉黑/取消拉黑用户
  static Future<ApiResponse<dynamic>> blockUser({
    required int from,
    required List<int> targetUidList,
    required BlackOptStatusType userBlackOptStatus,
  }) async {
    final response = await _httpClient.post(
      blockUserApi,
      data: {
        'from': from,
        'target_uid_list': targetUidList,
        'user_black_opt_status': userBlackOptStatus.value,
      },
    );
    return ApiResponse.fromJson(response.data, (data) => data);
  }

  /// 检查是否被拉黑
  static Future<ApiResponse<CheckBlockResponse>> checkBlock({
    required int targetUid,
  }) async {
    final response = await _httpClient.post(
      checkBlockApi,
      data: {'target_uid': targetUid},
    );
    return ApiResponse.fromJson(
      response.data,
      (data) => CheckBlockResponse.fromJson(data as Map<String, dynamic>),
    );
  }
}
