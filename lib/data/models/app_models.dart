/// 应用相关数据模型
class WsNodesResponseData {
  final List<String> singleIps;

  WsNodesResponseData({required this.singleIps});

  factory WsNodesResponseData.fromJson(Map<String, dynamic> json) =>
      WsNodesResponseData(
        singleIps: (json['single_ips'] as List<dynamic>? ?? [])
            .map((e) => (e ?? '').toString())
            .toList(),
      );

  Map<String, dynamic> toJson() => {'single_ips': singleIps};
}

/// 翻译接口返回的数据
class TranslateGetResponseData {
  /// 翻译结果列表，与请求文本顺序一一对应
  final List<String> translates;

  const TranslateGetResponseData({required this.translates});

  factory TranslateGetResponseData.fromJson(Map<String, dynamic> json) =>
      TranslateGetResponseData(
        translates: (json['translates'] as List<dynamic>? ?? [])
            .map((e) => (e ?? '').toString())
            .toList(),
      );

  Map<String, dynamic> toJson() => {'translates': translates};
}

/// 默认头像配置
class DefaultPortrait {
  /// 默认女性头像
  final String? femalePortrait;

  /// 默认男性头像
  final String? malePortrait;

  const DefaultPortrait({this.femalePortrait, this.malePortrait});

  factory DefaultPortrait.fromJson(Map<String, dynamic> json) =>
      DefaultPortrait(
        femalePortrait: json['female_portrait']?.toString(),
        malePortrait: json['male_portrait']?.toString(),
      );

  Map<String, dynamic> toJson() => {
    'female_portrait': femalePortrait,
    'male_portrait': malePortrait,
  };
}

/// 首充弹窗样式配置
class AppIndexPopConfig {
  /// 首页弹窗样式编号，0 表示样式 1，1 表示样式 2
  final int? popStyleSelect;

  const AppIndexPopConfig({this.popStyleSelect});

  factory AppIndexPopConfig.fromJson(Map<String, dynamic> json) =>
      AppIndexPopConfig(
        popStyleSelect: (json['pop_style_select'] as num?)?.toInt(),
      );

  Map<String, dynamic> toJson() => {'pop_style_select': popStyleSelect};
}

/// APP 配置数据
class AppConfigData {
  /// 是否为加白用户
  final bool? jiabai;

  /// 默认头像配置
  final DefaultPortrait? defaultPortrait;

  /// app图标
  final String? officialPortrait;

  /// Party 入口是否展示
  final bool? partyEnter;

  /// 是否展示创建 Party 的入口
  final bool? createPartyEntry;

  /// 是否开启 iOS 审核模式
  final bool? yeeBeautiful;

  /// CDN 资源开关
  final bool? cdnSwitch;

  /// 主播数据中心入口开关
  final bool? liveDataEntrySwitch;

  /// 公会入口开关
  final bool? guildEntrySwitch;

  /// 签到弹窗开关
  final bool? signInPopSwitch;

  /// 语音房主播公会入口
  final bool? voiceAnchorEntry;

  /// 社交主播公会入口
  final bool? socialAnchorEntry;

  /// 社交会长公会入口
  final bool? socialPresidentEntry;

  /// 默认打招呼提示语（多语言文案）
  final String? greetingTips;

  /// 机器人呼叫触发：APP 停留秒数
  final int? appStayDuration;

  /// 机器人呼叫触发：主页停留秒数
  final int? profileStayDuration;

  /// 视频速配触发：APP 停留秒数
  final int? videoSpeedPairAppStayDuration;

  /// 视频速配触发：主页停留秒数
  final int? videoSpeedPairProfileStayDuration;

  /// 视频速配可发送 IM 数量
  final int? videoSpeedPairSendImCount;

  /// 视频速配呼叫等待秒数
  final int? videoSpeedPairCallWaitTime;

  /// 挽留视频地址列表
  final List<String>? persuasionVideo;

  /// 首充弹窗样式配置
  final AppIndexPopConfig? indexPopConfig;

