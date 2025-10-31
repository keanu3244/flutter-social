import 'package:flutter/widgets.dart';

/// 订单状态枚举
enum OrderStatus {
  /// 待支付
  pending(0),

  /// 已支付
  paid(1),

  /// 支付失败
  failed(2);

  const OrderStatus(this.value);
  final int value;

  factory OrderStatus.fromCode(int? code) {
    switch (code) {
      case 0:
        return OrderStatus.pending;
      case 1:
        return OrderStatus.paid;
      case 2:
        return OrderStatus.failed;
      default:
        return OrderStatus.pending;
    }
  }
}

/// 支付方式枚举
enum PaymentManner {
  /// 苹果支付
  apple(3),

  /// 谷歌支付
  google(31),

  /// Payermax 支付
  payermax(9),

  /// Epay 支付
  epay(38);

  final int code;
  const PaymentManner(this.code);

  static PaymentManner? fromCode(int value) {
    for (final item in PaymentManner.values) {
      if (item.code == value) return item;
    }
    return null;
  }
}

/// 用户限制信息
class UserLimitItem {
  final int? limitType;
  final String? schema;
  final String? value;

  const UserLimitItem({this.limitType, this.schema, this.value});

  factory UserLimitItem.fromJson(Map<String, dynamic> json) => UserLimitItem(
    limitType: (json['limit_type'] as num?)?.toInt(),
    schema: json['schema']?.toString(),
    value: json['value']?.toString(),
  );

  Map<String, dynamic> toJson() => {
    'limit_type': limitType,
    'schema': schema,
    'value': value,
  };
}

/// 支付方式信息
class MannerItem {
  final PaymentManner? mannerId;
  final String? mannerName;
  final bool? isOutside;
  final String? icon;
  final int? sort;
  final int? status;
  final List<String>? channelList;
  final bool? isAllCountry;
  final List<String>? countryList;
  final List<UserLimitItem>? userLimitList;
  final String? subChannel;
  final bool? isURev;
  final num? uRate;

  const MannerItem({
    this.mannerId,
    this.mannerName,
    this.isOutside,
    this.icon,
    this.sort,
    this.status,
    this.channelList,
    this.isAllCountry,
    this.countryList,
    this.userLimitList,
    this.subChannel,
    this.isURev,
    this.uRate,
  });

  factory MannerItem.fromJson(Map<String, dynamic> json) => MannerItem(
    mannerId: json['manner_id'] is num
        ? PaymentManner.fromCode((json['manner_id'] as num).toInt())
        : null,
    mannerName: json['manner_name']?.toString(),
    isOutside: json['is_outside'] as bool?,
    icon: json['icon']?.toString(),
    sort: (json['sort'] as num?)?.toInt(),
    status: (json['status'] as num?)?.toInt(),
    channelList: (json['channel_list'] as List<dynamic>?)
        ?.map((e) => (e ?? '').toString())
        .toList(),
    isAllCountry: json['is_all_country'] as bool?,
    countryList: (json['country_list'] as List<dynamic>?)
        ?.map((e) => (e ?? '').toString())
        .toList(),
    userLimitList: (json['user_limit_list'] as List<dynamic>?)
        ?.map((e) => UserLimitItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    subChannel: json['sub_channel']?.toString(),
    isURev: json['is_u_rev'] as bool?,
    uRate: json['u_rate'] as num?,
  );

  Map<String, dynamic> toJson() => {
    'manner_id': mannerId?.code,
    'manner_name': mannerName,
    'is_outside': isOutside,
    'icon': icon,
    'sort': sort,
    'status': status,
    'channel_list': channelList,
    'is_all_country': isAllCountry,
    'country_list': countryList,
    'user_limit_list': userLimitList?.map((e) => e.toJson()).toList(),
    'sub_channel': subChannel,
    'is_u_rev': isURev,
    'u_rate': uRate,
  };
}

/// 获取支付方式列表响应
class GetMannerListResponse {
  final List<MannerItem> mannerList;

  const GetMannerListResponse({required this.mannerList});

  factory GetMannerListResponse.fromJson(Map<String, dynamic> json) =>
      GetMannerListResponse(
        mannerList: (json['manner_list'] as List<dynamic>? ?? [])
            .map((e) => MannerItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'manner_list': mannerList.map((e) => e.toJson()).toList(),
  };
}

/// 商品信息
class ProductItem {
  final int? id;
  final int? client;
  final int? channel;
  final num? numValue;
  final num? totalSysNum;
  final num? sysNum;
  final num? globalSysNum;
  final num? payMoney;
  final num? originMoney;
  final String? desc;
  final int? type;
  final String? productId;
  final String? currency;
  final int? isVip;
  final bool? isDefault;
  final num? usdMoney;
  final String? usdMoneyDesc;
  final String? actIcon;
  final String? currencySymbol;
  final bool? isUseOriginMoney;
  final bool? isCountDown;
  final bool? isColorRendering;

