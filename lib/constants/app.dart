import '../core/utils/device_info/app_info_utils.dart';

class AppConstants {
  static String get cv =>
      'MOTOMEET${AppInfoUtils.cachedAppInfo?.version}_Iphone';
  static String get ikAppId => 'aXBhcnR5Ok1PVE9NRUVU';
  static String get cc => 'TG000009999';

  /// 域名
  static String get domain => 'mottomeet.com';

  /// 业务接口请求域名
  static String get apiUrl => 'https://testservice.${domain}';
  static String get h5Url => 'https://testapp5.${domain}/#/';
  static const String pushAppName = 'feelink';
  static const String afDevKey = 'your_af_dev_key'; // 替换为实际的 AppsFlyer Dev Key
  static const String afAppId =
      'your_af_app_id'; // 替换为实际的 AppsFlyer App ID (iOS)
}
