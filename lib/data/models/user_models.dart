// 用户相关模型（由 TS 类型转换）

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';

/// 性别（1:女 2:男）
enum Gender {
  female(1),
  male(2);

  final int code;
  const Gender(this.code);

  static Gender fromCode(int v) => v == 1 ? Gender.female : Gender.male;
}

/// 扩展性别颜色
extension GenderColorExtension on Gender {
  // 颜色
  Color get color {
    switch (this) {
      case Gender.female:
        return AppColor.secondaryColorSecondaryRed.color;
      case Gender.male:
        return AppColor.v05BuleV05Bule6.color;
    }
  }
}

/// 扩展性别图标
extension GenderIconExtension on Gender {
  // 图标
  AssetGenImage get icon {
    switch (this) {
      case Gender.female:
        return Assets.images.femaleIco;
      case Gender.male:
        return Assets.images.maleIco;
    }
  }
}

/// 扩展性别本地化显示文本
extension GenderLabelI18nExtension on Gender {
  /// 返回当前语言下性别的显示文本
  String get label {
    switch (this) {
      case Gender.female:
        return TranslationKeys.genderFemale.tr;
      case Gender.male:
        return TranslationKeys.genderMale.tr;
    }
  }
}

/// 会员靓号信息
class PremiumNumInfo {
  final num uid;
  final num premiumNum;
  final String backgroundUrl;
  final num changeColorLevel;
  final num level;
  final num endTime;

  const PremiumNumInfo({
    required this.uid,
    required this.premiumNum,
    required this.backgroundUrl,
    required this.changeColorLevel,
    required this.level,
    required this.endTime,
  });

  factory PremiumNumInfo.fromJson(Map<String, dynamic> json) => PremiumNumInfo(
    uid: json['uid'] as num? ?? 0,
    premiumNum: json['premium_num'] as num? ?? 0,
    backgroundUrl: (json['background_url'] ?? '') as String,
    changeColorLevel: json['change_color_level'] as num? ?? 0,
    level: json['level'] as num? ?? 0,
    endTime: json['end_time'] as num? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'premium_num': premiumNum,
    'background_url': backgroundUrl,
    'change_color_level': changeColorLevel,
    'level': level,
    'end_time': endTime,
  };
}

/// 基础用户信息（用于搜索结果）
class GetUserInfoSearchResponseData {
  final num uid;
  final String nick;
  final String portrait;
  final PremiumNumInfo? premiumNumInfo;

  const GetUserInfoSearchResponseData({
    required this.uid,
    required this.nick,
    required this.portrait,
    required this.premiumNumInfo,
  });

  factory GetUserInfoSearchResponseData.fromJson(Map<String, dynamic> json) =>
      GetUserInfoSearchResponseData(
        uid: json['uid'] as num? ?? 0,
        nick: (json['nick'] ?? '') as String,
        portrait: (json['portrait'] ?? '') as String,
        premiumNumInfo: json['premium_num_info'] == null
            ? null
            : PremiumNumInfo.fromJson(
                json['premium_num_info'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'nick': nick,
    'portrait': portrait,
    'premium_num_info': premiumNumInfo?.toJson(),
  };
}

/// 资源扩展信息（通用）
class ResExtObj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const ResExtObj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory ResExtObj.fromJson(Map<String, dynamic> json) => ResExtObj(
    floatingScreenBottomPic:
        (json['floating_screen_bottom_pic'] ?? '') as String,
    floatingScreenBottomPicPath:
        (json['floating_screen_bottom_pic_path'] ?? '') as String,
    floatingScreenNickColor:
        (json['floating_screen_nick_color'] ?? '') as String,
  );

  Map<String, dynamic> toJson() => {
    'floating_screen_bottom_pic': floatingScreenBottomPic,
    'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
    'floating_screen_nick_color': floatingScreenNickColor,
  };
}

/// 通用资源（字段与 TS 中 background_wall/head_frame/room_card/room_frame/sound_pattern/vehicle 对齐）
class SimpleResource {
  final String url;
  final String previewUrl;
  final num effectType;
  final num resImgType;
  final String resName; // TS 中此处为 string
  final String name;
  final num resId;
  final ResExtObj? resExtObj;

