import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../constants/app_colors.dart';
import '../../../data/models/pay_models.dart';
import '../../../services/goods_service.dart';
import '../../../gen/assets.gen.dart';
import '../../../widgets/app_image.dart';
import '../../../widgets/encrypted_asset_image.dart';

/// 商品卡片：根据档位展示金币与价格，并联动首充倒计时
class ProductTile extends StatelessWidget {
  const ProductTile({
    super.key,
    required this.product,
    required this.selected,
    required this.controller,
    required this.onTap,
  });

  final ProductItem product;
  final bool selected;
  final GoodsService controller;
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

    final String? actIcon = product.actIcon;
    final bool showIcon =
        actIcon != null && actIcon.isNotEmpty && !actIcon.endsWith('.svga');
    final String? resolvedIcon = showIcon ? actIcon : null;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          card,
          if (resolvedIcon != null)
            Positioned(
              top: -18.h,
              left: 0,
              right: 0,
              child: AppImage.network(
                url: resolvedIcon,
                height: 48.h,
                fit: BoxFit.contain,
              ),
            ),
        ],
      ),
    );
  }
}

/// 常规商品卡片
class _NormalProductCard extends StatelessWidget {
  const _NormalProductCard({
    required this.product,
    required this.selected,
    required this.controller,
  });

  final ProductItem product;
  final bool selected;
  final GoodsService controller;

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
                    image: EncryptedAssetImage(
                      Assets.images.coinStoreCountDownBg.path,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.center,
                child: Obx(() {
                  // 商品倒计时（10分钟循环），与首充倒计时独立
                  return Text(
                    controller.goodsCountdownText,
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
                    AppImage.asset(
                      name: Assets.images.coinStoreCoinIcon.path,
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

/// 彩色皮肤商品卡片
class _ColorProductCard extends StatelessWidget {
  const _ColorProductCard({
    required this.product,
    required this.selected,
    required this.controller,
  });

  final ProductItem product;
  final bool selected;
  final GoodsService controller;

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
        image: DecorationImage(
          image: EncryptedAssetImage(background.path),
          fit: BoxFit.cover,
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
                    image: EncryptedAssetImage(
                      Assets.images.coinStoreCountDownBg.path,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.center,
                child: Obx(() {
                  // 商品倒计时（10分钟循环），与首充倒计时独立
                  return Text(
                    controller.goodsCountdownText,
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
                    AppImage.asset(
                      name: Assets.images.coinStoreCoinIcon.path,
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
