import '../core/http/endpoints.dart';

class TranslationKeys {
  // 网络请求相关（键名保持 UPPER_SNAKE_CASE；常量名遵循 Dart lowerCamelCase）
  @StringSensitive()
  static const String httpConnectTimeout = 'HTTP_CONNECT_TIMEOUT';
  @StringSensitive()
  static const String httpReceiveTimeout = 'HTTP_RECEIVE_TIMEOUT';
  @StringSensitive()
  static const String httpSendTimeout = 'HTTP_SEND_TIMEOUT';
  @StringSensitive()
  static const String httpCancel = 'HTTP_CANCEL';
  @StringSensitive()
  static const String networkError = 'NETWORK_ERROR';
  @StringSensitive()
  static const String systemError = 'SYSTEM_ERROR';
  @StringSensitive()
  static const String serverError = 'SERVER_ERROR';
  @StringSensitive()
  static const String unauthorized = 'UNAUTHORIZED';
  @StringSensitive()
  static const String forbidden = 'FORBIDDEN';
  @StringSensitive()
  static const String notFound = 'NOT_FOUND';
  @StringSensitive()
  static const String requestFailed = 'REQUEST_FAILED';
  @StringSensitive()
  static const String internalServerError = 'INTERNAL_SERVER_ERROR';

  // 登录相关（保留登录页面使用的）
  @StringSensitive()
  static const String appName = 'APP_NAME';
  @StringSensitive()
  static const String loginWelcome = 'LOGIN_WELCOME';
  @StringSensitive()
  static const String loginButton = 'LOGIN_BUTTON';
  @StringSensitive()
  static const String loginAgreement = 'LOGIN_AGREEMENT';

  // 登录过程提示
  @StringSensitive()
  static const String loginLoading = 'LOGIN_LOADING';
  @StringSensitive()
  static const String loginSuccess = 'LOGIN_SUCCESS';
  @StringSensitive()
  static const String loginFailed = 'LOGIN_FAILED';

  // 首页 Tab 与公共
  @StringSensitive()
  static const String tabVideo = 'TAB_VIDEO';
  @StringSensitive()
  static const String tabMessage = 'TAB_MESSAGE';
  @StringSensitive()
  static const String tabMe = 'TAB_ME';
  @StringSensitive()
  static const String noData = 'NO_DATA';

  // 消息页
  @StringSensitive()
  static const String messageTitle = 'MESSAGE_TITLE';
  @StringSensitive()
  static const String noConversations = 'NO_CONVERSATIONS';
  @StringSensitive()
  static const String conversation = 'CONVERSATION';
  @StringSensitive()
  static const String userWithId = 'USER_WITH_ID'; // 带占位：@uid
  @StringSensitive()
  static const String msgTypeImage = 'MSG_TYPE_IMAGE';
  @StringSensitive()
  static const String msgTypeAudio = 'MSG_TYPE_AUDIO';
  @StringSensitive()
  static const String msgTypeGift = 'MSG_TYPE_GIFT';
  @StringSensitive()
  static const String msgTypeTips = 'MSG_TYPE_TIPS';
  @StringSensitive()
  static const String msgTypeCard = 'MSG_TYPE_CARD';
  @StringSensitive()
  static const String msgTypeShareRoom = 'MSG_TYPE_SHARE_ROOM';
  @StringSensitive()
  static const String msgTypeVideoChat = 'MSG_TYPE_VIDEO_CHAT';
  @StringSensitive()
  static const String msgTypeVideo = 'MSG_TYPE_VIDEO';
  @StringSensitive()
  static const String msgTypePrivateVideo = 'MSG_TYPE_PRIVATE_VIDEO';
  @StringSensitive()
  static const String msgTypePrivateImage = 'MSG_TYPE_PRIVATE_IMAGE';

