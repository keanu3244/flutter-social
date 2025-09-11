import 'package:flutter/material.dart';
import 'package:extended_image/extended_image.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:inke_1v1_demo/core/http/request/app.dart';
import 'package:inke_1v1_demo/data/models/anchor_models.dart';
import 'package:inke_1v1_demo/i18n/translation_service.dart';

/// 顶部轮播图占位组件（PageView + 指示器）
/// 顶部轮播图组件
/// - 拉取后端活动配置（type=11），展示轮播图
/// - 点击处理：按前端约定解析 `jmp_url` 参数并跳转（外部/内部/游戏）
class BannerCarousel extends StatefulWidget {
  const BannerCarousel({
    this.onInteractionStart,
    this.onInteractionEnd,
    super.key,
  });

  final VoidCallback? onInteractionStart;
  final VoidCallback? onInteractionEnd;

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  static const int _placeholderCount = 3; // 占位图页数
  final PageController _controller = PageController(viewportFraction: 1);
  int _index = 0;

  // 远端数据
  List<ActivityEntranceData> _banners = <ActivityEntranceData>[];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _fetchBanners();
  }

  Future<void> _fetchBanners() async {
    if (_loading) return;
    _loading = true;
    try {
      // 使用枚举类型（已在 BannerResourceType 中加入 11 对应项）
      final data = await AppRequest.getActivityConfig(
        type: BannerResourceType.videoTabBanner,
      );
      if (!mounted) return;
      setState(() {
        _banners = data.list;
      });
    } catch (e, s) {
      appLogger.e('加载活动轮播失败: $e', e, s);
    } finally {
      _loading = false;
    }
  }

  // 处理 Banner 点击，解析 jmp_url
  Future<void> _onBannerTap(ActivityEntranceData item) async {
    try {
      final raw = item.jmpUrl;
      appLogger.d('handleBannerClick item=${item.entranceName}, url=$raw');
      if (raw.isEmpty) return;

      // 解析 jmp_url 自身的参数（?后面的部分）
      final uri = Uri.parse(raw);
      final params = <String, String>{...uri.queryParameters};
      final pname = params['pname'];
      if (pname == 'web') {
        final outsize = params['outsize'];
        final urlStr = params['url'] != null
            ? Uri.decodeComponent(params['url']!)
            : '';
        if (urlStr.isEmpty) return;
        final url = Uri.parse(urlStr);
        if (outsize == '1') {
          // 外部浏览器
          await _openSystemBrowser(url);
        } else if (outsize == '2') {
          // 游戏（占位处理：记录日志即可）
          final joyName = url.queryParameters['joy_name'];
          appLogger.i('openGame joy_name=$joyName, url=$url');
          // TODO: 集成游戏打开逻辑（useGame.openGame）
        } else {
          // 内部浏览器（使用 url_launcher 的 in-app 模式）
          final lang = TranslationService.to.currentLanguage;
          final withLang = _appendQueryParameter(url, 'lca_lang', lang);
          await _openInternalBrowser(withLang);
        }
      }
    } catch (e, s) {
      appLogger.e('处理 Banner 点击失败: $e', e, s);
    }
  }

  Uri _appendQueryParameter(Uri url, String key, String value) {
    final qp = Map<String, dynamic>.from(url.queryParameters);
    qp[key] = value;
    return url.replace(queryParameters: qp);
  }

  Future<void> _openSystemBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      appLogger.w('外部浏览器打开失败: $url');
    }
  }

  Future<void> _openInternalBrowser(Uri url) async {
    final ok = await launchUrl(
      url,
      mode: LaunchMode
          .inAppBrowserView, // iOS SafariVC / Android Chrome Custom Tabs
      webOnlyWindowName: '_self',
    );
    if (!ok) appLogger.w('内部浏览器打开失败: $url');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasData = _banners.isNotEmpty;
    final pageCount = hasData ? _banners.length : _placeholderCount;

    return AspectRatio(
      aspectRatio: 16 / 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 拦截水平滚动通知，避免父级刷新/加载误触发
            NotificationListener<ScrollNotification>(
              onNotification: (n) {
                if (n.metrics.axis == Axis.horizontal) return true;
                return false;
              },
              child: _CarouselGestureProxy(
                controller: _controller,
                pageCount: pageCount,
                onStart: widget.onInteractionStart,
                onEnd: widget.onInteractionEnd,
                builder: (context) => PageView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _controller,
                  itemCount: pageCount,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (context, i) {
                    if (!hasData) {
                      // 占位图
                      final colors = const [
                        Color(0xFFCCE5FF),
                        Color(0xFFFFE5CC),
                        Color(0xFFE5FFCC),
                      ];
                      return Container(
                        color: colors[i % colors.length],
                        child: Center(
                          child: Text(
                            'Banner ${i + 1}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      );
                    }
                    final item = _banners[i];
                    final pic = item.entrancePic;
                    return GestureDetector(
                      onTap: () => _onBannerTap(item),
                      child: pic.isEmpty
                          ? const _ImagePlaceholder()
                          : ExtendedImage.network(
                              pic,
                              fit: BoxFit.cover,
                              cache: true,
                              loadStateChanged: (state) {
                                switch (state.extendedImageLoadState) {
                                  case LoadState.loading:
                                    return const _ImagePlaceholder();
                                  case LoadState.failed:
                                    return const _ImagePlaceholder();
                                  case LoadState.completed:
                                    return null;
                                }
                              },
                            ),
                    );
                  },
                ),
              ),
            ),
            // 渐变遮罩
            const IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Color.fromARGB(40, 0, 0, 0),
                      Color.fromARGB(0, 0, 0, 0),
                    ],
                  ),
                ),
              ),
            ),
            // 指示器：中下方居中显示
            Positioned(
              left: 0,
              right: 0,
              bottom: 12,
              child: Center(
                child: _DotsIndicator(
                  length: pageCount,
                  index: _index,
                  activeColor: Colors.white,
                  inactiveColor: Colors.white54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 轻量图片占位
class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: const Center(
        child: SizedBox(
          width: 28,
          height: 28,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}

/// 简单圆点/胶囊指示器
class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({
    required this.length,
    required this.index,
    this.activeColor = Colors.black87,
    this.inactiveColor = Colors.black26,
  });
  final int length;
  final int index;
  final Color activeColor;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (i) {
        final active = i == index;
        const double dotHeight = 6;
        final double width = active ? dotHeight * 2 : dotHeight;
        final double radius = dotHeight / 2;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: width,
          height: dotHeight,
          decoration: BoxDecoration(
            color: active ? activeColor : inactiveColor,
            borderRadius: BorderRadius.circular(radius),
          ),
        );
      }),
    );
  }
}

