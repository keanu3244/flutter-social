import 'dart:io';

import '../core/utils/device_info/app_info_utils.dart';
import '../data/models/app_options.dart';

class AppConstants {
  static String get cv =>
      'MOTOMEET${AppInfoUtils.cachedAppInfo?.version}0_${ Platform.isIOS ? "Iphone" : "Android"}';

  /// 解析 cv 前缀（大写字母）并转换为小写，用于构建 H5 域名路径段
  static String get cvPrefixLowercase {
    final match = RegExp(r'^[A-Z]+').firstMatch(cv);
    return match != null ? match.group(0)!.toLowerCase() : '';
  }

  static String get ikAppId => Platform.isIOS ? 'aXBhcnR5OlpFU1RP' : 'aXBhcnR5OlZJUEFSVFk';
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