  /// 首充弹窗视频列表
  final List<String>? rechargeVideo;

  const AppConfigData({
    this.jiabai,
    this.defaultPortrait,
    this.officialPortrait,
    this.partyEnter,
    this.createPartyEntry,
    this.yeeBeautiful,
    this.cdnSwitch,
    this.liveDataEntrySwitch,
    this.guildEntrySwitch,
    this.signInPopSwitch,
    this.voiceAnchorEntry,
    this.socialAnchorEntry,
    this.socialPresidentEntry,
    this.greetingTips,
    this.appStayDuration,
    this.profileStayDuration,
    this.videoSpeedPairAppStayDuration,
    this.videoSpeedPairProfileStayDuration,
    this.videoSpeedPairSendImCount,
    this.videoSpeedPairCallWaitTime,
    this.persuasionVideo,
    this.indexPopConfig,
    this.rechargeVideo,
  });

  factory AppConfigData.fromJson(Map<String, dynamic> json) => AppConfigData(
    jiabai: json['jiabai'] as bool?,
    defaultPortrait: json['default_portrait'] == null
        ? null
        : DefaultPortrait.fromJson(
            json['default_portrait'] as Map<String, dynamic>,
          ),
    officialPortrait: json['official_portrait'] as String?,
    partyEnter: json['party_enter'] as bool?,
    createPartyEntry: json['create_party_entry'] as bool?,
    yeeBeautiful: json['yee_beautiful'] as bool?,
    cdnSwitch: json['cdn_switch'] as bool?,
    liveDataEntrySwitch: json['live_data_entry_switch'] as bool?,
    guildEntrySwitch: json['guild_entry_switch'] as bool?,
    signInPopSwitch: json['sign_in_pop_switch'] as bool?,
    voiceAnchorEntry: json['voice_anchor_entry'] as bool?,
    socialAnchorEntry: json['social_anchor_entry'] as bool?,
    socialPresidentEntry: json['social_president_entry'] as bool?,
    greetingTips: json['greeting_tips']?.toString(),
    appStayDuration: (json['app_stay_duration'] as num?)?.toInt(),
    profileStayDuration: (json['profile_stay_duration'] as num?)?.toInt(),
    videoSpeedPairAppStayDuration:
        (json['video_speed_pair_app_stay_duration'] as num?)?.toInt(),
    videoSpeedPairProfileStayDuration:
        (json['video_speed_pair_profile_stay_duration'] as num?)?.toInt(),
    videoSpeedPairSendImCount: (json['video_speed_pair_send_im_count'] as num?)
        ?.toInt(),
    videoSpeedPairCallWaitTime:
        (json['video_speed_pair_call_wait_time'] as num?)?.toInt(),
    persuasionVideo: (json['persuasion_video'] as List<dynamic>?)
        ?.map((e) => (e ?? '').toString())
        .toList(),
    indexPopConfig: json['index_pop_config'] == null
        ? null
        : AppIndexPopConfig.fromJson(
            json['index_pop_config'] as Map<String, dynamic>,
          ),
    rechargeVideo: (json['recharge_video'] as List<dynamic>?)
        ?.map((e) => (e ?? '').toString())
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'jiabai': jiabai,
    'default_portrait': defaultPortrait?.toJson(),
    'official_portrait': officialPortrait,
    'party_enter': partyEnter,
    'create_party_entry': createPartyEntry,
    'yee_beautiful': yeeBeautiful,
    'cdn_switch': cdnSwitch,
    'live_data_entry_switch': liveDataEntrySwitch,
    'guild_entry_switch': guildEntrySwitch,
    'sign_in_pop_switch': signInPopSwitch,
    'voice_anchor_entry': voiceAnchorEntry,
    'social_anchor_entry': socialAnchorEntry,
    'social_president_entry': socialPresidentEntry,
    'greeting_tips': greetingTips,
    'app_stay_duration': appStayDuration,
    'profile_stay_duration': profileStayDuration,
    'video_speed_pair_app_stay_duration': videoSpeedPairAppStayDuration,
    'video_speed_pair_profile_stay_duration': videoSpeedPairProfileStayDuration,
    'video_speed_pair_send_im_count': videoSpeedPairSendImCount,
    'video_speed_pair_call_wait_time': videoSpeedPairCallWaitTime,
    'persuasion_video': persuasionVideo,
    'index_pop_config': indexPopConfig?.toJson(),
    'recharge_video': rechargeVideo,
  };
}

