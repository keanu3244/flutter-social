/// API endpoints centralized for easier maintenance.
class UserEndpoints {
  static const String singleLogin = '/api/user/account/single_login';
  static const String getUserInfo = '/api/user/info/get';
  static const String userInfoSearch = '/api/user/info/search';
}

class ImEndpoints {
  static const String contactFetch = '/api/v1/im/contact/fetch';
}

class AppEndpoints {
  static const String activityConfig = '/api/app/active/activity_conf/get';
}

class AnchorEndpoints {
  static const String recommendList = '/api/v1/recommend/index/list';
  static const String sendGreet = '/api/accompany_reply/send_greeting';
  static const String greetList = '/api/accompany_reply/list';
  static const String blockUser = '/api/relation/v1/user_set_black';
  static const String checkBlock = '/api/relation/v1/check_black_target';
}
