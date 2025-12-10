import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/h5_web_link.dart';
import '../../core/logger/app_logger.dart';
import '../../core/utils/device_info/app_info_utils.dart';
import '../../core/utils/device_info/device_info_model.dart';
import '../../routes/app_routes.dart';
import '../h5_web/h5_web_arguments.dart';

/// 关于我们页面逻辑
class AboutUsLogic extends GetxController {
  /// App 信息（名称、版本等）
  final Rxn<AppInfo> appInfo = Rxn<AppInfo>(AppInfoUtils.cachedAppInfo);

  @override
  void onInit() {
    super.onInit();
    _loadAppInfo();
  }

  /// 跳转到 H5 页面
  void openH5(H5WebLink link) {
    final uri = link.toUri();
    if (link == H5WebLink.officialWebsite) {
      _launchExternal(uri);
      return;
    }
    AppRoute.h5web.toNamed(
      arguments: H5WebArguments(
        url: uri.toString(),
        isAppendedOriginalParams: true,
      ),
    );
  }

  String get appName => appInfo.value?.appName ?? '';

  String get versionLabel => appInfo.value?.version ?? '--';

  Future<void> _loadAppInfo() async {
    try {
      final info = await AppInfoUtils.getAppInfo();
      appInfo.value = info;
    } catch (e, s) {
      appLogger.logger.e(
        '获取应用信息失败',
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> _launchExternal(Uri uri) async {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) {
      appLogger.logger.w('外部浏览器打开失败: $uri');
    }
  }
}
