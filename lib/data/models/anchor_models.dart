// Models converted from provided TypeScript types for Anchor APIs
import 'status_models.dart';
export 'status_models.dart';

// Enums
// 拉黑操作类型（增强枚举）
enum BlackOptStatusType {
  block(1),
  unblock(2);

  final int code;
  const BlackOptStatusType(this.code);

  static BlackOptStatusType fromCode(int v) {
    switch (v) {
      case 1:
        return BlackOptStatusType.block;
      case 2:
      default:
        return BlackOptStatusType.unblock;
    }
  }
}

enum BannerResourceType {
  homeBanner(1),
  voiceRoomFloatingBanner(2),
  anchorDataBanner(3),
  messageListBanner(4),
  homePopup(5),
  roomGiftBanner(6),
  roomTopRightBanner(7),
  voiceRoomIconSlot(8),
  voiceRoomRightIconSlot(9),
  // 11: 视频页顶部轮播图（对齐前端 type: 11）
  videoTabBanner(11);

  final int code;
  const BannerResourceType(this.code);

  static BannerResourceType fromCode(int v) {
    if (v <= 1) return BannerResourceType.homeBanner;
    switch (v) {
      case 2:
        return BannerResourceType.voiceRoomFloatingBanner;
      case 3:
        return BannerResourceType.anchorDataBanner;
      case 4:
        return BannerResourceType.messageListBanner;
      case 5:
        return BannerResourceType.homePopup;
      case 6:
        return BannerResourceType.roomGiftBanner;
      case 7:
        return BannerResourceType.roomTopRightBanner;
      case 8:
        return BannerResourceType.voiceRoomIconSlot;
      case 9:
        return BannerResourceType.voiceRoomRightIconSlot;
      case 11:
        return BannerResourceType.videoTabBanner;
      default:
        // 未知类型：尽量回退为首页 Banner，以避免崩溃
        return BannerResourceType.homeBanner;
    }
  }
}

enum AreaType {
  defaultArea(0),
  english(1),
  arabic(2);

  final int code; // 0=默认,1=英语,2=阿语
  const AreaType(this.code);

  static AreaType fromCode(int v) {
    if (v <= 0) return AreaType.defaultArea;
    if (v == 1) return AreaType.english;
    return AreaType.arabic; // >=2 归为阿语
  }
}

// Activity config
enum ActivityJumpType {
  none(1),
  h5(2),
  appPage(3),
  game(4);

  final int code; // 1..4
  const ActivityJumpType(this.code);

  static ActivityJumpType fromCode(int v) {
    if (v <= 1) return ActivityJumpType.none;
    switch (v) {
      case 2:
        return ActivityJumpType.h5;
      case 3:
        return ActivityJumpType.appPage;
      default:
        return ActivityJumpType.game; // >=4 归为 game
    }
  }
}

// ClientShowStatus 已抽离至 status_models.dart

class ActivityEntranceData {
  final num id;
  final String entranceName;
  final String entrancePic;
  final ActivityJumpType jmpType;
  final String jmpUrl;
  final num priority;
  final num startTime;
  final num endTime;
  final num type;

  ActivityEntranceData({
    required this.id,
    required this.entranceName,
    required this.entrancePic,
    required this.jmpType,
    required this.jmpUrl,
    required this.priority,
    required this.startTime,
    required this.endTime,
    required this.type,
  });

  factory ActivityEntranceData.fromJson(Map<String, dynamic> json) =>
      ActivityEntranceData(
        id: json['id'] as num? ?? 0,
        entranceName: (json['entrance_name'] ?? '') as String,
        entrancePic: (json['entrance_pic'] ?? '') as String,
        jmpType: ActivityJumpType.fromCode(
          (json['jmp_type'] as num? ?? 1).toInt(),
        ),
        jmpUrl: (json['jmp_url'] ?? '') as String,
        priority: json['priority'] as num? ?? 0,
        startTime: json['start_time'] as num? ?? 0,
        endTime: json['end_time'] as num? ?? 0,
        type: json['type'] as num? ?? 0,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'entrance_name': entranceName,
    'entrance_pic': entrancePic,
    'jmp_type': jmpType.code,
    'jmp_url': jmpUrl,
    'priority': priority,
    'start_time': startTime,
    'end_time': endTime,
    'type': type,
  };
}

