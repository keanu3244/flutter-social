import 'package:get/get.dart';

import '../../data/models/gift_models.dart';
import 'gift_wall_repository.dart';
import 'gift_wall_state.dart';

/// 礼物墙控制器，负责管理列表加载、选中状态与数量。
class GiftWallController extends GetxController {
  GiftWallController({
    required this.fromType,
    GiftWallRepository? repository,
    this.initialQuantity = 1,
  }) : _repository = repository ?? GiftWallRepository();

  final GiftFromType fromType;
  final GiftWallRepository _repository;
  final int initialQuantity;

  static final List<int> _defaultQuantityOptions = List<int>.unmodifiable(
    List<int>.generate(99, (int index) => index + 1),
  );

  final Rx<GiftWallViewState> _state = const GiftWallViewState.initial().obs;

  /// 可供视图层订阅的响应式状态。
  Rx<GiftWallViewState> get stateRx => _state;

  GiftWallViewState get state => _state.value;

  /// 是否正在加载。
  bool get isLoading => state.loading;

  /// 当前选中的礼物。
  GiftWallItem? get selectedGift => state.selectedGift;

  /// 初始化或刷新礼物数据。
  Future<void> load({bool force = false}) async {
    if (state.loading && !force) return;
    _state.value = state.copyWith(loading: true, errorMessage: null);
    try {
      final GiftWallSnapshot snapshot = await _repository.fetchGiftWall(
        fromType,
        force: force,
      );
      final List<GiftWallTabItem> tabs = snapshot.tabs;

      int currentTabIndex = state.currentTabIndex;
      GiftSelection? selection = state.selection;

      if (tabs.isEmpty) {
        currentTabIndex = 0;
        selection = null;
      } else {
        currentTabIndex = currentTabIndex.clamp(0, tabs.length - 1);
        final List<GiftWallItem> gifts = tabs[currentTabIndex].gifts;
        if (gifts.isEmpty) {
          selection = null;
        } else {
          final int giftIndex = (selection?.giftIndex ?? 0).clamp(
            0,
            gifts.length - 1,
          );
          selection = GiftSelection(
            tabIndex: currentTabIndex,
            giftIndex: giftIndex,
          );
        }
      }

      final GiftWallItem? gift = selection?.resolveGift(tabs);
      final List<int> quantityOptions = _resolveQuantityOptions(gift);
      final int baseQuantity = selection == null
          ? initialQuantity
          : state.quantity;
      final int quantity = _normalizeQuantity(baseQuantity, quantityOptions);
      _state.value = GiftWallViewState(
        loading: false,
        errorMessage: null,
        tabs: tabs,
        currentTabIndex: currentTabIndex,
        selection: selection,
        quantity: quantity,
        quantityOptions: quantityOptions,
      );
    } catch (error) {
      _state.value = state.copyWith(
        loading: false,
        errorMessage: error.toString(),
      );
    }
  }

  /// 切换 Tab 索引，由视图层 TabController 触发。
  void onTabChanged(int index) {
    if (index < 0 || index >= state.tabs.length) return;
    if (index == state.currentTabIndex) return;
    final GiftSelection? previousSelection = state.selection;
    GiftSelection? nextSelection = previousSelection;
    if (previousSelection == null) {
      final List<GiftWallItem> gifts = state.tabs[index].gifts;
      if (gifts.isNotEmpty) {
        nextSelection = GiftSelection(tabIndex: index, giftIndex: 0);
      }
    }
    final GiftWallItem? gift = nextSelection?.resolveGift(state.tabs);
    final List<int> quantityOptions = gift != null
        ? _resolveQuantityOptions(gift)
        : state.quantityOptions;
    final int quantity = _normalizeQuantity(state.quantity, quantityOptions);
    _state.value = state.copyWith(
      currentTabIndex: index,
      selection: nextSelection ?? state.selection,
      quantity: quantity,
      quantityOptions: quantityOptions,
    );
  }

  /// 选中某个礼物。
  void selectGift(int tabIndex, int giftIndex) {
    final List<GiftWallTabItem> tabs = state.tabs;
    if (tabIndex < 0 || tabIndex >= tabs.length) return;
    final List<GiftWallItem> gifts = tabs[tabIndex].gifts;
    if (giftIndex < 0 || giftIndex >= gifts.length) return;
    final GiftWallItem gift = gifts[giftIndex];
    final List<int> quantityOptions = _resolveQuantityOptions(gift);
    final int quantity = _normalizeQuantity(
      quantityOptions.isNotEmpty ? quantityOptions.first : state.quantity,
      quantityOptions,
    );
    _state.value = state.copyWith(
      currentTabIndex: tabIndex,
      selection: GiftSelection(tabIndex: tabIndex, giftIndex: giftIndex),
      quantity: quantity,
      quantityOptions: quantityOptions,
    );
  }

  /// 修改连击数量。
  void changeQuantity(int quantity) {
    final List<int> options = state.quantityOptions.isEmpty
        ? _defaultQuantityOptions
        : state.quantityOptions;
    final int normalized = _normalizeQuantity(quantity, options);
    if (normalized == state.quantity) return;
    _state.value = state.copyWith(quantity: normalized);
  }

  /// 提供礼物展示辅助方法，便于视图层读取格式化数据。
  String displayGiftName(GiftWallItem gift) =>
      _repository.resolveGiftName(gift);

  String displayGiftPrice(GiftWallItem gift) => _repository.formatPrice(gift);

  String? resolveGiftImageUrl(GiftWallItem gift) =>
      _repository.resolveGiftImageUrl(gift);

  /// 确保数据已加载，页面初始化时调用即可。
  Future<void> ensureLoaded() async {
    if (!state.loading && state.tabs.isNotEmpty) return;
    await load();
  }

  List<int> _resolveQuantityOptions(GiftWallItem? gift) {
    final List<num>? rawList = gift?.sendGiftNumList;
    if (rawList == null || rawList.isEmpty) {
      return _defaultQuantityOptions;
    }
    final Set<int> sanitized = <int>{};
    for (final num value in rawList) {
      final int intValue = value.round();
      if (intValue <= 0) continue;
      sanitized.add(intValue);
    }
    if (sanitized.isEmpty) {
      return _defaultQuantityOptions;
    }
    final List<int> result = sanitized.toList()..sort();
    return List<int>.unmodifiable(result);
  }

  int _normalizeQuantity(int desired, List<int> options) {
    if (options.isEmpty) {
      return desired;
    }
    if (options.contains(desired)) {
      return desired;
    }
    return options.first;
  }
}
