/// 视频类型枚举
enum VideoType {
  /// 免费
  free('1'),

  /// 付费
  paid('2'),
  ;

  const VideoType(this.value);

  final String value;
}

/// 埋点事件 ID 常量
/// 与 H5 端 @inkefe/ik-tracking 保持一致
class TrackingEvents {
  TrackingEvents._();

  // ==================== 首页相关 ====================

  /// 首页推荐曝光
  static const String homeRecommendShow = 'iparty_home_page_show';

  /// 首页推荐点击
  static const String homeRecommendClick = 'iparty_home_page_click';

  /// 首页刷新
  static const String homePageRefresh = 'iparty_home_page_refresh';

  /// 首页开始请求
  static const String homeRenderBegin = 'iparty_home_render_begin';

  /// 首页完全渲染成功
  static const String homeRenderSuccess = 'iparty_home_render_success';

  // ==================== 弹窗相关 ====================

  /// 首页弹窗曝光
  static const String homePopupShow = 'iparty_popup_home_page_show';

  /// 首页弹窗点击
  static const String homePopupClick = 'iparty_popup_home_page_click';

  // ==================== 个人主页相关 ====================

  /// 个人主页曝光
  static const String personalPageShow = 'iparty_personal_page_show';

  /// 个人主页点击
  static const String personalPageClick = 'iparty_personal_page_click';

  /// 主播个人页停留时长
  static const String anchorProfileStay = 'iparty_anchor_profile_stay';

  // ==================== 通话相关 ====================

  /// 视频拨打页面曝光
  static const String callPageShow = 'iparty_call_page_show';

  /// 视频接听页面曝光
  static const String receiverPageShow = 'iparty_receiver_page_show';

  // ==================== 充值相关 ====================

  /// 充值页面曝光
  static const String rechargePageShow = 'iparty_recharge_page_show';

  /// 充值档位点击
  static const String rechargePageClick = 'iparty_recharge_page_click';

  /// 充值挽回弹窗曝光
  static const String rechargePopupShow = 'iparty_recharge_popup_show';

  /// 充值按钮和挽回弹窗按钮点击
  static const String rechargeBtnPopupClick = 'iparty_recharge_btn_popup_click';

  /// 充值结果
  static const String rechargeResult = 'iparty_recharge_result';

  // ==================== 首充相关 ====================

  /// 首充入口曝光
  static const String firstRechargeEnterShow = 'iparty_first_recharge_enter_show';

  /// 首充入口点击
  static const String firstRechargeEnterClick = 'iparty_first_recharge_enter_click';

  /// 首充弹窗曝光
  static const String firstRechargePageShow = 'iparty_first_recharge_page_show';

  /// 首充弹窗点击
  static const String firstRechargePageClick = 'iparty_first_recharge_page_click';

  /// 首充结果
  static const String firstRechargePageResult = 'iparty_first_recharge_page_result';

  // ==================== 消息相关 ====================

  /// 发送快捷语
  static const String sendQuickMessage = 'iparty_send_quick_message';

  /// IM 图片消息显示错误
  static const String imImageShowError = 'iparty_im_image_show_error';

  /// 打开消息提醒弹窗曝光
  static const String msgPopupShow = 'iparty_msg_popup_show';

  /// 打开消息提醒弹窗点击
  static const String msgPopupClick = 'iparty_msg_popup_click';

  // ==================== 签到相关 ====================

  /// 签到入口曝光
  static const String signinEntranceShow = 'iparty_signin_entrance_show';

  /// 签到入口点击
  static const String signinEntranceClick = 'iparty_signin_entrance_click';

  /// 签到页面曝光
  static const String signinPageShow = 'iparty_signin_page_show';

  /// 签到页面点击
  static const String signinPageClick = 'iparty_signin_page_click';

  /// 签到成功
  static const String signinSuccess = 'iparty_signin_success';

  // ==================== 应用生命周期 ====================

  /// 用户切换到前台
  static const String appForeground = 'iparty_app_foreground';

  /// 用户切换到后台
  static const String appBackground = 'iparty_app_background';

  // ==================== 心跳 ====================

  /// 心跳
  static const String heartbeat = 'nvwa_activate';

  // ==================== 游戏相关 ====================

  /// 游戏资源曝光
  static const String gameResourceShow = 'iparty_game_resource_show';

  /// 游戏资源点击
  static const String gameResourceClick = 'iparty_game_resource_click';

  // ==================== 导量相关 ====================

  /// 导量弹窗曝光
  static const String exportTrafficPopupShow = 'iparty_export_traffic_popup_show';

  /// 导量弹窗按钮点击
  static const String exportTrafficPopupButtonClick = 'iparty_export_traffic_popup_button_click';

  // ==================== 推送相关 ====================

  /// Push 点击
  static const String pushTaskClick = 'iparty_push_task_click';

  // ==================== 机器人相关 ====================

  /// 机器人视频完播
  static const String robotVideoEnd = 'iparty_robot_video_end';
}