class GetActivityConfigResponseData {
  final List<ActivityEntranceData> list;

  GetActivityConfigResponseData({required this.list});

  factory GetActivityConfigResponseData.fromJson(Map<String, dynamic> json) {
    final items = (json['list'] as List<dynamic>? ?? [])
        .map((e) => ActivityEntranceData.fromJson(e as Map<String, dynamic>))
        .toList();
    return GetActivityConfigResponseData(list: items);
  }

  Map<String, dynamic> toJson() => {
    'list': list.map((e) => e.toJson()).toList(),
  };
}

// Greet list models
class GetGreetListResponseData {
  final List<Reply> replies;

  GetGreetListResponseData({required this.replies});

  factory GetGreetListResponseData.fromJson(Map<String, dynamic> json) {
    final list = (json['replies'] as List<dynamic>? ?? [])
        .map((e) => Reply.fromJson(e as Map<String, dynamic>))
        .toList();
    return GetGreetListResponseData(replies: list);
  }

  Map<String, dynamic> toJson() => {
    'replies': replies.map((e) => e.toJson()).toList(),
  };
}

class Reply {
  final String audioUrl;
  final String coverImageUrl;
  final num duration;
  final num greet;
  final num id;
  final String mediaUrl;
  final num status;
  final String text;

  Reply({
    required this.audioUrl,
    required this.coverImageUrl,
    required this.duration,
    required this.greet,
    required this.id,
    required this.mediaUrl,
    required this.status,
    required this.text,
  });

  factory Reply.fromJson(Map<String, dynamic> json) => Reply(
    audioUrl: (json['audio_url'] ?? '') as String,
    coverImageUrl: (json['cover_image_url'] ?? '') as String,
    duration: json['duration'] as num? ?? 0,
    greet: json['greet'] as num? ?? 0,
    id: json['id'] as num? ?? 0,
    mediaUrl: (json['media_url'] ?? '') as String,
    status: json['status'] as num? ?? 0,
    text: (json['text'] ?? '') as String,
  );

  Map<String, dynamic> toJson() => {
    'audio_url': audioUrl,
    'cover_image_url': coverImageUrl,
    'duration': duration,
    'greet': greet,
    'id': id,
    'media_url': mediaUrl,
    'status': status,
    'text': text,
  };
}

// Check block
class CheckBlockResponse {
  final bool isBlack;

  CheckBlockResponse({required this.isBlack});

  factory CheckBlockResponse.fromJson(Map<String, dynamic> json) =>
      CheckBlockResponse(isBlack: (json['is_black'] ?? false) as bool);

  Map<String, dynamic> toJson() => {'is_black': isBlack};
}

/// 免费视频主播信息
class FreeVideoAnchor {
  /// 是否可免费
  final bool free;

  /// 是否为机器人账号
  final bool robot;

  const FreeVideoAnchor({required this.free, required this.robot});

  factory FreeVideoAnchor.fromJson(Map<String, dynamic> json) =>
      FreeVideoAnchor(
        free: (json['free'] ?? false) as bool,
        robot: (json['robot'] ?? false) as bool,
      );

  Map<String, dynamic> toJson() => {'free': free, 'robot': robot};
}

/// 获取免费视频主播列表返回数据
class GetFreeAnchorListResponseData {
  /// key 为主播 uid，value 为主播免费状态
  final Map<String, FreeVideoAnchor> freeVideoAnchorMap;

  const GetFreeAnchorListResponseData({required this.freeVideoAnchorMap});

  factory GetFreeAnchorListResponseData.fromJson(Map<String, dynamic> json) {
    final map = <String, FreeVideoAnchor>{};
    final raw = json['free_video_anchor_map'];
    if (raw is Map<String, dynamic>) {
      raw.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          map[key] = FreeVideoAnchor.fromJson(value);
        }
      });
    }
    return GetFreeAnchorListResponseData(freeVideoAnchorMap: map);
  }

  Map<String, dynamic> toJson() => {
    'free_video_anchor_map': freeVideoAnchorMap.map(
      (key, value) => MapEntry(key, value.toJson()),
    ),
  };
}

// Recommend list models
class GetRecommendListResponseData {
  /// 推荐列表
  final List<AnchorItem> list;

