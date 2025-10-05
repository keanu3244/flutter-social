/// API endpoints centralized for easier maintenance.
class UserEndpoints {
  @StringSensitive()
  static const String singleLogin = '/api/user/account/single_login';
  @StringSensitive()
  static const String getUserInfo = '/api/user/info/get';
  @StringSensitive()
  static const String userInfoSearch = '/api/user/info/search';
}

class ImEndpoints {
  @StringSensitive()
  static const String contactFetch = '/api/v1/im/contact/fetch';
  @StringSensitive()
  static const String unreadTotal = '/api/v1/im/contact/unread/total';
  @StringSensitive()
  static const String contactDelete = '/api/v1/im/contact/del';
  @StringSensitive()
  static const String contactDeleteAll = '/api/v1/im/contact/all/del';
  @StringSensitive()
  static const String contactTop = '/api/v1/im/contact/top';
  @StringSensitive()
  static const String unreadClear = '/api/v1/im/contact/unread/clear';
  @StringSensitive()
  static const String messageFetch = '/api/v1/im/message/fetch';
  @StringSensitive()
  static const String unreadAllClear = '/api/v1/im/contact/unread/all/clear';
  @StringSensitive()
  static const String contactClearMessage = '/api/v1/im/contact/clear';
  @StringSensitive()
  static const String peerMessageSend = '/api/v1/im/message/peer/send';
  @StringSensitive()
  static const String contactPeerQuery = '/api/v1/im/contact/peer/query';
  @StringSensitive()
  static const String peer1v1MessageSend = '/api/v1/im/message/peer/1v1/send';
  @StringSensitive()
  static const String peerReadReceipt = '/api/v1/im/message/peer/read_receipt';
  @StringSensitive()
  static const String videoMessageSend =
      '/api/v1/im/message/peer/im/message/send';
  @StringSensitive()
  static const String quickMessageQuery = '/api/v1/quick_message/query';
}

class AppEndpoints {
  @StringSensitive()
  static const String activityConfig = '/api/app/active/activity_conf/get';
}

class AlbumEndpoints {
  @StringSensitive()
  static const String getAlbum = '/api/album/get';
}

class AnchorEndpoints {
  @StringSensitive()
  static const String recommendList = '/api/v1/recommend/index/list';
  @StringSensitive()
  static const String sendGreet = '/api/accompany_reply/send_greeting';
  @StringSensitive()
  static const String greetList = '/api/accompany_reply/list';
  @StringSensitive()
  static const String blockUser = '/api/relation/v1/user_set_black';
  @StringSensitive()
  static const String checkBlock = '/api/relation/v1/check_black_target';
}

class FinanceEndpoints {
  /// 余额查询（GET）
  /// 要求参数：uid, sid（拦截器已自动附加）
  @StringSensitive()
  static const String swapBalance = '/api/v1/finance/swap/balance';
}

/// 在线状态相关接口
class OnlineStatusEndpoints {
  /// 刷新在线状态
  @StringSensitive()
  static const String refresh = '/api/v1/online_status/refresh';
}

class StringSensitive {
  const StringSensitive();
}
