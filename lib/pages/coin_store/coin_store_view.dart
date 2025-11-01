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
import 'coin_store_logic.dart';

class CoinStoreView extends GetView<CoinStoreLogic> {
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

  final CoinStoreLogic controller;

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

class _ChannelGrid extends StatelessWidget {
  const _ChannelGrid({required this.controller});

  final CoinStoreLogic controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.channelLoading.value && controller.channels.isEmpty) {
        return const _ChannelGridSkeleton();
      }
      if (controller.channels.isEmpty) {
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

      return GetBuilder<CoinStoreLogic>(
        id: CoinStoreLogic.channelGridId,
        builder: (logic) {
          return LayoutBuilder(
            builder: (context, constraints) {
              const int columns = 2;
              final double crossSpacing = 12.w;
              final double mainSpacing = 8.h;
              final double itemHeight = 38.h;
              final double availableWidth =
                  constraints.maxWidth - crossSpacing;
              final double childAspectRatio =
                  (availableWidth / columns) / itemHeight;
              final int rows = (logic.channels.length / columns).ceil();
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
                  itemCount: logic.channels.length,
                  itemBuilder: (context, index) {
                    final item = logic.channels[index];
                    return GetBuilder<CoinStoreLogic>(
                      id: CoinStoreLogic.channelItemId(index),
                      builder: (state) {
                        final bool selected =
                            state.selectedChannelIndex == index;
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => controller.selectChannel(item),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: selected
                                    ? AppColor.primaryColorPrimary.color
                                    : AppColor.borderColorBorder1.color,
                                width: selected ? 1.5 : 1,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: item.icon != null && item.icon!.isNotEmpty
                                ? Image.network(
                                    item.icon!,
                                    width: 94.w,
                                    height: 30.h,
                                    fit: BoxFit.contain,
                                    errorBuilder:
                                        (context, error, stackTrace) => Text(
                                      item.mannerName ?? '',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: AppColor.textColorText7.color,
                                      ),
                                    ),
                                  )
                                : Text(
                                    item.mannerName ?? '',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: AppColor.textColorText7.color,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            },
          );
        },
      );
    });
  }
}

class _ChannelGridSkeleton extends StatelessWidget {
  const _ChannelGridSkeleton();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const int columns = 2;
        const int rows = 3;
        final double crossSpacing = 12.w;
        final double mainSpacing = 8.h;
        final double itemHeight = 38.h;
        final double availableWidth = constraints.maxWidth - crossSpacing;
        final double childAspectRatio = (availableWidth / columns) / itemHeight;
        final double totalHeight =
            rows * itemHeight + math.max(0, rows - 1) * mainSpacing;

        return SizedBox(
          height: totalHeight,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: crossSpacing,
              mainAxisSpacing: mainSpacing,
              childAspectRatio: childAspectRatio,
            ),
            itemCount: columns * rows,
            itemBuilder: (context, index) => const _ChannelSkeletonCard(),
          ),
        );
      },
    );
  }
}

class _ChannelSkeletonCard extends StatelessWidget {
  const _ChannelSkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColor.borderColorBorder1.color,
          width: 1,
        ),
      ),
      alignment: Alignment.center,
      child: _SkeletonBox(width: 94.w, height: 18.h),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.controller});

  final CoinStoreLogic controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.productLoading.value) {
        return const _ProductGridSkeleton();
      }
      if (controller.products.isEmpty) {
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

      return GetBuilder<CoinStoreLogic>(
        id: CoinStoreLogic.productGridId,
        builder: (logic) {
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
              final int rows = (logic.products.length / columns).ceil();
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
                  itemCount: logic.products.length,
                  itemBuilder: (context, index) {
                    final product = logic.products[index];
                    return GetBuilder<CoinStoreLogic>(
                      id: CoinStoreLogic.productItemId(index),
                      builder: (state) {
                        final bool selected =
                            state.selectedProductIndex == index;
                        return _ProductCard(
                          product: product,
                          selected: selected,
                          controller: controller,
                          onTap: () => controller.selectProduct(product),
                        );
                      },
                    );
                  },
                ),
              );
            },
          );
        },
      );
    });
  }
}

class _ProductGridSkeleton extends StatelessWidget {
  const _ProductGridSkeleton();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const int columns = 3;
        const int rows = 2;
        final double crossSpacing = 10.w;
        final double mainSpacing = 10.h;
        final double availableWidth =
            constraints.maxWidth - crossSpacing * (columns - 1);
        final double itemWidth = availableWidth / columns;
        final double itemHeight = 88.h;
        final double childAspectRatio = itemWidth / itemHeight;
        final double totalHeight =
            rows * itemHeight + math.max(0, rows - 1) * mainSpacing;

        return SizedBox(
          height: totalHeight,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: crossSpacing,
              mainAxisSpacing: mainSpacing,
              childAspectRatio: childAspectRatio,
            ),
            itemCount: columns * rows,
            itemBuilder: (context, index) => const _ProductSkeletonCard(),
          ),
        );
      },
    );
  }
}