  /// 插入卡片列表：速配用户
  final List<InsertCardItem> insertCardList;

  /// 插入卡片列表：机器人用户
  final List<InsertCardItem> insertCardListV2;

  GetRecommendListResponseData({
    required this.list,
    this.insertCardList = const [],
    this.insertCardListV2 = const [],
  });

  factory GetRecommendListResponseData.fromJson(Map<String, dynamic> json) {
    final items = (json['list'] as List<dynamic>? ?? [])
        .map((e) => AnchorItem.fromJson(e as Map<String, dynamic>))
        .toList();
    final insertCards = (json['insert_card_list'] as List<dynamic>? ?? [])
        .map((e) => InsertCardItem.fromJson(e as Map<String, dynamic>))
        .toList();
    final insertCardsV2 = (json['insert_card_list_v2'] as List<dynamic>? ?? [])
        .map((e) => InsertCardItem.fromJson(e as Map<String, dynamic>))
        .toList();
    return GetRecommendListResponseData(
      list: items,
      insertCardList: insertCards,
      insertCardListV2: insertCardsV2,
    );
  }

  Map<String, dynamic> toJson() => {
    'list': list.map((e) => e.toJson()).toList(),
    'insert_card_list': insertCardList.map((e) => e.toJson()).toList(),
    'insert_card_list_v2': insertCardListV2.map((e) => e.toJson()).toList(),
  };

  /// 获取合并后的列表（将 insertCardListV2 中的插入用户合并到 list 中）
  ///
  /// 规则（与 H5 实现保持一致）：
  /// - 仅处理 cardType == 2 且 insertPosition > 0 且 userInfo 有效的卡片
  /// - 按 insertPosition 插入到指定位置（从 1 开始）
  /// - 跳过 list 中已存在的用户（按 uid 判断）
  List<AnchorItem> get mergedList {
    if (insertCardListV2.isEmpty) return list;

    // 创建结果列表副本
    final List<AnchorItem> result = List<AnchorItem>.from(list);

    // 按原数组顺序遍历插入（与 H5 一致）
    for (final card in insertCardListV2) {
      // 条件：cardType == 2 且 insertPosition > 0 且 userInfo 有效
      if (card.cardType != 2 || card.insertPosition <= 0 || card.userInfo == null) {
        continue;
      }

      final AnchorItem user = card.userInfo!;

      // 检查是否已存在（按 uid 判断）
      final bool exists = result.any((item) => item.uid == user.uid);
      if (exists) continue;

      // 插入位置：insertPosition 从 1 开始，转为索引需要 -1
      int targetIndex = card.insertPosition - 1;
      // 边界保护
      if (targetIndex < 0) targetIndex = 0;
      if (targetIndex > result.length) targetIndex = result.length;

      result.insert(targetIndex, user);
    }

    return result;
  }
}

/// 插入卡片项
class InsertCardItem {
  /// 卡片类型：1=速配入口，2=插入用户
  final int cardType;

  /// 呼叫金币
  final int costUnit;

  /// 是否免费视频（展示免费标识）
  final bool freeVideo;

  /// 插入位置（从 1 开始）
  final int insertPosition;

  /// 是否机器人
  final bool robot;

  /// 用户信息
  final AnchorItem? userInfo;

  InsertCardItem({
    this.cardType = 0,
    this.costUnit = 0,
    this.freeVideo = false,
    this.insertPosition = 0,
    this.robot = false,
    this.userInfo,
  });

