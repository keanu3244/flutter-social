import '../../constants/tracking_events.dart';
import '../../data/models/link_models.dart' show CallFrom;
import '../../services/tracking_service.dart';
import '../../services/user_service.dart';

/// 全局埋点管理器单例（为保持向后兼容，但内部使用 TrackingService）
final trackingManager = _TrackingManager();

/// 埋点管理器（兼容层，实际调用 TrackingService）
class _TrackingManager {
  /// 初始化埋点服务
  void init() {
    initTrackingServices();
  }

  /// 获取默认埋点实例
  TrackingService get tracking => TrackingService.to;

  /// 获取心跳埋点实例
  TrackingService get basicTracking => TrackingService.basic;
}

/// 埋点工具类
/// 封装业务埋点方法，与 H5 端 track.ts 保持一致
class Track {
  Track._();

  // ==================== 首页相关 ====================

  /// 首页推荐曝光
  /// [uid] 主播 UID
  /// [pos] 曝光位置（行号）
  /// [area] 语区
  /// [options] 地区列表名称（All/Asian/English）
  /// [videoType] 视频类型
  static void homeRecommendShow({
    required int uid,
    required String pos,
    required int area,
    required String options,
    required VideoType videoType,
  }) {
    final params = <String, dynamic>{
      'uid': uid,
      'pos': pos,
      'area': area,
      'options': options,
      'video_type': videoType.value,
    };
    TrackingService.to.report(TrackingEvents.homeRecommendShow, params);
  }

  /// 首页推荐点击
  /// [toUid] 目标用户 UID
  /// [options] 地区列表名称
  /// [callFrom] 呼叫来源
  /// [videoType] 视频类型
  /// [pos] 点击位置索引
  static void homeRecommendClick({
    required int toUid,
    required String options,
    required CallFrom callFrom,
    required VideoType videoType,
    required String pos,
  }) {
    final params = <String, dynamic>{
      'to_uid': toUid,
      'options': options,
      'call_from': callFrom.code,
      'video_type': videoType.value,
      'pos': pos,
    };
    TrackingService.to.report(TrackingEvents.homeRecommendClick, params);
  }

