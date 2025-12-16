/// 充值来源枚举（用于埋点/来源标记）
/// - `value`：数值编号（与历史/服务端可能对齐）
/// - `path`：字符串路径（使用下划线写法，如 `message_im`）
enum RechargeFrom {
  messageIm('message_im'), // IM发消息余额不足（含文字/图片/表情/语音等）
  giftIm('gift_im'), // IM送礼余额不足
  videoIm('video_im'), // IM视频按钮发起视频余额不足
  videoImMsg('video_im_msg'), // IM通话消息发起视频余额不足（新增）
  privatePic('private_pic'), // 私密照片送礼余额不足（v2.5）
  videoHome('video_home'), // 首页发起视频余额不足
  videoProfile('video_profile'), // 个人主页发起视频余额不足
  videoCalling('video_calling'), // 视频通话中余额不足
  videoCallingGift('video_calling_gift'), // 视频通话中送礼余额不足
  costumeStore('costume_store'), // 装扮商店购买余额不足
  settingRecharge('setting_recharge'), // 设置-充值入口
  voiceRoom('voice_room'), // 语音房送礼
  homepagePopUp('homepage_pop_up'), // 首页弹窗充值
  videoRobotBefore('video_robot_before'), // 机器人视频接通前余额不足
  videoRobotAfter('video_robot_after'), // 机器人视频接通后引导充值
  giftPanel('gift_panel'), // 礼物面板充值
  dailyTaskActivities('daily_task_activities'), // 日常任务活动
  linkResponse('link_response'), // 链接引导（H5/官方号）
  speedMatch('speed_match'), // 用户速配余额不足（预留）
  callHistory('call_history'), // 通话记录发起视频余额不足
  intimacyList('intimacy_list'), // 亲密度列表发起视频余额不足
  callAnswer('call_answer'), // 接听通话余额不足
  videoCallingButton('video_calling_button'), // 通话中点击充值按钮
  signFree('sign_free'), // 未付费用户点击签到拉起充值
  freeVideo('free_video'), // 免费视频结束后余额不足拉起充值
  robotVideoHome('robot_video_home'), // 首页发起机器人视频余额不足（主动拨打）
  robotVideoProfile('robot_video_profile'), // 个人主页发起机器人视频余额不足（主动拨打）
  robotVideoIm('robot_video_im'), // IM 发起机器人视频余额不足（主动拨打）
  robotVideoIncoming('robot_video_incoming'), // 机器人来电免费次数用完（被动呼入）
  game('game'), // 游戏内手动充值
  gameInsufficient('game_insufficient'); // 游戏内余额不足提示充值

  final String path;
  const RechargeFrom(this.path);

  /// 根据字符串 path 解析
  static RechargeFrom? fromPath(String s) => RechargeFrom.values.firstWhere(
    (e) => e.path == s,
    orElse: () => RechargeFrom.homepagePopUp,
  );

  /// 仅支持字符串解析
  static RechargeFrom? fromJson(dynamic v) => v is String ? fromPath(v) : null;
}
