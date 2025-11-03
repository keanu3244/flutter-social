import '../../../data/models/pay_models.dart';

/// 首充状态模型：用于描述首充弹窗/横幅所需的UI数据
class FirstChargeState {
  const FirstChargeState({
    required this.loading,
    required this.available,
    required this.products,
    required this.selectedIndex,
    required this.countdownSeconds,
    this.errorMessage,
  });

  final bool loading;
  final bool available;
  final List<ProductItem> products;
  final int selectedIndex;
  final int countdownSeconds;
  final String? errorMessage;

  /// 初始状态：无数据且未展示首充
  factory FirstChargeState.initial() => const FirstChargeState(
        loading: false,
        available: false,
        products: <ProductItem>[],
        selectedIndex: 0,
        countdownSeconds: 0,
      );

  /// 当前选中的首充商品，若不存在则返回 null
  ProductItem? get currentProduct {
    if (products.isEmpty) return null;
    final int safeIndex =
        selectedIndex.clamp(0, products.length - 1).toInt();
    return products[safeIndex];
  }

  /// 是否存在倒计时
  bool get hasCountdown => countdownSeconds > 0;

  /// 倒计时文本：格式与旧实现保持一致
  String get countdownText {
    final int seconds = countdownSeconds;
    if (seconds <= 0) return '00:00';
    final Duration duration = Duration(seconds: seconds);
    final int hours = duration.inHours;
    final int minutes = duration.inMinutes.remainder(60);
    final int secs = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:'
          '${minutes.toString().padLeft(2, '0')}:'
          '${secs.toString().padLeft(2, '0')}';
    }
    return '00:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  FirstChargeState copyWith({
    bool? loading,
    bool? available,
    List<ProductItem>? products,
    int? selectedIndex,
    int? countdownSeconds,
    Object? errorMessage = _sentinel,
  }) {
    final String? nextErrorMessage = identical(errorMessage, _sentinel)
        ? this.errorMessage
        : errorMessage as String?;
    return FirstChargeState(
      loading: loading ?? this.loading,
      available: available ?? this.available,
      products: products ?? this.products,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      countdownSeconds: countdownSeconds ?? this.countdownSeconds,
      errorMessage: nextErrorMessage,
    );
  }
}

// ignore: constant_identifier_names
const Object _sentinel = Object();