/// Joy token 获取结果
class JoyTokenResponse {
  /// 业务 token
  final String ssToken;

  /// 过期时间戳，单位秒
  final int expireDate;

  const JoyTokenResponse({required this.ssToken, required this.expireDate});

  factory JoyTokenResponse.fromJson(Map<String, dynamic> json) =>
      JoyTokenResponse(
        ssToken: (json['ss_token'] ?? '') as String,
        expireDate: (json['expire_date'] as num? ?? 0).toInt(),
      );

  Map<String, dynamic> toJson() => {
    'ss_token': ssToken,
    'expire_date': expireDate,
  };
}

/// 签到信息返回数据
class SignInInfoResponseData {
  /// 按钮展示文案
  final String buttonText;

  /// 按钮类型：1 未充值用户、2 已充值待签到、3 已签到
  final int buttonType;

  /// 七天签到配置
  final List<SignInDay> signInDays;

  /// 今日是否已签到
  final bool signedToday;

  /// 今天是第几天（从 1 开始）
  final int today;

  /// 今日签到奖励详情
  final TodaySignInReward todaySignInReward;

  const SignInInfoResponseData({
    required this.buttonText,
    required this.buttonType,
    required this.signInDays,
    required this.signedToday,
    required this.today,
    required this.todaySignInReward,
  });

  factory SignInInfoResponseData.fromJson(Map<String, dynamic> json) =>
      SignInInfoResponseData(
        buttonText: (json['button_text'] ?? '') as String,
        buttonType: (json['button_type'] as num? ?? 0).toInt(),
        signInDays: (json['sign_in_days'] as List<dynamic>? ?? [])
            .map((e) => SignInDay.fromJson(e as Map<String, dynamic>))
            .toList(),
        signedToday: (json['signed_today'] ?? false) as bool,
        today: (json['today'] as num? ?? 0).toInt(),
        todaySignInReward: TodaySignInReward.fromJson(
          (json['today_sign_in_reward'] as Map<String, dynamic>? ?? const {}),
        ),
      );

  Map<String, dynamic> toJson() => {
    'button_text': buttonText,
    'button_type': buttonType,
    'sign_in_days': signInDays.map((e) => e.toJson()).toList(),
    'signed_today': signedToday,
    'today': today,
    'today_sign_in_reward': todaySignInReward.toJson(),
  };
}

/// 单日签到配置
class SignInDay {
  /// 奖励内容
  final List<SignInRewardConfig> configData;

  /// 第几天
  final int day;

  /// 奖励图标地址
  final String showIconPath;

  /// 当天是否已签到
  final bool signed;

  const SignInDay({
    required this.configData,
    required this.day,
    required this.showIconPath,
    required this.signed,
  });

  factory SignInDay.fromJson(Map<String, dynamic> json) => SignInDay(
    configData: (json['config_data'] as List<dynamic>? ?? [])
        .map((e) => SignInRewardConfig.fromJson(e as Map<String, dynamic>))
        .toList(),
    day: (json['day'] as num? ?? 0).toInt(),
    showIconPath: (json['show_icon_path'] ?? '') as String,
    signed: (json['signed'] ?? false) as bool,
  );

  Map<String, dynamic> toJson() => {
    'config_data': configData.map((e) => e.toJson()).toList(),
    'day': day,
    'show_icon_path': showIconPath,
    'signed': signed,
  };
}

/// 签到奖励配置
class SignInRewardConfig {
  /// 奖励数量
  final num numValue;

  /// 奖励类型：1 金币、2 金豆、3 免费卡
  final int rewardType;

