import '../core/utils/device_info/app_info_utils.dart';
import '../data/models/app_options.dart';

class AppConstants {
  static String get cv =>
      'MOTOMEET${AppInfoUtils.cachedAppInfo?.version}0_Iphone';
  static String get ikAppId => 'aXBhcnR5OlpFU1RP';
  static String get cc => 'TG000009999';

  /// 域名
  static String get domain => 'mottomeet.com';

  /// 业务接口请求域名
  static Uri get apiUrl => Uri.parse('https://testservice.$domain');
  static Uri get h5Url => Uri.parse('https://testapp5.$domain');
  static String get pushAppName => 'feelink';
  static String get afDevKey =>
      'DgrfYCPy88az9LdZp8Ghdn'; // 替换为实际的 AppsFlyer Dev Key
  static String get afAppId => '6503039547'; // 替换为实际的 AppsFlyer App ID (iOS)
  static String get afTemplateId => "tH1m";
  static String get afRoute => 'mottomeet://app';
  static Uri get privacyUrl => Uri.parse('https://www.baidu.com');
  static Uri get termsOfServiceUrl => Uri.parse('https://www.baidu.com');

  static AgwEnvironmentOptions get agw => AgwEnvironmentOptions(
    secretKey: '73fe7f636022b0a7',
    secretId: '19fab7c61e16579c3d2d1558',
    host: 'https://testagw.joinlumihihi.com',
  );
}