class _ProductSkeletonCard extends StatelessWidget {
  const _ProductSkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColor.borderColorBorder1.color,
          width: 1,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: _SkeletonBox(width: 48.w, height: 10.h),
          ),
          const Spacer(),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _SkeletonBox(width: 42.w, height: 14.h),
              SizedBox(height: 8.h),
              _SkeletonBox(width: 72.w, height: 12.h),
            ],
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomCenter,
            child: _SkeletonBox(width: 80.w, height: 12.h),
          ),
        ],
      ),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColor.fillColorFillGrey1.color.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(6.r),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.selected,
    required this.controller,
    required this.onTap,
  });

  final ProductItem product;
  final bool selected;
  final CoinStoreLogic controller;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool special = product.isColorRendering == true;
    final Widget card = special
        ? _ColorProductCard(
            product: product,
            selected: selected,
            controller: controller,
          )
        : _NormalProductCard(
            product: product,
            selected: selected,
            controller: controller,
          );

    final bool hasIcon = product.actIcon?.isNotEmpty ?? false;
    final bool isSvga =
        hasIcon && product.actIcon!.toLowerCase().endsWith('.svga');

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          card,
          if (hasIcon && !isSvga)
            Positioned(
              top: -18.h,
              left: 0,
              right: 0,
              child: Image.network(
                product.actIcon!,
                height: 48.h,
                fit: BoxFit.contain,
              ),
            ),
        ],
      ),
    );
  }
}

class _NormalProductCard extends StatelessWidget {
  const _NormalProductCard({
    required this.product,
    required this.selected,
    required this.controller,
  });

  final ProductItem product;
  final bool selected;
  final CoinStoreLogic controller;

  @override
  Widget build(BuildContext context) {
    final num baseCoins = product.numValue ?? 0;
    final num bonus = product.totalSysNum ?? 0;
    final num totalCoins = baseCoins + bonus;
    final String currency = product.currencySymbol ?? '';
    final num payMoney = product.payMoney ?? 0;
    final num originMoney = product.originMoney ?? 0;
    final bool showCountdown = product.isCountDown == true;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: selected
              ? AppColor.primaryColorPrimary.color
              : AppColor.borderColorBorder1.color,
          width: selected ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          if (showCountdown)
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                width: 64.w,
                height: 20.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: Assets.images.coinStoreCountDownBg.provider(),
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.center,
                child: Obx(() {
                  return Text(
                    controller.countdownText,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: AppColor.textColorText9.color,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                }),
              ),
            ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.images.coinStoreCoinIcon.image(
                      width: 16.w,
                      height: 16.w,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      totalCoins.toStringAsFixed(totalCoins % 1 == 0 ? 0 : 2),
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textColorText10.color,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            height: 34.h,
            decoration: BoxDecoration(
              color: AppColor.fillColorFillGrey1.color.withValues(alpha: 0.8),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16.r),
                bottomRight: Radius.circular(16.r),
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '$currency${(payMoney / 100).toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textColorText9.color,
                  ),
                ),
                if (product.isUseOriginMoney == true && originMoney > 0)
                  Text(
                    '$currency${(originMoney / 100).toStringAsFixed(2)}',
                    style: TextStyle(
                      color: const Color(0xB2742B2B),
                      fontSize: 9.sp,
                      fontFamily: 'Avenir Next',
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.lineThrough,
                      height: 1.11,
                    ),
                    textAlign: TextAlign.center,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ColorProductCard extends StatelessWidget {
  const _ColorProductCard({
    required this.product,
    required this.selected,
    required this.controller,
  });

  final ProductItem product;
  final bool selected;
  final CoinStoreLogic controller;

  @override
  Widget build(BuildContext context) {
    final num baseCoins = product.numValue ?? 0;
    final num bonus = product.totalSysNum ?? 0;
    final num totalCoins = baseCoins + bonus;
    final String currency = product.currencySymbol ?? '';
    final num payMoney = product.payMoney ?? 0;
    final num originMoney = product.originMoney ?? 0;
    final bool showCountdown = product.isCountDown == true;

    final AssetGenImage background = selected
        ? Assets.images.coinStoreSelect
        : Assets.images.coinStoreUnSelect;

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: background.provider(), fit: BoxFit.cover),
      ),
      child: Column(
        children: [
          if (showCountdown)
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                width: 64.w,
                height: 20.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: Assets.images.coinStoreCountDownBg.provider(),
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.center,
                child: Obx(() {
                  return Text(
                    controller.countdownText,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: AppColor.textColorText9.color,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                }),
              ),
            ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.images.coinStoreCoinIcon.image(
                      width: 16.w,
                      height: 16.w,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      totalCoins.toStringAsFixed(totalCoins % 1 == 0 ? 0 : 2),
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 4.w),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$currency${(payMoney / 100).toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF742B2B),
                    ),
                  ),
                  if (product.isUseOriginMoney == true && originMoney > 0) ...[
                    SizedBox(width: 6.w),
                    Text(
                      '$currency${(originMoney / 100).toStringAsFixed(2)}',
                      style: TextStyle(
                        color: const Color(0xB2742B2B),
                        fontSize: 9.sp,
                        fontFamily: 'Avenir Next',
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.lineThrough,
                        height: 1.11,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomActionBar extends StatelessWidget {
  const _BottomActionBar({required this.controller});

  final CoinStoreLogic controller;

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
                      backgroundColor: MaterialStateProperty.resolveWith((
                        states,
                      ) {
                        if (states.contains(MaterialState.disabled)) {
                          return AppColor.fillColorFillGrey1.color;
                        }
                        return AppColor.primaryColorPrimary.color;
                      }),
                      foregroundColor: MaterialStateProperty.resolveWith((
                        states,
                      ) {
                        if (states.contains(MaterialState.disabled)) {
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

class _FirstChargeBanner extends StatefulWidget {
  const _FirstChargeBanner({required this.controller});

  final CoinStoreLogic controller;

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