  const SimpleResource({
    required this.url,
    required this.previewUrl,
    required this.effectType,
    required this.resImgType,
    required this.resName,
    required this.name,
    required this.resId,
    required this.resExtObj,
  });

  factory SimpleResource.fromJson(Map<String, dynamic> json) => SimpleResource(
    url: (json['url'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    effectType: json['effect_type'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: (json['res_name'] ?? '') as String,
    name: (json['name'] ?? '') as String,
    resId: json['res_id'] as num? ?? 0,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : ResExtObj.fromJson(json['res_ext_obj'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'url': url,
    'preview_url': previewUrl,
    'effect_type': effectType,
    'res_img_type': resImgType,
    'res_name': resName,
    'name': name,
    'res_id': resId,
    'res_ext_obj': resExtObj?.toJson(),
  };
}

/// 魅力等级（与 TS 字段对齐）
class CharmLevelSimple {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const CharmLevelSimple({
    required this.uid,
    required this.levelLabel,
    required this.levelIcon,
    required this.levelBackground,
    required this.currentValue,
    required this.level,
    required this.currentLevelMin,
    required this.currentLevelMax,
    required this.distanceNext,
  });

  factory CharmLevelSimple.fromJson(Map<String, dynamic> json) =>
      CharmLevelSimple(
        uid: json['uid'] as num? ?? 0,
        levelLabel: (json['level_label'] ?? '') as String,
        levelIcon: (json['level_icon'] ?? '') as String,
        levelBackground: (json['level_background'] ?? '') as String,
        currentValue: json['current_value'] as num? ?? 0,
        level: json['level'] as num? ?? 0,
        currentLevelMin: json['current_level_min'] as num? ?? 0,
        currentLevelMax: json['current_level_max'] as num? ?? 0,
        distanceNext: json['distance_next'] as num? ?? 0,
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'level_label': levelLabel,
    'level_icon': levelIcon,
    'level_background': levelBackground,
    'current_value': currentValue,
    'level': level,
    'current_level_min': currentLevelMin,
    'current_level_max': currentLevelMax,
    'distance_next': distanceNext,
  };
}

/// 财富等级（与 TS 字段对齐）
class WealthLevelSimple {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const WealthLevelSimple({
    required this.uid,
    required this.levelLabel,
    required this.levelIcon,
    required this.levelBackground,
    required this.currentValue,
    required this.level,
    required this.currentLevelMin,
    required this.currentLevelMax,
    required this.distanceNext,
  });

  factory WealthLevelSimple.fromJson(Map<String, dynamic> json) =>
      WealthLevelSimple(
        uid: json['uid'] as num? ?? 0,
        levelLabel: (json['level_label'] ?? '') as String,
        levelIcon: (json['level_icon'] ?? '') as String,
        levelBackground: (json['level_background'] ?? '') as String,
        currentValue: json['current_value'] as num? ?? 0,
        level: json['level'] as num? ?? 0,
        currentLevelMin: json['current_level_min'] as num? ?? 0,
        currentLevelMax: json['current_level_max'] as num? ?? 0,
        distanceNext: json['distance_next'] as num? ?? 0,
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'level_label': levelLabel,
    'level_icon': levelIcon,
    'level_background': levelBackground,
    'current_value': currentValue,
    'level': level,
    'current_level_min': currentLevelMin,
    'current_level_max': currentLevelMax,
    'distance_next': distanceNext,
  };
}

/// 用户标签的多语言名称
class AppI18n {
  final String? ar;
  final String? en;
  final String? zh;
  final String? hi;
  final String? de;
  final String? fr;
  final String? es;
  final String? pt;

  const AppI18n({
    this.ar,
    this.en,
    this.zh,
    this.hi,
    this.de,
    this.fr,
    this.es,
    this.pt,
  });

  factory AppI18n.fromJson(Map<String, dynamic> json) => AppI18n(
    ar: json['ar'] as String?,
    en: json['en'] as String?,
    zh: json['zh'] as String?,
    hi: json['hi'] as String?,
    de: json['de'] as String?,
    fr: json['fr'] as String?,
    es: json['es'] as String?,
    pt: json['pt'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'ar': ar,
    'en': en,
    'zh': zh,
    'hi': hi,
    'de': de,
    'fr': fr,
    'es': es,
    'pt': pt,
  };
}

extension AppI18nShowLangExtension on AppI18n? {
  /// 根据当前语言返回对应文案，若缺失则回退到英文；两者皆无时返回空字符串。
  String get showLang {
    final AppI18n? data = this;
    if (data == null) return '';
    final String normalized = _normalizeLocaleCode(
      TranslationService.to.currentLanguage,
    );
    final String? candidate = _valueForLanguage(data, normalized);
    if (candidate != null && candidate.isNotEmpty) {
      return candidate;
    }
    final String? fallback = data.en;
    if (fallback != null && fallback.isNotEmpty) {
      return fallback;
    }
    return candidate ?? '';
  }
}

String _normalizeLocaleCode(String? code) {
  if (code == null || code.isEmpty) return '';
  final String lower = code.toLowerCase();
  final int dashIndex = lower.indexOf('-');
  final int underscoreIndex = lower.indexOf('_');
  int cutIndex = lower.length;
  if (dashIndex != -1 && dashIndex < cutIndex) {
    cutIndex = dashIndex;
  }
  if (underscoreIndex != -1 && underscoreIndex < cutIndex) {
    cutIndex = underscoreIndex;
  }
  return lower.substring(0, cutIndex);
}

String? _valueForLanguage(AppI18n data, String normalizedCode) {
  switch (normalizedCode) {
    case 'ar':
      return data.ar;
    case 'en':
      return data.en;
    case 'zh':
      return data.zh;
    case 'hi':
      return data.hi;
    case 'de':
      return data.de;
    case 'fr':
      return data.fr;
    case 'es':
      return data.es;
    case 'pt':
      return data.pt;
    default:
      return null;
  }
}

/// 用户标签
class TitleUser {
  final num effectType;
  final String name;
  final String previewUrl;
  final TitleUserResExtObj? resExtObj;
  final num resId;
  final num resImgType;

  /// 标签名称（多语言）
  final AppI18n? resName;
  final String url;

  const TitleUser({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory TitleUser.fromJson(Map<String, dynamic> json) => TitleUser(
    effectType: json['effect_type'] as num? ?? 0,
    name: (json['name'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : TitleUserResExtObj.fromJson(
            json['res_ext_obj'] as Map<String, dynamic>,
          ),
    resId: json['res_id'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: json['res_name'] == null
        ? null
        : AppI18n.fromJson(json['res_name'] as Map<String, dynamic>),
    url: (json['url'] ?? '') as String,
  );

  Map<String, dynamic> toJson() => {
    'effect_type': effectType,
    'name': name,
    'preview_url': previewUrl,
    'res_ext_obj': resExtObj?.toJson(),
    'res_id': resId,
    'res_img_type': resImgType,
    'res_name': resName?.toJson(),
    'url': url,
  };
}

class TitleUserResExtObj {
  final num commentMax;
  final num commentMin;
  final num commentNum;
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const TitleUserResExtObj({
    required this.commentMax,
    required this.commentMin,
    required this.commentNum,
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory TitleUserResExtObj.fromJson(Map<String, dynamic> json) =>
      TitleUserResExtObj(
        commentMax: json['comment_max'] as num? ?? 0,
        commentMin: json['comment_min'] as num? ?? 0,
        commentNum: json['comment_num'] as num? ?? 0,
        floatingScreenBottomPic:
            (json['floating_screen_bottom_pic'] ?? '') as String,
        floatingScreenBottomPicPath:
            (json['floating_screen_bottom_pic_path'] ?? '') as String,
        floatingScreenNickColor:
            (json['floating_screen_nick_color'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {
    'comment_max': commentMax,
    'comment_min': commentMin,
    'comment_num': commentNum,
    'floating_screen_bottom_pic': floatingScreenBottomPic,
    'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
    'floating_screen_nick_color': floatingScreenNickColor,
  };
}

/// 用户详细资料（包含基础搜索返回字段）
class UserInfo {
  // 基础字段（继承自搜索返回）
  final num uid;
  final String nick;
  final String portrait;
  final PremiumNumInfo? premiumNumInfo;

  // 详细资料
  final num age;
  final num beatTime;
  final SimpleResource? backgroundWall;
  final String birth;
  final CharmLevelSimple? charmLevel;
  final List<String> colorNickRgbList;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final Gender? gender; // 1:女 2:男
  final num goodId;
  final SimpleResource? headFrame;
  final bool isOfficial;
  final bool isSocialAnchor;
  final bool isSuperAdmin;
  final num level;
  final num onlineTs;
  final SimpleResource? roomCard;
  final SimpleResource? roomFrame;
  final SimpleResource? soundPattern;
  final SimpleResource? vehicle;
  final String vipBackground;
  final num vipLevel;
  final WealthLevelSimple? wealthLevel;
  final List<TitleUser> titleUser;

  const UserInfo({
    required this.uid,
    required this.nick,
    required this.portrait,
    required this.premiumNumInfo,
    required this.age,
    required this.beatTime,
    required this.backgroundWall,
    required this.birth,
    required this.charmLevel,
    required this.colorNickRgbList,
    required this.countryCode,
    required this.countryFlag,
    required this.countryName,
    required this.cv,
    required this.description,
    required this.gender,
    required this.goodId,
    required this.headFrame,
    required this.isOfficial,
    required this.isSocialAnchor,
    required this.isSuperAdmin,
    required this.level,
    required this.onlineTs,
    required this.roomCard,
    required this.roomFrame,
    required this.soundPattern,
    required this.vehicle,
    required this.vipBackground,
    required this.vipLevel,
    required this.wealthLevel,
    required this.titleUser,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
    // 基础字段
    uid: json['uid'] as num? ?? 0,
    nick: (json['nick'] ?? '') as String,
    portrait: (json['portrait'] ?? '') as String,
    premiumNumInfo: json['premium_num_info'] == null
        ? null
        : PremiumNumInfo.fromJson(
            json['premium_num_info'] as Map<String, dynamic>,
          ),
    // 详细资料
    age: json['age'] as num? ?? 0,
    beatTime: json['beat_time'] as num? ?? 0,
    backgroundWall: json['background_wall'] == null
        ? null
        : SimpleResource.fromJson(
            json['background_wall'] as Map<String, dynamic>,
          ),
    birth: (json['birth'] ?? '') as String,
    charmLevel: json['charm_level'] == null
        ? null
        : CharmLevelSimple.fromJson(
            json['charm_level'] as Map<String, dynamic>,
          ),
    colorNickRgbList: (json['color_nick_rgb_list'] as List<dynamic>? ?? [])
        .map((e) => (e ?? '').toString())
        .toList(),
    countryCode: (json['country_code'] ?? '') as String,
    countryFlag: (json['country_flag'] ?? '') as String,
    countryName: (json['country_name'] ?? '') as String,
    cv: (json['cv'] ?? '') as String,
    description: (json['description'] ?? '') as String,
    gender: (json['gender'] == null)
        ? null
        : Gender.fromCode((json['gender'] as num).toInt()),
    goodId: json['good_id'] as num? ?? 0,
    headFrame: json['head_frame'] == null
        ? null
        : SimpleResource.fromJson(json['head_frame'] as Map<String, dynamic>),
    isOfficial: (json['is_official'] ?? false) as bool,
    isSocialAnchor: (json['is_social_anchor'] ?? false) as bool,
    isSuperAdmin: (json['is_super_admin'] ?? false) as bool,
    level: json['level'] as num? ?? 0,
    onlineTs: json['online_ts'] as num? ?? 0,
    roomCard: json['room_card'] == null
        ? null
        : SimpleResource.fromJson(json['room_card'] as Map<String, dynamic>),
    roomFrame: json['room_frame'] == null
        ? null
        : SimpleResource.fromJson(json['room_frame'] as Map<String, dynamic>),
    soundPattern: json['sound_pattern'] == null
        ? null
        : SimpleResource.fromJson(
            json['sound_pattern'] as Map<String, dynamic>,
          ),
    vehicle: json['vehicle'] == null
        ? null
        : SimpleResource.fromJson(json['vehicle'] as Map<String, dynamic>),
    vipBackground: (json['vip_background'] ?? '') as String,
    vipLevel: json['vip_level'] as num? ?? 0,
    wealthLevel: json['wealth_level'] == null
        ? null
        : WealthLevelSimple.fromJson(
            json['wealth_level'] as Map<String, dynamic>,
          ),
    titleUser: (json['title_user'] as List<dynamic>? ?? [])
        .map((e) => TitleUser.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'nick': nick,
    'portrait': portrait,
    'premium_num_info': premiumNumInfo?.toJson(),
    'age': age,
    'beat_time': beatTime,
    'background_wall': backgroundWall?.toJson(),
    'birth': birth,
    'charm_level': charmLevel?.toJson(),
    'color_nick_rgb_list': colorNickRgbList,
    'country_code': countryCode,
    'country_flag': countryFlag,
    'country_name': countryName,
    'cv': cv,
    'description': description,
    'gender': gender?.code,
    'good_id': goodId,
    'head_frame': headFrame?.toJson(),
    'is_official': isOfficial,
    'is_social_anchor': isSocialAnchor,
    'is_super_admin': isSuperAdmin,
    'level': level,
    'online_ts': onlineTs,
    'room_card': roomCard?.toJson(),
    'room_frame': roomFrame?.toJson(),
    'sound_pattern': soundPattern?.toJson(),
    'vehicle': vehicle?.toJson(),
    'vip_background': vipBackground,
    'vip_level': vipLevel,
    'wealth_level': wealthLevel?.toJson(),
    'title_user': titleUser.map((e) => e.toJson()).toList(),
  };
}

/// 查询相册返回数据
class GetAlbumListResponseData {
  final List<UserAlbum> albums;

  const GetAlbumListResponseData({required this.albums});

  factory GetAlbumListResponseData.fromJson(Map<String, dynamic> json) =>
      GetAlbumListResponseData(
        albums: (json['albums'] as List<dynamic>? ?? [])
            .map((e) => UserAlbum.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'albums': albums.map((e) => e.toJson()).toList(),
  };
}

/// 相册
class UserAlbum {
  final String pic;

  /// 0：审核中，1-审核通过，2-审核不通过
  final num state;
  final String key;

  const UserAlbum({required this.pic, required this.state, required this.key});

  factory UserAlbum.fromJson(Map<String, dynamic> json) => UserAlbum(
    pic: (json['pic'] ?? '') as String,
    state: json['state'] as num? ?? 0,
    key: (json['key'] ?? '') as String,
  );

  Map<String, dynamic> toJson() => {'pic': pic, 'state': state, 'key': key};
}

/// 金币余额映射
class CoinMap {
  final num coinerGold;
  final num gold;
  final num point;
  final num silver;
  final num yellowGold;

  const CoinMap({
    required this.coinerGold,
    required this.gold,
    required this.point,
    required this.silver,
    required this.yellowGold,
  });

  factory CoinMap.fromJson(Map<String, dynamic> json) => CoinMap(
    coinerGold: json['coiner_gold'] as num? ?? 0,
    gold: json['gold'] as num? ?? 0,
    point: json['point'] as num? ?? 0,
    silver: json['silver'] as num? ?? 0,
    yellowGold: json['yellow_gold'] as num? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'coiner_gold': coinerGold,
    'gold': gold,
    'point': point,
    'silver': silver,
    'yellow_gold': yellowGold,
  };
}

/// 获取金币余额返回数据
class GetUserWalletInfoResponseData {
  final num uid;
  final CoinMap? coinMap;
  final CoinMap? aggCoinMap;
  final num pointUsdMoney;
  final String pointUsdMoneyDesc;

  const GetUserWalletInfoResponseData({
    required this.uid,
    required this.coinMap,
    required this.aggCoinMap,
    required this.pointUsdMoney,
    required this.pointUsdMoneyDesc,
  });

  factory GetUserWalletInfoResponseData.fromJson(Map<String, dynamic> json) =>
      GetUserWalletInfoResponseData(
        uid: json['uid'] as num? ?? 0,
        coinMap: json['coin_map'] == null
            ? null
            : CoinMap.fromJson(json['coin_map'] as Map<String, dynamic>),
        aggCoinMap: json['agg_coin_map'] == null
            ? null
            : CoinMap.fromJson(json['agg_coin_map'] as Map<String, dynamic>),
        pointUsdMoney: json['point_usd_money'] as num? ?? 0,
        pointUsdMoneyDesc: (json['point_usd_money_desc'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'coin_map': coinMap?.toJson(),
    'agg_coin_map': aggCoinMap?.toJson(),
    'point_usd_money': pointUsdMoney,
    'point_usd_money_desc': pointUsdMoneyDesc,
  };
}
