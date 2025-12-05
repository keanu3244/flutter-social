import 'dart:async';
import 'dart:math';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/gen/fonts.gen.dart';
import 'package:video_player/video_player.dart';

import '../constants/app_colors.dart';
import '../data/models/pay_models.dart';
import '../data/models/product_item_ext.dart';
import '../features/first_charge/first_charge_feature.dart';
import '../features/first_charge/first_charge_state.dart';
import '../gen/assets.gen.dart';
import '../i18n/translation_keys.dart';
import '../services/app_config_service.dart';
import '../services/first_charge_video_service.dart';
import '../services/goods_service.dart';

// 以下常量来自 H5 首充弹窗设计稿，用于按比例缩放各类 UI 元素
const double _kH5BgWidth = 709;
const double _kH5BgHeight = 1064;
// H5 设计中视频区域实际位置相对背景的偏移与尺寸
const double _kH5VideoWidth = 620;
const double _kH5VideoHeight = 840;
const double _kH5VideoLeft = 46;
const double _kH5VideoTop = 188;
const double _kH5CountdownLeft = 92;
const double _kH5CountdownTop = 188;
const double _kH5CloseSize = 60;
const double _kH5CloseRight = 10;
const double _kH5CoinBadgeLeft = 476;
const double _kH5CoinBadgeBottom = 114;
const double _kH5ButtonWidth = 444;
const double _kH5ButtonHeight = 96;
const double _kH5ButtonLeft = 134;
const double _kH5ButtonBottom = 0;

// ============================================================================
// 样式常量类
// ============================================================================

/// 对话框样式常量：集中管理颜色、渐变等样式定义
class _DialogStyles {
  // 渐变色
  static const List<Color> coinBadgeGradient = [
    Color(0xFF7F5DFF),
    Color(0xFFE35BFF),
  ];

  // 文字颜色
  static const Color timerTextColor = Color(0xFF3D491E);
  static const Color bonusBackgroundColor = Color(0xFFFF712A);

  // 通用样式
  static TextStyle priceTextStyle(double fontSize) => TextStyle(
    fontSize: fontSize,
    fontWeight: FontWeight.w700,
    fontFamily: FontFamily.avenirNext,
    height: 1,
  );
}

// ============================================================================
// 公共组件：购买按钮
// ============================================================================

/// 购买按钮：复用于图文和视频两种样式
class _PurchaseButton extends StatelessWidget {
  const _PurchaseButton({
    required this.product,
    required this.controller,
    required this.onTap,
    this.showBuyNowText = true,
    this.height,
    this.priceColor = Colors.white,
    this.verticalPriceLayout = false,
  });

  final ProductItem product;
  final GoodsService controller;
  final VoidCallback onTap;
  final bool showBuyNowText;
  final double? height;
  final Color priceColor;
  final bool verticalPriceLayout;

  @override
  Widget build(BuildContext context) {
    final bool showOrigin = product.shouldShowOriginPrice;
    final String currency = product.currencySymbol ?? '';

    return Obx(() {
      final bool loading = controller.confirming.value;
      return GestureDetector(
        onTap: loading ? null : onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: height ?? 52.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular((height ?? 52.w) / 2),
          ),
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Center(
            child: loading
                ? SizedBox(
                    width: 18.w,
                    height: 18.w,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (showBuyNowText) ...[
                        Text(
                          TranslationKeys.coinStoreFirstChargeBuyNow.tr,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 2.w),
                      ],
                      // 根据 verticalPriceLayout 决定价格布局方向
                      if (verticalPriceLayout)
                        // 垂直布局：价格在上，原价在下（视频弹窗样式）
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              product.formattedPayPrice(currency),
                              style: _DialogStyles.priceTextStyle(
                                18.sp,
                              ).copyWith(color: priceColor),
                            ),
                            if (showOrigin) ...[
                              SizedBox(height: 1.5.w),
                              Text(
                                product.formattedOriginPrice(currency),
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.white.withValues(alpha: 0.72),
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: AppColor.opacityColorWhite70.color,
                                ),
                              ),
                            ],
                          ],
                        )
                      else
                        // 水平布局：价格和原价并排（图文弹窗样式）
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              product.formattedPayPrice(currency),
                              style: _DialogStyles.priceTextStyle(
                                18.sp,
                              ).copyWith(color: priceColor),
                            ),
                            if (showOrigin) ...[
                              SizedBox(width: 6.w),
                              Text(
                                product.formattedOriginPrice(currency),
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.white.withValues(alpha: 0.72),
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: AppColor.opacityColorWhite70.color,
                                ),
                              ),
                            ],
                          ],
                        ),
                    ],
                  ),
          ),
        ),
      );
    });
  }
}

