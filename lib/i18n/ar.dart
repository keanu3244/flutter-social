import 'translation_keys.dart';

const Map<String, String> ar = {
  // Network request related
  TranslationKeys.httpConnectTimeout: 'انتهت مهلة الاتصال',
  TranslationKeys.httpReceiveTimeout: 'انتهت مهلة الاستلام',
  TranslationKeys.httpSendTimeout: 'انتهت مهلة الإرسال',
  TranslationKeys.httpCancel: 'تم إلغاء الطلب',
  TranslationKeys.networkError: 'خطأ في الشبكة',
  TranslationKeys.systemError: 'خطأ في النظام',
  TranslationKeys.serverError: 'خطأ في الخادم',
  TranslationKeys.unauthorized: 'وصول غير مصرح به',
  TranslationKeys.forbidden: 'الوصول محظور',
  TranslationKeys.notFound: 'المورد غير موجود',
  TranslationKeys.requestFailed: 'فشل الطلب',
  TranslationKeys.internalServerError: 'خطأ داخلي في الخادم',

  // Login related
  TranslationKeys.appName: 'إنكي 1v1 عرض',
  TranslationKeys.loginWelcome: 'مرحبًا بعودتك',
  TranslationKeys.loginButton: 'تسجيل الدخول',
  TranslationKeys.loginAgreement:
      'بتسجيل الدخول فإنك توافق على اتفاقية المستخدم وسياسة الخصوصية',

  // Login process prompts
  TranslationKeys.loginLoading: 'جاري تسجيل الدخول...',
  TranslationKeys.loginSuccess: 'تم تسجيل الدخول بنجاح',
  TranslationKeys.loginFailed: 'فشل تسجيل الدخول',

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
  TranslationKeys.msgTypeTips: '[تنبيه]',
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
  TranslationKeys.chatSyncing: 'جارٍ المزامنة...',
  TranslationKeys.chatHoldToTalk: 'اضغط مع الاستمرار للتحدث',
  TranslationKeys.chatReleaseToSend: 'حرر للإرسال',
  TranslationKeys.chatCancelRecording: 'تم إلغاء التسجيل',
  TranslationKeys.chatRecordTooShort: 'التسجيل قصير جدًا',
  TranslationKeys.chatAudioUnavailable: 'الصوت غير متاح',
  TranslationKeys.chatRecordSlideUpHint: 'حرر للإرسال، اسحب للأعلى للإلغاء',
  TranslationKeys.chatInputPlaceholder: 'اكتب رسالة...',
  TranslationKeys.chatSend: 'إرسال',
  TranslationKeys.chatEmojiComingSoon: 'لوحة الرموز التعبيرية قريبًا',
  TranslationKeys.chatEmojiRecentsEmpty: 'لا توجد رموز حديثة بعد',
  TranslationKeys.chatEmojiSearchHint: 'ابحث عن رمز تعبيري',
  TranslationKeys.chatTranslate: 'ترجمة',
  TranslationKeys.chatTranslating: 'جارٍ الترجمة...',
  TranslationKeys.chatTranslateFailed: 'تعذر إتمام الترجمة',
  TranslationKeys.giftTabPopular: 'شائع',
  TranslationKeys.giftTabLuxury: 'فاخر',
  TranslationKeys.giftTabFun: 'مرح',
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
  TranslationKeys.permissionDialogMessage:
      'تم رفض بعض الأذونات نهائيًا. يرجى تمكينها من إعدادات النظام للمتابعة.',
  TranslationKeys.permissionDialogSettings: 'فتح الإعدادات',

  // Me tab
  TranslationKeys.notLoggedIn: 'غير مسجل الدخول',
  TranslationKeys.idLabel: 'المعرف: @uid',
  TranslationKeys.copySuccess: 'تم النسخ: @text',
  TranslationKeys.profileDeveloping: 'مركز الملف الشخصي قيد التطوير',
  TranslationKeys.settingsDeveloping: 'صفحة الإعدادات قيد التطوير',
  TranslationKeys.wallet: 'المحفظة',
  TranslationKeys.helpAndFeedback: 'مساعدة وملاحظات',
  TranslationKeys.settings: 'الإعدادات',
  TranslationKeys.aboutUs: 'معلومات عنا',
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
  TranslationKeys.coinStoreTip:
      'إذا واجهت مشاكل في إعادة الشحن، يُرجى التواصل مع',
  TranslationKeys.coinStoreCustomerService: 'خدمة العملاء',
  TranslationKeys.coinStoreLoading: 'جارٍ التحميل...',
  TranslationKeys.coinStoreRemainTime: 'الوقت المتبقي',
  TranslationKeys.coinStoreIapComingSoon:
      'قناة الشراء داخل التطبيق قيد الإعداد',
  TranslationKeys.coinStorePaymentSuccess: 'تم الدفع بنجاح',
  TranslationKeys.coinStoreFirstChargeBuyNow: 'اشترِ الآن',
  TranslationKeys.coinStoreFirstChargeBonus: 'مكافأة إضافية',
  TranslationKeys.coinStoreFirstChargeUnavailable:
      'عرض الشحن الأول غير متاح حالياً',
  TranslationKeys.coinStoreFirstChargeFaq: 'قواعد العرض',

  // Video tab
  TranslationKeys.trending: 'الشائع',
  TranslationKeys.openProfile: 'فتح الملف: @name (@uid)',
  TranslationKeys.call: 'اتصال',
  TranslationKeys.chat: 'دردشة',
  TranslationKeys.video: 'فيديو',
  TranslationKeys.personalSignature: 'التوقيع الشخصي',
  TranslationKeys.online: 'متصل',

  // Detail page
  TranslationKeys.detailTitle: 'التفاصيل',
  TranslationKeys.detailArgs: 'وسائط التفاصيل: @args',

  // Video call page
  TranslationKeys.videoCallTitle: 'مكالمة فيديو',
  TranslationKeys.waitingOpponent: 'في انتظار انضمام الطرف الآخر...',
  TranslationKeys.preparing: 'جارٍ التحضير...',
  TranslationKeys.waitingConnection: 'في انتظار الاتصال...',

  // الإعدادات واللغة
  TranslationKeys.language: 'اللغة',
  TranslationKeys.languageTitle: 'اختر اللغة',
  TranslationKeys.languageFollowSystem: 'اتّباع النظام',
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
  TranslationKeys.chatClearConfirmMessage:
      'هل أنت متأكد من مسح سجل الدردشة مع هذا المستخدم؟',
  TranslationKeys.chatClearConfirmButton: 'تأكيد',
  TranslationKeys.chatClearCloseButton: 'إغلاق',

  // متعلق بالمكالمات
  TranslationKeys.callCalling: 'جارٍ الاتصال، يرجى الانتظار',
  TranslationKeys.callVideoPrice: 'مكالمة فيديو: @price عملات/دقيقة',
  TranslationKeys.callHangup: 'إنهاء',
  TranslationKeys.callAccept: 'قبول',
  TranslationKeys.callCamera: 'الكاميرا',
  TranslationKeys.callMic: 'الميكروفون',
  TranslationKeys.callSpeaker: 'مكبر الصوت',
  TranslationKeys.callCameraOffHint: 'لقد أوقفت تشغيل الكاميرا',
  TranslationKeys.callSwitchCamera: 'تبديل',
  TranslationKeys.callEnded: 'تم إنهاء المكالمة',
  // الجنس
  TranslationKeys.genderMale: 'ذكر',
  TranslationKeys.genderFemale: 'أنثى',

  // تعديل الملف الشخصي
  TranslationKeys.profileEditTitle: 'تعديل الملف الشخصي',
  TranslationKeys.profileAvatarUrl: 'رابط الصورة الرمزية',
  TranslationKeys.profileNickname: 'اللقب',
  TranslationKeys.profileGender: 'الجنس',
  TranslationKeys.profileSignature: 'التوقيع الشخصي',
  TranslationKeys.profileBirth: 'تاريخ الميلاد',
  TranslationKeys.profileSave: 'حفظ',
  TranslationKeys.profileSaveSuccess: 'تم الحفظ بنجاح',
  TranslationKeys.profileSaveFailed: 'فشل الحفظ، حاول مرة أخرى لاحقًا',
  TranslationKeys.basicData: 'البيانات الأساسية',
  TranslationKeys.profileUserId: 'معرّف المستخدم',
  TranslationKeys.profileNationality: 'الجنسية',
  TranslationKeys.album: 'الألبوم',
  TranslationKeys.albumAddUrl: 'أدخل رابط الصورة',
  TranslationKeys.albumSelectFromGallery: 'اختر من المعرض',
  TranslationKeys.albumTakePhoto: 'التقط صورة',
  TranslationKeys.albumUploadFailed: 'فشل التحميل، حاول مرة أخرى',
  TranslationKeys.albumUploading: 'جاري التحميل...',

  // صفحة تحرير النص
  TranslationKeys.textEditSave: 'حفظ',
  TranslationKeys.textEditNicknamePlaceholder: 'أدخل اسمك المستعار',
  TranslationKeys.textEditSignaturePlaceholder: 'أدخل نبذة عنك',
};
