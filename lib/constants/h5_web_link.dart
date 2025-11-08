import 'app.dart';
import '../pages/h5_web/h5_web_arguments.dart';

/// 全局 H5 路由枚举：集中维护 App 内常用的 H5 页面路径
/// 使用示例：
///   final uri = H5WebLink.financeGoldRecord.toUri();
///   await AppRoute.h5web.toNamed(
///     arguments: H5WebArguments(url: uri.toString()),
///   );
enum H5WebLink {
  // 关于/协议
  privacyAgreement('/about/index.html#/privacy-agreement'), // 隐私协议
  userAgreement('/about/index.html#/user-agreement'), // 用户协议

  // 举报 / 帮助 / 邀请
  report('/report/index.html#/index'), // 举报
  helpAndFeedback('/help-and-feedback/index.html#/index'), // 帮助与反馈
  invitation('/invitation/index.html#/index'), // 邀请好友

  // 财务相关
  financeGoldRecord('/finance/index.html#/gold-record'), // 金币流水清单
  financeWithdrawalRecord('/finance/index.html#/withdrawal-record'), // 提现记录
  coinsTransfer('/coiner-transfer-coin/index.html#/'), // 金币转账

  // 管理/数据面板
  h5SuperAdminSystem('/super-admin-system/index.html#/'), // 超级管理员系统
  guildAnchorLiveDataPanel('/live-data-panel/index.html#/'), // 主播侧——数据面板
  guildMasterLiveDataPanel('/live-data-panel/index.html#/guild-master'), // 工会长侧——数据面板

  // 站外跳转 Key
  officialWebsite('official_website'),

  // 兼容历史项
  goldRecord('/finance/index.html#/gold-record'),
  firstDepositRule('/pages/firstDepositRule/index.html');

  const H5WebLink(this.path);
  final String path;
}

extension H5WebLinkX on H5WebLink {
  String get value => path;

  /// 生成完整 H5 Uri
  /// 规则与 GoodsService._buildH5Url 保持一致：app5 → h5
  /// [key] 可用于覆盖当前枚举值，例如服务端下发 H5WebLink 进行跳转。
  Uri toUri({H5WebLink? key}) {
    final String base = AppConstants.h5Url.toString();
    final String replaced =
        base.contains('app5') ? base.replaceFirst('app5', 'h5') : base;
    final String normalizedBase =
        replaced.endsWith('/') ? replaced.substring(0, replaced.length - 1) : replaced;
    final bool isProd = !AppConstants.apiUrl.host.contains('test');
    final String rootOrigin =
        isProd ? normalizedBase.replaceFirst('test', '') : normalizedBase;

    final H5WebLink effectiveKey = key ?? this;
    if (effectiveKey == H5WebLink.officialWebsite) {
      return Uri.parse(rootOrigin.replaceFirst('h5.', ''));
    }

    final String prefix = AppConstants.cvPrefixLowercase;
    final String prefixSegment = prefix.isEmpty ? '' : '/$prefix';
    final String resolvedPath = effectiveKey.path;
    final String normalizedPath =
        resolvedPath.startsWith('/') ? resolvedPath : '/$resolvedPath';
    return Uri.parse('$rootOrigin$prefixSegment$normalizedPath');
  }

  static H5WebLink? fromValue(String v) {
    try {
      return H5WebLink.values.firstWhere((e) => e.path == v);
    } catch (_) {
      return null;
    }
  }
}