// ============================================================================
// 主对话框组件
// ============================================================================

/// 首充弹窗：与 H5 `first-payment-switch` 保持一致的 UI、交互与逻辑。
class FirstChargeDialog extends StatefulWidget {
  const FirstChargeDialog({
    super.key,
    required this.goods,
    required this.feature,
  });

  final GoodsService goods;
  final FirstChargeFeature feature;

  static const String _dialogTag = 'first-charge-dialog';

  /// 展示弹窗：提前拉取 App 配置，确保样式/资源完整。
  static Future<void> show(
    GoodsService goods,
    FirstChargeFeature feature,
  ) async {
    if (!feature.isAvailable) {
      return;
    }
    await AppConfigService.to.ensureLoaded();
    goods.trackFirstRechargePopupShow();
    await SmartDialog.show(
      tag: _dialogTag,
      alignment: Alignment.center,
      keepSingle: true,
      maskColor: Colors.black.withValues(alpha: 0.6),
      clickMaskDismiss: true,
      builder: (_) => FirstChargeDialog(goods: goods, feature: feature),
    );
  }

  static Future<void> dismiss() {
    return SmartDialog.dismiss(tag: _dialogTag);
  }

  @override
  State<FirstChargeDialog> createState() => _FirstChargeDialogState();
}

class _FirstChargeDialogState extends State<FirstChargeDialog> {
  final AppConfigService _appConfigService = AppConfigService.to;
  late final PageController _pageController;

  int _currentIndex = 0;

  GoodsService get _goods => widget.goods;

  FirstChargeFeature get _feature => widget.feature;

