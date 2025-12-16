import '../../../data/models/common_models.dart';
import '../../../data/models/link_models.dart';
import '../endpoints.dart';
import '../http_client.dart';

/// 音视频连线相关接口
class LinkRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 发起拨打
  static Future<LinkCallResponse> call({
    required int peerId,
    required int mediaType,
    required CallFrom callFrom,
  }) async {
    return _httpClient.postDataOrThrow<LinkCallResponse>(
      LinkEndpoints.call,
      data: {
        'peer_id': peerId,
        'media_type': mediaType,
        'call_from': callFrom.code,
      },
      fromJson: (d) => LinkCallResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 取消拨打
  static Future<EmptyResponse> cancelCall({
    required int peerId,
    required String liveId,
  }) async {
    return _httpClient.postDataOrThrow<EmptyResponse>(
      LinkEndpoints.cancelCall,
      data: {'peer_id': peerId, 'live_id': liveId},
      fromJson: EmptyResponse.fromJson,
    );
  }

  /// 接听来电
  static Future<EmptyResponse> answer({
    required int peerId,
    required String liveId,
    required bool accepted,
    required int mediaType,
  }) async {
    return _httpClient.postDataOrThrow<EmptyResponse>(
      LinkEndpoints.answer,
      data: {
        'peer_id': peerId,
        'live_id': liveId,
        'accepted': accepted,
        'media_type': mediaType,
      },
      fromJson: EmptyResponse.fromJson,
    );
  }

  /// 挂断通话
  static Future<EmptyResponse> hangup({required String liveId}) async {
    return _httpClient.postDataOrThrow<EmptyResponse>(
      LinkEndpoints.hangup,
      data: {'live_id': liveId},
      fromJson: EmptyResponse.fromJson,
    );
  }

  /// 获取 Zego 鉴权 token
  static Future<ZegoTokenResponse> getZegoToken({required int userId}) async {
    return _httpClient.postDataOrThrow<ZegoTokenResponse>(
      LinkEndpoints.zegoToken,
      data: {'user_id': userId},
      fromJson: (d) => ZegoTokenResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 中台心跳上报
  static Future<EmptyResponse> heartbeat({
    required int uid,
    required String liveId,
  }) async {
    return _httpClient.postDataOrThrow<EmptyResponse>(
      LinkEndpoints.heartbeat,
      data: {'uid': uid, 'live_id': liveId},
      fromJson: EmptyResponse.fromJson,
    );
  }

  /// 机器人拨打视频报
  static Future<RobotVideoResponseData> peerVideo({
    required int fromType,
    required int location,
    int? peerId,
  }) async {
    return _httpClient.postDataOrThrow<RobotVideoResponseData>(
      LinkEndpoints.peerVideo,
      data: {
        'from_type': fromType,
        'location': location,
        if (peerId != null) 'peer_id': peerId,
      },
      fromJson: (d) =>
          RobotVideoResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 主动拨打机器人视频通话
  static Future<RobotFixVideoResponseData> fixVideo({
    required int fromType,
    required int location,
    int? peerId,
  }) async {
    return _httpClient.postDataOrThrow<RobotFixVideoResponseData>(
      LinkEndpoints.fixVideo,
      data: {
        'from_type': fromType,
        'location': location,
        if (peerId != null) 'peer_id': peerId,
      },
      fromJson: (d) =>
          RobotFixVideoResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 更新机器人通话状态
  /// 注意：该接口返回 data: null，需要特殊处理
  static Future<void> callSession({
    required int status,
    required int id,
    required int peerUid,
  }) async {
    final res = await _httpClient.postApi<EmptyResponse>(
      LinkEndpoints.callSession,
      data: {'status': status, 'id': id, 'peer_uid': peerUid},
      fromJson: EmptyResponse.fromJson,
    );
    // 只校验业务码，不要求 data 非空
    res.ensureSuccess();
  }

  /// 通话记录列表
  static Future<List<CallRecordData>> callRecord({
    required int page,
    required int pageSize,
  }) async {
    return _httpClient.getDataOrThrow<List<CallRecordData>>(
      LinkEndpoints.callRecord,
      queryParameters: {'page': page, 'pageSize': pageSize},
      fromJson: (d) {
        if (d is List<dynamic>) {
          return d
              .map((e) => CallRecordData.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        return <CallRecordData>[];
      },
    );
  }
}