  const SignInRewardConfig({required this.numValue, required this.rewardType});

  factory SignInRewardConfig.fromJson(Map<String, dynamic> json) =>
      SignInRewardConfig(
        numValue: json['num'] as num? ?? 0,
        rewardType: (json['reward_type'] as num? ?? 0).toInt(),
      );

  Map<String, dynamic> toJson() => {'num': numValue, 'reward_type': rewardType};
}

/// 高亮文本片段
class HighLight {
  /// 文案内容
  final String? word;

  /// 颜色值
  final String? color;

  const HighLight({this.word, this.color});

  factory HighLight.fromJson(Map<String, dynamic> json) => HighLight(
    word: json['word']?.toString(),
    color: json['color']?.toString(),
  );

  Map<String, dynamic> toJson() => {'word': word, 'color': color};
}

/// 今日签到奖励信息
class TodaySignInReward {
  /// 文案高亮信息
  final List<HighLight> highLights;

  /// 是否展示动效
  final bool isDynamic;

  /// 展示文案
  final String showContent;

  /// 奖励图片
  final String showPicPath;

  const TodaySignInReward({
    required this.highLights,
    required this.isDynamic,
    required this.showContent,
    required this.showPicPath,
  });

  factory TodaySignInReward.fromJson(Map<String, dynamic> json) =>
      TodaySignInReward(
        highLights: (json['high_lights'] as List<dynamic>? ?? [])
            .map((e) => HighLight.fromJson(e as Map<String, dynamic>))
            .toList(),
        isDynamic: (json['is_dynamic'] ?? false) as bool,
        showContent: (json['show_content'] ?? '') as String,
        showPicPath: (json['show_pic_path'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {
    'high_lights': highLights.map((e) => e.toJson()).toList(),
    'is_dynamic': isDynamic,
    'show_content': showContent,
    'show_pic_path': showPicPath,
  };
}

/// 签到完成返回数据
class SignInCompleteResponseData {
  /// 文案高亮信息
  final List<HighLight> highLights;

  /// 是否展示动效
  final bool isDynamic;

  /// 展示文案
  final String showContent;

  /// 安卓端展示文案
  final String showContentAndroid;

  /// 奖励图片
  final String showPicPath;

  const SignInCompleteResponseData({
    required this.highLights,
    required this.isDynamic,
    required this.showContent,
    required this.showContentAndroid,
    required this.showPicPath,
  });

  factory SignInCompleteResponseData.fromJson(Map<String, dynamic> json) =>
      SignInCompleteResponseData(
        highLights: (json['high_lights'] as List<dynamic>? ?? [])
            .map((e) => HighLight.fromJson(e as Map<String, dynamic>))
            .toList(),
        isDynamic: (json['is_dynamic'] ?? false) as bool,
        showContent: (json['show_content'] ?? '') as String,
        showContentAndroid: (json['show_content_android'] ?? '') as String,
        showPicPath: (json['show_pic_path'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {
    'high_lights': highLights.map((e) => e.toJson()).toList(),
    'is_dynamic': isDynamic,
    'show_content': showContent,
    'show_content_android': showContentAndroid,
    'show_pic_path': showPicPath,
  };
}

/// 签到推送通知返回数据（无结构化字段，仅保留原始数据）
class SignInNotifyResponseData {
  final Map<String, dynamic> raw;

  const SignInNotifyResponseData({this.raw = const {}});

  factory SignInNotifyResponseData.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return SignInNotifyResponseData(raw: json);
    }
    return const SignInNotifyResponseData();
  }

  Map<String, dynamic> toJson() => raw;
}

/// 心跳返回数据（服务端暂无明确字段，仅保留原始响应）
class HeartbeatResponseData {
  final Map<String, dynamic> raw;

  const HeartbeatResponseData({this.raw = const {}});

  factory HeartbeatResponseData.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return HeartbeatResponseData(raw: json);
    }
    return const HeartbeatResponseData();
  }

  Map<String, dynamic> toJson() => raw;
}
