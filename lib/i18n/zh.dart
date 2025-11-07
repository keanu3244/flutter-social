import 'translation_keys.dart';

const Map<String, String> zh = {
  // 网络请求相关
  TranslationKeys.httpConnectTimeout: '连接超时',
  TranslationKeys.httpReceiveTimeout: '接收超时',
  TranslationKeys.httpSendTimeout: '发送超时',
  TranslationKeys.httpCancel: '请求已取消',
  TranslationKeys.networkError: '网络错误',
  TranslationKeys.systemError: '系统错误',
  TranslationKeys.serverError: '服务器错误',
  TranslationKeys.unauthorized: '未授权访问',
  TranslationKeys.forbidden: '访问被禁止',
  TranslationKeys.notFound: '资源未找到',
  TranslationKeys.requestFailed: '请求失败',
  TranslationKeys.internalServerError: '服务器内部错误',

  // 登录相关
  TranslationKeys.appName: 'Inke 1v1 演示',
  TranslationKeys.loginWelcome: '欢迎回来',
  TranslationKeys.loginButton: '登录',
  TranslationKeys.loginAgreement: '登录即表示同意用户协议和隐私政策',

  // 登录过程提示
  TranslationKeys.loginLoading: '登录中...',
  TranslationKeys.loginSuccess: '登录成功',
  TranslationKeys.loginFailed: '登录失败',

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
  TranslationKeys.msgTypeTips: '[提示]',
  TranslationKeys.msgTypeCard: '[卡片]',
  TranslationKeys.msgTypeShareRoom: '[房间分享]',
  TranslationKeys.msgTypeVideoChat: '[视频聊天]',
  TranslationKeys.msgTypeVideo: '[视频]',
  TranslationKeys.msgTypePrivateVideo: '[私密视频]',
  TranslationKeys.msgTypePrivateImage: '[私密图片]',
  TranslationKeys.unsupportedMessageType: '[暂不支持的消息类型]',

  // 通用
  TranslationKeys.commonCancel: '取消',
  TranslationKeys.commonReport: '举报',
  TranslationKeys.commonBlock: '拉黑',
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
  TranslationKeys.chatSyncing: '同步中...',
  TranslationKeys.chatHoldToTalk: '按住 说话',
  TranslationKeys.chatReleaseToSend: '松开 发送',
  TranslationKeys.chatCancelRecording: '已取消',
  TranslationKeys.chatRecordTooShort: '录音时间太短',
  TranslationKeys.chatAudioUnavailable: '语音不可用',
  TranslationKeys.chatRecordSlideUpHint: '松开发送，上滑取消',
  TranslationKeys.chatInputPlaceholder: '发送消息...',
  TranslationKeys.chatSend: '发送',
  TranslationKeys.chatEmojiComingSoon: '表情面板即将上线',
  TranslationKeys.chatEmojiRecentsEmpty: '暂无常用表情',
  TranslationKeys.chatEmojiSearchHint: '搜索表情',
  TranslationKeys.giftTabPopular: '热门',
  TranslationKeys.giftTabLuxury: '豪华',
  TranslationKeys.giftTabFun: '趣味',
  TranslationKeys.giftSendButton: '发送',
  TranslationKeys.giftLoadRetry: '重试',
  TranslationKeys.giftReceived: '已收到',
  TranslationKeys.giftSentYouGift: '送给你 @gift',
  TranslationKeys.giftYouSentGift: '你送出了 @gift',

  // 权限相关
  TranslationKeys.permissionDialogTitle: '权限申请',
  TranslationKeys.permissionDialogMessage: '部分权限被永久拒绝，请前往系统设置开启以继续使用相关功能。',
  TranslationKeys.permissionDialogSettings: '前往设置',

  // 个人页（我）
  TranslationKeys.notLoggedIn: '未登录',
  TranslationKeys.idLabel: 'ID: @uid',
  TranslationKeys.copySuccess: '已复制: @text',
  TranslationKeys.profileDeveloping: '个人中心开发中',
  TranslationKeys.settingsDeveloping: '设置页开发中',
  TranslationKeys.wallet: '钱包',
  TranslationKeys.helpAndFeedback: '帮助与反馈',
  TranslationKeys.settings: '设置',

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
  TranslationKeys.coinStoreLoading: '加载中...',
  TranslationKeys.coinStoreRemainTime: '剩余时间',
  TranslationKeys.coinStoreIapComingSoon: '内购渠道即将上线',
  TranslationKeys.coinStorePaymentSuccess: '支付成功',
  TranslationKeys.coinStoreFirstChargeBuyNow: '立即购买',
  TranslationKeys.coinStoreFirstChargeBonus: '额外赠送',
  TranslationKeys.coinStoreFirstChargeUnavailable: '首充活动暂未开启',
  TranslationKeys.coinStoreFirstChargeFaq: '活动规则',

  // 视频 Tab 页
  TranslationKeys.trending: '推荐',
  TranslationKeys.openProfile: '打开资料：@name (@uid)',
  TranslationKeys.call: '通话',
  TranslationKeys.chat: '聊天',
  TranslationKeys.video: '视频',
  TranslationKeys.personalSignature: '个性签名',
  TranslationKeys.online: '在线',

  // 详情页
  TranslationKeys.detailTitle: '详情',
  TranslationKeys.detailArgs: '详情参数：@args',

  // 视频通话页
  TranslationKeys.videoCallTitle: '视频通话',
  TranslationKeys.waitingOpponent: '等待对方加入...',
  TranslationKeys.preparing: '准备中...',
  TranslationKeys.waitingConnection: '等待连接...',

  // 设置与语言
  TranslationKeys.language: '语言',
  TranslationKeys.languageTitle: '选择语言',
  TranslationKeys.languageFollowSystem: '跟随系统',
  TranslationKeys.languageEnglish: '英语',
  TranslationKeys.languageChinese: '简体中文',
  TranslationKeys.languageArabic: '阿拉伯语',
  TranslationKeys.languageChanged: '语言已更新',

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
};
