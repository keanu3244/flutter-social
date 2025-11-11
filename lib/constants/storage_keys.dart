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
  apnsDeviceToken('apnsDeviceToken');

  const StorageKey(this.value);

  /// 对应的实际存储键名
  final String value;
}
