import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:extended_image/extended_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import 'package:inke_1v1_demo/constants/app.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:inke_1v1_demo/core/http/request/app.dart';
import 'package:inke_1v1_demo/data/models/anchor_models.dart';
import 'package:inke_1v1_demo/i18n/translation_keys.dart';
import 'package:inke_1v1_demo/i18n/translation_service.dart';
import 'package:inke_1v1_demo/pages/game_web/game_web_arguments.dart';
import 'package:inke_1v1_demo/routes/app_routes.dart';
import 'package:inke_1v1_demo/services/user_service.dart';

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
          await _openGame(item, url);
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

  static const String _gamePaymentPath = 'pages/me/payment';

  /// 打开游戏：按 useGame.ts 逻辑获取 token、拼接参数并用 webview_flutter 展示
  Future<void> _openGame(ActivityEntranceData item, Uri gameUrl) async {
    final Map<String, String> allParams = _extractQueryParams(gameUrl);
    final String? joyName =
        allParams['joy_name'] ?? allParams['joyName'] ?? allParams['joyname'];
    if (joyName == null || joyName.isEmpty) {
      appLogger.w('游戏链接缺少 joy_name，无法打开: $gameUrl');
      return;
    }

    final int? uid = UserService.to.uid;
    if (uid == null) {
      SmartDialog.showToast(TranslationKeys.notLoggedIn.tr);
      return;
    }

    final Uri rechargeUrl = _buildRechargeUrl();

    SmartDialog.showLoading();
    try {
      final tokenResp = await AppRequest.getJoyToken(
        uid: uid,
        joyName: joyName,
        rechargeUrl: rechargeUrl.toString(),
      );

      final Uri targetUrl = _attachGameParams(
        rawUrl: gameUrl,
        rechargeUrl: rechargeUrl,
        token: tokenResp.ssToken,
        originParams: allParams,
      );
      appLogger.i('openGame joy=$joyName target=$targetUrl');

      // 先关闭加载态，再跳转，避免等待页面返回导致 loading 悬挂
      SmartDialog.dismiss();

      if (!mounted) return;
      AppRoute.gameWeb.toNamed(
        arguments: GameWebArguments(
          url: targetUrl.toString(),
          title: item.entranceName,
        ),
      );
    } catch (e, s) {
      appLogger.e('打开游戏失败: $e', e, s);
      SmartDialog.dismiss();
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 读取 query + fragment 中的参数，兼容 #/path?xx= 的写法
  Map<String, String> _extractQueryParams(Uri url) {
    final Map<String, String> params = <String, String>{...url.queryParameters};
    final String frag = url.fragment;
    final int qIndex = frag.indexOf('?');
    if (qIndex != -1 && qIndex + 1 < frag.length) {
      final String fragQuery = frag.substring(qIndex + 1);
      try {
        params.addAll(Uri.splitQueryString(fragQuery));
      } catch (_) {
        appLogger.w('解析 fragment query 失败: $fragQuery');
      }
    }
    return params;
  }

  /// 构建充值页地址，遵循 useGame.ts 的 buildRechargeUrl
  Uri _buildRechargeUrl() {
    final Uri base = AppConstants.h5Url;
    final String origin = Uri(
      scheme: base.scheme.isEmpty ? 'https' : base.scheme,
      host: (base.host.isEmpty ? 'testapp5.${AppConstants.domain}' : base.host),
      port: base.hasPort ? base.port : null,
    ).toString();
    final String normalizedOrigin = origin.endsWith('/')
        ? origin.substring(0, origin.length - 1)
        : origin;
    return Uri.parse('$normalizedOrigin/#/$_gamePaymentPath');
  }

  /// 将 token / _rec_url / __from 等参数追加到游戏链接上
  Uri _attachGameParams({
    required Uri rawUrl,
    required Uri rechargeUrl,
    required String token,
    required Map<String, String> originParams,
  }) {
    final Map<String, String> qp = <String, String>{...rawUrl.queryParameters};
    // 保留 fragment 中的 query 参数
    originParams.forEach((key, value) {
      qp.putIfAbsent(key, () => value);
    });
    qp
      ..['token'] = token
      ..['_rec_url'] = rechargeUrl.toString();
    final String? gameId =
        originParams['gameId'] ??
        originParams['game_id'] ??
        originParams['gid'];
    if (gameId != null && gameId.isNotEmpty) {
      qp['__from'] = 'game_$gameId';
    }
    return rawUrl.replace(queryParameters: qp);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasData = _banners.isNotEmpty;
    if (!hasData) return const SizedBox.shrink();
    final pageCount = _banners.length;

    return AspectRatio(
      aspectRatio: 16 / 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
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
              bottom: 12.h,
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
      child: Center(
        child: SizedBox(
          width: 28.w,
          height: 28.w,
          child: CircularProgressIndicator(strokeWidth: 2.w),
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
        final double dotHeight = 6.h;
        final double width = active ? 12.w : 6.w;
        final double radius = 3.r;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.symmetric(horizontal: 3.w),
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
