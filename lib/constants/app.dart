import 'dart:io';

import '../core/utils/device_info/app_info_utils.dart';
import '../data/models/app_options.dart';

class AppConstants {
  static String get cv => 'YOCALL${AppInfoUtils.cachedAppInfo?.version}0_${Platform.isIOS ? "Iphone" : "Android"}';

  /// 解析 cv 前缀（大写字母）并转换为小写，用于构建 H5 域名路径段
  static String get cvPrefixLowercase {
    final match = RegExp(r'^[A-Z]+').firstMatch(cv);
    return match != null ? match.group(0)!.toLowerCase() : '';
  }

  static String get ikAppId => Platform.isIOS ? 'aXBhcnR5OlpFU1RP' : 'aXBhcnR5OllPQ0FMTA';

  static String get cc => 'TG000009999';

  /// 域名
  static String get domain => 'useyocall.com';

  /// 业务接口请求域名
  static Uri get apiUrl => Uri.parse('https://testservice.$domain');

  static Uri get h5Url => Uri.parse('https://testapp5.$domain');

  static String get pushAppName => 'yocall';

  static String get afAppId => ''; // 替换为实际的 AppsFlyer App ID (iOS)
  static String get afTemplateId => "e7Ws";

  /// AppsFlyer OneLink 域名
  static String get afOneLink => 'https://yocall.onelink.me';

  /// AppsFlyer Deep Link Scheme
  static String get afRoute => 'afyocall://app';

  static AgwEnvironmentOptions get agw => AgwEnvironmentOptions(
    secretKey: 'b7c2e9743e949a1d',
    secretId: 'd28f922307478b6916581d21',
    host: 'https://agw.useyocall.com',
  );
}
