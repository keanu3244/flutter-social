import 'dart:math' as math;

import 'package:extended_tabs/extended_tabs.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';
import '../data/models/gift_models.dart';
import '../gen/assets.gen.dart';
import '../i18n/index.dart';
import '../controller/gift_controller.dart';
import '../services/user_service.dart';
import 'keep_alive_wrapper.dart';

/// 通用礼物弹窗，从底部弹出，支持 Tab 切换与左右滑动。
class GiftSelectionSheet {
  GiftSelectionSheet._();

  static Future<void> show(
    BuildContext context, {
    required GiftController controller,
    required void Function(GiftWallItem gift, int quantity) onSend,
  }) {
    return _instance._show(context, controller: controller, onSend: onSend);
  }

  static void close() => _instance._close();

  static final GiftSelectionSheet _instance = GiftSelectionSheet._();

  Future<void>? _currentFuture;
  VoidCallback? _closeAction;
  bool _pendingClose = false;

  Future<void> _show(
    BuildContext context, {
    required GiftController controller,
    required void Function(GiftWallItem gift, int quantity) onSend,
  }) {
    _close();
    controller.preloadGiftTabs();
    final Future<void> future = showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      barrierColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      builder: (_) => _GiftSheetContent(
        controller: controller,
        onSend: onSend,
        registerClose: _registerClose,
        onClosed: _handleClosed,
      ),
    );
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
  });

  final GiftController controller;
  final void Function(GiftWallItem gift, int quantity) onSend;
  final void Function(VoidCallback closeAction) registerClose;
  final VoidCallback onClosed;

  @override
  State<_GiftSheetContent> createState() => _GiftSheetContentState();
}