  /// 首页刷新
  /// [area] 刷新区域
  static void homePageRefresh({int? area}) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'refresh_time': DateTime.now().millisecondsSinceEpoch,
      if (area != null) 'area': area,
    };
    TrackingService.to.report(TrackingEvents.homePageRefresh, params);
  }

  /// 首页开始请求
  static void homeRenderBegin([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.homeRenderBegin, params);
  }

  /// 首页完全渲染成功
  static void homeRenderSuccess([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.homeRenderSuccess, params);
  }

  // ==================== 弹窗相关 ====================

  /// 首页弹窗曝光
  static void homePopupShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.homePopupShow, params);
  }

  /// 首页弹窗点击
  static void homePopupClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.homePopupClick, params);
  }

  // ==================== 个人主页相关 ====================

  /// 个人主页曝光
  /// [uid] 当前用户 UID
  /// [toUid] 目标主播 UID
  /// [from] 来源页面（IFrom 枚举值）
  /// [anchorTab] 主播标签
  /// [videoType] 视频类型
  static void personalPageShow({
    required int toUid,
    required int from,
    required dynamic anchorTab,
    required VideoType videoType,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'to_uid': toUid,
      'from': from,
      'anchor_tab': anchorTab,
      'video_type': videoType.value,
    };
    TrackingService.to.report(TrackingEvents.personalPageShow, params);
  }

  /// 个人主页点击
  /// [toUid] 目标主播 UID
  /// [from] 来源页面
  /// [entrance] 操作类型（1=发消息，2=视频聊天，3=关注，4=退出）
  /// [anchorTab] 主播标签
  /// [videoType] 视频类型
  static void personalPageClick({
    required int toUid,
    required String from,
    required int entrance,
    required dynamic anchorTab,
    required VideoType videoType,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'to_uid': toUid,
      'from': from,
      'entrance': entrance,
      'anchor_tab': anchorTab,
      'video_type': videoType.value,
    };
    TrackingService.to.report(TrackingEvents.personalPageClick, params);
  }

  /// 主播个人页停留时长
  /// [anchorUid] 主播 UID
  /// [enterTime] 进入个人页时间戳（秒级）
  /// [exitTime] 离开个人页时间戳（秒级）
  /// [stayDuration] 停留时长（秒）
  /// [from] 来源位置
  static void anchorProfileStay({
    required int anchorUid,
    required int enterTime,
    required int exitTime,
    required int stayDuration,
    required String from,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'anchor_uid': anchorUid,
      'enter_time': enterTime,
      'exit_time': exitTime,
      'stay_duration': stayDuration,
      'from': from,
    };
    TrackingService.to.report(TrackingEvents.anchorProfileStay, params);
  }

  // ==================== 通话相关 ====================

  /// 视频拨打页面曝光
  /// [peerId] 对方 UID
  /// [liveId] 直播间 ID
  static void callPageShow({
    required int peerId,
    required String liveId,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'peer_id': peerId,
      'live_id': liveId,
      'create_time': DateTime.now().millisecondsSinceEpoch ~/ 1000,
    };
    TrackingService.to.report(TrackingEvents.callPageShow, params);
  }

  /// 视频接听页面曝光
  /// [peerId] 对方 UID
  /// [liveId] 直播间 ID
  static void receiverPageShow({
    required int peerId,
    required String liveId,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'peer_id': peerId,
      'live_id': liveId,
      'create_time': DateTime.now().millisecondsSinceEpoch ~/ 1000,
    };
    TrackingService.to.report(TrackingEvents.receiverPageShow, params);
  }

  // ==================== 充值相关 ====================

  /// 充值页面曝光
  /// [from] 来源
  /// [pageId] 页面唯一标识
  /// [robotUrl] 机器人视频 URL（可选）
  static void rechargePageShow({
    required String from,
    required String pageId,
    String? robotUrl,
  }) {
    final params = <String, dynamic>{
      'from': from,
      'page_id': pageId,
      if (robotUrl != null) 'robot_url': robotUrl,
    };
    TrackingService.to.report(TrackingEvents.rechargePageShow, params);
  }

  /// 充值档位点击
  /// [from] 来源
  /// [pageId] 页面唯一标识
  /// [chargeId] 充值档位 ID
  /// [robotUrl] 机器人视频 URL（可选）
  static void rechargePageClick({
    required String from,
    required String pageId,
    required String chargeId,
    String? robotUrl,
  }) {
    final params = <String, dynamic>{
      'from': from,
      'page_id': pageId,
      'charge_id': chargeId,
      if (robotUrl != null) 'robot_url': robotUrl,
    };
    TrackingService.to.report(TrackingEvents.rechargePageClick, params);
  }

  /// 充值挽回弹窗曝光
  /// [from] 来源
  /// [pageId] 页面唯一标识
  /// [robotUrl] 机器人视频 URL（可选）
  static void rechargePopupShow({
    required String from,
    required String pageId,
    String? robotUrl,
  }) {
    final params = <String, dynamic>{
      'from': from,
      'page_id': pageId,
      if (robotUrl != null) 'robot_url': robotUrl,
    };
    TrackingService.to.report(TrackingEvents.rechargePopupShow, params);
  }

  /// 充值按钮和挽回弹窗按钮点击
  /// [from] 来源
  /// [pageId] 页面唯一标识
  /// [chargeId] 充值档位 ID
  /// [manner] 支付方式 ID
  /// [btnType] 按钮类型
  /// [robotUrl] 机器人视频 URL（可选）
  /// [videoUrl] 挽回视频 URL（可选）
  static void rechargeBtnPopupClick({
    required String from,
    required String pageId,
    required String chargeId,
    required String manner,
    required String btnType,
    String? robotUrl,
    String? videoUrl,
  }) {
    final params = <String, dynamic>{
      'from': from,
      'page_id': pageId,
      'charge_id': chargeId,
      'manner': manner,
      'btn_type': btnType,
      if (robotUrl != null) 'robot_url': robotUrl,
      if (videoUrl != null) 'video_url': videoUrl,
    };
    TrackingService.to.report(TrackingEvents.rechargeBtnPopupClick, params);
  }

  /// 充值结果
  /// [from] 来源
  /// [pageId] 页面唯一标识
  /// [orderId] 订单 ID
  /// [chargeId] 充值档位 ID
  /// [manner] 支付方式 ID
  /// [btnType] 按钮类型
  /// [result] 支付结果
  /// [robotUrl] 机器人视频 URL（可选）
  /// [videoUrl] 挽回视频 URL（可选）
  /// [step] 支付步骤信息（可选）
  static void rechargeResult({
    required String from,
    required String pageId,
    required String orderId,
    required String chargeId,
    required String manner,
    required String btnType,
    required dynamic result,
    String? robotUrl,
    String? videoUrl,
    Map<String, dynamic>? step,
  }) {
    final params = <String, dynamic>{
      'from': from,
      'page_id': pageId,
      'order_id': orderId,
      'charge_id': chargeId,
      'manner': manner,
      'btn_type': btnType,
      'result': result,
      if (robotUrl != null) 'robot_url': robotUrl,
      if (videoUrl != null) 'video_url': videoUrl,
      if (step != null) 'step': step,
    };
    TrackingService.to.report(TrackingEvents.rechargeResult, params);
  }

  // ==================== 首充相关 ====================

  /// 首充入口曝光
  /// [fromType] 来源类型
  static void firstRechargeEnterShow({
    required int fromType,
  }) {
    final params = <String, dynamic>{
      'from_type': fromType,
    };
    TrackingService.to.report(TrackingEvents.firstRechargeEnterShow, params);
  }

  /// 首充入口点击
  /// [fromType] 来源类型
  static void firstRechargeEnterClick({
    required int fromType,
  }) {
    final params = <String, dynamic>{
      'from_type': fromType,
    };
    TrackingService.to.report(TrackingEvents.firstRechargeEnterClick, params);
  }

  /// 首充弹窗曝光
  /// [fromType] 来源类型
  /// [pageId] 页面唯一标识
  /// [robotUrl] 机器人视频 URL（fromType=2 时）
  /// [from] 来源（fromType=2 时）
  static void firstRechargePageShow({
    required int fromType,
    required String pageId,
    String? robotUrl,
    String? from,
  }) {
    final params = <String, dynamic>{
      'from_type': fromType,
      'page_id': pageId,
      if (robotUrl != null) 'robot_url': robotUrl,
      if (from != null) 'from': from,
    };
    TrackingService.to.report(TrackingEvents.firstRechargePageShow, params);
  }

  /// 首充弹窗点击
  /// [fromType] 来源类型
  /// [pageId] 页面唯一标识
  /// [manner] 支付方式 ID
  /// [chargeId] 充值档位 ID
  /// [orderId] 订单 ID（可选）
  /// [robotUrl] 机器人视频 URL（fromType=2 时）
  /// [from] 来源（fromType=2 时）
  static void firstRechargePageClick({
    required int fromType,
    required String pageId,
    required String manner,
    required String chargeId,
    String? orderId,
    String? robotUrl,
    String? from,
  }) {
    final params = <String, dynamic>{
      'from_type': fromType,
      'page_id': pageId,
      'manner': manner,
      'charge_id': chargeId,
      if (orderId != null) 'order_id': orderId,
      if (robotUrl != null) 'robot_url': robotUrl,
      if (from != null) 'from': from,
    };
    TrackingService.to.report(TrackingEvents.firstRechargePageClick, params);
  }

  /// 首充结果
  /// [fromType] 来源类型
  /// [pageId] 页面唯一标识
  /// [manner] 支付方式 ID
  /// [chargeId] 充值档位 ID
  /// [orderId] 订单 ID
  /// [result] 结果：1=成功，2=失败，3=用户取消，4=待支付中
  /// [robotUrl] 机器人视频 URL（fromType=2 时）
  /// [from] 来源（fromType=2 时）
  static void firstRechargePageResult({
    required int fromType,
    required String pageId,
    required String manner,
    required String chargeId,
    required String orderId,
    required int result,
    String? robotUrl,
    String? from,
  }) {
    final params = <String, dynamic>{
      'from_type': fromType,
      'page_id': pageId,
      'manner': manner,
      'charge_id': chargeId,
      'order_id': orderId,
      'result': result,
      if (robotUrl != null) 'robot_url': robotUrl,
      if (from != null) 'from': from,
    };
    TrackingService.to.report(TrackingEvents.firstRechargePageResult, params);
  }

  // ==================== 消息相关 ====================

  /// 发送快捷语
  /// [peerId] 对端 ID
  /// [sendType] 发送用户类型（1: 用户，2: 主播）
  /// [message] 发送内容
  /// [pageType] 页面类型（1: 私聊页，2: 视频页）
  static void sendQuickMessage({
    required int peerId,
    required String sendType,
    required String message,
    required String pageType,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'peer_id': peerId,
      'send_type': sendType,
      'message': message,
      'page_type': pageType,
      'create_time': DateTime.now().millisecondsSinceEpoch,
    };
    TrackingService.to.report(TrackingEvents.sendQuickMessage, params);
  }

  /// IM 图片消息显示错误
  static void imImageShowError([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.imImageShowError, params);
  }

  /// 打开消息提醒弹窗曝光
  /// [from] 来源：1=签到弹窗，2=通知弹窗
  static void msgPopupShow({
    required int from,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'show_time': DateTime.now().millisecondsSinceEpoch,
      'from': from,
    };
    TrackingService.to.report(TrackingEvents.msgPopupShow, params);
  }

  /// 打开消息提醒弹窗点击
  /// [from] 来源：1=签到弹窗，2=通知弹窗
  static void msgPopupClick({
    required int from,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'click_time': DateTime.now().millisecondsSinceEpoch,
      'from': from,
    };
    TrackingService.to.report(TrackingEvents.msgPopupClick, params);
  }

  // ==================== 签到相关 ====================

  /// 签到入口曝光
  /// [entranceType] 签到入口类型（1: 首页，2: IM 页，3: 用户个人页）
  static void signinEntranceShow({
    required int entranceType,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'show_time': DateTime.now().millisecondsSinceEpoch,
      'entrance_type': entranceType,
    };
    TrackingService.to.report(TrackingEvents.signinEntranceShow, params);
  }

  /// 签到入口点击
  /// [entranceType] 签到入口类型（1: 首页，2: IM 页，3: 用户个人页）
  static void signinEntranceClick({
    required int entranceType,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'click_time': DateTime.now().millisecondsSinceEpoch,
      'entrance_type': entranceType,
    };
    TrackingService.to.report(TrackingEvents.signinEntranceClick, params);
  }

  /// 签到页面曝光
  /// [userType] 用户类型
  /// [buttonType] 按钮类型
  /// [entranceType] 入口类型
  /// [signDays] 签到天数
  /// [rewardInfo] 奖励信息
  /// [msgStatus] 消息状态
  static void signinPageShow({
    required int userType,
    required int buttonType,
    required int entranceType,
    required int signDays,
    required Map<String, dynamic> rewardInfo,
    required dynamic msgStatus,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'show_time': DateTime.now().millisecondsSinceEpoch,
      'user_type': userType,
      'button_type': buttonType,
      'entrance_type': entranceType,
      'sign_days': signDays,
      'reward_info': rewardInfo,
      'msg_status': msgStatus,
    };
    TrackingService.to.report(TrackingEvents.signinPageShow, params);
  }

  /// 签到页面点击
  /// [userType] 用户类型
  /// [buttonType] 按钮类型
  /// [entranceType] 入口类型
  /// [signDays] 签到天数
  /// [rewardInfo] 奖励信息
  /// [msgStatus] 消息状态
  static void signinPageClick({
    required int userType,
    required int buttonType,
    required int entranceType,
    required int signDays,
    required Map<String, dynamic> rewardInfo,
    required dynamic msgStatus,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'click_time': DateTime.now().millisecondsSinceEpoch,
      'user_type': userType,
      'button_type': buttonType,
      'entrance_type': entranceType,
      'sign_days': signDays,
      'reward_info': rewardInfo,
      'msg_status': msgStatus,
    };
    TrackingService.to.report(TrackingEvents.signinPageClick, params);
  }

  /// 签到成功
  /// [entranceType] 入口类型
  /// [signDays] 签到天数
  /// [rewardInfo] 奖励信息
  static void signinSuccess({
    required int entranceType,
    required int signDays,
    required Map<String, dynamic> rewardInfo,
  }) {
    final params = <String, dynamic>{
      'uid': UserService.to.uid ?? 0,
      'sign_time': DateTime.now().millisecondsSinceEpoch,
      'entrance_type': entranceType,
      'sign_days': signDays,
      'reward_info': rewardInfo,
    };
    TrackingService.to.report(TrackingEvents.signinSuccess, params);
  }

  // ==================== 应用生命周期 ====================

  /// 用户切换到前台
  static void appForeground([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.appForeground, params);
  }

  /// 用户切换到后台
  static void appBackground([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.appBackground, params);
  }

  // ==================== 心跳 ====================

  /// 心跳（使用 basic 类型的埋点实例）
  static void heartbeat([Map<String, dynamic>? params]) {
    TrackingService.basic.report(TrackingEvents.heartbeat, params);
  }

  // ==================== 游戏相关 ====================

  /// 游戏资源曝光
  static void gameResourceShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.gameResourceShow, params);
  }

  /// 游戏资源点击
  static void gameResourceClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.gameResourceClick, params);
  }

  // ==================== 导量相关 ====================

  /// 导量弹窗曝光
  static void exportTrafficPopupShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.exportTrafficPopupShow, params);
  }

  /// 导量弹窗按钮点击
  static void exportTrafficPopupButtonClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.exportTrafficPopupButtonClick, params);
  }

  // ==================== 推送相关 ====================

  /// Push 点击
  static void pushTaskClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.pushTaskClick, params);
  }

  // ==================== 机器人相关 ====================

  /// 机器人视频完播
  static void robotVideoEnd([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.robotVideoEnd, params);
  }

  // ==================== 通用方法 ====================

  /// 通用埋点上报（用于自定义事件）
  static void report(String eventId, [Map<String, dynamic>? params]) {
    TrackingService.to.report(eventId, params);
  }

  /// 通用心跳类埋点上报
  static void reportBasic(String eventId, [Map<String, dynamic>? params]) {
    TrackingService.basic.report(eventId, params);
  }
}
