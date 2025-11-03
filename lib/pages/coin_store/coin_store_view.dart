import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../data/models/pay_models.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../services/user_service.dart';
import '../../services/goods_service.dart';
import 'first_charge/first_charge_feature.dart';
import 'first_charge/first_charge_state.dart';
import './widgets/channel_tile.dart';
import './widgets/channel_skeleton.dart';
import './widgets/product_tile.dart';
import './widgets/product_skeleton.dart';
import '../../widgets/first_charge_dialog.dart';

class CoinStoreView extends GetView<GoodsService> {
  const CoinStoreView({super.key});

  @override
  Widget build(BuildContext context) {
    final EdgeInsets padding = MediaQuery.of(context).padding;
    final double bottomReserved = 44.w + 36.w + padding.bottom + 16.w;
    final FirstChargeFeature firstCharge = FirstChargeFeature.to;

    return Scaffold(
      backgroundColor: Colors.white,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.bgColorBg2.color, Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0, 0.45],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                _CustomAppBar(
                  title: TranslationKeys.coinStoreTitle.tr,
                  onHistoryTap: controller.openHistory,
                ),
                const _WalletCard(),
                Expanded(
                  child: Stack(
                    children: [
                      ListView(
                        padding: EdgeInsets.fromLTRB(
                          16.w,
                          12.w,
                          16.w,
                          bottomReserved,
                        ),
                        children: [
                          _SectionHeader(
                            title: TranslationKeys.coinStoreChannels.tr,
                          ),
                          SizedBox(height: 6.w),
                          _ChannelGrid(controller: controller),
                          SizedBox(height: 12.w),
                          _FirstChargeBanner(
                            goods: controller,
                            feature: firstCharge,
                          ),
                          SizedBox(height: 18.w),
                          SizedBox(height: 6.w),
                          _ProductGrid(controller: controller),
                        ],
                      ),
                      _BottomActionBar(controller: controller),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _CustomAppBar({required this.title, this.onHistoryTap});

  final String title;
  final VoidCallback? onHistoryTap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: AppColor.textColorText10.color,
        ),
      ),
      centerTitle: true,
      actions: [
        if (onHistoryTap != null)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onHistoryTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                TranslationKeys.coinStoreHistory.tr,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColor.textColorText7.color,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppBar().preferredSize.height);
}

class _WalletCard extends StatelessWidget {
  const _WalletCard();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 343.w,
        height: 102.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: AppColor.primaryColorPrimary.color,
          image: DecorationImage(
            image: Assets.images.coinStoreCoinCardBgIcon.provider(),
            alignment: Alignment.center,
            fit: BoxFit.cover,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 21.w),
        child: Row(
          spacing: 16.w,
          children: [
            Assets.images.coinsIco.image(width: 42.w, height: 42.w),
            Obx(
              () => Text(
                UserService.to.goldDisplay,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: AppColor.textColorText10.color,
      ),
    );
  }
}

/// 渠道网格，负责展示渠道卡片
class _ChannelGrid extends StatelessWidget {
  const _ChannelGrid({required this.controller});

  final GoodsService controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool loading =
          controller.channelLoading.value && controller.channels.isEmpty;
      if (loading) {
        return const ChannelGridSkeleton();
      }

      final List<MannerItem> channels = controller.channels;
      if (channels.isEmpty) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 20.w),
          child: Text(
            TranslationKeys.coinStoreNoChannels.tr,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColor.textColorText6.color,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          const int columns = 2;
          final double crossSpacing = 12.w;
          final double mainSpacing = 8.w;
          final double itemHeight = 38.w;
          final double availableWidth = constraints.maxWidth - crossSpacing;
          final double childAspectRatio =
              (availableWidth / columns) / itemHeight;
          final int rows = (channels.length / columns).ceil();
          final double totalHeight =
              rows * itemHeight + math.max(0, rows - 1) * mainSpacing;
          final double maxHeight = 138.w;
          final double height = math.min(totalHeight, maxHeight);
          final bool scrollable = totalHeight > maxHeight;

          return SizedBox(
            height: height,
            child: GridView.builder(
              padding: EdgeInsets.zero,
              physics: scrollable
                  ? const BouncingScrollPhysics()
                  : const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: crossSpacing,
                mainAxisSpacing: mainSpacing,
                childAspectRatio: childAspectRatio,
              ),
              itemCount: channels.length,
              itemBuilder: (context, index) {
                final MannerItem item = channels[index];
                return Obx(() {
                  final bool selected =
                      controller.selectedChannelIndex.value == index;
                  return ChannelTile(
                    channel: item,
                    selected: selected,
                    onTap: () => controller.selectChannel(item),
                  );
                });
              },
            ),
          );
        },
      );
    });
  }
}

/// 商品网格，展示可购买档位
class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.controller});

  final GoodsService controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.productLoading.value) {
        return const ProductGridSkeleton();
      }
      final List<ProductItem> products = controller.products;
      if (products.isEmpty) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 24.w),
          child: Text(
            TranslationKeys.coinStoreNoProducts.tr,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColor.textColorText6.color,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          const int columns = 3;
          final double crossSpacing = 10.w;
          final double mainSpacing = 10.w;
          final double availableWidth =
              constraints.maxWidth - crossSpacing * (columns - 1);
          final double itemWidth = availableWidth / columns;
          final double itemHeight = 88.w;
          final double childAspectRatio = itemWidth / itemHeight;
          final int rows = (products.length / columns).ceil();
          final double totalHeight =
              rows * itemHeight + math.max(0, rows - 1) * mainSpacing;
          final double maxHeight = 274.w;
          final double height = math.min(totalHeight, maxHeight);
          final bool scrollable = totalHeight > maxHeight;

          return SizedBox(
            height: height,
            child: GridView.builder(
              padding: EdgeInsets.zero,
              physics: scrollable
                  ? const BouncingScrollPhysics()
                  : const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: crossSpacing,
                mainAxisSpacing: mainSpacing,
                childAspectRatio: childAspectRatio,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final ProductItem product = products[index];
                return Obx(() {
                  final bool selected =
                      controller.selectedProductIndex.value == index;
                  return ProductTile(
                    product: product,
                    selected: selected,
                    controller: controller,
                    onTap: () => controller.selectProduct(product),
                  );
                });
              },
            ),
          );
        },
      );
    });
  }
}