class _GiftSheetContentState extends State<_GiftSheetContent>
    with SingleTickerProviderStateMixin {
  TabController? _controller;
  final Rxn<GiftWallItem> _selectedGift = Rxn<GiftWallItem>();
  final RxInt _selectedQuantity = 1.obs;
  bool _closedNotified = false;
  final LayerLink _quantityLayerLink = LayerLink();
  final GlobalKey _quantityAnchorKey = GlobalKey();
  OverlayEntry? _quantityOverlayEntry;
  FixedExtentScrollController? _quantityScrollController;
  static const int _maxQuantity = 99;
  static final List<int> _quantityOptions = List<int>.generate(
    _maxQuantity,
    (int index) => index + 1,
  );
  Worker? _tabsWorker;

  @override
  void initState() {
    super.initState();
    final GiftController giftController = widget.controller;
    _tabsWorker = ever<List<GiftWallTabItem>>(
      giftController.tabsRx,
      _handleTabsChanged,
    );
    if (!giftController.isLoading && !giftController.hasData) {
      giftController.preloadGiftTabs();
    } else {
      _handleTabsChanged(giftController.tabs);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final NavigatorState navigator = Navigator.of(context);
      final ModalRoute<dynamic>? route = ModalRoute.of(context);
      widget.registerClose(() {
        if (route == null || !route.isActive) {
          _notifyClosed();
          return;
        }
        if (!route.isCurrent) {
          navigator.removeRoute(route);
          _notifyClosed();
          return;
        }
        navigator.pop();
        _notifyClosed();
      });
    });
  }

  @override
  void dispose() {
    _tabsWorker?.dispose();
    _notifyClosed();
    _hideQuantityPicker();
    _controller?.dispose();
    super.dispose();
  }

  void _handleTabsChanged(List<GiftWallTabItem> tabs) {
    if (!mounted) return;
    _rebuildTabController(tabs);
    _ensureSelectedGift(tabs);
  }

  void _rebuildTabController(List<GiftWallTabItem> tabs) {
    final TabController? old = _controller;
    if (tabs.isEmpty) {
      if (old != null) {
        setState(() {
          old.dispose();
          _controller = null;
        });
      }
      return;
    }
    if (old != null && old.length == tabs.length) {
      final int desiredIndex = old.index.clamp(0, tabs.length - 1);
      if (desiredIndex != old.index) {
        old.animateTo(desiredIndex);
      }
      return;
    }
    final int previousIndex = old?.index ?? 0;
    final int initialIndex = previousIndex.clamp(0, tabs.length - 1);
    setState(() {
      old?.dispose();
      _controller = TabController(
        initialIndex: initialIndex,
        length: tabs.length,
        vsync: this,
      );
    });
  }

  void _ensureSelectedGift(List<GiftWallTabItem> tabs) {
    final GiftWallItem? current = _selectedGift.value;
    if (current != null && _containsGift(tabs, current)) {
      return;
    }
    final GiftWallItem? fallback = _findFirstGift(tabs);
    if (fallback != null) {
      final bool shouldAnimate = _selectedGift.value == null;
      _selectedGift.value = fallback;
      _selectedQuantity.value = 1;
      if (shouldAnimate) {
        _animateToGiftTab(fallback, tabs);
      }
    } else {
      _selectedGift.value = null;
    }
  }

  bool _containsGift(List<GiftWallTabItem> tabs, GiftWallItem gift) {
    final int? id = gift.giftId;
    if (id == null) return false;
    for (final GiftWallTabItem tab in tabs) {
      for (final GiftWallItem item in tab.gifts) {
        if (item.giftId == id) {
          return true;
        }
      }
    }
    return false;
  }

  GiftWallItem? _findFirstGift(List<GiftWallTabItem> tabs) {
    for (final GiftWallTabItem tab in tabs) {
      if (tab.gifts.isNotEmpty) {
        return tab.gifts.first;
      }
    }
    return null;
  }

  void _animateToGiftTab(GiftWallItem gift, List<GiftWallTabItem> tabs) {
    final TabController? controller = _controller;
    if (controller == null) return;
    final int index = _findTabIndexForGift(gift, tabs);
    if (index >= 0 && index < controller.length && controller.index != index) {
      controller.animateTo(index);
    }
  }

  int _findTabIndexForGift(GiftWallItem gift, List<GiftWallTabItem> tabs) {
    final int? id = gift.giftId;
    if (id == null) return -1;
    for (int i = 0; i < tabs.length; i++) {
      if (tabs[i].gifts.any((GiftWallItem item) => item.giftId == id)) {
        return i;
      }
    }
    return -1;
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
          mainAxisSize: MainAxisSize.min,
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
    return Obx(() {
      final List<GiftWallTabItem> tabs = widget.controller.tabs;
      final TabController? controller = _controller;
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
              .map((GiftWallTabItem tab) {
                final String title = tab.tabName.trim().isEmpty
                    ? TranslationKeys.noData.tr
                    : tab.tabName.trim();
                return Tab(text: title, height: 40.w);
              })
              .toList(growable: false),
        ),
      );
    });
  }

  Widget _buildBody() {
    return Obx(() {
      final bool loading = widget.controller.isLoading;
      final String? errorMessage = widget.controller.errorMessage;
      final List<GiftWallTabItem> tabs = widget.controller.tabs;
      if (loading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (errorMessage != null) {
        return _buildErrorBody(errorMessage);
      }
      final TabController? controller = _controller;
      if (controller == null || tabs.isEmpty) {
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
      return Obx(
        () => ExtendedTabBarView(
          controller: controller,
          physics: const BouncingScrollPhysics(),
          link: true,
          children: tabs
              .map(
                (GiftWallTabItem tab) => KeepAliveWrapper(
                  child: _GiftGrid(
                    tab: tab,
                    selected: _selectedGift.value,
                    onSelect: (GiftWallItem gift) {
                      _selectedGift.value = gift;
                      _animateToGiftTab(gift, tabs);
                    },
                    giftController: widget.controller,
                  ),
                ),
              )
              .toList(growable: false),
        ),
      );
    });
  }

  Widget _buildErrorBody(String? message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12.h,
          children: [
            Text(
              message ?? TranslationKeys.requestFailed.tr,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColor.textColorText5.color,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            TextButton(
              onPressed: widget.controller.refreshGiftTabs,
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
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h + bottomPadding),
      child: Row(
        children: [
          Row(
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
          Spacer(),
          Obx(() {
            final bool loading = widget.controller.isLoading;
            final bool hasError = widget.controller.errorMessage != null;
            final bool hasTabs = widget.controller.hasData;
            final GiftWallItem? gift = _selectedGift.value;
            final int quantity = _selectedQuantity.value;
            final bool canSend =
                !loading && !hasError && hasTabs && gift != null;
            final Color baseColor = AppColor.primaryColorPrimary.color;
            return Material(
              color: canSend ? baseColor : baseColor.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(16.w),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                borderRadius: BorderRadius.circular(16.w),
                onTap: canSend ? _handleSend : null,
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
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(14.r),
                            bottomLeft: Radius.circular(14.r),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(14.r),
                              bottomLeft: Radius.circular(14.r),
                            ),
                            onTap: canSend ? _toggleQuantityPicker : null,
                            child: SizedBox(
                              height: double.infinity,
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ConstrainedBox(
                                      constraints: BoxConstraints(
                                        minWidth: 32.w,
                                      ),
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
                                      Icons.expand_more,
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
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ).paddingSymmetric(horizontal: 8.w),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  void _handleSend() {
    if (widget.controller.isLoading || widget.controller.errorMessage != null) {
      return;
    }
    final GiftWallItem? gift = _selectedGift.value;
    if (gift == null) {
      return;
    }
    _hideQuantityPicker();
    widget.onSend(gift, _selectedQuantity.value);
  }

  void _notifyClosed() {
    if (_closedNotified) {
      _hideQuantityPicker();
      return;
    }
    _closedNotified = true;
    _hideQuantityPicker();
    widget.onClosed();
  }

  void _toggleQuantityPicker() {
    if (_quantityOverlayEntry != null) {
      _hideQuantityPicker();
    } else {
      _showQuantityPicker();
    }
  }

  void _showQuantityPicker() {
    final OverlayState? overlayState = Overlay.maybeOf(context);
    if (overlayState == null) {
      return;
    }
    final int currentQuantity = _selectedQuantity.value;
    final int initialIndex = currentQuantity.clamp(1, _maxQuantity) - 1;
    _quantityScrollController?.dispose();
    _quantityScrollController = FixedExtentScrollController(
      initialItem: initialIndex,
    );
    final RenderBox? anchorRenderBox =
        _quantityAnchorKey.currentContext?.findRenderObject() as RenderBox?;
    final double pickerWidth = anchorRenderBox?.size.width ?? 120.w;
    final double pickerHeight = 160.h;
    _quantityOverlayEntry = OverlayEntry(
      builder: (BuildContext context) {
        return Obx(
          () => _QuantityPickerOverlay(
            layerLink: _quantityLayerLink,
            width: pickerWidth,
            height: pickerHeight,
            options: _quantityOptions,
            selectedQuantity: _selectedQuantity.value,
            scrollController: _quantityScrollController!,
            onSelected: (int value) {
              _selectedQuantity.value = value;
            },
            onOutsideTap: _hideQuantityPicker,
          ),
        );
      },
    );
    overlayState.insert(_quantityOverlayEntry!);
  }

  void _hideQuantityPicker() {
    _quantityOverlayEntry?.remove();
    _quantityOverlayEntry = null;
    _quantityScrollController?.dispose();
    _quantityScrollController = null;
  }
}

class _QuantityPickerOverlay extends StatelessWidget {
  const _QuantityPickerOverlay({
    required this.layerLink,
    required this.width,
    required this.height,
    required this.options,
    required this.selectedQuantity,
    required this.scrollController,
    required this.onSelected,
    required this.onOutsideTap,
  });

  final LayerLink layerLink;
  final double width;
  final double height;
  final List<int> options;
  final int selectedQuantity;
  final FixedExtentScrollController scrollController;
  final ValueChanged<int> onSelected;
  final VoidCallback onOutsideTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onOutsideTap,
      child: Stack(
        children: [
          CompositedTransformFollower(
            link: layerLink,
            showWhenUnlinked: false,
            targetAnchor: Alignment.topCenter,
            followerAnchor: Alignment.bottomCenter,
            offset: Offset(0, -8.h),
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: width,
                height: height,
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.w),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 12.w,
                      offset: Offset(0, 4.w),
                    ),
                  ],
                ),
                child: ListWheelScrollView.useDelegate(
                  controller: scrollController,
                  itemExtent: 32.h,
                  physics: const FixedExtentScrollPhysics(),
                  onSelectedItemChanged: (int index) {
                    onSelected(options[index]);
                  },
                  perspective: 0.003,
                  overAndUnderCenterOpacity: 0.4,
                  childDelegate: ListWheelChildBuilderDelegate(
                    childCount: options.length,
                    builder: (BuildContext context, int index) {
                      final bool isActive = selectedQuantity == options[index];
                      return Center(
                        child: Text(
                          '${options[index]}',
                          style: TextStyle(
                            fontSize: isActive ? 18.sp : 14.sp,
                            fontWeight: isActive ? FontWeight.w600 : null,
                            color: isActive
                                ? AppColor.textColorText9.color
                                : AppColor.textColorText5.color,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GiftGrid extends StatelessWidget {
  const _GiftGrid({
    required this.tab,
    required this.selected,
    required this.onSelect,
    required this.giftController,
  });

  static const int _itemsPerPage = 8; // 2 行 * 4 列

  final GiftWallTabItem tab;
  final GiftWallItem? selected;
  final ValueChanged<GiftWallItem> onSelect;
  final GiftController giftController;

  @override
  Widget build(BuildContext context) {
    final int pageCount =
        (tab.gifts.length + _itemsPerPage - 1) ~/ _itemsPerPage;
    if (pageCount == 0) {
      return const SizedBox.shrink();
    }
    return DefaultTabController(
      length: pageCount,
      child: Builder(
        builder: (BuildContext tabContext) {
          final TabController tabController = DefaultTabController.of(
            tabContext,
          );
          return Column(
            children: [
              Expanded(
                child: ExtendedTabBarView(
                  controller: tabController,
                  link: true,
                  physics: const BouncingScrollPhysics(),
                  children: List<Widget>.generate(pageCount, (int pageIndex) {
                    final int start = pageIndex * _itemsPerPage;
                    final int end = math.min(
                      start + _itemsPerPage,
                      tab.gifts.length,
                    );
                    final List<GiftWallItem> pageGifts = tab.gifts.sublist(
                      start,
                      end,
                    );
                    return KeepAliveWrapper(
                      child: GridView.builder(
                        padding: EdgeInsets.only(bottom: 12.w),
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
                          final bool isSelected = gift == selected;
                          return _GiftTile(
                            giftController: giftController,
                            gift: gift,
                            selected: isSelected,
                            onTap: () => onSelect(gift),
                          );
                        },
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: 6.h),
              AnimatedBuilder(
                animation: tabController,
                builder: (BuildContext context, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List<Widget>.generate(pageCount, (int index) {
                      final bool isActive = tabController.index == index;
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
                  );
                },
              ),
            ],
          );
        },
      ),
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

  final GiftController giftController;
  final GiftWallItem gift;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String displayName = giftController.displayGiftName(gift);
    final String priceText = giftController.displayGiftPrice(gift);
    final String? imageUrl = giftController.resolveGiftImageUrl(gift);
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
