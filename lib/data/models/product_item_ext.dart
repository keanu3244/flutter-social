import 'pay_models.dart';

/// ProductItem 扩展方法：提供便捷的金币计算和格式化功能
extension ProductItemExt on ProductItem {
  /// 总金币数（基础金币 + 奖励金币）
  num get totalCoins => (numValue ?? 0) + (totalSysNum ?? 0);

  /// 奖励金币数
  num get bonusCoins => totalSysNum ?? 0;

  /// 基础金币数
  num get baseCoins => numValue ?? 0;

  /// 是否有奖励
  bool get hasBonus => bonusCoins > 0;

  /// 格式化金币数量：整数去除小数点，小数保留两位
  static String formatCoins(num value) {
    return value % 1 == 0 ? value.toStringAsFixed(0) : value.toStringAsFixed(2);
  }

  /// 格式化价格：分转元，保留两位小数
  static String formatPrice(num cents) {
    return (cents / 100).toStringAsFixed(2);
  }

  /// 格式化后的总金币数
  String get formattedTotalCoins => formatCoins(totalCoins);

  /// 格式化后的奖励金币数
  String get formattedBonusCoins => formatCoins(bonusCoins);

  /// 格式化后的基础金币数
  String get formattedBaseCoins => formatCoins(baseCoins);

  /// 格式化后的支付金额（带货币符号）
  String formattedPayPrice([String? currency]) {
    final symbol = currency ?? currencySymbol ?? '';
    return '$symbol${formatPrice(payMoney ?? 0)}';
  }

  /// 格式化后的原价（带货币符号）
  String formattedOriginPrice([String? currency]) {
    final symbol = currency ?? currencySymbol ?? '';
    return '$symbol${formatPrice(originMoney ?? 0)}';
  }

  /// 是否显示原价（需要满足：启用原价 && 原价大于0）
  bool get shouldShowOriginPrice =>
      (isUseOriginMoney == true) && (originMoney ?? 0) > 0;
}
