import 'user_models.dart';

/// 来源类型对应后端接口 `fromType` 字段，统一维护各业务入口的枚举值。
enum GiftFromType {
  /// IM 私信场景（聊天页发送礼物等）
  im(1),

  /// 语音房直播场景
  voiceRoom(2),

  /// 音视频通话或连麦场景
  audioVideo(3),

  /// 社交 IM / 群聊等扩展场景
  socialIm(4),

  /// 私密照片/付费媒资场景
  privatePhoto(5);

  const GiftFromType(this.value);

  /// 提交接口所需的数值枚举
  final int value;
}

/// 带礼物信息的礼物墙响应
class ListGiftWallResponseData {
  /// 礼物 Tab 列表
  final List<GiftWallTabItem> tabList;

  const ListGiftWallResponseData({required this.tabList});

  factory ListGiftWallResponseData.fromJson(Map<String, dynamic> json) =>
      ListGiftWallResponseData(
        tabList: (json['tab_list'] as List<dynamic>? ?? [])
            .map((e) => GiftWallTabItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'tab_list': tabList.map((e) => e.toJson()).toList(),
  };
}

/// 礼物墙 Tab 信息
class GiftWallTabItem {
  /// Tab 名称
  final String tabName;

  /// Tab 类型 0:通用 1:IM 2:Party 房
  final int tabType;

  /// Tab 下的礼物列表
  final List<GiftWallItem> gifts;

  const GiftWallTabItem({
    required this.tabName,
    required this.tabType,
    required this.gifts,
  });

  factory GiftWallTabItem.fromJson(Map<String, dynamic> json) =>
      GiftWallTabItem(
        tabName: (json['tab_name'] ?? '') as String,
        tabType: (json['tab_type'] as num? ?? 0).toInt(),
        gifts: (json['gifts'] as List<dynamic>? ?? [])
            .map((e) => GiftWallItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'tab_name': tabName,
    'tab_type': tabType,
    'gifts': gifts.map((e) => e.toJson()).toList(),
  };
}

/// 礼物详细信息
class GiftWallItem {
  /// 礼物 ID
  final int? giftId;

  /// 礼物名称（多语言）
  final AppI18n? giftNameI18n;

  /// 礼物类型
  final int? giftType;

  /// 礼物属性列表
  final List<String>? giftAttrs;

  /// 礼物单价
  final num? price;

  /// 礼物资源 ID
  final int? resId;

  /// 资源类型 1:spine 2:svga 3:MP4
  final int? resType;

  /// 礼物 2X 图地址
  final String? resUrl;

  /// 角标地址
  final String? iconUrl;

  /// 连击可选数量
  final List<num>? sendGiftNumList;

  /// 是否触发动效
  final bool? hasEffect;

  /// 财富经验值
  final num? wealthExp;

  /// 是否为连击礼物
  final bool? isCombo;

  /// 限制送礼的 VIP 等级，为空表示不限
  final List<num>? vipConf;

  const GiftWallItem({
    this.giftId,
    this.giftNameI18n,
    this.giftType,
    this.giftAttrs,
    this.price,
    this.resId,
    this.resType,
    this.resUrl,
    this.iconUrl,
    this.sendGiftNumList,
    this.hasEffect,
    this.wealthExp,
    this.isCombo,
    this.vipConf,
  });

  factory GiftWallItem.fromJson(Map<String, dynamic> json) => GiftWallItem(
    giftId: (json['gift_id'] as num?)?.toInt(),
    giftNameI18n: json['gift_name_i18n'] == null
        ? null
        : AppI18n.fromJson(json['gift_name_i18n'] as Map<String, dynamic>),
    giftType: (json['gift_type'] as num?)?.toInt(),
    giftAttrs: (json['gift_attrs'] as List<dynamic>?)
        ?.map((e) => (e ?? '').toString())
        .toList(),
    price: json['price'] as num?,
    resId: (json['res_id'] as num?)?.toInt(),
    resType: (json['res_type'] as num?)?.toInt(),
    resUrl: json['res_url']?.toString(),
    iconUrl: json['icon_url']?.toString(),
    sendGiftNumList: (json['send_gift_num_list'] as List<dynamic>?)
        ?.map((e) => e as num)
        .toList(),
    hasEffect: json['has_effect'] as bool?,
    wealthExp: json['wealth_exp'] as num?,
    isCombo: json['is_combo'] as bool?,
    vipConf: (json['vip_conf'] as List<dynamic>?)
        ?.map((e) => e as num)
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'gift_id': giftId,
    'gift_name_i18n': giftNameI18n?.toJson(),
    'gift_type': giftType,
    'gift_attrs': giftAttrs,
    'price': price,
    'res_id': resId,
    'res_type': resType,
    'res_url': resUrl,
    'icon_url': iconUrl,
    'send_gift_num_list': sendGiftNumList,
    'has_effect': hasEffect,
    'wealth_exp': wealthExp,
    'is_combo': isCombo,
    'vip_conf': vipConf,
  };
}

/// 礼物资源信息
class GiftResource {
  /// 资源 ID
  final int? id;

  /// 资源类型 1:spine 2:svga 3:MP4
  final int? resType;

  /// 资源名称
  final String? name;

  /// 资源地址
  final String? url;

  /// 资源 MD5
  final String? md5;

  /// 消息 2x 图地址
  final String? messageUrl2x;

  /// 消息 3x 图地址
  final String? messageUrl3x;

  /// 礼物 2x 图地址
  final String? giftUrl2x;

  /// 礼物 3x 图地址
  final String? giftUrl3x;

  /// 是否已下架
  final int? isDeleted;

  /// 是否预下载
  final int? preDownload;

  const GiftResource({
    this.id,
    this.resType,
    this.name,
    this.url,
    this.md5,
    this.messageUrl2x,
    this.messageUrl3x,
    this.giftUrl2x,
    this.giftUrl3x,
    this.isDeleted,
    this.preDownload,
  });

  factory GiftResource.fromJson(Map<String, dynamic> json) => GiftResource(
    id: (json['id'] as num?)?.toInt(),
    resType: (json['res_type'] as num?)?.toInt(),
    name: json['name']?.toString(),
    url: json['url']?.toString(),
    md5: json['md5']?.toString(),
    messageUrl2x: json['message_url_2x']?.toString(),
    messageUrl3x: json['message_url_3x']?.toString(),
    giftUrl2x: json['gift_url_2x']?.toString(),
    giftUrl3x: json['gift_url_3x']?.toString(),
    isDeleted: (json['is_deleted'] as num?)?.toInt(),
    preDownload: (json['pre_download'] as num?)?.toInt(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'res_type': resType,
    'name': name,
    'url': url,
    'md5': md5,
    'message_url_2x': messageUrl2x,
    'message_url_3x': messageUrl3x,
    'gift_url_2x': giftUrl2x,
    'gift_url_3x': giftUrl3x,
    'is_deleted': isDeleted,
    'pre_download': preDownload,
  };
}
