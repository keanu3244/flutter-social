import 'translation_keys.dart';

const Map<String, String> zh = {
  // 网络请求相关
  TranslationKeys.httpConnectTimeout: '连接超时',
  TranslationKeys.httpReceiveTimeout: '接收超时',
  TranslationKeys.httpSendTimeout: '发送超时',
  TranslationKeys.httpCancel: '请求已取消',
  TranslationKeys.networkError: '网络错误',
  TranslationKeys.systemError: '系统错误',
  TranslationKeys.unauthorized: '未授权访问',
  TranslationKeys.forbidden: '访问被禁止',
  TranslationKeys.notFound: '资源未找到',
  TranslationKeys.requestFailed: '请求失败',
  TranslationKeys.internalServerError: '服务器内部错误',

  // 登录相关
  TranslationKeys.loginButton: '登录',
  TranslationKeys.loginAgreement: '登录即表示同意用户协议和隐私政策',
  TranslationKeys.loginFastButton: '快速登录',
  TranslationKeys.loginOrLoginWith: '或使用以下方式登录',
  TranslationKeys.loginCantLogin: '无法登录？',
  TranslationKeys.loginAgreementPrefix: '登录或注册即表示同意',
  TranslationKeys.loginPrivacyPolicy: '《隐私政策》',
  TranslationKeys.loginAgreementAnd: '和',
  TranslationKeys.loginTermsOfService: '《服务条款》',

  // 登录过程提示
  TranslationKeys.loginLoading: '登录中...',
  TranslationKeys.loginSuccess: '登录成功',

  // 登录协议弹窗
  TranslationKeys.loginAgreementDialogTitle: '用户协议',
  TranslationKeys.loginAgreementDialogMessagePrefix: '请先阅读并同意我们的',
  TranslationKeys.loginAgreementDialogMessageSuffix: '。',
  TranslationKeys.loginAgreementDialogConfirm: '同意并继续',
  TranslationKeys.loginAgreementDialogCancel: '取消',

  // 手机号登录
  TranslationKeys.phoneLogin: '手机号登录',
  TranslationKeys.phoneNumber: '手机号',
  TranslationKeys.verificationCode: '验证码',
  TranslationKeys.sendCode: '获取验证码',
  TranslationKeys.resendCode: '重新获取',
  TranslationKeys.phoneLoginButton: '登录',
  TranslationKeys.phoneNumberHint: '请输入手机号',
  TranslationKeys.verificationCodeHint: '请输入验证码',
  TranslationKeys.codeSentSuccess: '验证码已发送',
  TranslationKeys.phoneNumberRequired: '请输入手机号',
  TranslationKeys.verificationCodeRequired: '请输入验证码',

  // 首页 Tab 与公共
  TranslationKeys.tabVideo: '视频',
  TranslationKeys.tabMessage: '消息',
  TranslationKeys.tabMe: '我的',
  TranslationKeys.noData: '暂无数据',

  // 消息页
  TranslationKeys.messageTitle: '消息',
  TranslationKeys.noConversations: '暂无会话',
  TranslationKeys.conversation: '会话',
  TranslationKeys.userWithId: '用户@uid',
  TranslationKeys.msgTypeImage: '[图片]',
  TranslationKeys.msgTypeAudio: '[语音]',
  TranslationKeys.msgTypeGift: '[礼物]',
  TranslationKeys.msgTypeCard: '[卡片]',
  TranslationKeys.msgTypeShareRoom: '[房间分享]',
  TranslationKeys.msgTypeVideoChat: '[视频聊天]',
  TranslationKeys.msgTypeVideo: '[视频]',
  TranslationKeys.msgTypePrivateVideo: '[私密视频]',
  TranslationKeys.msgTypePrivateImage: '[私密图片]',
  TranslationKeys.unsupportedMessageType: '[暂不支持的消息类型]',

  // 通用
  TranslationKeys.commonCancel: '取消',
  TranslationKeys.commonConfirm: '确认',
  TranslationKeys.commonTips: '提示',
  TranslationKeys.commonReport: '举报',
  TranslationKeys.commonViewInformation: '查看资料',
  TranslationKeys.commonBlock: '拉黑',
  TranslationKeys.commonUnblock: '取消拉黑',
  TranslationKeys.commonClearChat: '清空聊天记录',
  TranslationKeys.commonReply: '回复',
  TranslationKeys.chatActionVideo: '视频',
  TranslationKeys.chatActionGift: '礼物',
  TranslationKeys.chatActionCamera: '相机',
  TranslationKeys.chatActionPhoto: '相册',
  TranslationKeys.chatHintSayHello: '打个招呼…',

  // 聊天页
  TranslationKeys.chatLoadMore: '查看更多消息',
  TranslationKeys.chatLoadingHistory: '加载历史记录...',
  TranslationKeys.chatHoldToTalk: '按住 说话',
  TranslationKeys.chatReleaseToSend: '松开 发送',
  TranslationKeys.chatCancelRecording: '已取消',
  TranslationKeys.chatRecordTooShort: '录音时间太短',
  TranslationKeys.chatAudioUnavailable: '语音不可用',
  TranslationKeys.chatRecordSlideUpHint: '松开发送，上滑取消',
  TranslationKeys.chatEmojiRecentsEmpty: '暂无常用表情',
  TranslationKeys.chatEmojiSearchHint: '搜索表情',
  TranslationKeys.chatTranslate: '翻译',
  TranslationKeys.chatTranslating: '正在翻译...',
  TranslationKeys.chatTranslateFailed: '翻译失败，请稍后重试',
  TranslationKeys.giftSendButton: '发送',
  TranslationKeys.giftLoadRetry: '重试',
  TranslationKeys.giftReceived: '已收到',
  TranslationKeys.giftSentYouGift: '送给你 @gift',
  TranslationKeys.giftYouSentGift: '你送出了 @gift',
  TranslationKeys.messageMenuPin: '置顶会话',
  TranslationKeys.messageMenuUnpin: '取消置顶',
  TranslationKeys.messageMenuDelete: '删除该会话',
  TranslationKeys.messageMenuDeleteAll: '删除全部会话',
  TranslationKeys.messageMenuMarkRead: '标记全部已读',
  TranslationKeys.chatCopy: '复制',
  TranslationKeys.copySuccessSimple: '复制成功',

  // 权限相关
  TranslationKeys.permissionDialogTitle: '权限申请',
  TranslationKeys.permissionDialogMessage: '部分权限被永久拒绝，请前往系统设置开启以继续使用相关功能。',
  TranslationKeys.permissionDialogSettings: '前往设置',

  // 个人页（我）
  TranslationKeys.notLoggedIn: '未登录',
  TranslationKeys.idLabel: 'ID: @uid',
  TranslationKeys.copySuccess: '已复制: @text',
  TranslationKeys.wallet: '钱包',
  TranslationKeys.helpAndFeedback: '帮助与反馈',
  TranslationKeys.settings: '设置',
  TranslationKeys.aboutUs: '关于我们',
  TranslationKeys.aboutPrivacyAgreement: '隐私协议',
  TranslationKeys.aboutUserAgreement: '用户协议',
  TranslationKeys.aboutApplicationVersion: '应用版本',
  TranslationKeys.aboutEnterOfficialWebsite: '进入官方网站',
  TranslationKeys.logout: '退出登录',
  TranslationKeys.exitThisAccount: '是否退出当前账号？',

  // 金币商店
  TranslationKeys.coinStore: '金币商店',
  TranslationKeys.coinStoreTitle: '我的金币',
  TranslationKeys.coinStoreHistory: '充值记录',
  TranslationKeys.coinStoreChannels: '充值渠道',
  TranslationKeys.coinStoreNoChannels: '暂无可用渠道',
  TranslationKeys.coinStoreNoProducts: '暂无可选档位',
  TranslationKeys.coinStoreConfirm: '确认充值',
  TranslationKeys.coinStoreTip: '遇到充值问题可联系',
  TranslationKeys.coinStoreCustomerService: '客服',
  TranslationKeys.coinStorePaymentSuccess: '支付成功',
  TranslationKeys.coinStoreFirstChargeBuyNow: '立即购买',
  TranslationKeys.coinStoreFirstChargeBonus: '额外赠送',
  TranslationKeys.coinStoreFirstChargeFaq: '活动规则',
  TranslationKeys.coinStoreFirstChargeRemainingTime: '剩余时间',
  TranslationKeys.coinStoreFirstChargeRuleContent: """1. 活动时间
本次充值优惠活动时间为 [Start Date] 至 [End Date]，期间充值均可享受对应权益。

2. 参与资格
- 活动面向 [App Name/Platform Name] 所有注册用户开放；
- 用户需使用状态正常的有效账号方可参与充值活动。

3. 充值奖励
- 档位 1：
  · 充值 [Amount 1]，可获得 [Reward 1]。示例：充值 10 美元可获赠 100 金币。
- 档位 2：
  · 充值 [Amount 2]，可获得 [Reward 2]。示例：充值 50 美元可获得特别道具及 500 金币。
- 档位 3：
  · 充值 [Amount 3]，可获得 [Reward 3]。示例：充值 100 美元可享 1 个月 VIP + 1000 金币。

4. 发放说明
奖励将在成功充值后 [Time Limit] 内自动发放，例如赠币会在 24 小时内充值到账；道具或 VIP 将即时生效。

5. 条款与条件
平台有权随时修改或取消活动，变更会提前通过站内公告等渠道通知。任何违规刷单或滥用行为将导致奖励取消并可能冻结账号。活动解释权归平台所有。如有疑问请通过 [Contact Information] 联系客服。本活动不可与其他优惠同享，除非另有说明。""",

  // 视频 Tab 页
  TranslationKeys.trending: '推荐',
  TranslationKeys.call: '通话',
  TranslationKeys.chat: '聊天',
  TranslationKeys.video: '视频',
  TranslationKeys.personalSignature: '个性签名',
  TranslationKeys.online: '在线',

  // 设置与语言
  TranslationKeys.language: '语言',
  TranslationKeys.languageEnglish: '英语',
  TranslationKeys.languageChinese: '简体中文',
  TranslationKeys.languageArabic: '阿拉伯语',
  TranslationKeys.languageChanged: '语言已更新',
  TranslationKeys.autoTranslate: '自动翻译',

  // EasyRefresh 文案
  TranslationKeys.erHeaderDrag: '下拉可以刷新',
  TranslationKeys.erHeaderArmed: '释放立即刷新',
  TranslationKeys.erHeaderReady: '即将刷新...',
  TranslationKeys.erHeaderProcessing: '正在刷新...',
  TranslationKeys.erHeaderProcessed: '刷新完成',
  TranslationKeys.erHeaderFailed: '刷新失败',
  TranslationKeys.erHeaderNoMore: '没有更多数据',
  TranslationKeys.erHeaderMessage: '上次更新：%T',

  TranslationKeys.erFooterDrag: '上拉可以加载更多',
  TranslationKeys.erFooterArmed: '释放立即加载',
  TranslationKeys.erFooterReady: '即将加载...',
  TranslationKeys.erFooterProcessing: '正在加载...',
  TranslationKeys.erFooterProcessed: '加载完成',
  TranslationKeys.erFooterFailed: '加载失败',
  TranslationKeys.erFooterNoMore: '没有更多数据',
  TranslationKeys.erFooterMessage: '上次更新：%T',
  TranslationKeys.chatGiftMultiplySymbol: 'x',
  TranslationKeys.chatCardClickToView: '点击查看',
  TranslationKeys.chatClearConfirmMessage: '确定要清空与该用户的聊天记录吗？',
  TranslationKeys.chatClearConfirmButton: '确认',
  TranslationKeys.chatClearCloseButton: '关闭',

  // 通话相关
  TranslationKeys.callCalling: '呼叫中，请稍后',
  TranslationKeys.callVideoPrice: '视频通话：@price 金币/分钟',
  TranslationKeys.callHangup: '挂断',
  TranslationKeys.callHangupConfirm: '确定要挂断吗？',
  TranslationKeys.callContinue: '继续通话',
  TranslationKeys.callFreeRetentionTitle: '别急着走！你还有 @seconds 秒的@freeText视频通话时间。',
  TranslationKeys.callFreeText: '免费',
  TranslationKeys.callAccept: '接听',
  TranslationKeys.callCamera: '摄像头',
  TranslationKeys.callCameraOffHint: '您已关闭摄像头',
  TranslationKeys.callCameraOn: '摄像头已开',
  TranslationKeys.callCameraOff: '摄像头已关',
  TranslationKeys.callEnded: '通话已结束',
  TranslationKeys.callBusyNoOperation: '视频通话进行中，暂无法操作',
  TranslationKeys.recharge: '充值',

  // 性别
  TranslationKeys.genderMale: '男',
  TranslationKeys.genderFemale: '女',

  // 资料编辑
  TranslationKeys.profileEditTitle: '编辑资料',
  TranslationKeys.profileNickname: '昵称',
  TranslationKeys.profileGender: '性别',
  TranslationKeys.profileSignature: '个性签名',
  TranslationKeys.profileBirth: '生日',
  TranslationKeys.profileSave: '保存',
  TranslationKeys.profileSaveSuccess: '保存成功',
  TranslationKeys.basicData: '基本资料',
  TranslationKeys.profileUserId: '用户ID',
  TranslationKeys.profileNationality: '国籍',
  TranslationKeys.album: '相册',
  TranslationKeys.albumSelectFromGallery: '从相册选择',
  TranslationKeys.albumTakePhoto: '拍照',
  TranslationKeys.albumUploadFailed: '上传失败，请重试',
  TranslationKeys.albumUploading: '上传中...',

  // 文本编辑页
  TranslationKeys.textEditSave: '保存',
  TranslationKeys.textEditNicknamePlaceholder: '填写你的昵称',
  TranslationKeys.textEditSignaturePlaceholder: '填写你的个人介绍',

  // 通话记录页
  TranslationKeys.closeFriend: '亲密好友',
  TranslationKeys.closeFriendEmptyTip: '暂无亲密好友',
  TranslationKeys.callRecords: '通话记录',
  TranslationKeys.ingoingCall: '来电',
  TranslationKeys.outgoingCall: '去电',
  TranslationKeys.callTabMessage: '消息',
  TranslationKeys.callTabCall: '通话',
};
