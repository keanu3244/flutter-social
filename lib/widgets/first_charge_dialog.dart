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
import '../gen/assets.gen.dart';
import '../i18n/translation_keys.dart';
import '../services/app_config_service.dart';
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

enum _TimerVisual { badge, plain }

/// 首充弹窗：与 H5 `first-payment-switch` 保持一致的 UI、交互与逻辑。
class FirstChargeDialog extends StatefulWidget {
  const FirstChargeDialog({super.key, required this.controller});

  final GoodsService controller;

  static const String _dialogTag = 'first-charge-dialog';

  /// 展示弹窗：提前拉取 App 配置，确保样式/资源完整。
  static Future<void> show(GoodsService controller) async {
    if (!controller.firstChargeAvailable.value ||
        controller.firstChargeProducts.isEmpty) {
      return;
    }
    await AppConfigService.to.ensureLoaded();
    controller.trackFirstRechargePopupShow();
    await SmartDialog.show(
      tag: _dialogTag,
      alignment: Alignment.center,
      keepSingle: true,
      maskColor: Colors.black.withValues(alpha: 0.6),
      clickMaskDismiss: true,
      builder: (_) => FirstChargeDialog(controller: controller),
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

  GoodsService get _controller => widget.controller;

  @override
  void initState() {
    super.initState();
    final List<ProductItem> items = _controller.firstChargeProducts;
    if (items.isNotEmpty) {
      final int serviceIndex = _controller.firstChargeIndex.value;
      _currentIndex = serviceIndex.clamp(0, items.length - 1);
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
          final List<ProductItem> items = _controller.firstChargeProducts;
          if (items.isEmpty) {
            return const SizedBox.shrink();
          }
          if (_currentIndex >= items.length) {
            _currentIndex = items.length - 1;
          }
          final int style = _appConfigService.firstChargePopupStyle;
          if (style == 1) {
            return _buildVideoDialog(
              context,
              items[_currentIndex],
              items.length,
              _appConfigService.firstChargeVideos,
            );
          }
          return _buildGraphicDialog(context, items);
        }),
      ),
    );
  }

  /// 图文弹窗样式：保持 H5 原有的背景、金币徽章与按钮布局
  Widget _buildGraphicDialog(BuildContext context, List<ProductItem> items) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final ProductItem product = items[_currentIndex];
    final AssetGenImage background = isRtl
        ? Assets.images.firstCharge.popupAr
        : Assets.images.firstCharge.popupEn;

    return Container(
      width: 328.w,
      padding: EdgeInsets.fromLTRB(20.w, 16.w, 20.w, 20.w),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(32.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _IconCircleButton(
                icon: Icons.help_outline,
                onTap: _controller.openFirstChargeRule,
                tooltip: TranslationKeys.coinStoreFirstChargeFaq.tr,
              ),
              SizedBox(width: 12.w),
              _IconCircleButton(
                icon: Icons.close,
                onTap: FirstChargeDialog.dismiss,
              ),
            ],
          ),
          SizedBox(height: 14.w),
          SizedBox(
            height: 226.w,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                _currentIndex = index;
                _controller.setFirstChargeIndex(index);
                setState(() {});
              },
              itemCount: items.length,
              itemBuilder: (context, index) => _GraphicCard(
                product: items[index],
                controller: _controller,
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
              onTap: (index) {
                if (index == _currentIndex) return;
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                );
              },
            ),
          ] else
            SizedBox(height: 16.w),
          _GraphicDescription(product: product),
        ],
      ),
    );
  }

  /// 视频弹窗样式：按设计稿比例渲染视频容器及装饰元素
  Widget _buildVideoDialog(
    BuildContext context,
    ProductItem product,
    int total,
    List<String> videos,
  ) {
    final Locale locale = Localizations.localeOf(context);
    // 按容器宽度对 H5 基准进行缩放，确保 UI 与 Web 版一致
    final AssetGenImage background = _resolveVideoBackground(locale);
    final bool showIndicator = total > 1;
    final double bodyWidth = 340.w;

    return SizedBox(
      width: bodyWidth,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _VideoDialogBody(
            controller: _controller,
            background: background,
            videos: videos,
            product: product,
            locale: locale,
            maxWidth: bodyWidth,
          ),
          if (showIndicator) ...[
            SizedBox(height: 16.w),
            _PageIndicator(
              length: total,
              currentIndex: _currentIndex,
              onTap: (index) {
                if (index == _currentIndex) return;
                setState(() {
                  _currentIndex = index;
                  _controller.setFirstChargeIndex(index);
                });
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

/// 首充图文样式卡片：复刻 H5 中的普通样式布局
class _GraphicCard extends StatelessWidget {
  const _GraphicCard({
    required this.product,
    required this.controller,
    required this.background,
    required this.isRtl,
  });

  final ProductItem product;
  final GoodsService controller;
  final AssetGenImage background;
  final bool isRtl;

  @override
  Widget build(BuildContext context) {
    final num baseCoins = product.numValue ?? 0;
    final num bonusCoins = product.totalSysNum ?? 0;
    final num totalCoins = baseCoins + bonusCoins;
    final num payMoney = product.payMoney ?? 0;
    final num originMoney = product.originMoney ?? 0;
    // 是否展示原价（与 H5 保持同样的优惠标签逻辑）
    final bool showOrigin = product.isUseOriginMoney == true && originMoney > 0;
    final String currency = product.currencySymbol ?? '';

    return ClipRRect(
      borderRadius: BorderRadius.circular(28.r),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: background.provider(),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.w),
          child: Stack(
            children: [
              Positioned(
                top: 4.w,
                left: isRtl ? null : 0,
                right: isRtl ? 0 : null,
                child: _GraphicTimer(controller: controller),
              ),
              Positioned(
                top: 0,
                right: isRtl ? null : 0,
                left: isRtl ? 0 : null,
                child: SvgPicture.asset(
                  Assets.images.firstCharge.question,
                  width: 26.w,
                  height: 26.w,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Assets.images.firstCharge.coins.image(
                      width: 124.w,
                      height: 124.w,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 12.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 4.w,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(18.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _formatCoins(totalCoins),
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColor.textColorText10.color,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Assets.images.firstCharge.star.image(
                            width: 18.w,
                            height: 18.w,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8.w),
                    if (bonusCoins > 0)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.w,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF712A),
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Text(
                          '${TranslationKeys.coinStoreFirstChargeBonus.tr} +${_formatCoins(bonusCoins)}',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Obx(() {
                  final bool loading = controller.confirming.value;
                  return GestureDetector(
                    onTap: loading
                        ? null
                        : () => controller.confirmFirstCharge(product),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      height: 52.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26.r),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF9126), Color(0xFFFF5D1C)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 18.w),
                      child: Center(
                        child: loading
                            ? SizedBox(
                                width: 18.w,
                                height: 18.w,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    TranslationKeys
                                        .coinStoreFirstChargeBuyNow
                                        .tr,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(height: 2.w),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '$currency${_formatPrice(payMoney)}',
                                        style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                          fontFamily: FontFamily.avenirNext,
                                        ),
                                      ),
                                      if (showOrigin) ...[
                                        SizedBox(width: 6.w),
                                        Text(
                                          '$currency${_formatPrice(originMoney)}',
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColor
                                                .opacityColorWhite70
                                                .color,
                                            fontWeight: FontWeight.w600,
                                            decoration:
                                                TextDecoration.lineThrough,
                                            decorationColor: AppColor
                                                .opacityColorWhite70
                                                .color,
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
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _formatCoins(num value) {
    return value % 1 == 0 ? value.toStringAsFixed(0) : value.toStringAsFixed(2);
  }

  static String _formatPrice(num cents) {
    return (cents / 100).toStringAsFixed(2);
  }
}

/// 倒计时徽标：展示剩余时间，支持缩放
class _GraphicTimer extends StatelessWidget {
  const _GraphicTimer({
    required this.controller,
    this.scale = 1,
    this.visual = _TimerVisual.badge,
  });

  final GoodsService controller;
  final double scale;
  final _TimerVisual visual;

  TextStyle _labelStyle(double fontSize) => TextStyle(
    color: const Color(0xFF3D491E),
    fontSize: fontSize,
    fontFamily: 'Avenir Next',
    fontWeight: FontWeight.w600,
    height: 1,
  );

  TextStyle _valueStyle(double fontSize) => TextStyle(
    color: const Color(0xFF3D491E),
    fontSize: fontSize,
    fontWeight: FontWeight.w600,
    height: 1,
  );

  @override
  Widget build(BuildContext context) {
    switch (visual) {
      case _TimerVisual.plain:
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              TranslationKeys.coinStoreRemainTime.tr,
              textAlign: TextAlign.center,
              style: _labelStyle(12.sp),
            ),
            SizedBox(height: 2.w),
            Obx(
              () => Text(
                controller.countdownText,
                textAlign: TextAlign.center,
                style: _valueStyle(12.sp),
              ),
            ),
          ],
        );
      case _TimerVisual.badge:
        return Obx(
          () => Text(controller.countdownText, style: _valueStyle(12.sp)),
        );
    }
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

/// 首充视频样式弹窗主体：负责按 H5 设计等比渲染
class _VideoDialogBody extends StatefulWidget {
  const _VideoDialogBody({
    required this.controller,
    required this.background,
    required this.videos,
    required this.product,
    required this.locale,
    required this.maxWidth,
  });

  final GoodsService controller;
  final AssetGenImage background;
  final List<String> videos;
  final ProductItem product;
  final Locale locale;
  final double maxWidth;

  @override
  State<_VideoDialogBody> createState() => _VideoDialogBodyState();
}

class _VideoDialogBodyState extends State<_VideoDialogBody> {
  VideoPlayerController? _videoController;
  Future<void>? _initFuture;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  @override
  void didUpdateWidget(covariant _VideoDialogBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videos != widget.videos) {
      _initVideo();
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  void _initVideo() {
    _videoController?.dispose();
    _videoController = null;
    final List<String> videos = widget.videos;
    if (videos.isEmpty) {
      setState(() {});
      return;
    }
    final Random random = Random();
    final String url = videos[random.nextInt(videos.length)];
    final VideoPlayerController controller = VideoPlayerController.networkUrl(
      Uri.parse(url),
    );
    controller
      ..setLooping(true)
      ..setVolume(0);
    // 预加载完成后再播放，避免出现黑屏闪烁
    _videoController = controller;
    _initFuture = controller
        .initialize()
        .then((_) {
          if (!mounted) return;
          setState(() {});
          controller.play();
        })
        .catchError((_) {
          if (mounted) setState(() {});
        });
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final VideoPlayerController? video = _videoController;
    final double scale = widget.maxWidth / _kH5BgWidth;
    // 根据比例推算所有关键节点的坐标
    final double bgHeight = _kH5BgHeight * scale;
    final double videoWidth = _kH5VideoWidth * scale;
    final double videoHeight = _kH5VideoHeight * scale;
    final double videoLeft = _kH5VideoLeft * scale;
    final double videoTop = _kH5VideoTop * scale;
    final double countdownOffset = _kH5CountdownLeft * scale;
    final double countdownTop = _kH5CountdownTop * scale;
    final double closeSize = _kH5CloseSize * scale;
    final double closeRight = _kH5CloseRight * scale;
    final double coinBadgeLeft = _kH5CoinBadgeLeft * scale;
    final double coinBadgeBottom = _kH5CoinBadgeBottom * scale;
    final double buttonWidth = _kH5ButtonWidth * scale;
    final double buttonHeight = _kH5ButtonHeight * scale;
    final double buttonLeft = _kH5ButtonLeft * scale;
    final double buttonBottom = _kH5ButtonBottom * scale;
    final double questionSize = _kH5CloseSize * scale;
    final double questionSpacing = 12.w;
    final double actIconTop = 90.w;
    final double actIconHorizontal = 6.w;

    return SizedBox(
      width: widget.maxWidth,
      height: bgHeight,
      child: Stack(
        children: [
          // 先渲染视频，再覆盖外框，保证视频位于 frame 下层
          Positioned(
            left: isRtl ? null : videoLeft,
            right: isRtl ? videoLeft : null,
            top: videoTop,
            width: videoWidth,
            height: videoHeight,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(36.r * scale),
              child: _buildVideoContent(video),
            ),
          ),
          Positioned.fill(
            child: Image.asset(widget.background.path, fit: BoxFit.contain),
          ),
          // 关闭按钮位于最上层
          Positioned(
            top: 0,
            right: closeRight,
            child: GestureDetector(
              onTap: FirstChargeDialog.dismiss,
              child: Assets.images.firstCharge.closeIcon.image(
                width: closeSize,
                height: closeSize,
              ),
            ),
          ),
          Positioned(
            top: actIconTop,
            right: isRtl ? null : actIconHorizontal,
            left: isRtl ? actIconHorizontal : null,
            child: _ActIcon(actIcon: widget.product.actIcon, scale: scale),
          ),
          // 底部金币徽章，展示奖励总额
          Positioned(
            bottom: coinBadgeBottom,
            left: isRtl ? null : coinBadgeLeft,
            right: isRtl ? coinBadgeLeft : null,
            child: _VideoCoinBadge(product: widget.product, scale: scale),
          ),
          // 顶部倒计时与规则入口
          Positioned(
            top: countdownTop,
            left: isRtl ? null : countdownOffset,
            right: isRtl ? countdownOffset : null,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              children: [
                _GraphicTimer(
                  controller: widget.controller,
                  scale: scale,
                  visual: _TimerVisual.badge,
                ),
                SizedBox(width: questionSpacing),
                GestureDetector(
                  onTap: widget.controller.openFirstChargeRule,
                  child: SvgPicture.asset(
                    Assets.images.firstCharge.question,
                    width: 18.w,
                    height: 18.w,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 底部按钮：对齐 H5 的两行文案与价格样式
          Positioned(
            bottom: buttonBottom,
            left: isRtl ? null : buttonLeft,
            right: isRtl ? buttonLeft : null,
            width: buttonWidth,
            height: buttonHeight,
            child: Obx(() {
              final bool loading = widget.controller.confirming.value;
              return GestureDetector(
                onTap: loading
                    ? null
                    : () =>
                          widget.controller.confirmFirstCharge(widget.product),
                behavior: HitTestBehavior.opaque,
                child: Center(
                  child: loading
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '${widget.product.currencySymbol ?? ''}'
                              '${_formatPrice(widget.product.payMoney ?? 0)}',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: AppColor.textColorText0.color,
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.avenirNext,
                                height: 1,
                              ),
                            ),
                            if (widget.product.isUseOriginMoney == true &&
                                (widget.product.originMoney ?? 0) > 0)
                              Text(
                                '${widget.product.currencySymbol ?? ''}'
                                '${_formatPrice(widget.product.originMoney ?? 0)}',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.white.withValues(alpha: 0.72),
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor:
                                      AppColor.opacityColorWhite70.color,
                                  fontWeight: FontWeight.w600,
                                  height: 1,
                                ),
                              ),
                          ],
                        ),
                ),
              );
            }),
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
        if (snapshot.connectionState != ConnectionState.done) {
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

  static String _formatPrice(num cents) {
    return (cents / 100).toStringAsFixed(2);
  }
}

class _ActIcon extends StatelessWidget {
  const _ActIcon({this.actIcon, required this.scale});

  final String? actIcon;
  final double scale;

  @override
  Widget build(BuildContext context) {
    if (actIcon == null ||
        actIcon!.isEmpty ||
        actIcon!.toLowerCase().endsWith('.svga')) {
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
    final num total = (product.numValue ?? 0) + (product.totalSysNum ?? 0);

    return Align(
      alignment: Alignment.center,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w * scale,
          vertical: 8.w * scale,
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF7F5DFF), Color(0xFFE35BFF)],
          ),
          borderRadius: BorderRadius.circular(22.r * scale),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6.w * scale,
          children: [
            Assets.images.firstCharge.videoCoin.image(
              width: 22.w * scale,
              height: 22.w * scale,
            ),
            Text(
              _formatCoins(total),
              style: TextStyle(
                fontSize: 18.sp * scale,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            Assets.images.firstCharge.videoVector.image(
              width: 12.w * scale,
              height: 12.w * scale,
            ),
          ],
        ),
      ),
    );
  }

  static String _formatCoins(num value) {
    return value % 1 == 0 ? value.toStringAsFixed(0) : value.toStringAsFixed(2);
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({
    required this.length,
    required this.currentIndex,
    this.onTap,
  });

  final int length;
  final int currentIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (index) {
        final bool active = index == currentIndex;
        final Widget dot = AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: active ? 12.w : 8.w,
          height: 8.w,
          margin: EdgeInsets.symmetric(horizontal: 3.w),
          decoration: BoxDecoration(
            color: active
                ? AppColor.primaryColorPrimary.color
                : AppColor.primaryColorPrimary.color.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(4.w),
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
          child: tooltip == null || tooltip!.isEmpty
              ? iconWidget
              : Tooltip(message: tooltip!, child: iconWidget),
        ),
      ),
    );
  }
}
