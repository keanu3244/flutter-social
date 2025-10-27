import 'dart:math' as math;

import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';
import '../gen/assets.gen.dart';
import '../i18n/index.dart';
import '../services/user_service.dart';

/// 模拟礼物类别与礼物列表数据结构。
class GiftCategory {
  const GiftCategory({required this.titleKey, required this.gifts});

  final String titleKey;
  final List<GiftItem> gifts;
}

class GiftItem {
  const GiftItem({required this.name, required this.price});

  final String name;
  final String price;
}

/// 通用礼物弹窗，从底部弹出，支持 Tab 切换与左右滑动。
class GiftSelectionSheet {
  GiftSelectionSheet._();

  static Future<void> show(
    BuildContext context, {
    required void Function(GiftItem gift, int quantity) onSend,
  }) {
    return _instance._show(context, onSend: onSend);
  }

  static void close() => _instance._close();

  static final GiftSelectionSheet _instance = GiftSelectionSheet._();

  Future<void>? _currentFuture;
  VoidCallback? _closeAction;
  bool _pendingClose = false;

  Future<void> _show(
    BuildContext context, {
    required void Function(GiftItem gift, int quantity) onSend,
  }) {
    _close();
    final List<GiftCategory> categories = _mockCategories();
    final Future<void> future = showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      barrierColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      builder: (_) => _GiftSheetContent(
        categories: categories,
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

  static List<GiftCategory> _mockCategories() {
    return <GiftCategory>[
      GiftCategory(
        titleKey: TranslationKeys.giftTabPopular,
        gifts: List<GiftItem>.generate(
          12,
          (int index) => GiftItem(
            name: 'Hot #${index + 1}',
            price: '${(index + 1) * 5} coins',
          ),
        ),
      ),
      GiftCategory(
        titleKey: TranslationKeys.giftTabLuxury,
        gifts: List<GiftItem>.generate(
          8,
          (int index) => GiftItem(
            name: 'Luxury #${index + 1}',
            price: '${(index + 1) * 20} coins',
          ),
        ),
      ),
      GiftCategory(
        titleKey: TranslationKeys.giftTabFun,
        gifts: List<GiftItem>.generate(
          10,
          (int index) => GiftItem(
            name: 'Fun #${index + 1}',
            price: '${(index + 1) * 8} coins',
          ),
        ),
      ),
    ];
  }
}

class _GiftSheetContent extends StatefulWidget {
  const _GiftSheetContent({
    required this.categories,
    required this.onSend,
    required this.registerClose,
    required this.onClosed,
  });

  final List<GiftCategory> categories;
  final void Function(GiftItem gift, int quantity) onSend;
  final void Function(VoidCallback closeAction) registerClose;
  final VoidCallback onClosed;

  @override
  State<_GiftSheetContent> createState() => _GiftSheetContentState();
}

class _GiftSheetContentState extends State<_GiftSheetContent>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;
  final Rxn<GiftItem> _selectedGift = Rxn<GiftItem>();
  final RxInt _selectedQuantity = 1.obs;
  bool _closedNotified = false;
  final LayerLink _quantityLayerLink = LayerLink();
  final GlobalKey _quantityAnchorKey = GlobalKey();
  OverlayEntry? _quantityOverlayEntry;
  FixedExtentScrollController? _quantityScrollController;
  static const int _maxQuantity = 99;
  static final List<int> _quantityOptions =
      List<int>.generate(_maxQuantity, (int index) => index + 1);

  @override
  void initState() {
    super.initState();
    _controller = TabController(
      initialIndex: 0,
      length: widget.categories.length,
      vsync: this,
    );
    if (widget.categories.isNotEmpty &&
        widget.categories.first.gifts.isNotEmpty) {
      _selectedGift.value = widget.categories.first.gifts.first;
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
    _notifyClosed();
    _hideQuantityPicker();
    _controller.dispose();
    super.dispose();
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
            Theme(
              data: Theme.of(
                context,
              ).copyWith(dividerColor: Colors.transparent),
              child: ExtendedTabBar(
                controller: _controller,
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
                tabs: widget.categories
                    .map(
                      (GiftCategory category) =>
                          Tab(text: category.titleKey.tr, height: 40.w),
                    )
                    .toList(growable: false),
              ),
            ),
            Expanded(
              child: Obx(
                () => ExtendedTabBarView(
                  controller: _controller,
                  physics: const BouncingScrollPhysics(),
                  link: true,
                  children: widget.categories
                      .map(
                        (GiftCategory category) => _GiftGrid(
                          category: category,
                          selected: _selectedGift.value,
                          onSelect: (GiftItem gift) {
                            _selectedGift.value = gift;
                          },
                        ),
                      )
                      .toList(growable: false),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                16.w,
                12.h,
                16.w,
                16.h + MediaQuery.of(context).padding.bottom,
              ),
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
                  Material(
                    color: AppColor.primaryColorPrimary.color,
                    borderRadius: BorderRadius.circular(16.w),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16.w),
                      onTap: _handleSend,
                      child: Container(
                        height: 32.w,
                        constraints: BoxConstraints(
                          minWidth: 120.w,
                          maxWidth: 200.w,
                        ),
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
                                  onTap: _toggleQuantityPicker,
                                  child: SizedBox(
                                    height: double.infinity,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16.w,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          ConstrainedBox(
                                            constraints: BoxConstraints(
                                              minWidth: 32.w,
                                            ),
                                            child: Obx(
                                              () => Text(
                                                '${_selectedQuantity.value}',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: AppColor
                                                      .textColorText9.color,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ),
                                          Icon(
                                            Icons.expand_more,
                                            size: 16.sp,
                                            color:
                                                AppColor.textColorText9.color,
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
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSend() {
    final GiftItem? gift = _selectedGift.value;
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
    final overlayState = Overlay.maybeOf(context);
    if (overlayState == null) {
      return;
    }
    final int currentQuantity = _selectedQuantity.value;
    final int initialIndex = currentQuantity.clamp(1, _maxQuantity) - 1;
    _quantityScrollController?.dispose();
    _quantityScrollController =
        FixedExtentScrollController(initialItem: initialIndex);
    final RenderBox? anchorRenderBox = _quantityAnchorKey.currentContext
        ?.findRenderObject() as RenderBox?;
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
                      final bool isActive =
                          selectedQuantity == options[index];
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
    required this.category,
    required this.selected,
    required this.onSelect,
  });

  static const int _itemsPerPage = 8; // 2 行 * 4 列

  final GiftCategory category;
  final GiftItem? selected;
  final ValueChanged<GiftItem> onSelect;

  @override
  Widget build(BuildContext context) {
    final int pageCount =
        (category.gifts.length + _itemsPerPage - 1) ~/ _itemsPerPage;
    if (pageCount == 0) {
      return const SizedBox.shrink();
    }
    return DefaultTabController(
      length: pageCount,
      child: Builder(
        builder: (BuildContext tabContext) {
          final TabController controller = DefaultTabController.of(tabContext);
          return Column(
            children: [
              Expanded(
                child: ExtendedTabBarView(
                  controller: controller,
                  link: true,
                  physics: const BouncingScrollPhysics(),
                  children: List<Widget>.generate(pageCount, (int pageIndex) {
                    final int start = pageIndex * _itemsPerPage;
                    final int end = math.min(
                      start + _itemsPerPage,
                      category.gifts.length,
                    );
                    final List<GiftItem> pageGifts = category.gifts.sublist(
                      start,
                      end,
                    );
                    return GridView.builder(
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
                        final GiftItem gift = pageGifts[index];
                        final bool isSelected = gift == selected;
                        return _GiftTile(
                          gift: gift,
                          selected: isSelected,
                          onTap: () => onSelect(gift),
                        );
                      },
                    );
                  }),
                ),
              ),
              SizedBox(height: 6.h),
              AnimatedBuilder(
                animation: controller,
                builder: (BuildContext context, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List<Widget>.generate(pageCount, (int index) {
                      final bool isActive = controller.index == index;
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
    required this.gift,
    required this.selected,
    required this.onTap,
  });

  final GiftItem gift;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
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
            Container(
              width: 60.w,
              height: 60.w,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(30.w),
              ),
              child: Icon(
                Icons.card_giftcard,
                size: 32.w,
                color: Colors.grey.shade500,
              ),
            ),
            Text(
              gift.name,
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
                    text: gift.price,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColor.textColorText5.color,
                    ),
                  ),
                ],
              ), // Placeholder for price with icon
              // 上下居中对齐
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
}