  @override
  void initState() {
    super.initState();
    final FirstChargeState state = _feature.state.value;
    final List<ProductItem> items = state.products;
    if (items.isNotEmpty) {
      _currentIndex = state.selectedIndex.clamp(0, items.length - 1).toInt();
    }
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: Obx(() {
          final FirstChargeState state = _feature.state.value;
          final List<ProductItem> items = state.products;
          if (!state.available || items.isEmpty) {
            return const SizedBox.shrink();
          }
          final int serviceIndex = state.selectedIndex.clamp(0, items.length - 1).toInt();
          if (_currentIndex != serviceIndex) {
            _currentIndex = serviceIndex;
            if (_pageController.hasClients && _pageController.page?.round() != serviceIndex) {
              _pageController.jumpToPage(serviceIndex);
            }
          }
          final int style = _appConfigService.firstChargePopupStyle;
          if (style == 1) {
            return _buildVideoDialog(
              context,
              items,
              _appConfigService.firstChargeVideos,
            );
          }
          return _buildGraphicDialog(context, items);
        }),
      ),
    );
  }

  /// 图文弹窗样式（样式一）：根据 Figma 设计稿 7498-24225 实现
  Widget _buildGraphicDialog(BuildContext context, List<ProductItem> items) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final AssetGenImage background = isRtl ? Assets.images.firstCharge.popupAr : Assets.images.firstCharge.popupEn;

    return SizedBox(
      width: 375.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 420.w,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                _currentIndex = index;
                _feature.selectIndex(index);
                setState(() {});
              },
              itemCount: items.length,
              itemBuilder: (context, index) => _GraphicCard(
                product: items[index],
                goods: _goods,
                feature: _feature,
                background: background,
                isRtl: isRtl,
              ),
            ),
          ),
          if (items.length > 1) ...[
            SizedBox(height: 12.w),
            _PageIndicator(
              length: items.length,
              currentIndex: _currentIndex,
              activeColor: Colors.white,
              inactiveColor: Colors.white.withValues(alpha: 0.5),
              onTap: (index) {
                if (index == _currentIndex) return;
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  /// 视频弹窗样式（样式二）：按设计稿比例渲染视频容器及装饰元素
  Widget _buildVideoDialog(
    BuildContext context,
    List<ProductItem> items,
    List<String> videos,
  ) {
    final Locale locale = Localizations.localeOf(context);
    final AssetGenImage background = _resolveVideoBackground(locale);
    final bool showIndicator = items.length > 1;
    final double bodyWidth = 340.w;
    final _VideoLayout layout = _VideoLayout(bodyWidth);

    return SizedBox(
      width: bodyWidth,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: layout.bgHeight,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                _currentIndex = index;
                _feature.selectIndex(index);
                setState(() {});
              },
              itemCount: items.length,
              itemBuilder: (context, index) {
                final ProductItem product = items[index];
                return _VideoDialogBody(
                  key: ValueKey(product.id ?? index),
                  goods: _goods,
                  feature: _feature,
                  background: background,
                  videos: videos,
                  product: product,
                  locale: locale,
                  maxWidth: bodyWidth,
                );
              },
            ),
          ),
          if (showIndicator) ...[
            SizedBox(height: 16.w),
            _PageIndicator(
              length: items.length,
              currentIndex: _currentIndex,
              onTap: (index) {
                if (index == _currentIndex) return;
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  /// 根据当前语言选择对应的视频背景资源
  AssetGenImage _resolveVideoBackground(Locale locale) {
    switch (locale.languageCode) {
      case 'ar':
        return Assets.images.firstCharge.videoBgAr;
      case 'hi':
        return Assets.images.firstCharge.videoBgHi;
      default:
        return Assets.images.firstCharge.videoBgEn;
    }
  }
}

// ============================================================================
// 图文样式组件
// ============================================================================

/// 首充图文样式卡片（样式一）：根据 Figma 设计稿 7498-24225 实现
class _GraphicCard extends StatelessWidget {
  const _GraphicCard({
    required this.product,
    required this.goods,
    required this.feature,
    required this.background,
    required this.isRtl,
  });

  final ProductItem product;
  final GoodsService goods;
  final FirstChargeFeature feature;
  final AssetGenImage background;
  final bool isRtl;

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(30.w);
    return Container(
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Stack(
          children: [
            Positioned.fill(
              child: background.image(
                fit: BoxFit.fill,
              ),
            ),
            // 帮助按钮（右上角）
            Positioned(
              top: 14.w,
              right: isRtl ? null : 22.w,
              left: isRtl ? 22.w : null,
              child: GestureDetector(
                onTap: goods.openFirstChargeRule,
                child: SvgPicture.asset(
                  Assets.images.firstCharge.question,
                  width: 24.w,
                  height: 24.w,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            // 关闭按钮（保证无论遮罩是否可点均可退出）
            Positioned(
              top: 12.w,
              right: 12.w,
              child: GestureDetector(
                onTap: FirstChargeDialog.dismiss,
                child: Assets.images.firstCharge.closeIcon.image(
                  width: 24.w,
                  height: 24.w,
                ),
              ),
            ),
            // 倒计时背景 + 文字（top: 128px）
            Positioned(
              top: 128.w,
              left: 48.w,
              right: 48.w,
              child: Container(
                height: 16.5.w,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFE8B575), // 左侧橙黄色
                      Color(0xFFF5D89A), // 中间浅黄色
                      Color(0xFFE8B575), // 右侧橙黄色
                    ],
                    stops: [0.0, 0.5, 1.0],
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                alignment: Alignment.center,
                child: _GraphicCountdown(feature: feature),
              ),
            ),
            // 金币背景光效（top: 148px）
            Positioned(
              top: 148.w,
              left: 0,
              right: 0,
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Assets.images.firstCharge.coinBg.image(
                      width: 160.w,
                      height: 160.w,
                      fit: BoxFit.contain,
                    ),
                    Opacity(
                      opacity: 0.6,
                      child: Assets.images.firstCharge.coinBg.image(
                        width: 160.w,
                        height: 160.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // 金币图标（top: 178px，在背景中居中）
            Positioned(
              top: 178.w,
              left: 0,
              right: 0,
              child: Center(
                child: Assets.images.firstCharge.coins.image(
                  width: 100.w,
                  height: 100.w,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            // 金币数量（top: 278px）
            Positioned(
              top: 278.w,
              left: 0,
              right: 0,
              child: _buildCoinAmount(),
            ),
            // 划线价（top: 312px，即 50% + 102px）
            if (product.shouldShowOriginPrice)
              Positioned(
                top: 312.w,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    product.formattedBaseCoins,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: FontFamily.avenirNext,
                      color: AppColor.textColorText5.color,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: AppColor.textColorText5.color,
                      height: 1,
                    ),
                  ),
                ),
              ),
            // 底部购买按钮
            Positioned(
              left: 48.w,
              right: 48.w,
              bottom: 33.w,
              child: _GraphicPurchaseButton(
                product: product,
                controller: goods,
                onTap: () => goods.confirmFirstCharge(product),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建金币数量展示区域（数量 + 星星图标）
  Widget _buildCoinAmount() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          product.formattedTotalCoins,
          style: TextStyle(
            fontSize: 25.sp,
            fontWeight: FontWeight.w700,
            fontFamily: FontFamily.avenirNext,
            color: AppColor.primaryColorPrimaryDark.color,
          ),
        ),
        SizedBox(width: 2.w),
        Assets.images.firstCharge.star.image(
          width: 16.w,
          height: 16.w,
          fit: BoxFit.contain,
        ),
      ],
    );
  }
}

/// 样式一倒计时组件：白色文字居中显示 "Remaining Time    00 :12: 51"
class _GraphicCountdown extends StatelessWidget {
  const _GraphicCountdown({required this.feature});

  final FirstChargeFeature feature;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final String time = feature.countdownText;
      // 格式化时间为 "00 :12: 51" 格式（数字之间有空格）
      final String formattedTime = _formatTimeWithSpaces(time);
      return Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '${TranslationKeys.coinStoreFirstChargeRemainingTime.tr}    ',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                fontFamily: FontFamily.avenirNext,
                color: Colors.white,
              ),
            ),
            TextSpan(
              text: formattedTime,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                fontFamily: FontFamily.avenirNext,
                color: Colors.white,
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      );
    });
  }

  /// 将时间格式化为 "00 :12: 51" 格式
  String _formatTimeWithSpaces(String time) {
    // 假设输入格式为 "00:12:51" 或类似格式
    final parts = time.split(':');
    if (parts.length == 3) {
      return '${parts[0]} :${parts[1]}: ${parts[2]}';
    }
    return time;
  }
}

/// 样式一购买按钮：使用图片背景 first_charge_purchase_btn_bg.png
class _GraphicPurchaseButton extends StatelessWidget {
  const _GraphicPurchaseButton({
    required this.product,
    required this.controller,
    required this.onTap,
  });

  final ProductItem product;
  final GoodsService controller;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String currency = product.currencySymbol ?? '';

    return Obx(() {
      final bool loading = controller.confirming.value;
      return GestureDetector(
        onTap: loading ? null : onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          height: 48.w,
          child: Stack(
            children: [
              // 按钮背景图片
              Positioned.fill(
                child: Assets.images.firstCharge.firstChargePurchaseBtnBg.image(
                  fit: BoxFit.fill,
                ),
              ),
              // 文字层
              Positioned.fill(
                child: Center(
                  child: loading
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Buy Now（18px，位于中间偏上）
                            Padding(
                              padding: EdgeInsets.only(bottom: 2.w),
                              child: Text(
                                TranslationKeys.coinStoreFirstChargeBuyNow.tr,
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: FontFamily.avenirNext,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                            // 价格（12px，70%透明度白色）
                            Text(
                              product.formattedPayPrice(currency),
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                fontFamily: FontFamily.avenirNext,
                                color: Colors.white.withValues(alpha: 0.7),
                                height: 1,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

/// 样式二倒计时徽标：展示剩余时间（视频弹窗使用）
class _GraphicTimer extends StatelessWidget {
  const _GraphicTimer({required this.feature, this.scale = 1});

  final FirstChargeFeature feature;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Text(
        feature.countdownText,
        style: TextStyle(
          color: _DialogStyles.timerTextColor,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          height: 1,
        ),
      ),
    );
  }
}

/// 图文样式底部文案：复刻 H5 的宣传语
class _GraphicDescription extends StatelessWidget {
  const _GraphicDescription({required this.product});

  final ProductItem product;

  @override
  Widget build(BuildContext context) {
    final String? desc = product.desc;
    if (desc == null || desc.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.only(top: 12.w),
      child: Text(
        desc,
        style: TextStyle(fontSize: 12.sp, color: AppColor.textColorText6.color),
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

// ============================================================================
// 视频样式组件
// ============================================================================

/// 视频布局计算辅助类：按 H5 设计稿比例计算各元素位置
class _VideoLayout {
  _VideoLayout(double maxWidth)
    : scale = maxWidth / _kH5BgWidth,
      bgHeight = _kH5BgHeight * (maxWidth / _kH5BgWidth),
      videoWidth = _kH5VideoWidth * (maxWidth / _kH5BgWidth),
      videoHeight = _kH5VideoHeight * (maxWidth / _kH5BgWidth),
      videoLeft = _kH5VideoLeft * (maxWidth / _kH5BgWidth),
      videoTop = _kH5VideoTop * (maxWidth / _kH5BgWidth),
      countdownOffset = _kH5CountdownLeft * (maxWidth / _kH5BgWidth),
      countdownTop = _kH5CountdownTop * (maxWidth / _kH5BgWidth),
      closeSize = _kH5CloseSize * (maxWidth / _kH5BgWidth),
      closeRight = _kH5CloseRight * (maxWidth / _kH5BgWidth),
      coinBadgeLeft = _kH5CoinBadgeLeft * (maxWidth / _kH5BgWidth),
      coinBadgeBottom = _kH5CoinBadgeBottom * (maxWidth / _kH5BgWidth),
      buttonWidth = _kH5ButtonWidth * (maxWidth / _kH5BgWidth),
      buttonHeight = _kH5ButtonHeight * (maxWidth / _kH5BgWidth),
      buttonLeft = _kH5ButtonLeft * (maxWidth / _kH5BgWidth),
      buttonBottom = _kH5ButtonBottom * (maxWidth / _kH5BgWidth);

  final double scale;
  final double bgHeight;
  final double videoWidth;
  final double videoHeight;
  final double videoLeft;
  final double videoTop;
  final double countdownOffset;
  final double countdownTop;
  final double closeSize;
  final double closeRight;
  final double coinBadgeLeft;
  final double coinBadgeBottom;
  final double buttonWidth;
  final double buttonHeight;
  final double buttonLeft;
  final double buttonBottom;
}

/// 首充视频样式弹窗主体：负责按 H5 设计等比渲染
class _VideoDialogBody extends StatefulWidget {
  const _VideoDialogBody({
    super.key,
    required this.goods,
    required this.feature,
    required this.background,
    required this.videos,
    required this.product,
    required this.locale,
    required this.maxWidth,
  });

  final GoodsService goods;
  final FirstChargeFeature feature;
  final AssetGenImage background;
  final List<String> videos;
  final ProductItem product;
  final Locale locale;
  final double maxWidth;

  @override
  State<_VideoDialogBody> createState() => _VideoDialogBodyState();
}

class _VideoDialogBodyState extends State<_VideoDialogBody> {
  FirstChargeVideoHandle? _videoHandle;
  Future<void>? _initFuture;
  int _loadToken = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_initVideo());
  }

  @override
  void didUpdateWidget(covariant _VideoDialogBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_listEquals(oldWidget.videos, widget.videos)) {
      unawaited(_initVideo());
    }
  }

  @override
  void dispose() {
    _releaseVideo();
    super.dispose();
  }

  Future<void> _initVideo() async {
    _loadToken++;
    final int token = _loadToken;
    _releaseVideo();
    final List<String> videos = widget.videos;
    if (videos.isEmpty) {
      if (mounted) {
        setState(() {
          _initFuture = null;
        });
      }
      return;
    }
    FirstChargeVideoHandle? handle;
    if (Get.isRegistered<FirstChargeVideoService>()) {
      final FirstChargeVideoService service = FirstChargeVideoService.to;
      handle = await service.acquire(videos);
    }
    if (!mounted || token != _loadToken) {
      handle?.release();
      return;
    }
    setState(() {
      _videoHandle = handle;
      _initFuture = handle?.ready;
    });
    if (handle == null) return;
    try {
      await handle.ready;
      if (!mounted || token != _loadToken) return;
      handle.controller
        ..setLooping(true)
        ..setVolume(0);
      unawaited(handle.controller.seekTo(Duration.zero));
      unawaited(handle.controller.play());
      if (mounted) {
        setState(() {});
      }
    } catch (_) {
      if (mounted && token == _loadToken) {
        setState(() {});
      }
    }
  }

  void _releaseVideo() {
    _videoHandle?.release();
    _videoHandle = null;
    _initFuture = null;
  }

  bool _listEquals(List<String> a, List<String> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final VideoPlayerController? video = _videoHandle?.controller;
    final layout = _VideoLayout(widget.maxWidth);
    // 根据 Figma 设计稿精确计算折扣标签位置
    // 设计稿中折扣标签距离屏幕右边缘约 14.5px，距顶部 135px
    final double actIconTop = 88.w;
    final double actIconRight = 15.w;

    return SizedBox(
      width: widget.maxWidth,
      height: layout.bgHeight,
      child: Stack(
        children: [
          // 先渲染视频，再覆盖外框，保证视频位于 frame 下层
          Positioned(
            left: isRtl ? null : layout.videoLeft,
            right: isRtl ? layout.videoLeft : null,
            top: layout.videoTop,
            width: layout.videoWidth,
            height: layout.videoHeight,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(36.r * layout.scale),
              child: _buildVideoContent(video),
            ),
          ),
          Positioned.fill(
            child: Image.asset(widget.background.path, fit: BoxFit.contain),
          ),
          // 关闭按钮位于最上层
          Positioned(
            top: 0,
            right: layout.closeRight,
            child: GestureDetector(
              onTap: FirstChargeDialog.dismiss,
              child: Assets.images.firstCharge.closeIcon.image(
                width: layout.closeSize,
                height: layout.closeSize,
              ),
            ),
          ),
          Positioned(
            top: actIconTop,
            right: isRtl ? null : actIconRight,
            left: isRtl ? actIconRight : null,
            child: _ActIcon(
              actIcon: widget.product.actIcon,
              scale: layout.scale,
            ),
          ),
          // 底部金币徽章，展示奖励总额
          Positioned(
            bottom: layout.coinBadgeBottom,
            left: isRtl ? null : layout.coinBadgeLeft,
            right: isRtl ? layout.coinBadgeLeft : null,
            child: _VideoCoinBadge(
              product: widget.product,
              scale: layout.scale,
            ),
          ),
          // 顶部倒计时
          Positioned(
            top: layout.countdownTop + 2.w,
            left: isRtl ? null : layout.countdownOffset,
            right: isRtl ? layout.countdownOffset : null,
            child: _GraphicTimer(feature: widget.feature, scale: layout.scale),
          ),

          // 底部按钮：视频样式使用垂直价格布局
          Positioned(
            bottom: layout.buttonBottom,
            left: isRtl ? null : layout.buttonLeft,
            right: isRtl ? layout.buttonLeft : null,
            width: layout.buttonWidth,
            height: layout.buttonHeight,
            child: _PurchaseButton(
              product: widget.product,
              controller: widget.goods,
              onTap: () => widget.goods.confirmFirstCharge(widget.product),
              showBuyNowText: false,
              height: layout.buttonHeight,
              priceColor: AppColor.textColorText0.color,
              verticalPriceLayout: true, // 视频弹窗使用垂直价格布局
            ),
          ),
        ],
      ),
    );
  }

  /// 视频内容容器：在初始化完成前给出占位效果
  Widget _buildVideoContent(VideoPlayerController? controller) {
    if (controller == null) {
      return Container(
        color: Colors.black.withValues(alpha: 0.15),
        alignment: Alignment.center,
        child: const Icon(
          Icons.play_circle_outline,
          size: 48,
          color: Colors.white70,
        ),
      );
    }
    return FutureBuilder<void>(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done || snapshot.hasError) {
          return Container(
            color: Colors.black.withValues(alpha: 0.15),
            alignment: Alignment.center,
            child: const CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          );
        }
        return FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: controller.value.size.width,
            height: controller.value.size.height,
            child: VideoPlayer(controller),
          ),
        );
      },
    );
  }
}

// ============================================================================
// 视频样式子组件
// ============================================================================

class _ActIcon extends StatelessWidget {
  const _ActIcon({this.actIcon, required this.scale});

  final String? actIcon;
  final double scale;

  @override
  Widget build(BuildContext context) {
    if (actIcon == null || actIcon!.isEmpty || actIcon!.toLowerCase().endsWith('.svga')) {
      return const SizedBox.shrink();
    }
    final double width = 397.44 * scale;
    // 与 H5 相同：横向摆放的角标要旋转保持倾斜效果
    return Transform.rotate(
      angle: -12 * pi / 180,
      child: SizedBox(
        width: width,
        child: ExtendedImage.network(actIcon!, fit: BoxFit.contain),
      ),
    );
  }
}

/// 视频样式下的金币总数徽标
class _VideoCoinBadge extends StatelessWidget {
  const _VideoCoinBadge({required this.product, required this.scale});

  final ProductItem product;
  final double scale;

  @override
  Widget build(BuildContext context) {
    final double arrowWidth = 20.w * scale;
    final double arrowHeight = 11.w * scale;
    final double radius = 26.r * scale;
    final EdgeInsets contentPadding = EdgeInsets.fromLTRB(
      10.w * scale,
      2.w * scale,
      10.w * scale,
      2.w * scale + arrowHeight, // 底部预留箭头高度，避免内容下沉
    );

    return Align(
      alignment: Alignment.center,
      child: ClipPath(
        clipBehavior: Clip.antiAlias,
        clipper: _CoinBadgeClipper(
          arrowWidth: arrowWidth,
          arrowHeight: arrowHeight,
          radius: radius,
        ),
        child: Container(
          padding: contentPadding,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: _DialogStyles.coinBadgeGradient),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6.w * scale,
            children: [
              // 金币图标（根据 Figma 设计稿调整为 19px）
              Assets.images.firstCharge.videoCoin.image(
                width: 19.w * scale,
                height: 19.w * scale,
              ),
              // 金币数量文字（根据 Figma 设计稿调整为 20px）
              Text(
                product.formattedTotalCoins,
                style: TextStyle(
                  fontSize: 20.sp * scale,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 金币徽章裁剪器：支持底部等腰三角与圆角矩形一体成型
class _CoinBadgeClipper extends CustomClipper<Path> {
  _CoinBadgeClipper({
    required this.arrowWidth,
    required this.arrowHeight,
    required this.radius,
  });

  final double arrowWidth;
  final double arrowHeight;
  final double radius;

  @override
  Path getClip(Size size) {
    final Path path = Path();
    final double rectHeight = size.height - arrowHeight;
    final double centerX = size.width / 2;
    final double halfArrow = arrowWidth / 2;
    final double effectiveRadius = [
      radius,
      rectHeight / 2,
      size.width / 2, // 防止宽度过窄时半径溢出
    ].reduce((a, b) => a < b ? a : b);

    // 使用 RRect 保证圆角与设计稿一致，再叠加三角形
    final Rect rect = Rect.fromLTWH(0, 0, size.width, rectHeight);
    path.addRRect(RRect.fromRectAndRadius(rect, Radius.circular(effectiveRadius)));

    // 底部等腰三角
    path.moveTo(centerX - halfArrow, rectHeight);
    path.lineTo(centerX, rectHeight + arrowHeight);
    path.lineTo(centerX + halfArrow, rectHeight);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant _CoinBadgeClipper oldClipper) {
    return arrowWidth != oldClipper.arrowWidth || arrowHeight != oldClipper.arrowHeight || radius != oldClipper.radius;
  }
}

// ============================================================================
// 通用组件
// ============================================================================

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({
    required this.length,
    required this.currentIndex,
    this.onTap,
    this.activeColor,
    this.inactiveColor,
  });

  final int length;
  final int currentIndex;
  final ValueChanged<int>? onTap;
  final Color? activeColor;
  final Color? inactiveColor;

  @override
  Widget build(BuildContext context) {
    final Color activeDotColor = activeColor ?? AppColor.primaryColorPrimary.color;
    final Color inactiveDotColor = inactiveColor ?? AppColor.primaryColorPrimary.color.withValues(alpha: 0.3);
    final double dotHeight = 6.w;
    final double activeWidth = 12.w;
    final double inactiveWidth = 6.w;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (index) {
        final bool active = index == currentIndex;
        final Widget dot = AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: active ? activeWidth : inactiveWidth,
          height: dotHeight,
          margin: EdgeInsets.symmetric(horizontal: 3.w),
          decoration: BoxDecoration(
            color: active ? activeDotColor : inactiveDotColor,
            borderRadius: BorderRadius.circular(dotHeight / 2),
          ),
        );
        if (onTap == null) return dot;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onTap!(index),
          child: dot,
        );
      }),
    );
  }
}

class _IconCircleButton extends StatelessWidget {
  const _IconCircleButton({
    required this.icon,
    required this.onTap,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final Widget iconWidget = Icon(
      icon,
      size: 18.w,
      color: AppColor.textColorText8.color,
    );
    return Material(
      color: Colors.white.withValues(alpha: 0.8),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(6.w),
          child: tooltip == null || tooltip!.isEmpty ? iconWidget : Tooltip(message: tooltip!, child: iconWidget),
        ),
      ),
    );
  }
}
