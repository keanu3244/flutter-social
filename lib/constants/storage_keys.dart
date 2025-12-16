/// 本地存储键枚举，统一维护所有持久化键值
enum StorageKey {
  /// 授权 Session
  authSession('auth_session'),

  /// 用户 UID
  userUid('user_uid'),

  orderCreateList('orderCreateList'),

  /// 语言偏好
  languageCode('language_code'),

  /// 自动翻译开关
  autoTranslateText('auto_translate_text'),

  /// 通话默认摄像头开关偏好（true=开，false=关）
  cameraPreferredOn('camera_preferred_on'),

  /// AF邀请uid
  appsFlyerInviteUid('appsFlyerInviteUid'),

  /// AF归因数据
  appsFlyerData('appsFlyerData'),

  /// ios推送设备token
  apnsDeviceToken('apnsDeviceToken'),

  /// 首页主播推荐列表缓存（仅缓存最新一页）
  /// 说明：为保障兼容性，键名增加版本号，后续结构调整只需升级版本后缀。
  homeRecommendListCache('home_recommend_list_cache_v1'),

  /// 登录协议确认状态（用户是否已同意协议）
  loginAgreementAccepted('login_agreement_accepted'),

  /// 首页标签配置缓存
  homeIndexTagCache('home_index_tag_cache_v1');

  const StorageKey(this.value);

  /// 对应的实际存储键名
  final String value;
}
