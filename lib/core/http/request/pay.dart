import '../../../data/models/pay_models.dart';
import '../endpoints.dart';
import '../http_client.dart';

/// 支付相关接口
class PayRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 获取渠道列表
  static Future<GetMannerListResponse> getMannerList({
    required dynamic uid,
    required String cv,
    String? lcaLang,
    String? lcaCoun,
  }) async {
    return _httpClient.getDataOrThrow<GetMannerListResponse>(
      PayEndpoints.mannerList,
      queryParameters: {
        'uid': uid,
        'cv': cv,
        if (lcaLang != null) 'lca_lang': lcaLang,
        if (lcaCoun != null) 'lca_coun': lcaCoun,
      },
      fromJson: (d) =>
          GetMannerListResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 获取支付档位
  static Future<GetProductsListResponse> getProductsList({
    required dynamic uid,
    required String cv,
    required PaymentManner mannerId,
    String? lcaLang,
    String? lcaCoun,
    String? subChannel,
  }) async {
    return _httpClient.getDataOrThrow<GetProductsListResponse>(
      PayEndpoints.products,
      queryParameters: {
        'uid': uid,
        'cv': cv,
        'manner_id': mannerId.code,
        if (lcaLang != null) 'lca_lang': lcaLang,
        if (lcaCoun != null) 'lca_coun': lcaCoun,
        if (subChannel != null) 'sub_channel': subChannel,
      },
      fromJson: (d) =>
          GetProductsListResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 创建订单
  static Future<CreateOrderResponse> createOrder({
    int? chargeId,
    required PaymentManner mannerId,
    String? frontBackUrl,
    required String fBackU,
    required String fFailU,
    int? uM,
    int? cName,
  }) async {
    return _httpClient.postDataOrThrow<CreateOrderResponse>(
      PayEndpoints.createOrder,
      data: {
        if (chargeId != null) 'charge_id': chargeId,
        'manner_id': mannerId.code,
        if (frontBackUrl != null) 'front_back_url': frontBackUrl,
        'f_back_u': fBackU,
        'f_fail_u': fFailU,
        if (uM != null) 'u_m': uM,
        if (cName != null) 'c_name': cName,
      },
      fromJson: (d) => CreateOrderResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 查询订单状态
  static Future<OrderStatusData> getOrderStatus({
    required dynamic uid,
    required String orderId,
  }) async {
    return _httpClient.getDataOrThrow<OrderStatusData>(
      PayEndpoints.orderStatus,
      queryParameters: {'uid': uid, 'order_id': orderId},
      fromJson: (d) => OrderStatusData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 首充活动档位信息
  static Future<GetProductsListResponse> getGlobalFirstProducts({
    required dynamic uid,
    required String cv,
    required PaymentManner mannerId,
    String? lcaLang,
    String? lcaCoun,
    String? subChannel,
  }) async {
    return _httpClient.getDataOrThrow<GetProductsListResponse>(
      PayEndpoints.globalFirstProducts,
      queryParameters: {
        'uid': uid,
        'cv': cv,
        'manner_id': mannerId.code,
        if (lcaLang != null) 'lca_lang': lcaLang,
        if (lcaCoun != null) 'lca_coun': lcaCoun,
        if (subChannel != null) 'sub_channel': subChannel,
      },
      fromJson: (d) =>
          GetProductsListResponse.fromJson(d as Map<String, dynamic>),
    );
  }
}
