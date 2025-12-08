import 'translation_keys.dart';

const Map<String, String> ar = {
  // Network request related
  TranslationKeys.httpConnectTimeout: 'انتهت مهلة الاتصال',
  TranslationKeys.httpReceiveTimeout: 'انتهت مهلة الاستلام',
  TranslationKeys.httpSendTimeout: 'انتهت مهلة الإرسال',
  TranslationKeys.httpCancel: 'تم إلغاء الطلب',
  TranslationKeys.networkError: 'خطأ في الشبكة',
  TranslationKeys.systemError: 'خطأ في النظام',
  TranslationKeys.unauthorized: 'وصول غير مصرح به',
  TranslationKeys.forbidden: 'الوصول محظور',
  TranslationKeys.notFound: 'المورد غير موجود',
  TranslationKeys.requestFailed: 'فشل الطلب',
  TranslationKeys.internalServerError: 'خطأ داخلي في الخادم',

  // Login related
  TranslationKeys.loginButton: 'تسجيل الدخول',
  TranslationKeys.loginAgreement: 'بتسجيل الدخول فإنك توافق على اتفاقية المستخدم وسياسة الخصوصية',
  TranslationKeys.loginFastButton: 'تسجيل دخول سريع',
  TranslationKeys.loginOrLoginWith: 'أو سجّل الدخول عبر',
  TranslationKeys.loginCantLogin: 'لا يمكنك تسجيل الدخول؟',
  TranslationKeys.loginAgreementPrefix: 'بالتسجيل فإنك توافق على ',
  TranslationKeys.loginPrivacyPolicy: 'سياسة الخصوصية ',
  TranslationKeys.loginAgreementAnd: 'و ',
  TranslationKeys.loginTermsOfService: 'شروط الخدمة',

  // Login process prompts
  TranslationKeys.loginLoading: 'جاري تسجيل الدخول...',
  TranslationKeys.loginSuccess: 'تم تسجيل الدخول بنجاح',

  // Login agreement dialog
  TranslationKeys.loginAgreementDialogTitle: 'اتفاقية المستخدم',
  TranslationKeys.loginAgreementDialogMessagePrefix: 'يرجى قراءة والموافقة على ',
  TranslationKeys.loginAgreementDialogMessageSuffix: ' قبل المتابعة.',
  TranslationKeys.loginAgreementDialogConfirm: 'موافق والمتابعة',
  TranslationKeys.loginAgreementDialogCancel: 'إلغاء',

  // Phone login
  TranslationKeys.phoneLogin: 'تسجيل الدخول بالهاتف',
  TranslationKeys.phoneNumber: 'رقم الهاتف',
  TranslationKeys.verificationCode: 'رمز التحقق',
  TranslationKeys.sendCode: 'إرسال الرمز',
  TranslationKeys.resendCode: 'إعادة إرسال',
  TranslationKeys.phoneLoginButton: 'تسجيل الدخول',
  TranslationKeys.phoneNumberHint: 'أدخل رقم هاتفك',
  TranslationKeys.verificationCodeHint: 'أدخل رمز التحقق',
  TranslationKeys.codeSentSuccess: 'تم إرسال رمز التحقق',
  TranslationKeys.phoneNumberRequired: 'الرجاء إدخال رقم الهاتف',
  TranslationKeys.verificationCodeRequired: 'الرجاء إدخال رمز التحقق',

  // Home tabs & common
  TranslationKeys.tabVideo: 'فيديو',
  TranslationKeys.tabMessage: 'رسائل',
  TranslationKeys.tabMe: 'أنا',
  TranslationKeys.noData: 'لا توجد بيانات',

  // Message page
  TranslationKeys.messageTitle: 'الرسائل',
  TranslationKeys.noConversations: 'لا توجد محادثات',
  TranslationKeys.conversation: 'محادثة',
  TranslationKeys.userWithId: 'المستخدم@uid',
  TranslationKeys.msgTypeImage: '[صورة]',
  TranslationKeys.msgTypeAudio: '[صوت]',
  TranslationKeys.msgTypeGift: '[هدية]',
  TranslationKeys.msgTypeCard: '[بطاقة]',
  TranslationKeys.msgTypeShareRoom: '[مشاركة غرفة]',
  TranslationKeys.msgTypeVideoChat: '[مكالمة فيديو]',
  TranslationKeys.msgTypeVideo: '[فيديو]',
  TranslationKeys.msgTypePrivateVideo: '[فيديو خاص]',
  TranslationKeys.msgTypePrivateImage: '[صورة خاصة]',
  TranslationKeys.unsupportedMessageType: '[رسالة غير مدعومة]',

  // عام
  TranslationKeys.commonCancel: 'إلغاء',
  TranslationKeys.commonConfirm: 'تأكيد',
  TranslationKeys.commonTips: 'تنبيه',
  TranslationKeys.commonReport: 'إبلاغ',
  TranslationKeys.commonViewInformation: 'عرض المعلومات',
  TranslationKeys.commonBlock: 'حظر',
  TranslationKeys.commonUnblock: 'إلغاء الحظر',
  TranslationKeys.commonClearChat: 'مسح سجل الدردشة',
  TranslationKeys.commonReply: 'رد',
  TranslationKeys.chatActionVideo: 'فيديو',
  TranslationKeys.chatActionGift: 'هدية',
  TranslationKeys.chatActionCamera: 'كاميرا',
  TranslationKeys.chatActionPhoto: 'صور',
  TranslationKeys.chatHintSayHello: 'قل مرحبًا…',

  // صفحة الدردشة
  TranslationKeys.chatLoadMore: 'عرض رسائل أقدم',
  TranslationKeys.chatLoadingHistory: 'جارٍ تحميل السجل...',
  TranslationKeys.chatHoldToTalk: 'اضغط مع الاستمرار للتحدث',
  TranslationKeys.chatReleaseToSend: 'حرر للإرسال',
  TranslationKeys.chatCancelRecording: 'تم إلغاء التسجيل',
  TranslationKeys.chatRecordTooShort: 'التسجيل قصير جدًا',
  TranslationKeys.chatAudioUnavailable: 'الصوت غير متاح',
  TranslationKeys.chatRecordSlideUpHint: 'حرر للإرسال، اسحب للأعلى للإلغاء',
  TranslationKeys.chatEmojiRecentsEmpty: 'لا توجد رموز حديثة بعد',
  TranslationKeys.chatEmojiSearchHint: 'ابحث عن رمز تعبيري',
  TranslationKeys.chatTranslate: 'ترجمة',
  TranslationKeys.chatTranslating: 'جارٍ الترجمة...',
  TranslationKeys.chatTranslateFailed: 'تعذر إتمام الترجمة',
  TranslationKeys.giftSendButton: 'إرسال',
  TranslationKeys.giftLoadRetry: 'إعادة المحاولة',
  TranslationKeys.giftReceived: 'تم الاستلام',
  TranslationKeys.giftSentYouGift: 'أرسل لك @gift',
  TranslationKeys.giftYouSentGift: 'لقد أرسلت @gift',
  TranslationKeys.messageMenuPin: 'تثبيت المحادثة',
  TranslationKeys.messageMenuUnpin: 'إلغاء تثبيت المحادثة',
  TranslationKeys.messageMenuDelete: 'حذف هذه المحادثة',
  TranslationKeys.messageMenuDeleteAll: 'حذف جميع المحادثات',
  TranslationKeys.messageMenuMarkRead: 'وضع علامة مقروء للجميع',
  TranslationKeys.chatCopy: 'نسخ',
  TranslationKeys.copySuccessSimple: 'تم النسخ',

  // Permissions
  TranslationKeys.permissionDialogTitle: 'طلب الإذن',
  TranslationKeys.permissionDialogMessage: 'تم رفض بعض الأذونات نهائيًا. يرجى تمكينها من إعدادات النظام للمتابعة.',
  TranslationKeys.permissionDialogSettings: 'فتح الإعدادات',

  // Me tab
  TranslationKeys.notLoggedIn: 'غير مسجل الدخول',
  TranslationKeys.idLabel: 'المعرف: @uid',
  TranslationKeys.copySuccess: 'تم النسخ: @text',
  TranslationKeys.wallet: 'المحفظة',
  TranslationKeys.helpAndFeedback: 'مساعدة وملاحظات',
  TranslationKeys.settings: 'الإعدادات',
  TranslationKeys.aboutUs: 'معلومات عنا',
  TranslationKeys.aboutPrivacyAgreement: 'اتفاقية الخصوصية',
  TranslationKeys.aboutUserAgreement: 'اتفاقية المستخدم',
  TranslationKeys.aboutApplicationVersion: 'إصدار التطبيق',
  TranslationKeys.aboutEnterOfficialWebsite: 'الدخول إلى الموقع الرسمي',
  TranslationKeys.logout: 'تسجيل الخروج',
  TranslationKeys.exitThisAccount: 'هل تريد تسجيل الخروج من هذا الحساب؟',

  // متجر العملات
  TranslationKeys.coinStore: 'متجر العملات',
  TranslationKeys.coinStoreTitle: 'عملاتي',
  TranslationKeys.coinStoreHistory: 'السجل',
  TranslationKeys.coinStoreChannels: 'قنوات إعادة الشحن',
  TranslationKeys.coinStoreNoChannels: 'لا توجد قنوات متاحة',
  TranslationKeys.coinStoreNoProducts: 'لا توجد باقات متاحة',
  TranslationKeys.coinStoreConfirm: 'تأكيد إعادة الشحن',
  TranslationKeys.coinStoreTip: 'إذا واجهت مشاكل في إعادة الشحن، يُرجى التواصل مع',
  TranslationKeys.coinStoreCustomerService: 'خدمة العملاء',
  TranslationKeys.coinStorePaymentSuccess: 'تم الدفع بنجاح',
  TranslationKeys.coinStoreFirstChargeBuyNow: 'اشترِ الآن',
  TranslationKeys.coinStoreFirstChargeBonus: 'مكافأة إضافية',
  TranslationKeys.coinStoreFirstChargeFaq: 'قواعد العرض',
  TranslationKeys.coinStoreFirstChargeRemainingTime: 'الوقت المتبقي',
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
  TranslationKeys.trending: 'الشائع',
  TranslationKeys.call: 'اتصال',
  TranslationKeys.chat: 'دردشة',
  TranslationKeys.video: 'فيديو',
  TranslationKeys.personalSignature: 'التوقيع الشخصي',
  TranslationKeys.online: 'متصل',

  // الإعدادات واللغة
  TranslationKeys.language: 'اللغة',
  TranslationKeys.languageEnglish: 'الإنجليزية',
  TranslationKeys.languageChinese: 'الصينية المبسطة',
  TranslationKeys.languageArabic: 'العربية',
  TranslationKeys.languageChanged: 'تم تحديث اللغة',
  TranslationKeys.autoTranslate: 'ترجمة تلقائية',

  // EasyRefresh نصوص
  TranslationKeys.erHeaderDrag: 'اسحب للأسفل للتحديث',
  TranslationKeys.erHeaderArmed: 'حرر للتحديث',
  TranslationKeys.erHeaderReady: 'سيتم التحديث قريبًا...',
  TranslationKeys.erHeaderProcessing: 'جارٍ التحديث...',
  TranslationKeys.erHeaderProcessed: 'اكتمل التحديث',
  TranslationKeys.erHeaderFailed: 'فشل التحديث',
  TranslationKeys.erHeaderNoMore: 'لا مزيد من البيانات',
  TranslationKeys.erHeaderMessage: 'آخر تحديث: %T',

  TranslationKeys.erFooterDrag: 'اسحب للأعلى لتحميل المزيد',
  TranslationKeys.erFooterArmed: 'حرر للتحميل',
  TranslationKeys.erFooterReady: 'سيتم التحميل قريبًا...',
  TranslationKeys.erFooterProcessing: 'جارٍ التحميل...',
  TranslationKeys.erFooterProcessed: 'اكتمل التحميل',
  TranslationKeys.erFooterFailed: 'فشل التحميل',
  TranslationKeys.erFooterNoMore: 'لا مزيد من البيانات',
  TranslationKeys.erFooterMessage: 'آخر تحديث: %T',
  TranslationKeys.chatGiftMultiplySymbol: 'x',
  TranslationKeys.chatCardClickToView: 'انقر للعرض',
  TranslationKeys.chatClearConfirmMessage: 'هل أنت متأكد من مسح سجل الدردشة مع هذا المستخدم؟',
  TranslationKeys.chatClearConfirmButton: 'تأكيد',
  TranslationKeys.chatClearCloseButton: 'إغلاق',

  // متعلق بالمكالمات
  TranslationKeys.callCalling: 'جارٍ الاتصال، يرجى الانتظار',
  TranslationKeys.callVideoPrice: 'مكالمة فيديو: @price عملات/دقيقة',
  TranslationKeys.callHangup: 'إنهاء',
  TranslationKeys.callHangupConfirm: 'هل أنت متأكد من إنهاء المكالمة؟',
  TranslationKeys.callContinue: 'متابعة المكالمة',
  TranslationKeys.callFreeRetentionTitle: 'انتظر، لا تذهب الآن! لا يزال لديك @seconds ثانية من وقت مكالمة الفيديو @freeText.',
  TranslationKeys.callFreeText: 'المجانية',
  TranslationKeys.callAccept: 'قبول',
  TranslationKeys.callCamera: 'الكاميرا',
  TranslationKeys.callCameraOffHint: 'لقد أوقفت تشغيل الكاميرا',
  TranslationKeys.callCameraOn: 'الكاميرا مفعلة',
  TranslationKeys.callCameraOff: 'الكاميرا معطلة',
  TranslationKeys.callEnded: 'تم إنهاء المكالمة',
  TranslationKeys.callBusyNoOperation: 'مكالمة فيديو قيد التقدم، لا يمكن تنفيذ عمليات',
  TranslationKeys.recharge: 'إعادة الشحن',

  // الجنس
  TranslationKeys.genderMale: 'ذكر',
  TranslationKeys.genderFemale: 'أنثى',

  // تعديل الملف الشخصي
  TranslationKeys.profileEditTitle: 'تعديل الملف الشخصي',
  TranslationKeys.profileNickname: 'اللقب',
  TranslationKeys.profileGender: 'الجنس',
  TranslationKeys.profileSignature: 'التوقيع الشخصي',
  TranslationKeys.profileBirth: 'تاريخ الميلاد',
  TranslationKeys.profileSave: 'حفظ',
  TranslationKeys.profileSaveSuccess: 'تم الحفظ بنجاح',
  TranslationKeys.basicData: 'البيانات الأساسية',
  TranslationKeys.profileUserId: 'معرّف المستخدم',
  TranslationKeys.profileNationality: 'الجنسية',
  TranslationKeys.album: 'الألبوم',
  TranslationKeys.albumSelectFromGallery: 'اختر من المعرض',
  TranslationKeys.albumTakePhoto: 'التقط صورة',
  TranslationKeys.albumUploadFailed: 'فشل التحميل، حاول مرة أخرى',
  TranslationKeys.albumUploading: 'جاري التحميل...',

  // صفحة تحرير النص
  TranslationKeys.textEditSave: 'حفظ',
  TranslationKeys.textEditNicknamePlaceholder: 'أدخل اسمك المستعار',
  TranslationKeys.textEditSignaturePlaceholder: 'أدخل نبذة عنك',

  // صفحة سجل المكالمات
  TranslationKeys.closeFriend: 'صديق مقرب',
  TranslationKeys.closeFriendEmptyTip: 'لا يوجد أصدقاء مقربون بعد',
  TranslationKeys.callRecords: 'سجل المكالمات',
  TranslationKeys.ingoingCall: 'مكالمة واردة',
  TranslationKeys.outgoingCall: 'مكالمة صادرة',
  TranslationKeys.callTabMessage: 'رسائل',
  TranslationKeys.callTabCall: 'مكالمة',
};