  // 个人页（我）
  @StringSensitive()
  static const String notLoggedIn = 'NOT_LOGGED_IN';
  @StringSensitive()
  static const String idLabel = 'ID_LABEL'; // 带占位：@uid
  @StringSensitive()
  static const String copySuccess = 'COPY_SUCCESS'; // 带占位：@text
  @StringSensitive()
  static const String profileDeveloping = 'PROFILE_DEVELOPING';
  @StringSensitive()
  static const String settingsDeveloping = 'SETTINGS_DEVELOPING';
  @StringSensitive()
  static const String wallet = 'WALLET';
  @StringSensitive()
  static const String helpAndFeedback = 'HELP_AND_FEEDBACK';
  @StringSensitive()
  static const String settings = 'SETTINGS';

  // 视频 Tab 页
  @StringSensitive()
  static const String trending = 'TRENDING';
  @StringSensitive()
  static const String openProfile = 'OPEN_PROFILE'; // 占位：@name, @uid
  @StringSensitive()
  static const String call = 'CALL';
  @StringSensitive()
  static const String chat = 'CHAT';
  @StringSensitive()
  static const String video = 'VIDEO';
  @StringSensitive()
  static const String personalSignature = 'PERSONAL_SIGNATURE';
  @StringSensitive()
  static const String online = 'ONLINE';

  // 详情页
  @StringSensitive()
  static const String detailTitle = 'DETAIL_TITLE';
  @StringSensitive()
  static const String detailArgs = 'DETAIL_ARGS'; // 占位：@args

  // 视频通话页
  @StringSensitive()
  static const String videoCallTitle = 'VIDEO_CALL_TITLE';
  @StringSensitive()
  static const String waitingOpponent = 'WAITING_OPPONENT';
  @StringSensitive()
  static const String preparing = 'PREPARING';
  @StringSensitive()
  static const String waitingConnection = 'WAITING_CONNECTION';

  // 设置与语言
  @StringSensitive()
  static const String language = 'LANGUAGE';
  @StringSensitive()
  static const String languageTitle = 'LANGUAGE_TITLE';
  @StringSensitive()
  static const String languageFollowSystem = 'LANGUAGE_FOLLOW_SYSTEM';
  @StringSensitive()
  static const String languageEnglish = 'LANGUAGE_ENGLISH';
  @StringSensitive()
  static const String languageChinese = 'LANGUAGE_CHINESE';
  @StringSensitive()
  static const String languageArabic = 'LANGUAGE_ARABIC';
  @StringSensitive()
  static const String languageChanged = 'LANGUAGE_CHANGED';

  // EasyRefresh 文案（Header/Footer）
  @StringSensitive()
  static const String erHeaderDrag = 'EASY_REFRESH_HEADER_DRAG';
  @StringSensitive()
  static const String erHeaderArmed = 'EASY_REFRESH_HEADER_ARMED';
  @StringSensitive()
  static const String erHeaderReady = 'EASY_REFRESH_HEADER_READY';
  @StringSensitive()
  static const String erHeaderProcessing = 'EASY_REFRESH_HEADER_PROCESSING';
  @StringSensitive()
  static const String erHeaderProcessed = 'EASY_REFRESH_HEADER_PROCESSED';
  @StringSensitive()
  static const String erHeaderFailed = 'EASY_REFRESH_HEADER_FAILED';
  @StringSensitive()
  static const String erHeaderNoMore = 'EASY_REFRESH_HEADER_NO_MORE';
  @StringSensitive()
  static const String erHeaderMessage = 'EASY_REFRESH_HEADER_MESSAGE';

  @StringSensitive()
  static const String erFooterDrag = 'EASY_REFRESH_FOOTER_DRAG';
  @StringSensitive()
  static const String erFooterArmed = 'EASY_REFRESH_FOOTER_ARMED';
  @StringSensitive()
  static const String erFooterReady = 'EASY_REFRESH_FOOTER_READY';
  @StringSensitive()
  static const String erFooterProcessing = 'EASY_REFRESH_FOOTER_PROCESSING';
  @StringSensitive()
  static const String erFooterProcessed = 'EASY_REFRESH_FOOTER_PROCESSED';
  @StringSensitive()
  static const String erFooterFailed = 'EASY_REFRESH_FOOTER_FAILED';
  @StringSensitive()
  static const String erFooterNoMore = 'EASY_REFRESH_FOOTER_NO_MORE';
  @StringSensitive()
  static const String erFooterMessage = 'EASY_REFRESH_FOOTER_MESSAGE';
}
