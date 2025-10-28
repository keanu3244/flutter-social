import '../../data/models/gift_models.dart';

/// 礼物选择信息，记录当前选中的 Tab 与礼物索引。
class GiftSelection {
  const GiftSelection({required this.tabIndex, required this.giftIndex});

  final int tabIndex;
  final int giftIndex;

  GiftWallItem? resolveGift(List<GiftWallTabItem> tabs) {
    if (tabIndex < 0 || tabIndex >= tabs.length) return null;
    final List<GiftWallItem> gifts = tabs[tabIndex].gifts;
    if (giftIndex < 0 || giftIndex >= gifts.length) return null;
    return gifts[giftIndex];
  }
}

/// 礼物墙视图状态快照。
class GiftWallViewState {
  const GiftWallViewState({
    required this.loading,
    required this.errorMessage,
    required this.tabs,
    required this.currentTabIndex,
    required this.selection,
    required this.quantity,
    required this.quantityOptions,
  });

  const GiftWallViewState.initial()
    : loading = false,
      errorMessage = null,
      tabs = const <GiftWallTabItem>[],
      currentTabIndex = 0,
      selection = null,
      quantity = 1,
      quantityOptions = const <int>[1];

  final bool loading;
  final String? errorMessage;
  final List<GiftWallTabItem> tabs;
  final int currentTabIndex;
  final GiftSelection? selection;
  final int quantity;
  final List<int> quantityOptions;

  GiftWallItem? get selectedGift => selection?.resolveGift(tabs);

  GiftWallViewState copyWith({
    bool? loading,
    Object? errorMessage = _sentinel,
    List<GiftWallTabItem>? tabs,
    int? currentTabIndex,
    Object? selection = _sentinel,
    int? quantity,
    List<int>? quantityOptions,
  }) {
    return GiftWallViewState(
      loading: loading ?? this.loading,
      errorMessage: identical(errorMessage, _sentinel)
          ? this.errorMessage
          : errorMessage as String?,
      tabs: tabs ?? this.tabs,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      selection: identical(selection, _sentinel)
          ? this.selection
          : selection as GiftSelection?,
      quantity: quantity ?? this.quantity,
      quantityOptions: quantityOptions ?? this.quantityOptions,
    );
  }
}

const Object _sentinel = Object();
