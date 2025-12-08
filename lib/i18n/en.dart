import 'translation_keys.dart';

const Map<String, String> en = {
  // Network request related
  TranslationKeys.httpConnectTimeout: 'Connection timeout',
  TranslationKeys.httpReceiveTimeout: 'Receive timeout',
  TranslationKeys.httpSendTimeout: 'Send timeout',
  TranslationKeys.httpCancel: 'Request cancelled',
  TranslationKeys.networkError: 'Network error',
  TranslationKeys.systemError: 'System error',
  TranslationKeys.unauthorized: 'Unauthorized access',
  TranslationKeys.forbidden: 'Access forbidden',
  TranslationKeys.notFound: 'Resource not found',
  TranslationKeys.requestFailed: 'Request failed',
  TranslationKeys.internalServerError: 'Internal server error',

  // Login related
  TranslationKeys.loginButton: 'Login',
  TranslationKeys.loginAgreement: 'By logging in, you agree to the User Agreement and Privacy Policy',
  TranslationKeys.loginFastButton: 'Fast Login',
  TranslationKeys.loginOrLoginWith: 'Or login with',
  TranslationKeys.loginCantLogin: "Can't Login?",
  TranslationKeys.loginAgreementPrefix: 'by signing up you are agreeing to our ',
  TranslationKeys.loginPrivacyPolicy: 'privacy policy ',
  TranslationKeys.loginAgreementAnd: 'and ',
  TranslationKeys.loginTermsOfService: 'terms of service',

  // Login process prompts
  TranslationKeys.loginLoading: 'Logging in... ',
  TranslationKeys.loginSuccess: 'Login successful',

  // Login agreement dialog
  TranslationKeys.loginAgreementDialogTitle: 'User Agreement',
  TranslationKeys.loginAgreementDialogMessagePrefix: 'Please read and agree to our ',
  TranslationKeys.loginAgreementDialogMessageSuffix: ' before continuing.',
  TranslationKeys.loginAgreementDialogConfirm: 'Agree and Continue',
  TranslationKeys.loginAgreementDialogCancel: 'Cancel',

  // Phone login
  TranslationKeys.phoneLogin: 'Phone Login',
  TranslationKeys.phoneNumber: 'Phone Number',
  TranslationKeys.verificationCode: 'Verification Code',
  TranslationKeys.sendCode: 'Send Code',
  TranslationKeys.resendCode: 'Resend',
  TranslationKeys.phoneLoginButton: 'Login',
  TranslationKeys.phoneNumberHint: 'Enter your phone number',
  TranslationKeys.verificationCodeHint: 'Enter verification code',
  TranslationKeys.codeSentSuccess: 'Verification code sent',
  TranslationKeys.phoneNumberRequired: 'Please enter phone number',
  TranslationKeys.verificationCodeRequired: 'Please enter verification code',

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
  TranslationKeys.chatHoldToTalk: 'Hold to talk',
  TranslationKeys.chatReleaseToSend: 'Release to send',
  TranslationKeys.chatCancelRecording: 'Recording cancelled',
  TranslationKeys.chatRecordTooShort: 'Recording is too short',
  TranslationKeys.chatAudioUnavailable: 'Audio unavailable',
  TranslationKeys.chatRecordSlideUpHint: 'Release send, slide up to cancel',
  TranslationKeys.chatEmojiRecentsEmpty: 'No recent emojis yet',
  TranslationKeys.chatEmojiSearchHint: 'Search emoji',
  TranslationKeys.chatTranslate: 'Translate',
  TranslationKeys.chatTranslating: 'Translating...',
  TranslationKeys.chatTranslateFailed: 'Translation failed',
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
  TranslationKeys.permissionDialogMessage: 'Some permissions are permanently denied. Please enable them in system settings to continue.',
  TranslationKeys.permissionDialogSettings: 'Open Settings',

  // Me tab
  TranslationKeys.notLoggedIn: 'Not logged in',
  TranslationKeys.idLabel: 'ID: @uid',
  TranslationKeys.copySuccess: 'Copied: @text',
  TranslationKeys.wallet: 'Wallet',
  TranslationKeys.helpAndFeedback: 'Help & Feedback',
  TranslationKeys.settings: 'Settings',
  TranslationKeys.aboutUs: 'About Us',
  TranslationKeys.aboutPrivacyAgreement: 'Privacy Agreement',
  TranslationKeys.aboutUserAgreement: 'User Agreement',
  TranslationKeys.aboutApplicationVersion: 'Application version',
  TranslationKeys.aboutEnterOfficialWebsite: 'Enter the official website',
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
  TranslationKeys.coinStoreTip: 'If you encounter top up issues, please contact',
  TranslationKeys.coinStoreCustomerService: 'Customer Service',
  TranslationKeys.coinStorePaymentSuccess: 'Payment successful',
  TranslationKeys.coinStoreFirstChargeBuyNow: 'Buy Now',
  TranslationKeys.coinStoreFirstChargeBonus: 'Bonus',
  TranslationKeys.coinStoreFirstChargeFaq: 'Rules',
  TranslationKeys.coinStoreFirstChargeRemainingTime: 'Remaining Time',
  TranslationKeys.coinStoreFirstChargeRuleContent: """1. Activity Period
The recharge benefit activity will be held from [Start Date] to [End Date]. All recharges made within this period are eligible for the corresponding benefits.

2. Eligibility
- This activity is open to all registered users of our [App Name/Platform Name].
- Users must have a valid account in good standing on the platform to participate in the recharge activity.

3. Recharge Rewards
- Tier 1 Recharge:
  · For users who recharge [Amount 1], they will receive [Reward 1]. For example, if a user recharges \$10, they will get 100 bonus coins.
- Tier 2 Recharge:
  · When a user recharges [Amount 2], they are eligible for [Reward 2]. Such as recharging \$50, users will receive a special in-app item and 500 bonus coins.
- Tier 3 Recharge:
  · For those who recharge [Amount 3], the reward is [Reward 3]. For instance, a recharge of \$100 will entitle the user to a VIP membership for one month and 1000 bonus coins.

4. Reward Claiming
Rewards will be automatically credited to the user's account within [Time Limit] after the successful recharge. For example, bonus coins will be added to the user's wallet within 24 hours. In the case of in-app items or VIP memberships, they will be activated immediately for the user to use.

5. Terms and Conditions
The platform reserves the right to modify or cancel the activity at any time. In such a case, users will be notified in advance through in-app announcements or other appropriate channels. Any attempt to manipulate the recharge process or abuse the activity rules may result in the forfeiture of rewards and possible account suspension. The interpretation of these activity rules is subject to the platform. If users have any questions regarding the activity, they can contact our customer support team at [Contact Information]. This activity is not applicable in conjunction with other ongoing promotions, unless otherwise stated.""",

  // Video tab
  TranslationKeys.trending: 'Trending',
  TranslationKeys.call: 'Call',
  TranslationKeys.chat: 'Chat',
  TranslationKeys.video: 'Video',
  TranslationKeys.personalSignature: 'Personal signature',
  TranslationKeys.online: 'Online',

  // Settings & Language
  TranslationKeys.language: 'Language',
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
  TranslationKeys.chatClearConfirmMessage: 'Are you sure to clear the chat history with this user?',
  TranslationKeys.chatClearConfirmButton: 'Confirm',
  TranslationKeys.chatClearCloseButton: 'Closed',

  // Call related
  TranslationKeys.callCalling: 'Calling, please wait',
  TranslationKeys.callVideoPrice: 'Video call: @price coins/min',
  TranslationKeys.callHangup: 'Hang up',
  TranslationKeys.callHangupConfirm: 'Are you sure to hang up?',
  TranslationKeys.callContinue: 'Continue call',
  TranslationKeys.callFreeRetentionTitle: "Wait, don't go just yet! You still have @seconds s of @freeText video call time left.",
  TranslationKeys.callFreeText: 'FREE',
  TranslationKeys.callAccept: 'Accept',
  TranslationKeys.callCamera: 'Camera',
  TranslationKeys.callCameraOffHint: 'You have turned off the camera',
  TranslationKeys.callCameraOn: 'Camera On',
  TranslationKeys.callCameraOff: 'Camera Off',
  TranslationKeys.callEnded: 'The call has ended',
  TranslationKeys.callBusyNoOperation: 'Video call in progress, no operations',
  TranslationKeys.recharge: 'Recharge',

  // Gender
  TranslationKeys.genderMale: 'Male',
  TranslationKeys.genderFemale: 'Female',

  // Profile edit
  TranslationKeys.profileEditTitle: 'Edit Profile',
  TranslationKeys.profileNickname: 'Nickname',
  TranslationKeys.profileGender: 'Gender',
  TranslationKeys.profileSignature: 'Signature',
  TranslationKeys.profileBirth: 'Birthday',
  TranslationKeys.profileSave: 'Save',
  TranslationKeys.profileSaveSuccess: 'Saved successfully',
  TranslationKeys.basicData: 'Basic info',
  TranslationKeys.profileUserId: 'User ID',
  TranslationKeys.profileNationality: 'Nationality',
  TranslationKeys.album: 'Album',
  TranslationKeys.albumSelectFromGallery: 'Select from Gallery',
  TranslationKeys.albumTakePhoto: 'Take Photo',
  TranslationKeys.albumUploadFailed: 'Upload failed, please try again',
  TranslationKeys.albumUploading: 'Uploading...',

  // Text edit page
  TranslationKeys.textEditSave: 'save',
  TranslationKeys.textEditNicknamePlaceholder: 'Enter your nickname',
  TranslationKeys.textEditSignaturePlaceholder: 'Enter your bio',

  // Call records page
  TranslationKeys.closeFriend: 'Close Friend',
  TranslationKeys.closeFriendEmptyTip: 'No close friends yet',
  TranslationKeys.callRecords: 'Call Records',
  TranslationKeys.ingoingCall: 'Ingoing call',
  TranslationKeys.outgoingCall: 'Outgoing call',
  TranslationKeys.callTabMessage: 'Message',
  TranslationKeys.callTabCall: 'Call',
};
