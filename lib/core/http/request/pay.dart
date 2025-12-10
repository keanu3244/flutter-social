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
    String? subChannel,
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
        if (subChannel != null && subChannel.isNotEmpty)
          'sub_channel': subChannel,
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
    required String orderId,
  }) async {
    return _httpClient.getDataOrThrow<OrderStatusData>(
      PayEndpoints.orderStatus,
      queryParameters: {'order_id': orderId},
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

  /// 苹果客户端通知，将 receipt 等信息发送给服务端
  // 服务端约定：苹果内购通知固定填 manner_id=3, receipt_version=v2
  static const int _inPurchaseAppMannerId = 3;
  static const String _receiptVersion = 'v2';

  static Future<void> appleClientNotice({
    required String orderId,
    required String receiptData,
    required String receiptVersion,
    String? transactionId,
  }) async {
    final Map<String, dynamic> body = {
      'order_id': orderId,
      'manner_id': _inPurchaseAppMannerId,
      'receipt_data': receiptData,
      'receipt_version': receiptVersion.isNotEmpty
          ? receiptVersion
          : _receiptVersion,
      if (transactionId != null && transactionId.isNotEmpty)
        'transaction_id': transactionId,
    };

    await _httpClient.postDataOrThrow<dynamic>(
      PayEndpoints.appleClientNotice,
      data: body,
      fromJson: (d) => d,
    );
  }

  /// Google Play 客户端通知，将票据等信息发送给服务端
  /// 服务端约定：manner_id 传谷歌支付方式编号（当前为 31）
  static const int _inPurchaseGpMannerId = 31;

  static Future<void> googlePlayClientNotice({
    required String orderId,
    PaymentManner? mannerId,
    required String inAppPurchaseData,
    required String inAppPurchaseSignature,
  }) async {
    final Map<String, dynamic> body = {
      // 订单号
      'order_id': orderId,
      // 支付方式
      'manner_id':
          (mannerId ?? PaymentManner.google).code,
      // google 票据
      'inapp_purchase_data': inAppPurchaseData,
      // 签名
      'inapp_purchase_signature': inAppPurchaseSignature,
    };

    await _httpClient.postDataOrThrow<dynamic>(
      PayEndpoints.gpClientNotice,
      data: body,
      fromJson: (d) => d,
    );
  }
}
