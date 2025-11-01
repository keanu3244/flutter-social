import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/widgets.dart' show WidgetState, WidgetStateProperty;

import '../../constants/app_colors.dart';
import '../../data/models/pay_models.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../services/user_service.dart';
import '../../services/goods_service.dart';
import 'widgets/channel_tile.dart';
import 'widgets/channel_skeleton.dart';
import 'widgets/product_tile.dart';
import 'widgets/product_skeleton.dart';

class CoinStoreView extends GetView<GoodsService> {
  const CoinStoreView({super.key});

  @override
  Widget build(BuildContext context) {
    final EdgeInsets padding = MediaQuery.of(context).padding;
    final double bottomReserved = 44.h + 36.h + padding.bottom + 16.h;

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
          child: Column(
            children: [
              SizedBox(height: padding.top),
              _NavigationBar(controller: controller),
              SizedBox(height: 10.h),
              const _WalletCard(),
              SizedBox(height: 12.h),
              Expanded(
                child: Stack(
                  children: [
                    RefreshIndicator(
                      onRefresh: controller.refreshAll,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.fromLTRB(
                          16.w,
                          12.h,
                          16.w,
                          bottomReserved,
                        ),
                        children: [
                          _SectionHeader(
                            title: TranslationKeys.coinStoreChannels.tr,
                          ),
                          SizedBox(height: 6.h),
                          _ChannelGrid(controller: controller),
                          SizedBox(height: 12.h),
                          _FirstChargeBanner(controller: controller),
                          SizedBox(height: 18.h),
                          SizedBox(height: 6.h),
                          _ProductGrid(controller: controller),
                        ],
                      ),
                    ),
                    _BottomActionBar(controller: controller),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavigationBar extends StatelessWidget {
  const _NavigationBar({required this.controller});

  final GoodsService controller;

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return SizedBox(
      height: 44.h,
      child: Row(
        children: [
          SizedBox(width: 16.w),
          GestureDetector(
            onTap: Get.back,
            behavior: HitTestBehavior.opaque,
            child: Transform.rotate(
              angle: isRtl ? math.pi : 0,
              child: Assets.images.leftArrowIco.image(
                width: 20.w,
                height: 20.w,
                fit: BoxFit.contain,
                matchTextDirection: true,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                TranslationKeys.coinStoreTitle.tr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textColorText10.color,
                ),
              ),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: controller.openHistory,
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
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 343.w,
        height: 102.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColor.primaryColorPrimary.color,
          image: DecorationImage(
            image: Assets.images.coinStoreCoinCardBgIcon.provider(),
            alignment: Alignment.center,
            fit: BoxFit.cover,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 21.h),
        child: Row(
          children: [
            Assets.images.coinsIco.image(width: 42.w, height: 42.w),
            SizedBox(width: 17.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    TranslationKeys.coinStore.tr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Obx(
                    () => Text(
                      UserService.to.goldDisplay,
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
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
          padding: EdgeInsets.symmetric(vertical: 20.h),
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
          final double mainSpacing = 8.h;
          final double itemHeight = 38.h;
          final double availableWidth = constraints.maxWidth - crossSpacing;
          final double childAspectRatio =
              (availableWidth / columns) / itemHeight;
          final int rows = (channels.length / columns).ceil();
          final double totalHeight =
              rows * itemHeight + math.max(0, rows - 1) * mainSpacing;
          final double maxHeight = 138.h;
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
          padding: EdgeInsets.symmetric(vertical: 24.h),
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
          final double mainSpacing = 10.h;
          final double availableWidth =
              constraints.maxWidth - crossSpacing * (columns - 1);
          final double itemWidth = availableWidth / columns;
          final double itemHeight = 88.h;
          final double childAspectRatio = itemWidth / itemHeight;
          final int rows = (products.length / columns).ceil();
          final double totalHeight =
              rows * itemHeight + math.max(0, rows - 1) * mainSpacing;
          final double maxHeight = 274.h;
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
          minimum: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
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
                  height: 44.h,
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
              SizedBox(height: 10.h),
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
  const _FirstChargeBanner({required this.controller});

  final GoodsService controller;

  @override
  State<_FirstChargeBanner> createState() => _FirstChargeBannerState();
}

class _FirstChargeBannerState extends State<_FirstChargeBanner> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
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
      if (!widget.controller.firstChargeAvailable.value) {
        return const SizedBox.shrink();
      }
      final items = widget.controller.firstChargeProducts;
      if (items.isEmpty) {
        return const SizedBox.shrink();
      }

      final bannerImage = isRtl
          ? Assets.images.coinStoreBannerAr
          : Assets.images.coinStoreBanner;

      return SizedBox(
        height: 86.w,
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              onPageChanged: widget.controller.setFirstChargeIndex,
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 2.w,
                        children: [
                          Assets.images.coinStoreTime.image(
                            width: 12.w,
                            height: 12.w,
                            fit: BoxFit.contain,
                          ),
                          Obx(() {
                            return Text(
                              widget.controller.countdownText,
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            Positioned(
              bottom: 6.w,
              left: 0,
              right: 0,
              child: Obx(() {
                final int currentIndex =
                    widget.controller.firstChargeIndex.value;
                return Row(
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
                );
              }),
            ),
          ],
        ),
      );
    });
  }
}