/// 手势代理：接管水平滑动，驱动 PageController，避免父级 EasyRefresh 识别左右刷
class _CarouselGestureProxy extends StatefulWidget {
  const _CarouselGestureProxy({
    required this.controller,
    required this.pageCount,
    required this.builder,
    this.onStart,
    this.onEnd,
  });

  final PageController controller;
  final int pageCount;
  final WidgetBuilder builder;
  final VoidCallback? onStart;
  final VoidCallback? onEnd;

  @override
  State<_CarouselGestureProxy> createState() => _CarouselGestureProxyState();
}

class _CarouselGestureProxyState extends State<_CarouselGestureProxy> {
  double? _startPixels;
  double _dragDelta = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (details) {
        widget.onStart?.call();
        _startPixels = widget.controller.hasClients
            ? widget.controller.position.pixels
            : 0.0;
        _dragDelta = 0;
      },
      onHorizontalDragUpdate: (details) {
        if (_startPixels == null || !widget.controller.hasClients) return;
        _dragDelta += details.delta.dx;
        final target = (_startPixels! - _dragDelta)
            .clamp(
              widget.controller.position.minScrollExtent,
              widget.controller.position.maxScrollExtent,
            )
            .toDouble();
        widget.controller.position.jumpTo(target);
      },
      onHorizontalDragEnd: (details) async {
        try {
          final size = context.size;
          final width = (size?.width ?? 1).toDouble();
          final threshold = width * 0.2;
          int targetPage = widget.controller.page?.round() ?? 0;
          if (_dragDelta.abs() > threshold) {
            if (_dragDelta > 0) {
              targetPage = (targetPage - 1).clamp(0, widget.pageCount - 1);
            } else {
              targetPage = (targetPage + 1).clamp(0, widget.pageCount - 1);
            }
          }
          await widget.controller.animateToPage(
            targetPage,
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOut,
          );
        } finally {
          widget.onEnd?.call();
          _startPixels = null;
          _dragDelta = 0;
        }
      },
      onHorizontalDragCancel: () {
        widget.onEnd?.call();
        _startPixels = null;
        _dragDelta = 0;
      },
      child: Builder(builder: widget.builder),
    );
  }
}