  const ProductItem({
    this.id,
    this.client,
    this.channel,
    this.numValue,
    this.totalSysNum,
    this.sysNum,
    this.globalSysNum,
    this.payMoney,
    this.originMoney,
    this.desc,
    this.type,
    this.productId,
    this.currency,
    this.isVip,
    this.isDefault,
    this.usdMoney,
    this.usdMoneyDesc,
    this.actIcon,
    this.currencySymbol,
    this.isUseOriginMoney,
    this.isCountDown,
    this.isColorRendering,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
    id: (json['id'] as num?)?.toInt(),
    client: (json['client'] as num?)?.toInt(),
    channel: (json['channel'] as num?)?.toInt(),
    numValue: json['num'] as num?,
    totalSysNum: json['total_sys_num'] as num?,
    sysNum: json['sys_num'] as num?,
    globalSysNum: json['global_sys_num'] as num?,
    payMoney: json['pay_money'] as num?,
    originMoney: json['origin_money'] as num?,
    desc: json['desc']?.toString(),
    type: (json['type'] as num?)?.toInt(),
    productId: json['product_id']?.toString(),
    currency: json['currency']?.toString(),
    isVip: (json['is_vip'] as num?)?.toInt(),
    isDefault: json['is_default'] as bool?,
    usdMoney: json['usd_money'] as num?,
    usdMoneyDesc: json['usd_money_desc']?.toString(),
    actIcon: json['act_icon']?.toString(),
    currencySymbol: json['currency_symbol']?.toString(),
    isUseOriginMoney: json['is_use_origin_money'] as bool?,
    isCountDown: json['is_count_down'] as bool?,
    isColorRendering: json['is_color_rendering'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'client': client,
    'channel': channel,
    'num': numValue,
    'total_sys_num': totalSysNum,
    'sys_num': sysNum,
    'global_sys_num': globalSysNum,
    'pay_money': payMoney,
    'origin_money': originMoney,
    'desc': desc,
    'type': type,
    'product_id': productId,
    'currency': currency,
    'is_vip': isVip,
    'is_default': isDefault,
    'usd_money': usdMoney,
    'usd_money_desc': usdMoneyDesc,
    'act_icon': actIcon,
    'currency_symbol': currencySymbol,
    'is_use_origin_money': isUseOriginMoney,
    'is_count_down': isCountDown,
    'is_color_rendering': isColorRendering,
  };
}

/// 获取商品列表响应
class GetProductsListResponse {
  final List<ProductItem> payments;
  final bool isFirstCharge;

  const GetProductsListResponse({
    required this.payments,
    required this.isFirstCharge,
  });

  factory GetProductsListResponse.fromJson(Map<String, dynamic> json) =>
      GetProductsListResponse(
        payments: (json['payments'] as List<dynamic>? ?? [])
            .map((e) => ProductItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        isFirstCharge: (json['is_first_charge'] ?? false) as bool,
      );

  Map<String, dynamic> toJson() => {
    'payments': payments.map((e) => e.toJson()).toList(),
    'is_first_charge': isFirstCharge,
  };
}

/// 创单返回数据
class CreateOrderResponse {
  /// 苹果 appAccountToken（非必须）
  final String? appAccountToken;

  /// 地区码（非必须）
  final String? countryCode;

  /// 是否首充（非必须）
  final bool? isFirstCharge;

  /// 实际金额（非必须）
  final num? money;

  /// 虚拟币数量（非必须）
  final num? numValue;

  /// 订单ID（非必须）
  final String? orderId;

  /// 支付码（非必须）
  final String? paycode;

  /// 实际价格（单位分）（非必须）
  final num? price;

  /// 苹果/谷歌产品ID（非必须）
  final String? productId;

  /// 第三方支付链接（非必须）
  final String? href;

  /// 支付信息（U收款时返回）（非必须）
  final String? payInfo;

  const CreateOrderResponse({
    this.appAccountToken,
    this.countryCode,
    this.isFirstCharge,
    this.money,
    this.numValue,
    this.orderId,
    this.paycode,
    this.price,
    this.productId,
    this.href,
    this.payInfo,
  });

  factory CreateOrderResponse.fromJson(Map<String, dynamic> json) =>
      CreateOrderResponse(
        appAccountToken: json['app_account_token']?.toString(),
        countryCode: json['country_code']?.toString(),
        isFirstCharge: json['is_first_charge'] as bool?,
        money: json['money'] as num?,
        numValue: json['num'] as num?,
        orderId: json['order_id']?.toString(),
        paycode: json['paycode']?.toString(),
        price: json['price'] as num?,
        productId: json['product_id']?.toString(),
        href: json['href']?.toString(),
        payInfo: json['pay_info']?.toString(),
      );

  Map<String, dynamic> toJson() => {
    'app_account_token': appAccountToken,
    'country_code': countryCode,
    'is_first_charge': isFirstCharge,
    'money': money,
    'num': numValue,
    'order_id': orderId,
    'paycode': paycode,
    'price': price,
    'product_id': productId,
    'href': href,
    'pay_info': payInfo,
  };
}

/// 订单状态数据模型
class OrderStatusData {
  /// 订单ID（非必须）
  final String? orderId;

  /// 订单状态：0.待支付，1.已支付，2.支付失败（非必须）
  final int? agree;

  /// 订单状态枚举（非必须）
  final OrderStatus? status;

  const OrderStatusData({this.orderId, this.agree, this.status});

  factory OrderStatusData.fromJson(Map<String, dynamic> json) {
    final int? agree = _toInt(json['agree'] ?? json['status']);
    return OrderStatusData(
      orderId: json['order_id']?.toString(),
      agree: agree,
      status: OrderStatus.fromCode(agree),
    );
  }

  Map<String, dynamic> toJson() {
    return {'order_id': orderId, 'agree': agree};
  }

  @override
  String toString() {
    return 'OrderStatusData('
        'orderId: $orderId, '
        'agree: $agree, '
        'status: $status)';
  }
}

int? _toInt(dynamic value) {
  if (value == null) {
    return null;
  }
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  final parsed = int.tryParse(value.toString());
  return parsed;
}