/// 底部操作栏，提供确认按钮与客服入口
class _BottomActionBar extends StatelessWidget {
  const _BottomActionBar({required this.controller});

  final GoodsService controller;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          minimum: EdgeInsets.fromLTRB(16.w, 12.w, 16.w, 16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(() {
                final bool enabled =
                    controller.selectedProduct.value != null &&
                    !controller.confirming.value;
                final ButtonStyle style =
                    FilledButton.styleFrom(
                      backgroundColor: AppColor.primaryColorPrimary.color,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(54.r),
                      ),
                      padding: EdgeInsets.zero,
                      textStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ).copyWith(
                      backgroundColor: WidgetStateProperty.resolveWith((
                        states,
                      ) {
                        if (states.contains(WidgetState.disabled)) {
                          return AppColor.fillColorFillGrey1.color;
                        }
                        return AppColor.primaryColorPrimary.color;
                      }),
                      foregroundColor: WidgetStateProperty.resolveWith((
                        states,
                      ) {
                        if (states.contains(WidgetState.disabled)) {
                          return AppColor.textColorText5.color;
                        }
                        return Colors.white;
                      }),
                    );

                return SizedBox(
                  width: 312.w,
                  height: 44.w,
                  child: FilledButton(
                    style: style,
                    onPressed: enabled ? controller.confirmRecharge : null,
                    child: controller.confirming.value
                        ? SizedBox(
                            width: 18.w,
                            height: 18.w,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(TranslationKeys.coinStoreConfirm.tr),
                  ),
                );
              }),
              SizedBox(height: 10.w),
              Text.rich(
                TextSpan(
                  text: '${TranslationKeys.coinStoreTip.tr} ',
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: AppColor.textColorText5.color,
                  ),
                  children: [
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: GestureDetector(
                        onTap: controller.openCustomerService,
                        child: Text(
                          TranslationKeys.coinStoreCustomerService.tr,
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: AppColor.primaryColorPrimary.color,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColor.primaryColorPrimary.color,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 首充横幅，展示倒计时与轮播
class _FirstChargeBanner extends StatefulWidget {
  const _FirstChargeBanner({
    required this.goods,
    required this.feature,
  });

  final GoodsService goods;
  final FirstChargeFeature feature;

  @override
  State<_FirstChargeBanner> createState() => _FirstChargeBannerState();
}

class _FirstChargeBannerState extends State<_FirstChargeBanner> {
  late final PageController _pageController;
  bool _enterShowTracked = false;

  @override
  void initState() {
    super.initState();
    final FirstChargeState state = widget.feature.state.value;
    final int initialIndex =
        state.products.isNotEmpty
            ? state.selectedIndex
                .clamp(0, state.products.length - 1)
                .toInt()
            : 0;
    _pageController = PageController(initialPage: initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;

    return Obx(() {
      final FirstChargeState firstChargeState = widget.feature.state.value;
      final List<ProductItem> items = firstChargeState.products;
      if (!firstChargeState.available || items.isEmpty) {
        return const SizedBox.shrink();
      }
      if (!_enterShowTracked) {
        _enterShowTracked = true;
        widget.goods.trackFirstRechargeEnterShow();
      }

      final bannerImage = isRtl
          ? Assets.images.coinStoreBannerAr
          : Assets.images.coinStoreBanner;
      final int currentIndex =
          items.isEmpty
              ? 0
              : firstChargeState.selectedIndex
                  .clamp(0, items.length - 1)
                  .toInt();
      final String countdownText = firstChargeState.countdownText;

      return SizedBox(
        height: 86.w,
        child: Stack(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                widget.goods.trackFirstRechargeEnterClick();
                FirstChargeDialog.show(widget.goods, widget.feature);
              },
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: widget.feature.selectIndex,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      image: DecorationImage(
                        image: bannerImage.provider(),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        width: 68.w,
                        height: 18.w,
                        decoration: ShapeDecoration(
                          gradient: LinearGradient(
                            begin: Alignment(0.00, 0.00),
                            end: Alignment(0.94, 1.00),
                            colors: [
                              const Color(0xFFFDD017),
                              const Color(0xFFFB6210),
                            ],
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8.r),
                              topRight: Radius.circular(1.r),
                              bottomLeft: Radius.circular(1.r),
                              bottomRight: Radius.circular(8.r),
                            ),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 2.w,
                            children: [
                              Assets.images.coinStoreTime.image(
                                width: 12.w,
                                height: 12.w,
                                fit: BoxFit.contain,
                              ),
                              Text(
                                countdownText,
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              bottom: 6.w,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(items.length, (index) {
                  final bool active = index == currentIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: active ? 8.w : 6.w,
                    height: 6.w,
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: BoxDecoration(
                      color: active
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(3.w),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      );
    });
  }
}
