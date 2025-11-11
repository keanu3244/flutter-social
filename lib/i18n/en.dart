import 'translation_keys.dart';

const Map<String, String> en = {
  // Network request related
  TranslationKeys.httpConnectTimeout: 'Connection timeout',
  TranslationKeys.httpReceiveTimeout: 'Receive timeout',
  TranslationKeys.httpSendTimeout: 'Send timeout',
  TranslationKeys.httpCancel: 'Request cancelled',
  TranslationKeys.networkError: 'Network error',
  TranslationKeys.systemError: 'System error',
  TranslationKeys.serverError: 'Server error',
  TranslationKeys.unauthorized: 'Unauthorized access',
  TranslationKeys.forbidden: 'Access forbidden',
  TranslationKeys.notFound: 'Resource not found',
  TranslationKeys.requestFailed: 'Request failed',
  TranslationKeys.internalServerError: 'Internal server error',

  // Login related
  TranslationKeys.appName: 'Inke 1v1 Demo',
  TranslationKeys.loginWelcome: 'Welcome Back',
  TranslationKeys.loginButton: 'Login',
  TranslationKeys.loginAgreement:
      'By logging in, you agree to the User Agreement and Privacy Policy',

  // Login process prompts
  TranslationKeys.loginLoading: 'Logging in... ',
  TranslationKeys.loginSuccess: 'Login successful',
  TranslationKeys.loginFailed: 'Login failed',

  // Home tabs & common
  TranslationKeys.tabVideo: 'Video',
  TranslationKeys.tabMessage: 'Message',
  TranslationKeys.tabMe: 'Me',
  TranslationKeys.noData: 'No data',

  // Message page
  TranslationKeys.messageTitle: 'Message',
  TranslationKeys.noConversations: 'No conversations',
  TranslationKeys.conversation: 'Conversation',
  TranslationKeys.userWithId: 'User@uid',
  TranslationKeys.msgTypeImage: '[Image]',
  TranslationKeys.msgTypeAudio: '[Audio]',
  TranslationKeys.msgTypeGift: '[Gift]',
  TranslationKeys.msgTypeTips: '[Tips]',
  TranslationKeys.msgTypeCard: '[Card]',
  TranslationKeys.msgTypeShareRoom: '[Room Share]',
  TranslationKeys.msgTypeVideoChat: '[Video Chat]',
  TranslationKeys.msgTypeVideo: '[Video]',
  TranslationKeys.msgTypePrivateVideo: '[Private Video]',
  TranslationKeys.msgTypePrivateImage: '[Private Image]',
  TranslationKeys.unsupportedMessageType: '[Unsupported message]',

  // Common
  TranslationKeys.commonCancel: 'Cancel',
  TranslationKeys.commonConfirm: 'Confirm',
  TranslationKeys.commonTips: 'Tips',
  TranslationKeys.commonReport: 'Report',
  TranslationKeys.commonViewInformation: 'View information',
  TranslationKeys.commonBlock: 'Block',
  TranslationKeys.commonUnblock: 'Unblock',
  TranslationKeys.commonClearChat: 'Clear chat history',
  TranslationKeys.commonReply: 'Reply',
  TranslationKeys.chatActionVideo: 'Video',
  TranslationKeys.chatActionGift: 'Gift',
  TranslationKeys.chatActionCamera: 'Camera',
  TranslationKeys.chatActionPhoto: 'Photo',
  TranslationKeys.chatHintSayHello: 'Say hello…',

  // Chat page
  TranslationKeys.chatLoadMore: 'View earlier messages',
  TranslationKeys.chatLoadingHistory: 'Loading history...',
  TranslationKeys.chatSyncing: 'Syncing...',
  TranslationKeys.chatHoldToTalk: 'Hold to talk',
  TranslationKeys.chatReleaseToSend: 'Release to send',
  TranslationKeys.chatCancelRecording: 'Recording cancelled',
  TranslationKeys.chatRecordTooShort: 'Recording is too short',
  TranslationKeys.chatAudioUnavailable: 'Audio unavailable',
  TranslationKeys.chatRecordSlideUpHint: 'Release send, slide up to cancel',
  TranslationKeys.chatInputPlaceholder: 'Message...',
  TranslationKeys.chatSend: 'Send',
  TranslationKeys.chatEmojiComingSoon: 'Emoji panel coming soon',
  TranslationKeys.chatEmojiRecentsEmpty: 'No recent emojis yet',
  TranslationKeys.chatEmojiSearchHint: 'Search emoji',
  TranslationKeys.chatTranslate: 'Translate',
  TranslationKeys.chatTranslating: 'Translating...',
  TranslationKeys.chatTranslateFailed: 'Translation failed',
  TranslationKeys.giftTabPopular: 'Popular',
  TranslationKeys.giftTabLuxury: 'Luxury',
  TranslationKeys.giftTabFun: 'Fun',
  TranslationKeys.giftSendButton: 'Send',
  TranslationKeys.giftLoadRetry: 'Retry',
  TranslationKeys.giftReceived: 'Received',
  TranslationKeys.giftSentYouGift: 'sent you @gift',
  TranslationKeys.giftYouSentGift: 'You sent @gift',
  TranslationKeys.messageMenuPin: 'Pin conversation',
  TranslationKeys.messageMenuUnpin: 'Unpin conversation',
  TranslationKeys.messageMenuDelete: 'Delete conversation',
  TranslationKeys.messageMenuDeleteAll: 'Delete all conversations',
  TranslationKeys.messageMenuMarkRead: 'Mark all as read',
  TranslationKeys.chatCopy: 'Copy',
  TranslationKeys.copySuccessSimple: 'Copied',

  // Permissions
  TranslationKeys.permissionDialogTitle: 'Permission Required',
  TranslationKeys.permissionDialogMessage:
      'Some permissions are permanently denied. Please enable them in system settings to continue.',
  TranslationKeys.permissionDialogSettings: 'Open Settings',

  // Me tab
  TranslationKeys.notLoggedIn: 'Not logged in',
  TranslationKeys.idLabel: 'ID: @uid',
  TranslationKeys.copySuccess: 'Copied: @text',
  TranslationKeys.profileDeveloping: 'Profile center is under development',
  TranslationKeys.settingsDeveloping: 'Settings page is under development',
  TranslationKeys.wallet: 'Wallet',
  TranslationKeys.helpAndFeedback: 'Help & Feedback',
  TranslationKeys.settings: 'Settings',
  TranslationKeys.aboutUs: 'About Us',
  TranslationKeys.logout: 'Logout',
  TranslationKeys.exitThisAccount: 'Do you want to log out of this account?',

  // Coin store
  TranslationKeys.coinStore: 'Coin Store',
  TranslationKeys.coinStoreTitle: 'My Coins',
  TranslationKeys.coinStoreHistory: 'History',
  TranslationKeys.coinStoreChannels: 'Recharge channels',
  TranslationKeys.coinStoreNoChannels: 'No channels available',
  TranslationKeys.coinStoreNoProducts: 'No packages available',
  TranslationKeys.coinStoreConfirm: 'Confirm recharge',
  TranslationKeys.coinStoreTip:
      'If you encounter top up issues, please contact',
  TranslationKeys.coinStoreCustomerService: 'Customer Service',
  TranslationKeys.coinStoreLoading: 'Loading...',
  TranslationKeys.coinStoreRemainTime: 'Time left',
  TranslationKeys.coinStoreIapComingSoon: 'In-app purchase channel coming soon',
  TranslationKeys.coinStorePaymentSuccess: 'Payment successful',
  TranslationKeys.coinStoreFirstChargeBuyNow: 'Buy now',
  TranslationKeys.coinStoreFirstChargeBonus: 'Bonus',
  TranslationKeys.coinStoreFirstChargeUnavailable:
      'First charge offer is currently unavailable',
  TranslationKeys.coinStoreFirstChargeFaq: 'Rules',

  // Video tab
  TranslationKeys.trending: 'Trending',
  TranslationKeys.openProfile: 'Open profile: @name (@uid)',
  TranslationKeys.call: 'Call',
  TranslationKeys.chat: 'Chat',
  TranslationKeys.video: 'Video',
  TranslationKeys.personalSignature: 'Personal signature',
  TranslationKeys.online: 'Online',

  // Detail page
  TranslationKeys.detailTitle: 'Detail',
  TranslationKeys.detailArgs: 'Detail args: @args',

  // Video call page
  TranslationKeys.videoCallTitle: 'Video Call',
  TranslationKeys.waitingOpponent: 'Waiting for the other side...',
  TranslationKeys.preparing: 'Preparing...',
  TranslationKeys.waitingConnection: 'Waiting for connection...',

  // Settings & Language
  TranslationKeys.language: 'Language',
  TranslationKeys.languageTitle: 'Choose Language',
  TranslationKeys.languageFollowSystem: 'Follow System',
  TranslationKeys.languageEnglish: 'English',
  TranslationKeys.languageChinese: 'Simplified Chinese',
  TranslationKeys.languageArabic: 'Arabic',
  TranslationKeys.languageChanged: 'Language updated',
  TranslationKeys.autoTranslate: 'Auto Translate',

  // EasyRefresh texts
  TranslationKeys.erHeaderDrag: 'Pull down to refresh',
  TranslationKeys.erHeaderArmed: 'Release to refresh',
  TranslationKeys.erHeaderReady: 'Refreshing soon...',
  TranslationKeys.erHeaderProcessing: 'Refreshing...',
  TranslationKeys.erHeaderProcessed: 'Refresh completed',
  TranslationKeys.erHeaderFailed: 'Refresh failed',
  TranslationKeys.erHeaderNoMore: 'No more data',
  TranslationKeys.erHeaderMessage: 'Last update: %T',

  TranslationKeys.erFooterDrag: 'Pull up to load more',
  TranslationKeys.erFooterArmed: 'Release to load more',
  TranslationKeys.erFooterReady: 'Loading soon...',
  TranslationKeys.erFooterProcessing: 'Loading...',
  TranslationKeys.erFooterProcessed: 'Load completed',
  TranslationKeys.erFooterFailed: 'Load failed',
  TranslationKeys.erFooterNoMore: 'No more data',
  TranslationKeys.erFooterMessage: 'Last update: %T',
  TranslationKeys.chatGiftMultiplySymbol: 'x',
  TranslationKeys.chatCardClickToView: 'Click to view',
  TranslationKeys.chatClearConfirmMessage:
      'Are you sure to clear the chat history with this user?',
  TranslationKeys.chatClearConfirmButton: 'Confirm',
  TranslationKeys.chatClearCloseButton: 'Closed',

  // Call related
  TranslationKeys.callCalling: 'Calling, please wait',
  TranslationKeys.callVideoPrice: 'Video call: @price coins/min',
  TranslationKeys.callHangup: 'Hang up',
  TranslationKeys.callAccept: 'Accept',
  TranslationKeys.callCamera: 'Camera',
  TranslationKeys.callMic: 'Mic',
  TranslationKeys.callSpeaker: 'Speaker',
  TranslationKeys.callCameraOffHint: 'You have turned off the camera',
  TranslationKeys.callSwitchCamera: 'Switch',
  TranslationKeys.callMicOn: 'Mic On',
  TranslationKeys.callMicOff: 'Mic Off',
  TranslationKeys.callSpeakerOn: 'Speaker On',
  TranslationKeys.callSpeakerOff: 'Speaker Off',
  TranslationKeys.callCameraOn: 'Camera On',
  TranslationKeys.callCameraOff: 'Camera Off',
  TranslationKeys.callEnded: 'The call has ended',
  TranslationKeys.recharge: 'Recharge',

  // Gender
  TranslationKeys.genderMale: 'Male',
  TranslationKeys.genderFemale: 'Female',
};
