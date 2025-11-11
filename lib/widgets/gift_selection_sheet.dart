import 'dart:math' as math;

import 'package:extended_image/extended_image.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import '../constants/app_colors.dart';
import '../constants/recharge_from.dart';
import '../data/models/gift_models.dart';
import '../features/gift_wall/gift_wall_controller.dart';
import '../features/gift_wall/gift_wall_state.dart';
import '../gen/assets.gen.dart';
import '../i18n/index.dart';
import '../services/user_service.dart';
import 'keep_alive_wrapper.dart';
import 'coin_store_bottom_sheet.dart';

/// 通用礼物弹窗，从底部弹出，支持 Tab 切换与左右滑动。
class GiftSelectionSheet {
  GiftSelectionSheet._();

  // 统一 SmartDialog tag，保证礼物弹窗总在通话浮层之上
  static const String _sheetTag = 'gift-selection-sheet';

  static Future<void> show(
    BuildContext context, {
    required GiftWallController controller,
    required void Function(GiftWallItem gift, int quantity) onSend,
  }) {
    controller.ensureLoaded();
    return _instance._show(context, controller: controller, onSend: onSend);
  }

  static void close() => _instance._close();

  static final GiftSelectionSheet _instance = GiftSelectionSheet._();

  Future<void>? _currentFuture;
  VoidCallback? _closeAction;
  bool _pendingClose = false;

  Future<void> _show(
    BuildContext context, {
    required GiftWallController controller,
    required void Function(GiftWallItem gift, int quantity) onSend,
  }) async {
    _close();
    // 使用 SmartDialog 作为底部弹层，确保叠放在通话浮层之上
    final Future<void> future = SmartDialog.show(
      tag: _sheetTag,
      alignment: Alignment.bottomCenter,
      keepSingle: true,
      maskColor: Colors.black.withValues(alpha: 0.35),
      useAnimation: true,
      clickMaskDismiss: true,
      builder: (_) => _GiftSheetContent(
        controller: controller,
        onSend: onSend,
        registerClose: _registerClose,
        onClosed: _handleClosed,
        sheetTag: _sheetTag,
      ),
    ).then((_) {});
    _currentFuture = future;
    future.whenComplete(() {
      if (_currentFuture == future) {
        _handleClosed();
      }
    });
    return future;
  }

  void _close() {
    if (_closeAction != null) {
      _closeAction!.call();
      _pendingClose = false;
    } else if (_currentFuture != null) {
      _pendingClose = true;
    }
  }

  void _registerClose(VoidCallback close) {
    _closeAction = () {
      if (_pendingClose) {
        _pendingClose = false;
      }
      close();
    };
    if (_pendingClose) {
      _closeAction?.call();
    }
  }

  void _handleClosed() {
    _closeAction = null;
    _currentFuture = null;
    _pendingClose = false;
  }
}

class _GiftSheetContent extends StatefulWidget {
  const _GiftSheetContent({
    required this.controller,
    required this.onSend,
    required this.registerClose,
    required this.onClosed,
    required this.sheetTag,
  });

  final GiftWallController controller;
  final void Function(GiftWallItem gift, int quantity) onSend;
  final void Function(VoidCallback closeAction) registerClose;
  final VoidCallback onClosed;
  final String sheetTag;

  @override
  State<_GiftSheetContent> createState() => _GiftSheetContentState();
}