  factory InsertCardItem.fromJson(Map<String, dynamic> json) => InsertCardItem(
    cardType: json['card_type'] as int? ?? 0,
    costUnit: json['cost_unit'] as int? ?? 0,
    freeVideo: json['free_video'] as bool? ?? false,
    insertPosition: json['insert_position'] as int? ?? 0,
    robot: json['robot'] as bool? ?? false,
    userInfo: json['user_info'] == null
        ? null
        : AnchorItem.fromJson(json['user_info'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'card_type': cardType,
    'cost_unit': costUnit,
    'free_video': freeVideo,
    'insert_position': insertPosition,
    'robot': robot,
    'user_info': userInfo?.toJson(),
  };
}

class AnchorItem {
  final num age;
  final BackgroundWall? backgroundWall;
  final String birth;
  final bool? call;
  final CharmLevel? charmLevel;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final num gender;
  final num goodId;
  final HeadFrame? headFrame;
  final bool isOfficial;
  final bool isSendGreet;
  final bool isSocialAnchor;
  final num level;
  final String nick;
  final num onlineTs;
  final String portrait;
  final RoomCard? roomCard;
  final RoomFrame? roomFrame;
  final SoundPattern? soundPattern;
  final List<TitlePlaque> titlePlaque;
  final num uid;
  final Vehicle? vehicle;
  final WealthLevel? wealthLevel;
  final StatusClientShow? clientShow; // 客户端展示状态

  AnchorItem({
    required this.age,
    required this.backgroundWall,
    required this.birth,
    required this.call,
    required this.charmLevel,
    required this.countryCode,
    required this.countryFlag,
    required this.countryName,
    required this.cv,
    required this.description,
    required this.gender,
    required this.goodId,
    required this.headFrame,
    required this.isOfficial,
    required this.isSendGreet,
    required this.isSocialAnchor,
    required this.level,
    required this.nick,
    required this.onlineTs,
    required this.portrait,
    required this.roomCard,
    required this.roomFrame,
    required this.soundPattern,
    required this.titlePlaque,
    required this.uid,
    required this.vehicle,
    required this.wealthLevel,
    required this.clientShow,
  });

  factory AnchorItem.fromJson(Map<String, dynamic> json) => AnchorItem(
    age: json['age'] as num? ?? 0,
    backgroundWall: json['background_wall'] == null
        ? null
        : BackgroundWall.fromJson(
            json['background_wall'] as Map<String, dynamic>,
          ),
    birth: (json['birth'] ?? '') as String,
    call: json['call'] as bool?,
    charmLevel: json['charm_level'] == null
        ? null
        : CharmLevel.fromJson(json['charm_level'] as Map<String, dynamic>),
    countryCode: (json['country_code'] ?? '') as String,
    countryFlag: (json['country_flag'] ?? '') as String,
    countryName: (json['country_name'] ?? '') as String,
    cv: (json['cv'] ?? '') as String,
    description: (json['description'] ?? '') as String,
    gender: json['gender'] as num? ?? 0,
    goodId: json['good_id'] as num? ?? 0,
    headFrame: json['head_frame'] == null
        ? null
        : HeadFrame.fromJson(json['head_frame'] as Map<String, dynamic>),
    isOfficial: (json['is_official'] ?? false) as bool,
    isSendGreet: (json['is_send_greet'] ?? false) as bool,
    isSocialAnchor: (json['is_social_anchor'] ?? false) as bool,
    level: json['level'] as num? ?? 0,
    nick: (json['nick'] ?? '') as String,
    onlineTs: json['online_ts'] as num? ?? 0,
    portrait: (json['portrait'] ?? '') as String,
    roomCard: json['room_card'] == null
        ? null
        : RoomCard.fromJson(json['room_card'] as Map<String, dynamic>),
    roomFrame: json['room_frame'] == null
        ? null
        : RoomFrame.fromJson(json['room_frame'] as Map<String, dynamic>),
    soundPattern: json['sound_pattern'] == null
        ? null
        : SoundPattern.fromJson(json['sound_pattern'] as Map<String, dynamic>),
    titlePlaque: (json['title_plaque'] as List<dynamic>? ?? [])
        .map((e) => TitlePlaque.fromJson(e as Map<String, dynamic>))
        .toList(),
    uid: json['uid'] as num? ?? 0,
    vehicle: json['vehicle'] == null
        ? null
        : Vehicle.fromJson(json['vehicle'] as Map<String, dynamic>),
    wealthLevel: json['wealth_level'] == null
        ? null
        : WealthLevel.fromJson(json['wealth_level'] as Map<String, dynamic>),
    clientShow: json['client_show'] == null
        ? null
        : StatusClientShow.fromJson(
            json['client_show'] as Map<String, dynamic>,
          ),
  );

  Map<String, dynamic> toJson() => {
    'age': age,
    'background_wall': backgroundWall?.toJson(),
    'birth': birth,
    'call': call,
    'charm_level': charmLevel?.toJson(),
    'country_code': countryCode,
    'country_flag': countryFlag,
    'country_name': countryName,
    'cv': cv,
    'description': description,
    'gender': gender,
    'good_id': goodId,
    'head_frame': headFrame?.toJson(),
    'is_official': isOfficial,
    'is_send_greet': isSendGreet,
    'is_social_anchor': isSocialAnchor,
    'level': level,
    'nick': nick,
    'online_ts': onlineTs,
    'portrait': portrait,
    'room_card': roomCard?.toJson(),
    'room_frame': roomFrame?.toJson(),
    'sound_pattern': soundPattern?.toJson(),
    'title_plaque': titlePlaque.map((e) => e.toJson()).toList(),
    'uid': uid,
    'vehicle': vehicle?.toJson(),
    'wealth_level': wealthLevel?.toJson(),
    'client_show': clientShow?.toJson(),
  };
}

// StatusClientShow 已抽离至 status_models.dart

class BackgroundWall {
  final num effectType;
  final String name;
  final String previewUrl;
  final BackgroundWallResextObj? resExtObj;
  final num resId;
  final num resImgType;
  final BackgroundWallResName? resName;
  final String url;

  BackgroundWall({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory BackgroundWall.fromJson(Map<String, dynamic> json) => BackgroundWall(
    effectType: json['effect_type'] as num? ?? 0,
    name: (json['name'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : BackgroundWallResextObj.fromJson(
            json['res_ext_obj'] as Map<String, dynamic>,
          ),
    resId: json['res_id'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: json['res_name'] == null
        ? null
        : BackgroundWallResName.fromJson(
            json['res_name'] as Map<String, dynamic>,
          ),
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

class BackgroundWallResextObj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  BackgroundWallResextObj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory BackgroundWallResextObj.fromJson(Map<String, dynamic> json) =>
      BackgroundWallResextObj(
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

class BackgroundWallResName {
  final String ar;
  final String en;
  final String zh;

  BackgroundWallResName({required this.ar, required this.en, required this.zh});

  factory BackgroundWallResName.fromJson(Map<String, dynamic> json) =>
      BackgroundWallResName(
        ar: (json['ar'] ?? '') as String,
        en: (json['en'] ?? '') as String,
        zh: (json['zh'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class CharmLevel {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  CharmLevel({
    required this.currentLevelMax,
    required this.currentLevelMin,
    required this.currentValue,
    required this.distanceNext,
    required this.level,
    required this.levelBackground,
    required this.levelIcon,
    required this.levelLabel,
    required this.uid,
  });

  factory CharmLevel.fromJson(Map<String, dynamic> json) => CharmLevel(
    currentLevelMax: json['current_level_max'] as num? ?? 0,
    currentLevelMin: json['current_level_min'] as num? ?? 0,
    currentValue: json['current_value'] as num? ?? 0,
    distanceNext: json['distance_next'] as num? ?? 0,
    level: json['level'] as num? ?? 0,
    levelBackground: (json['level_background'] ?? '') as String,
    levelIcon: (json['level_icon'] ?? '') as String,
    levelLabel: (json['level_label'] ?? '') as String,
    uid: json['uid'] as num? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'current_level_max': currentLevelMax,
    'current_level_min': currentLevelMin,
    'current_value': currentValue,
    'distance_next': distanceNext,
    'level': level,
    'level_background': levelBackground,
    'level_icon': levelIcon,
    'level_label': levelLabel,
    'uid': uid,
  };
}

class HeadFrame {
  final num effectType;
  final String name;
  final String previewUrl;
  final HeadFrameResextObj? resExtObj;
  final num resId;
  final num resImgType;
  final PurpleResName? resName;
  final String url;

  HeadFrame({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory HeadFrame.fromJson(Map<String, dynamic> json) => HeadFrame(
    effectType: json['effect_type'] as num? ?? 0,
    name: (json['name'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : HeadFrameResextObj.fromJson(
            json['res_ext_obj'] as Map<String, dynamic>,
          ),
    resId: json['res_id'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: json['res_name'] == null
        ? null
        : PurpleResName.fromJson(json['res_name'] as Map<String, dynamic>),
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

class HeadFrameResextObj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  HeadFrameResextObj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory HeadFrameResextObj.fromJson(Map<String, dynamic> json) =>
      HeadFrameResextObj(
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

class PurpleResName {
  final String ar;
  final String en;
  final String zh;

  PurpleResName({required this.ar, required this.en, required this.zh});

  factory PurpleResName.fromJson(Map<String, dynamic> json) => PurpleResName(
    ar: (json['ar'] ?? '') as String,
    en: (json['en'] ?? '') as String,
    zh: (json['zh'] ?? '') as String,
  );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class RoomCard {
  final num effectType;
  final String name;
  final String previewUrl;
  final RoomCardResextObj? resExtObj;
  final num resId;
  final num resImgType;
  final FluffyResName? resName;
  final String url;

  RoomCard({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory RoomCard.fromJson(Map<String, dynamic> json) => RoomCard(
    effectType: json['effect_type'] as num? ?? 0,
    name: (json['name'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : RoomCardResextObj.fromJson(
            json['res_ext_obj'] as Map<String, dynamic>,
          ),
    resId: json['res_id'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: json['res_name'] == null
        ? null
        : FluffyResName.fromJson(json['res_name'] as Map<String, dynamic>),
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

class RoomCardResextObj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  RoomCardResextObj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory RoomCardResextObj.fromJson(Map<String, dynamic> json) =>
      RoomCardResextObj(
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

class FluffyResName {
  final String ar;
  final String en;
  final String zh;

  FluffyResName({required this.ar, required this.en, required this.zh});

  factory FluffyResName.fromJson(Map<String, dynamic> json) => FluffyResName(
    ar: (json['ar'] ?? '') as String,
    en: (json['en'] ?? '') as String,
    zh: (json['zh'] ?? '') as String,
  );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class RoomFrame {
  final num effectType;
  final String name;
  final String previewUrl;
  final RoomFrameResextObj? resExtObj;
  final num resId;
  final num resImgType;
  final RoomFrameResName? resName;
  final String url;

  RoomFrame({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory RoomFrame.fromJson(Map<String, dynamic> json) => RoomFrame(
    effectType: json['effect_type'] as num? ?? 0,
    name: (json['name'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : RoomFrameResextObj.fromJson(
            json['res_ext_obj'] as Map<String, dynamic>,
          ),
    resId: json['res_id'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: json['res_name'] == null
        ? null
        : RoomFrameResName.fromJson(json['res_name'] as Map<String, dynamic>),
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

class RoomFrameResextObj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  RoomFrameResextObj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory RoomFrameResextObj.fromJson(Map<String, dynamic> json) =>
      RoomFrameResextObj(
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

class RoomFrameResName {
  final String ar;
  final String en;
  final String zh;

  RoomFrameResName({required this.ar, required this.en, required this.zh});

  factory RoomFrameResName.fromJson(Map<String, dynamic> json) =>
      RoomFrameResName(
        ar: (json['ar'] ?? '') as String,
        en: (json['en'] ?? '') as String,
        zh: (json['zh'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class SoundPattern {
  final num effectType;
  final String name;
  final String previewUrl;
  final SoundPatternResextObj? resExtObj;
  final num resId;
  final num resImgType;
  final TentacledResName? resName;
  final String url;

  SoundPattern({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory SoundPattern.fromJson(Map<String, dynamic> json) => SoundPattern(
    effectType: json['effect_type'] as num? ?? 0,
    name: (json['name'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : SoundPatternResextObj.fromJson(
            json['res_ext_obj'] as Map<String, dynamic>,
          ),
    resId: json['res_id'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: json['res_name'] == null
        ? null
        : TentacledResName.fromJson(json['res_name'] as Map<String, dynamic>),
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

class SoundPatternResextObj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  SoundPatternResextObj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory SoundPatternResextObj.fromJson(Map<String, dynamic> json) =>
      SoundPatternResextObj(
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

class TentacledResName {
  final String ar;
  final String en;
  final String zh;

  TentacledResName({required this.ar, required this.en, required this.zh});

  factory TentacledResName.fromJson(Map<String, dynamic> json) =>
      TentacledResName(
        ar: (json['ar'] ?? '') as String,
        en: (json['en'] ?? '') as String,
        zh: (json['zh'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class TitlePlaque {
  final num effectType;
  final num height;
  final String name;
  final String previewUrl;
  final TitlePlaqueResextObj? resExtObj;
  final num resId;
  final num resImgType;
  final TitlePlaqueResName? resName;
  final String url;
  final num width;

  TitlePlaque({
    required this.effectType,
    required this.height,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
    required this.width,
  });

  factory TitlePlaque.fromJson(Map<String, dynamic> json) => TitlePlaque(
    effectType: json['effect_type'] as num? ?? 0,
    height: json['height'] as num? ?? 0,
    name: (json['name'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : TitlePlaqueResextObj.fromJson(
            json['res_ext_obj'] as Map<String, dynamic>,
          ),
    resId: json['res_id'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: json['res_name'] == null
        ? null
        : TitlePlaqueResName.fromJson(json['res_name'] as Map<String, dynamic>),
    url: (json['url'] ?? '') as String,
    width: json['width'] as num? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'effect_type': effectType,
    'height': height,
    'name': name,
    'preview_url': previewUrl,
    'res_ext_obj': resExtObj?.toJson(),
    'res_id': resId,
    'res_img_type': resImgType,
    'res_name': resName?.toJson(),
    'url': url,
    'width': width,
  };
}

class TitlePlaqueResextObj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  TitlePlaqueResextObj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory TitlePlaqueResextObj.fromJson(Map<String, dynamic> json) =>
      TitlePlaqueResextObj(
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

class TitlePlaqueResName {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  TitlePlaqueResName({
    required this.ar,
    required this.en,
    required this.zh,
    required this.zhTw,
  });

  factory TitlePlaqueResName.fromJson(Map<String, dynamic> json) =>
      TitlePlaqueResName(
        ar: (json['ar'] ?? '') as String,
        en: (json['en'] ?? '') as String,
        zh: (json['zh'] ?? '') as String,
        zhTw: (json['zh_tw'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {
    'ar': ar,
    'en': en,
    'zh': zh,
    'zh_tw': zhTw,
  };
}

class Vehicle {
  final num effectType;
  final String name;
  final String previewUrl;
  final VehicleResextObj? resExtObj;
  final num resId;
  final num resImgType;
  final StickyResName? resName;
  final String url;

  Vehicle({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    effectType: json['effect_type'] as num? ?? 0,
    name: (json['name'] ?? '') as String,
    previewUrl: (json['preview_url'] ?? '') as String,
    resExtObj: json['res_ext_obj'] == null
        ? null
        : VehicleResextObj.fromJson(
            json['res_ext_obj'] as Map<String, dynamic>,
          ),
    resId: json['res_id'] as num? ?? 0,
    resImgType: json['res_img_type'] as num? ?? 0,
    resName: json['res_name'] == null
        ? null
        : StickyResName.fromJson(json['res_name'] as Map<String, dynamic>),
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

class VehicleResextObj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  VehicleResextObj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory VehicleResextObj.fromJson(Map<String, dynamic> json) =>
      VehicleResextObj(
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

class StickyResName {
  final String ar;
  final String en;
  final String zh;

  StickyResName({required this.ar, required this.en, required this.zh});

  factory StickyResName.fromJson(Map<String, dynamic> json) => StickyResName(
    ar: (json['ar'] ?? '') as String,
    en: (json['en'] ?? '') as String,
    zh: (json['zh'] ?? '') as String,
  );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class WealthLevel {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  WealthLevel({
    required this.currentLevelMax,
    required this.currentLevelMin,
    required this.currentValue,
    required this.distanceNext,
    required this.level,
    required this.levelBackground,
    required this.levelIcon,
    required this.levelLabel,
    required this.uid,
  });

  factory WealthLevel.fromJson(Map<String, dynamic> json) => WealthLevel(
    currentLevelMax: json['current_level_max'] as num? ?? 0,
    currentLevelMin: json['current_level_min'] as num? ?? 0,
    currentValue: json['current_value'] as num? ?? 0,
    distanceNext: json['distance_next'] as num? ?? 0,
    level: json['level'] as num? ?? 0,
    levelBackground: (json['level_background'] ?? '') as String,
    levelIcon: (json['level_icon'] ?? '') as String,
    levelLabel: (json['level_label'] ?? '') as String,
    uid: json['uid'] as num? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'current_level_max': currentLevelMax,
    'current_level_min': currentLevelMin,
    'current_value': currentValue,
    'distance_next': distanceNext,
    'level': level,
    'level_background': levelBackground,
    'level_icon': levelIcon,
    'level_label': levelLabel,
    'uid': uid,
  };
}
