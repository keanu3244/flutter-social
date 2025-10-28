import '../../../data/models/common_models.dart';
import '../../../data/models/gift_models.dart';
import '../endpoints.dart';
import '../http_client.dart';

/// 礼物相关接口
class GiftRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取礼物墙（包含礼物详细信息）
  static Future<ListGiftWallResponseData> listGiftWall({
    /// 来源类型：1=IM，2=语音房，3=音视频，4=社交IM，5=私密照片
    required GiftFromType fromType,
  }) async {
    return _httpClient.getDataOrThrow<ListGiftWallResponseData>(
      GiftEndpoints.listGiftWall,
      queryParameters: {'fromType': fromType.value},
      fromJson: (d) =>
          ListGiftWallResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 支付礼物订单
  static Future<EmptyResponse> payGiftOrder({
    required int giftId,
    required int num,
    int? roomId,
    required List<int> receiverUids,
    required GiftFromType fromType,
    int? messageId,
    num? contactId,
    String? liveId,
    int? businessType,
  }) async {
    return _httpClient.postDataOrThrow<EmptyResponse>(
      GiftEndpoints.payGiftOrder,
      data: {
        'gift_id': giftId,
        'num': num,
        if (roomId != null) 'room_id': roomId,
        'receiver_uids': receiverUids,
        'from_type': fromType.value,
        if (messageId != null) 'message_id': messageId,
        if (contactId != null) 'contact_id': contactId,
        if (liveId != null) 'live_id': liveId,
        if (businessType != null) 'business_type': businessType,
      },
      fromJson: EmptyResponse.fromJson,
    );
  }

  /// 获取所有生效中的礼物资源
  static Future<List<GiftResource>> listGiftResource() async {
    return _httpClient.getDataOrThrow<List<GiftResource>>(
      GiftEndpoints.listGiftResource,
      fromJson: (d) => (d as List<dynamic>? ?? [])
          .map((e) => GiftResource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