class _GiftSheetContentState extends State<_GiftSheetContent>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  Worker? _stateWorker;
  final LayerLink _quantityLayerLink = LayerLink();
  final GlobalKey _quantityAnchorKey = GlobalKey();
  static const String _qtyAttachTag = 'gift-sheet-qty-attach';
  bool _quantityShown = false;
  // 缓存最新的礼物墙状态，避免在 build 中重复读取 Rx 值。
  late GiftWallViewState _viewState;

  GiftWallController get _controller => widget.controller;

  @override
  void initState() {
    super.initState();
    _viewState = _controller.state;
    _initTabController(_viewState);
    _stateWorker = ever<GiftWallViewState>(
      _controller.stateRx,
      _handleStateChanged,
    );
    _controller.ensureLoaded();
    // SmartDialog 模式：注册关闭动作为 dismiss 指定 tag
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.registerClose(() async {
        await SmartDialog.dismiss(tag: widget.sheetTag);
        _notifyClosed();
      });
    });
  }

  @override
  void dispose() {
    _stateWorker?.dispose();
    _tabController?.removeListener(_handleTabControllerTick);
    _tabController?.dispose();
    _hideQuantityPicker();
    super.dispose();
  }

  void _handleStateChanged(GiftWallViewState state) {
    if (!mounted) return;
    _viewState = state;
    _initTabController(state);
    final TabController? controller = _tabController;
    if (controller != null &&
        controller.length == state.tabs.length &&
        !controller.indexIsChanging &&
        controller.index != state.currentTabIndex) {
      controller.animateTo(state.currentTabIndex);
    }
    setState(() {});
  }

  void _initTabController(GiftWallViewState state) {
    final int tabCount = state.tabs.length;
    final TabController? old = _tabController;
    if (tabCount == 0) {
      if (old != null) {
        old.removeListener(_handleTabControllerTick);
        old.dispose();
        _tabController = null;
      }
      return;
    }
    if (old != null && old.length == tabCount) {
      return;
    }
    old?.removeListener(_handleTabControllerTick);
    old?.dispose();
    _tabController = TabController(
      initialIndex: state.currentTabIndex.clamp(0, tabCount - 1),
      length: tabCount,
      vsync: this,
    );
    _tabController!.addListener(_handleTabControllerTick);
  }

  void _handleTabControllerTick() {
    final TabController? controller = _tabController;
    if (controller == null || controller.indexIsChanging) return;
    if (controller.index != _controller.state.currentTabIndex) {
      _controller.onTabChanged(controller.index);
    }
  }

  void _notifyClosed() {
    _hideQuantityPicker();
    widget.onClosed();
  }

  void _openCoinStore() {
    // 直接拉起金币商店（来源：gift_panel），不关闭礼物弹窗
    CoinStoreBottomSheet.show(from: RechargeFrom.giftPanel);
  }

  @override
  Widget build(BuildContext context) {
    final double sheetHeight =
        396.w + MediaQuery.of(context).viewPadding.bottom;
    return AnimatedPadding(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        height: sheetHeight,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTabBar(),
            Expanded(child: _buildBody()),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    final GiftWallViewState state = _viewState;
    final List<GiftWallTabItem> tabs = state.tabs;
    final TabController? controller = _tabController;
    if (controller == null || tabs.isEmpty) {
      return SizedBox(height: 40.w);
    }
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExtendedTabBar(
        controller: controller,
        indicatorWeight: 2,
        dividerColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        isScrollable: true,
        indicatorPadding: EdgeInsets.zero,
        labelPadding: EdgeInsets.symmetric(horizontal: 12.w),
        labelStyle: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: AppColor.textColorText9.color,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 14.sp,
          color: AppColor.textColorText5.color,
        ),
        tabs: tabs
            .map(
              (GiftWallTabItem tab) => Tab(
                text: tab.tabName.trim().isEmpty
                    ? TranslationKeys.noData.tr
                    : tab.tabName.trim(),
                height: 40.w,
              ),
            )
            .toList(growable: false),
      ),
    );
  }

  Widget _buildBody() {
    final GiftWallViewState state = _viewState;
    if (state.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.errorMessage != null) {
      return _buildErrorBody(state.errorMessage!);
    }
    if (state.tabs.isEmpty) {
      return Center(
        child: Text(
          TranslationKeys.noData.tr,
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColor.textColorText5.color,
          ),
        ),
      );
    }
    final GiftSelection? selection = state.selection;
    final TabController? controller = _tabController;
    if (controller == null) {
      return const SizedBox.shrink();
    }
    return ExtendedTabBarView(
      controller: controller,
      physics: const BouncingScrollPhysics(),
      link: true,
      children: state.tabs
          .asMap()
          .entries
          .map(
            (MapEntry<int, GiftWallTabItem> entry) => KeepAliveWrapper(
              child: _GiftGrid(
                tabIndex: entry.key,
                tab: entry.value,
                selection: selection,
                giftController: _controller,
                onSelect: (int giftIndex) {
                  _controller.selectGift(entry.key, giftIndex);
                },
              ),
            ),
          )
          .toList(growable: false),
    );
  }

  Widget _buildErrorBody(String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12.h,
          children: [
            Text(
              message,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColor.textColorText5.color,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            TextButton(
              onPressed: () => _controller.load(force: true),
              style: TextButton.styleFrom(
                foregroundColor: AppColor.primaryColorPrimary.color,
              ),
              child: Text(
                TranslationKeys.giftLoadRetry.tr,
                style: TextStyle(fontSize: 14.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    final GiftWallViewState state = _viewState;
    final GiftWallItem? selectedGift = state.selectedGift;
    final int quantity = state.quantity;
    VoidCallback? sendAction;
    if (!state.loading && state.errorMessage == null && selectedGift != null) {
      sendAction = () => _handleSend(selectedGift, quantity);
    }
    final bool canSend = sendAction != null;
    final Color baseColor = AppColor.primaryColorPrimary.color;
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final BorderRadius quantityRadius = isRtl
        ? BorderRadius.only(
            topRight: Radius.circular(14.r),
            bottomRight: Radius.circular(14.r),
          )
        : BorderRadius.only(
            topLeft: Radius.circular(14.r),
            bottomLeft: Radius.circular(14.r),
          );
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h + bottomPadding),
      child: Row(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _openCoinStore,
            child: Row(
              spacing: 4.w,
              children: [
                Assets.images.coinsIco.image(width: 16.w, height: 16.w),
                Obx(
                  () => Text(
                    UserService.to.goldDisplay,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColor.textColorText9.color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 24.sp,
                  color: AppColor.textColorText9.color,
                ),
              ],
            ),
          ),
          const Spacer(),
          Material(
            color: canSend ? baseColor : baseColor.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(16.w),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              borderRadius: BorderRadius.circular(16.w),
              onTap: sendAction,
              child: Container(
                height: 32.w,
                constraints: BoxConstraints(minWidth: 120.w, maxWidth: 200.w),
                padding: EdgeInsets.all(2.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CompositedTransformTarget(
                      link: _quantityLayerLink,
                      child: Material(
                        key: _quantityAnchorKey,
                        color: Colors.white,
                        borderRadius: quantityRadius,
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          borderRadius: quantityRadius,
                          onTap: canSend ? _toggleQuantityPicker : null,
                          child: SizedBox(
                            height: double.infinity,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ConstrainedBox(
                                    constraints: BoxConstraints(minWidth: 32.w),
                                    child: Text(
                                      '$quantity',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColor.textColorText9.color,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Icon(
                                    Icons.expand_less,
                                    size: 16.sp,
                                    color: AppColor.textColorText9.color,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      constraints: BoxConstraints(minWidth: 60.w),
                      child: Text(
                        TranslationKeys.giftSendButton.tr,
                        style: TextStyle(fontSize: 12.sp, color: Colors.white),
                        textAlign: TextAlign.center,
                      ).paddingSymmetric(horizontal: 8.w),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleSend(GiftWallItem gift, int quantity) {
    _hideQuantityPicker();
    widget.onSend(gift, quantity);
  }

  void _toggleQuantityPicker() {
    if (_quantityShown) {
      _hideQuantityPicker();
    } else {
      _showQuantityPicker();
    }
  }

  void _showQuantityPicker() {
    final OverlayState? overlayState = Overlay.maybeOf(context);
    if (overlayState == null) return;
    final GiftWallViewState currentState = _viewState;
    final List<int> options = _effectiveQuantityOptions(currentState);
    if (options.isEmpty) return;
    final double dropdownWidth = 120.w;
    final double dropdownHeight = 200.w;

    // 下一帧展示，避免跨异步间隙使用当前 BuildContext
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final BuildContext? anchorContext = _quantityAnchorKey.currentContext;
      if (anchorContext is! Element || !anchorContext.mounted) return;
      final bool isRtl = Directionality.of(context) == TextDirection.rtl;
      _quantityShown = true;
      SmartDialog.showAttach(
        targetContext: anchorContext,
        tag: _qtyAttachTag,
        alignment: isRtl ? Alignment.topRight : Alignment.topLeft,
        usePenetrate: false,
        maskColor: Colors.transparent,
        onMask: _hideQuantityPicker,
        builder: (BuildContext _) {
          final double dropdownGap = 8.w;
          return Obx(() {
            final GiftWallViewState latest = _controller.stateRx.value;
            final List<int> latestOptions = _effectiveQuantityOptions(latest);
            return Padding(
              padding: EdgeInsetsDirectional.only(
                bottom: dropdownGap,
                start: 58.w,
              ),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: dropdownWidth,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10.r,
                        offset: Offset(0, 4.w),
                      ),
                    ],
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: dropdownHeight),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: latestOptions.length,
                      itemBuilder: (BuildContext context, int index) {
                        final int option = latestOptions[index];
                        final bool isLast = index == latestOptions.length - 1;
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            _controller.changeQuantity(option);
                            _hideQuantityPicker();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 8.w),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: isLast
                                      ? Colors.transparent
                                      : AppColor.opacityColorBlack10.color,
                                  width: 0.5,
                                ),
                              ),
                            ),
                            child: Text(
                              '$option',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            );
          });
        },
      );
    });
  }

  void _hideQuantityPicker() {
    if (_quantityShown) SmartDialog.dismiss(tag: _qtyAttachTag);
    _quantityShown = false;
  }

  List<int> _effectiveQuantityOptions(GiftWallViewState state) {
    final List<int> options = state.quantityOptions;
    return options.isNotEmpty ? options : const <int>[1];
  }
}

class _GiftGrid extends StatefulWidget {
  const _GiftGrid({
    required this.tabIndex,
    required this.tab,
    required this.selection,
    required this.onSelect,
    required this.giftController,
  });

  static const int _itemsPerPage = 8; // 2 行 * 4 列

  final int tabIndex;
  final GiftWallTabItem tab;
  final GiftSelection? selection;
  final void Function(int giftIndex) onSelect;
  final GiftWallController giftController;

  @override
  State<_GiftGrid> createState() => _GiftGridState();
}

class _GiftGridState extends State<_GiftGrid>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  TabController? _tabController;
  int _currentPage = 0;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _currentPage = _initialPageIndex();
    _syncControllerWithData();
  }

  @override
  void didUpdateWidget(covariant _GiftGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncControllerWithData();
  }

  @override
  void dispose() {
    _disposeTabController();
    super.dispose();
  }

  int get _pageCount {
    if (widget.tab.gifts.isEmpty) {
      return 0;
    }
    return (widget.tab.gifts.length + _GiftGrid._itemsPerPage - 1) ~/
        _GiftGrid._itemsPerPage;
  }

  bool _isCurrentTabSelected() {
    final GiftSelection? selection = widget.selection;
    return selection != null && selection.tabIndex == widget.tabIndex;
  }

  int _initialPageIndex() {
    final int pageCount = _pageCount;
    if (pageCount <= 1) {
      return 0;
    }
    return _selectionPageIndex().clamp(0, pageCount - 1);
  }

  int _selectionPageIndex() {
    final GiftSelection? selection = widget.selection;
    if (selection == null || selection.tabIndex != widget.tabIndex) {
      return 0;
    }
    if (selection.giftIndex < 0 ||
        selection.giftIndex >= widget.tab.gifts.length) {
      return 0;
    }
    return selection.giftIndex ~/ _GiftGrid._itemsPerPage;
  }

  void _initTabControllerWithCount(int pageCount) {
    _tabController = TabController(
      length: pageCount,
      vsync: this,
      initialIndex: _currentPage.clamp(0, pageCount - 1),
    );
    _tabController!.addListener(_handleTabTick);
  }

  void _disposeTabController() {
    _tabController?.removeListener(_handleTabTick);
    _tabController?.dispose();
    _tabController = null;
  }

  void _handleTabTick() {
    final TabController? controller = _tabController;
    if (controller == null || controller.indexIsChanging) return;
    if (_currentPage != controller.index) {
      setState(() {
        _currentPage = controller.index;
      });
    }
  }

  void _syncControllerWithData() {
    final int pageCount = _pageCount;
    if (pageCount == 0) {
      _currentPage = 0;
      _disposeTabController();
      return;
    }

    int targetPage = _currentPage.clamp(0, pageCount - 1);
    if (_isCurrentTabSelected()) {
      targetPage = _selectionPageIndex().clamp(0, pageCount - 1);
    }
    _currentPage = targetPage;

    if (_tabController == null) {
      _initTabControllerWithCount(pageCount);
      return;
    }

    if (_tabController!.length != pageCount) {
      _disposeTabController();
      _initTabControllerWithCount(pageCount);
      return;
    }

    if (_tabController!.index != targetPage) {
      _tabController!.animateTo(targetPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final int pageCount = _pageCount;
    final TabController? controller = _tabController;
    if (pageCount == 0 || controller == null) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        Expanded(
          child: ExtendedTabBarView(
            controller: controller,
            physics: const BouncingScrollPhysics(),
            link: true,
            children: List<Widget>.generate(pageCount, (int pageIndex) {
              final int start = pageIndex * _GiftGrid._itemsPerPage;
              final int end = math.min(
                start + _GiftGrid._itemsPerPage,
                widget.tab.gifts.length,
              );
              final List<GiftWallItem> pageGifts = widget.tab.gifts.sublist(
                start,
                end,
              );
              return KeepAliveWrapper(
                child: GridView.builder(
                  padding: EdgeInsets.only(bottom: 12.w),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 0,
                    crossAxisSpacing: 0,
                    childAspectRatio: .66,
                  ),
                  itemCount: pageGifts.length,
                  itemBuilder: (BuildContext context, int index) {
                    final GiftWallItem gift = pageGifts[index];
                    final bool isSelected =
                        widget.selection?.tabIndex == widget.tabIndex &&
                        widget.selection?.giftIndex == start + index;
                    return _GiftTile(
                      giftController: widget.giftController,
                      gift: gift,
                      selected: isSelected,
                      onTap: () => widget.onSelect(start + index),
                    );
                  },
                ),
              );
            }),
          ),
        ),
        SizedBox(height: 6.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List<Widget>.generate(pageCount, (int index) {
            final bool isActive = _currentPage == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              width: isActive ? 8.w : 4.w,
              height: 4.w,
              decoration: BoxDecoration(
                color: isActive
                    ? AppColor.primaryColorPrimary.color
                    : Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2.w),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _GiftTile extends StatelessWidget {
  const _GiftTile({
    required this.giftController,
    required this.gift,
    required this.selected,
    required this.onTap,
  });

  final GiftWallController giftController;
  final GiftWallItem gift;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String displayName = giftController.displayGiftName(gift);
    final String priceText = giftController.displayGiftPrice(gift);
    final String? imageUrl = giftController.resolveGiftImageUrl(gift);
    final List<String> attrs = gift.giftAttrs ?? const <String>[];
    final String? bannerUrl = gift.iconUrl?.trim().isNotEmpty == true
        ? gift.iconUrl!.trim()
        : null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: selected
                ? AppColor.primaryColorPrimary.color
                : Colors.transparent,
            width: 4.w,
          ),
        ),
        padding: EdgeInsets.all(8.w),
        child: Column(
          spacing: 4.w,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 64.w,
              height: 64.w,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: _GiftPulseScale(
                      active: selected,
                      child: imageUrl != null && imageUrl.isNotEmpty
                          ? ExtendedImage.network(
                              imageUrl,
                              fit: BoxFit.contain,
                              cache: true,
                              enableLoadState: true,
                              loadStateChanged: (ExtendedImageState state) {
                                switch (state.extendedImageLoadState) {
                                  case LoadState.loading:
                                    return const Center(
                                      child: SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    );
                                  case LoadState.completed:
                                    return state.completedWidget;
                                  case LoadState.failed:
                                    return _buildPlaceholderIcon();
                                }
                              },
                            )
                          : _buildPlaceholderIcon(),
                    ),
                  ),
                  if (bannerUrl != null)
                    Positioned(
                      left: 0,
                      top: 0,
                      child: ExtendedImage.network(
                        bannerUrl,
                        width: 48.w,
                        height: 16.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                  if (attrs.isNotEmpty)
                    Positioned(
                      right: -2.w,
                      top: 0,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 2.w,
                        children: attrs
                            .map(
                              (String url) => ExtendedImage.network(
                                url,
                                width: 16.w,
                                height: 16.w,
                                fit: BoxFit.contain,
                              ),
                            )
                            .toList(growable: false),
                      ),
                    ),
                ],
              ),
            ),
            Text(
              displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColor.textColorText9.color,
              ),
            ),
            Text.rich(
              TextSpan(
                children: [
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Assets.images.coinsIco.image(
                      width: 12.w,
                      height: 12.w,
                    ),
                  ),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: SizedBox(width: 2.w),
                  ),
                  TextSpan(
                    text: priceText,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColor.textColorText5.color,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColor.textColorText5.color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderIcon() {
    return Center(
      child: Icon(Icons.card_giftcard, size: 32.w, color: Colors.grey.shade500),
    );
  }
}

class _GiftPulseScale extends StatefulWidget {
  const _GiftPulseScale({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  State<_GiftPulseScale> createState() => _GiftPulseScaleState();
}

class _GiftPulseScaleState extends State<_GiftPulseScale>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _scale;

  static const Duration _duration = Duration(milliseconds: 900);

  void _ensureController() {
    if (_controller != null) return;
    final AnimationController c = AnimationController(
      vsync: this,
      duration: _duration,
    );
    _controller = c;
    _scale = Tween<double>(
      begin: 0.96,
      end: 1.06,
    ).chain(CurveTween(curve: Curves.easeInOut)).animate(c);
  }

  @override
  void initState() {
    super.initState();
    if (widget.active) {
      _ensureController();
      _controller!.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant _GiftPulseScale oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active) {
      _ensureController();
      if (!_controller!.isAnimating) {
        _controller!.repeat(reverse: true);
      }
    } else {
      if (_controller != null && _controller!.isAnimating) {
        _controller!.stop();
        _controller!.reset();
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.active || _controller == null || _scale == null) {
      return widget.child;
    }
    return RepaintBoundary(
      child: ScaleTransition(scale: _scale!, child: widget.child),
    );
  }
}
