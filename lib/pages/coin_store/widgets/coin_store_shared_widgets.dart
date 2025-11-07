import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../constants/app_colors.dart';
import '../../../data/models/pay_models.dart';
import '../../../gen/assets.gen.dart';
import '../../../i18n/translation_keys.dart';
import '../../../services/goods_service.dart';
import '../../../widgets/first_charge_dialog.dart';
import '../../../services/user_service.dart';

import 'channel_tile.dart';
import 'channel_skeleton.dart';
import 'product_tile.dart';
import 'product_skeleton.dart';

/// 小节标题
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title});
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

/// 钱包卡片
class WalletCard extends StatelessWidget {
  const WalletCard({super.key});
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

/// 渠道网格
class ChannelGrid extends StatelessWidget {
  const ChannelGrid({super.key, required this.controller});
  final GoodsService controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool loading =
          controller.channelLoading.value && controller.channels.isEmpty;
      if (loading) return const ChannelGridSkeleton();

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

/// 支付渠道外层容器（整体卡片样式，不针对单个渠道项）
class PaymentChannelsContainer extends StatelessWidget {
  const PaymentChannelsContainer({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: const Alignment(0.49, 0.00),
          end: const Alignment(0.50, 1.00),
          colors: [
            Colors.white,
            AppColor.primaryColorPrimaryLightDefault.color,
          ],
        ),
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: AppColor.buttonColorPrimaryBtnLight1.color,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.w),
        child: child,
      ),
    );
  }
}

/// 商品网格
class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key, required this.controller});
  final GoodsService controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.productLoading.value) return const ProductGridSkeleton();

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
                final ProductItem item = products[index];
                return Obx(() {
                  final bool selected =
                      controller.selectedProductIndex.value == index;
                  return ProductTile(
                    product: item,
                    selected: selected,
                    controller: controller,
                    onTap: () => controller.selectProduct(item),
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

/// 首充横幅
class FirstChargeBanner extends StatefulWidget {
  const FirstChargeBanner({super.key, required this.goods});
  final GoodsService goods;

  @override
  State<FirstChargeBanner> createState() => _FirstChargeBannerState();
}

class _FirstChargeBannerState extends State<FirstChargeBanner> {
  late final PageController _pageController;
  bool _enterShowTracked = false;

  @override
  void initState() {
    super.initState();
    final state = widget.goods.firstChargeFeature.state.value;
    final int initialIndex = state.products.isNotEmpty
        ? state.selectedIndex.clamp(0, state.products.length - 1).toInt()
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
      final firstChargeState = widget.goods.firstChargeFeature.state.value;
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
      final int currentIndex = items.isEmpty
          ? 0
          : firstChargeState.selectedIndex.clamp(0, items.length - 1).toInt();
      final String countdownText = firstChargeState.countdownText;

      return SizedBox(
        height: 86.w,
        child: Stack(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                widget.goods.trackFirstRechargeEnterClick();
                FirstChargeDialog.show(
                  widget.goods,
                  widget.goods.firstChargeFeature,
                );
              },
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: widget.goods.setFirstChargeIndex,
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
                          gradient: const LinearGradient(
                            begin: Alignment(0.00, 0.00),
                            end: Alignment(0.94, 1.00),
                            colors: [Color(0xFFFDD017), Color(0xFFFB6210)],
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(1),
                              bottomLeft: Radius.circular(1),
                              bottomRight: Radius.circular(8),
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

/// 底部确认栏
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({
    super.key,
    required this.controller,
    this.horizontalPadding,
    this.fullWidth = false,
  });
  final GoodsService controller;
  // 底部容器左右内边距，未指定则默认 16.w；在底部弹窗中可传 0 去除左右间距
  final double? horizontalPadding;
  // 是否让按钮占满整行（配合 horizontalPadding=0 用于底部弹窗）
  final bool fullWidth;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: EdgeInsets.only(
          left: (horizontalPadding ?? 16.w),
          right: (horizontalPadding ?? 16.w),
          top: 10.w,
          bottom: 12.w + MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() {
              final bool enabled =
                  controller.selectedProduct.value != null &&
                  !(controller.productLoading.value ||
                      controller.channelLoading.value);
              final ButtonStyle style =
                  FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(54.r),
                    ),
                    padding: EdgeInsets.zero,
                    textStyle: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ).copyWith(
                    backgroundColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.disabled)) {
                        return AppColor.fillColorFillGrey1.color;
                      }
                      return AppColor.primaryColorPrimary.color;
                    }),
                    foregroundColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.disabled)) {
                        return AppColor.textColorText5.color;
                      }
                      return Colors.white;
                    }),
                  );

              return SizedBox(
                width: fullWidth ? double.infinity : 312.w,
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
    );
  }
}
