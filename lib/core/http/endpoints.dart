/// API endpoints centralized for easier maintenance.
class UserEndpoints {
  static const String singleLogin = '/api/user/account/single_login';
  static const String getUserInfo = '/api/user/info/get';
  static const String userInfoSearch = '/api/user/info/search';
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
  static const String videoMessageSend =
      '/api/v1/im/message/peer/im/message/send';
  static const String quickMessageQuery = '/api/v1/quick_message/query';
}

class AppEndpoints {
  static const String activityConfig = '/api/app/active/activity_conf/get';
  static const String wsNodes = '/api/ws-nodes';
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
}

class FinanceEndpoints {
  /// 余额查询（GET）
  /// 要求参数：uid, sid（拦截器已自动附加）
  static const String swapBalance = '/api/v1/finance/swap/balance';
}

/// 在线状态相关接口
class OnlineStatusEndpoints {
  /// 刷新在线状态
  static const String refresh = '/api/v1/online_status/refresh';
}
