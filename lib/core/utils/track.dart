import '../../constants/tracking_events.dart';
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

  /// 首页曝光
  static void homePageShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.homePageShow, params);
  }

  /// 首页推荐点击
  static void homePageClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.homePageClick, params);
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
  static void personalPageShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.personalPageShow, params);
  }

  /// 个人主页点击
  static void personalPageClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.personalPageClick, params);
  }

  /// 主播个人页停留时长
  /// [anchorUid] 主播 ID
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
  static void callPageShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.callPageShow, params);
  }

  /// 视频接听页面曝光
  static void receiverPageShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.receiverPageShow, params);
  }

  // ==================== 充值相关 ====================

  /// 充值页面曝光
  static void rechargePageShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.rechargePageShow, params);
  }

  /// 充值档位点击
  static void rechargePageClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.rechargePageClick, params);
  }

  /// 充值挽回弹窗曝光
  static void rechargePopupShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.rechargePopupShow, params);
  }

  /// 充值按钮和挽回弹窗按钮点击
  static void rechargeBtnPopupClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.rechargeBtnPopupClick, params);
  }

  /// 充值结果
  static void rechargeResult([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.rechargeResult, params);
  }

  // ==================== 首充相关 ====================

  /// 首充入口曝光
  static void firstRechargeEnterShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.firstRechargeEnterShow, params);
  }

  /// 首充入口点击
  static void firstRechargeEnterClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.firstRechargeEnterClick, params);
  }

  /// 首充弹窗曝光
  static void firstRechargePageShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.firstRechargePageShow, params);
  }

  /// 首充弹窗点击
  static void firstRechargePageClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.firstRechargePageClick, params);
  }

  /// 首充结果
  static void firstRechargePageResult([Map<String, dynamic>? params]) {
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
  static void msgPopupShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.msgPopupShow, params);
  }

  /// 打开消息提醒弹窗点击
  static void msgPopupClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.msgPopupClick, params);
  }

  // ==================== 签到相关 ====================

  /// 签到入口曝光
  /// [entranceType] 签到入口类型（1: 首页，2: IM 页，3: 用户个人页）
  static void signinEntranceShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.signinEntranceShow, params);
  }

  /// 签到入口点击
  static void signinEntranceClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.signinEntranceClick, params);
  }

  /// 签到页面曝光
  static void signinPageShow([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.signinPageShow, params);
  }

  /// 签到页面点击
  static void signinPageClick([Map<String, dynamic>? params]) {
    TrackingService.to.report(TrackingEvents.signinPageClick, params);
  }

  /// 签到成功
  static void signinSuccess([Map<String, dynamic>? params]) {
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
