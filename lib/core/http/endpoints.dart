/// API endpoints centralized for easier maintenance.
class UserEndpoints {
  static const String singleLogin = '/api/user/account/single_login';
  static const String getUserInfo = '/api/user/info/get';
  static const String userInfoSearch = '/api/user/info/search';
  static const String userInfoStatus = '/api/user/info/status';
  static const String phoneCode = '/api/user/account/phone_code';
  static const String phoneLogin = '/api/user/account/phone_login';
}

class ImEndpoints {
  static const String contactFetch = '/api/v1/im/contact/fetch';
  static const String unreadTotal = '/api/v1/im/contact/unread/total';
  static const String contactDelete = '/api/v1/im/contact/del';
  static const String contactDeleteAll = '/api/v1/im/contact/all/del';
  static const String contactTop = '/api/v1/im/contact/top';
  static const String unreadClear = '/api/v1/im/contact/unread/clear';
  static const String messageFetch = '/api/v1/im/message/fetch';
  static const String unreadAllClear = '/api/v1/im/contact/unread/all/clear';
  static const String contactClearMessage = '/api/v1/im/contact/clear';
  static const String peerMessageSend = '/api/v1/im/message/peer/send';
  static const String contactPeerQuery = '/api/v1/im/contact/peer/query';
  static const String peer1v1MessageSend = '/api/v1/im/message/peer/1v1/send';
  static const String peerReadReceipt = '/api/v1/im/message/peer/read_receipt';
  static const String videoMessageSend = '/api/v1/im/message/peer/im/message/send';
  static const String quickMessageQuery = '/api/v1/quick_message/query';
}

class AppEndpoints {
  static const String translate = '/api/v1/app/translate/get';
  static const String heartbeat = '/api/daily/keepalive';
  static const String appConfig = '/api/app/config';
  static const String userBehaviorReport = '/api/recommend/video_speed_pair/upload_action';
  static const String activityConfig = '/api/app/active/activity_conf/get';
  static const String joyToken = '/api/v1/joy/get_token';
  static const String signInInfo = '/api/signin/v1/info';
  static const String signInNotify = '/api/signin/v1/notify';
  static const String signInComplete = '/api/signin/v1/complete';
  static const String wsNodes = '/api/ws-nodes';
  static const String loginConfig = '/api/app/v2/config/login';
}

class ClientEndpoints {
  static const String uploadLog = '/api/v1/client/kfk/uploadLog';
  static const String log = '/api/v1/client/log';
}

class PushEndpoints {
  static const String register = '/api/push/register';
}

class AlbumEndpoints {
  static const String getAlbum = '/api/album/get';
}

class AnchorEndpoints {
  static const String recommendList = '/api/v1/recommend/index/list';
  static const String sendGreet = '/api/accompany_reply/send_greeting';
  static const String greetList = '/api/accompany_reply/list';
  static const String blockUser = '/api/relation/v1/user_set_black';
  static const String checkBlock = '/api/relation/v1/check_black_target';
  static const String freeAnchorList = '/api/v1/free_video/anchor';
}

class FinanceEndpoints {
  /// 余额查询（GET）
  /// 要求参数：uid, sid（拦截器已自动附加）
  static const String swapBalance = '/api/v1/finance/swap/balance';
}

class GiftEndpoints {
  static const String listGiftWall = '/api/gift/v1/list-gift-wall';
  static const String payGiftOrder = '/api/order/v1/pay-gift-order';
  static const String listGiftResource = '/api/gift/v1/list-gift-resource';
}

class LinkEndpoints {
  static const String call = '/api/luvcall/v1/link/call';
  static const String cancelCall = '/api/luvcall/v1/link/cancel';
  static const String answer = '/api/luvcall/v1/link/answer';
  static const String hangup = '/api/luvcall/v1/link/hang-up';
  static const String zegoToken = '/api/link/v1/zego-token';
  static const String heartbeat = '/api/link/v1/heartbeat';
  static const String peerVideo = '/api/link/v1/peer-video';
  static const String fixVideo = '/api/link/v1/fix_video';
  static const String callSession = '/api/link/v1/call-session';
  static const String callRecord = '/api/link/v1/index/call_record';
}

class IntimateEndpoints {
  /// 亲密联系人列表
  static const String list = '/api/v1/intimate/list';
}

class RecommendEndpoints {
  static const String indexTag = '/api/v1/recommend/index/tag';
}

class PayEndpoints {
  static const String mannerList = '/api/finance/pay/manner_list';
  static const String products = '/api/finance/pay/products';
  static const String createOrder = '/api/finance/pay/create';
  static const String orderStatus = '/api/finance/pay/order_status';
  static const String globalFirstProducts = '/api/finance/pay/global_first/products';
  static const String appleClientNotice = '/api/finance/pay/apple/client_notice';
  static const String gpClientNotice = '/api/gp/pay/client_notify';
}

/// 在线状态相关接口
class OnlineStatusEndpoints {
  /// 获取在线状态
  static const String refresh = '/api/v1/online_status/refresh';
}

class SelfCenterEndpoints {
  static const String addAlbum = '/api/album/add';
  static const String deleteAlbum = '/api/album/del';
  static const String updateUserInfo = '/api/user/info/update';
}
