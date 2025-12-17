class TranslationKeys {
  // 网络请求相关（键名保持 UPPER_SNAKE_CASE；常量名遵循 Dart lowerCamelCase）
  static const String httpConnectTimeout = 'HTTP_CONNECT_TIMEOUT';
  static const String httpReceiveTimeout = 'HTTP_RECEIVE_TIMEOUT';
  static const String httpSendTimeout = 'HTTP_SEND_TIMEOUT';
  static const String httpCancel = 'HTTP_CANCEL';
  static const String networkError = 'NETWORK_ERROR';
  static const String systemError = 'SYSTEM_ERROR';
  static const String unauthorized = 'UNAUTHORIZED';
  static const String forbidden = 'FORBIDDEN';
  static const String notFound = 'NOT_FOUND';
  static const String requestFailed = 'REQUEST_FAILED';
  static const String internalServerError = 'INTERNAL_SERVER_ERROR';

  // 登录相关（保留登录页面使用的）
  static const String loginButton = 'LOGIN_BUTTON';
  static const String loginAgreement = 'LOGIN_AGREEMENT';
  static const String loginFastButton = 'LOGIN_FAST_BUTTON';
  static const String loginOrLoginWith = 'LOGIN_OR_LOGIN_WITH';
  static const String loginCantLogin = 'LOGIN_CANT_LOGIN';
  static const String loginAgreementPrefix = 'LOGIN_AGREEMENT_PREFIX';
  static const String loginPrivacyPolicy = 'LOGIN_PRIVACY_POLICY';
  static const String loginAgreementAnd = 'LOGIN_AGREEMENT_AND';
  static const String loginTermsOfService = 'LOGIN_TERMS_OF_SERVICE';

  // 登录过程提示
  static const String loginLoading = 'LOGIN_LOADING';
  static const String loginSuccess = 'LOGIN_SUCCESS';

  // 登录协议弹窗
  static const String loginAgreementDialogTitle = 'LOGIN_AGREEMENT_DIALOG_TITLE';
  static const String loginAgreementDialogMessagePrefix = 'LOGIN_AGREEMENT_DIALOG_MESSAGE_PREFIX';
  static const String loginAgreementDialogMessageSuffix = 'LOGIN_AGREEMENT_DIALOG_MESSAGE_SUFFIX';
  static const String loginAgreementDialogConfirm = 'LOGIN_AGREEMENT_DIALOG_CONFIRM';
  static const String loginAgreementDialogCancel = 'LOGIN_AGREEMENT_DIALOG_CANCEL';

  // 手机号登录
  static const String phoneLogin = 'PHONE_LOGIN';
  static const String phoneNumber = 'PHONE_NUMBER';
  static const String verificationCode = 'VERIFICATION_CODE';
  static const String sendCode = 'SEND_CODE';
  static const String resendCode = 'RESEND_CODE';
  static const String phoneLoginButton = 'PHONE_LOGIN_BUTTON';
  static const String phoneNumberHint = 'PHONE_NUMBER_HINT';
  static const String verificationCodeHint = 'VERIFICATION_CODE_HINT';
  static const String codeSentSuccess = 'CODE_SENT_SUCCESS';
  static const String phoneNumberRequired = 'PHONE_NUMBER_REQUIRED';
  static const String verificationCodeRequired = 'VERIFICATION_CODE_REQUIRED';

  // 首页 Tab 与公共
  static const String tabVideo = 'TAB_VIDEO';
  static const String tabMessage = 'TAB_MESSAGE';
  static const String tabMe = 'TAB_ME';
  static const String noData = 'NO_DATA';

  // 消息页
  static const String messageTitle = 'MESSAGE_TITLE';
  static const String noConversations = 'NO_CONVERSATIONS';
  static const String conversation = 'CONVERSATION';
  static const String userWithId = 'USER_WITH_ID'; // 带占位：@uid
  static const String msgTypeImage = 'MSG_TYPE_IMAGE';
  static const String msgTypeAudio = 'MSG_TYPE_AUDIO';
  static const String msgTypeGift = 'MSG_TYPE_GIFT';
  static const String msgTypeCard = 'MSG_TYPE_CARD';
  static const String msgTypeShareRoom = 'MSG_TYPE_SHARE_ROOM';
  static const String msgTypeVideoChat = 'MSG_TYPE_VIDEO_CHAT';
  static const String msgTypeVideo = 'MSG_TYPE_VIDEO';
  static const String msgTypePrivateVideo = 'MSG_TYPE_PRIVATE_VIDEO';
  static const String msgTypePrivateImage = 'MSG_TYPE_PRIVATE_IMAGE';
  static const String unsupportedMessageType = 'UNSUPPORTED_MESSAGE_TYPE';

  // 通用
  static const String commonCancel = 'COMMON_CANCEL';
  static const String commonConfirm = 'COMMON_CONFIRM';
  static const String commonTips = 'COMMON_TIPS';
  static const String commonReport = 'COMMON_REPORT';
  static const String commonViewInformation = 'COMMON_VIEW_INFORMATION';
  static const String commonBlock = 'COMMON_BLOCK';
  static const String commonUnblock = 'COMMON_UNBLOCK';
  static const String commonClearChat = 'COMMON_CLEAR_CHAT';
  static const String commonReply = 'COMMON_REPLY';
  static const String chatActionVideo = 'CHAT_ACTION_VIDEO';
  static const String chatActionGift = 'CHAT_ACTION_GIFT';
  static const String chatActionCamera = 'CHAT_ACTION_CAMERA';
  static const String chatActionPhoto = 'CHAT_ACTION_PHOTO';
  static const String chatHintSayHello = 'CHAT_HINT_SAY_HELLO';

  // 聊天页
  static const String chatLoadMore = 'CHAT_LOAD_MORE';
  static const String chatLoadingHistory = 'CHAT_LOADING_HISTORY';
  static const String chatHoldToTalk = 'CHAT_HOLD_TO_TALK';
  static const String chatReleaseToSend = 'CHAT_RELEASE_TO_SEND';
  static const String chatCancelRecording = 'CHAT_CANCEL_RECORDING';
  static const String chatRecordTooShort = 'CHAT_RECORD_TOO_SHORT';
  static const String chatAudioUnavailable = 'CHAT_AUDIO_UNAVAILABLE';
  static const String chatRecordSlideUpHint = 'CHAT_RECORD_SLIDE_UP_HINT';
  static const String chatEmojiRecentsEmpty = 'CHAT_EMOJI_RECENTS_EMPTY';
  static const String chatEmojiSearchHint = 'CHAT_EMOJI_SEARCH_HINT';
  static const String giftSendButton = 'GIFT_SEND_BUTTON';
  static const String giftLoadRetry = 'GIFT_LOAD_RETRY';
  static const String giftReceived = 'GIFT_RECEIVED';
  static const String giftSentYouGift = 'GIFT_SENT_YOU_GIFT';
  static const String giftYouSentGift = 'GIFT_YOU_SENT_GIFT';
  static const String chatGiftMultiplySymbol = 'CHAT_GIFT_MULTIPLY_SYMBOL';
  static const String chatCardClickToView = 'CHAT_CARD_CLICK_TO_VIEW';
  static const String chatClearConfirmMessage = 'CHAT_CLEAR_CONFIRM_MESSAGE';
  static const String chatClearConfirmButton = 'CHAT_CLEAR_CONFIRM_BUTTON';
  static const String chatClearCloseButton = 'CHAT_CLEAR_CLOSE_BUTTON';
  static const String messageMenuPin = 'MESSAGE_MENU_PIN';
  static const String messageMenuUnpin = 'MESSAGE_MENU_UNPIN';
  static const String messageMenuDelete = 'MESSAGE_MENU_DELETE';
  static const String messageMenuDeleteAll = 'MESSAGE_MENU_DELETE_ALL';
  static const String messageMenuMarkRead = 'MESSAGE_MENU_MARK_READ';
  static const String chatCopy = 'CHAT_COPY';
  static const String copySuccessSimple = 'COPY_SUCCESS_SIMPLE';
  static const String chatTranslate = 'CHAT_TRANSLATE';
  static const String chatTranslating = 'CHAT_TRANSLATING';
  static const String chatTranslateFailed = 'CHAT_TRANSLATE_FAILED';

  // 权限相关
  static const String permissionDialogTitle = 'PERMISSION_DIALOG_TITLE';
  static const String permissionDialogMessage = 'PERMISSION_DIALOG_MESSAGE';
  static const String permissionDialogSettings = 'PERMISSION_DIALOG_SETTINGS';

  // 个人页（我）
  static const String notLoggedIn = 'NOT_LOGGED_IN';
  static const String idLabel = 'ID_LABEL'; // 带占位：@uid
  static const String copySuccess = 'COPY_SUCCESS'; // 带占位：@text
  static const String wallet = 'WALLET';
  static const String helpAndFeedback = 'HELP_AND_FEEDBACK';
  static const String settings = 'SETTINGS';
  static const String aboutUs = 'ABOUT_US';
  static const String aboutPrivacyAgreement = 'ABOUT_PRIVACY_AGREEMENT';
  static const String aboutUserAgreement = 'ABOUT_USER_AGREEMENT';
  static const String aboutApplicationVersion = 'ABOUT_APPLICATION_VERSION';
  static const String aboutEnterOfficialWebsite = 'ABOUT_ENTER_OFFICIAL_WEBSITE';
  static const String logout = 'LOGOUT';
  static const String exitThisAccount = 'EXIT_THIS_ACCOUNT';

  // 金币商店
  static const String coinStore = 'COIN_STORE';
  static const String coinStoreTitle = 'COIN_STORE_TITLE';
  static const String coinStoreHistory = 'COIN_STORE_HISTORY';
  static const String coinStoreChannels = 'COIN_STORE_CHANNELS';
  static const String coinStoreNoChannels = 'COIN_STORE_NO_CHANNELS';
  static const String coinStoreNoProducts = 'COIN_STORE_NO_PRODUCTS';
  static const String coinStoreConfirm = 'COIN_STORE_CONFIRM';
  static const String coinStoreTip = 'COIN_STORE_TIP';
  static const String coinStoreCustomerService = 'COIN_STORE_CUSTOMER_SERVICE';
  static const String coinStorePaymentSuccess = 'COIN_STORE_PAYMENT_SUCCESS';
  static const String coinStoreFirstChargeBuyNow = 'COIN_STORE_FIRST_CHARGE_BUY_NOW';
  static const String coinStoreFirstChargeBonus = 'COIN_STORE_FIRST_CHARGE_BONUS';
  static const String coinStoreFirstChargeFaq = 'COIN_STORE_FIRST_CHARGE_FAQ';
  static const String coinStoreFirstChargeRemainingTime = 'COIN_STORE_FIRST_CHARGE_REMAINING_TIME';

  // 视频 Tab 页
  static const String trending = 'TRENDING';
  static const String call = 'CALL';
  static const String chat = 'CHAT';
  static const String video = 'VIDEO';
  static const String freeCall = 'FREE_CALL';
  static const String personalSignature = 'PERSONAL_SIGNATURE';
  static const String online = 'ONLINE';

  // 设置与语言
  static const String language = 'LANGUAGE';
  static const String languageEnglish = 'LANGUAGE_ENGLISH';
  static const String languageChinese = 'LANGUAGE_CHINESE';
  static const String languageArabic = 'LANGUAGE_ARABIC';
  static const String languageChanged = 'LANGUAGE_CHANGED';
  // 语言页 - 自动翻译
  static const String autoTranslate = 'AUTO_TRANSLATE';

  // EasyRefresh 文案（Header/Footer）
  static const String erHeaderDrag = 'EASY_REFRESH_HEADER_DRAG';
  static const String erHeaderArmed = 'EASY_REFRESH_HEADER_ARMED';
  static const String erHeaderReady = 'EASY_REFRESH_HEADER_READY';
  static const String erHeaderProcessing = 'EASY_REFRESH_HEADER_PROCESSING';
  static const String erHeaderProcessed = 'EASY_REFRESH_HEADER_PROCESSED';
  static const String erHeaderFailed = 'EASY_REFRESH_HEADER_FAILED';
  static const String erHeaderNoMore = 'EASY_REFRESH_HEADER_NO_MORE';
  static const String erHeaderMessage = 'EASY_REFRESH_HEADER_MESSAGE';
  static const String erFooterDrag = 'EASY_REFRESH_FOOTER_DRAG';
  static const String erFooterArmed = 'EASY_REFRESH_FOOTER_ARMED';
  static const String erFooterReady = 'EASY_REFRESH_FOOTER_READY';
  static const String erFooterProcessing = 'EASY_REFRESH_FOOTER_PROCESSING';
  static const String erFooterProcessed = 'EASY_REFRESH_FOOTER_PROCESSED';
  static const String erFooterFailed = 'EASY_REFRESH_FOOTER_FAILED';
  static const String erFooterNoMore = 'EASY_REFRESH_FOOTER_NO_MORE';
  static const String erFooterMessage = 'EASY_REFRESH_FOOTER_MESSAGE';

  // 通话相关（呼叫/来电/通话中）
  static const String callCalling = 'CALL_CALLING'; // 呼叫中，请稍后
  static const String callVideoPrice = 'CALL_VIDEO_PRICE'; // 视频通话：@price 金币/分钟
  static const String callHangup = 'CALL_HANGUP';
  static const String callHangupConfirm = 'CALL_HANGUP_CONFIRM';
  static const String callContinue = 'CALL_CONTINUE';
  static const String callFreeRetentionTitle = 'CALL_FREE_RETENTION_TITLE';
  static const String callFreeText = 'CALL_FREE_TEXT'; // 免费
  static const String callAccept = 'CALL_ACCEPT';
  static const String callCamera = 'CALL_CAMERA';
  static const String callCameraOffHint = 'CALL_CAMERA_OFF_HINT';
  static const String callCameraOn = 'CALL_CAMERA_ON';
  static const String callCameraOff = 'CALL_CAMERA_OFF';
  static const String callEnded = 'CALL_ENDED';
  static const String callBusyNoOperation = 'CALL_BUSY_NO_OPERATION'; // 视频通话进行中，暂无法操作
  static const String callNoAnswer = 'CALL_NO_ANSWER'; // 对方未接听
  static const String cannotCallRobot = 'CANNOT_CALL_ROBOT'; // 无法拨打电话，表示对方已离线
  static const String recharge = 'RECHARGE';

  // 性别显示
  static const String genderMale = 'GENDER_MALE';
  static const String genderFemale = 'GENDER_FEMALE';

  // 资料编辑
  static const String profileEditTitle = 'PROFILE_EDIT_TITLE';
  static const String profileNickname = 'PROFILE_NICKNAME';
  static const String profileGender = 'PROFILE_GENDER';
  static const String profileSignature = 'PROFILE_SIGNATURE';
  static const String profileBirth = 'PROFILE_BIRTH';
  static const String profileSave = 'PROFILE_SAVE';
  static const String profileSaveSuccess = 'PROFILE_SAVE_SUCCESS';
  static const String basicData = 'BASIC_DATA';
  static const String profileUserId = 'PROFILE_USER_ID';
  static const String profileNationality = 'PROFILE_NATIONALITY';
  static const String album = 'ALBUM';
  static const String albumSelectFromGallery = 'ALBUM_SELECT_FROM_GALLERY';
  static const String albumTakePhoto = 'ALBUM_TAKE_PHOTO';
  static const String albumUploadFailed = 'ALBUM_UPLOAD_FAILED';
  static const String albumUploading = 'ALBUM_UPLOADING';

  // 文本编辑页
  static const String textEditSave = 'TEXT_EDIT_SAVE';
  static const String textEditNicknamePlaceholder = 'TEXT_EDIT_NICKNAME_PLACEHOLDER';
  static const String textEditSignaturePlaceholder = 'TEXT_EDIT_SIGNATURE_PLACEHOLDER';

  // 通话记录页
  static const String closeFriend = 'CLOSE_FRIEND';
  static const String closeFriendEmptyTip = 'CLOSE_FRIEND_EMPTY_TIP';
  static const String callRecords = 'CALL_RECORDS';
  static const String ingoingCall = 'INGOING_CALL';
  static const String outgoingCall = 'OUTGOING_CALL';
  static const String callTabMessage = 'CALL_TAB_MESSAGE';
  static const String callTabCall = 'CALL_TAB_CALL';

  // 拉黑确认弹窗
  static const String blockConfirmTitle = 'BLOCK_CONFIRM_TITLE';
  static const String blockConfirmMessage = 'BLOCK_CONFIRM_MESSAGE';
  static const String blockConfirmSure = 'BLOCK_CONFIRM_SURE';
  static const String blockConfirmClosed = 'BLOCK_CONFIRM_CLOSED';
}
