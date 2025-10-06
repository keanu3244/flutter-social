import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:extended_image/extended_image.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:inke_1v1_demo/constants/app_colors.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import 'package:svgaplayer_flutter_rhr/svgaplayer_flutter.dart';
import '../../../../widgets/rtl_mirror.dart';
import '../../../../routes/app_routes.dart';
import '../../../../constants/to_user_profile_from.dart';

import '../../../../data/models/anchor_models.dart';
import 'video_tab_logic.dart';
import 'widgets/banner_carousel.dart';
import '../../../../i18n/index.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}

class tgnW4GbvfLOab extends StatefulWidget {
  const tgnW4GbvfLOab({super.key});

  @override
  State<tgnW4GbvfLOab> createState() => _t5hoBJ7upnV();
}

class _t5hoBJ7upnV extends State<tgnW4GbvfLOab> {
  late final String _f9Gq6IbM7c2q;
  // 列表滚动控制器（用于 Scrollbar 绑定）
  late final ScrollController _fg6tgabYERUG;
  // 轮播交互期间禁用刷新/加载，避免横滑误触发
  bool _fHpLARBD3B4 = false;

  @override
  void initState() {
    super.initState();
    _f9Gq6IbM7c2q = UniqueKey().toString();
    Get.put(tUfWtnbkw94b(), tag: _f9Gq6IbM7c2q);
    _fg6tgabYERUG = ScrollController();
  }

  @override
  void dispose() {
    _fg6tgabYERUG.dispose();
    Get.delete<tUfWtnbkw94b>(tag: _f9Gq6IbM7c2q);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<tUfWtnbkw94b>(tag: _f9Gq6IbM7c2q);
    // 顶部背景图在 HomeView 外层统一处理
    final double screenWidth = MediaQuery.of(context).size.width;
    final double headerHeight = screenWidth * (801 / 1501);
    return Stack(
      children: [
        // 底色（可按需更换为其他颜色）
        Container(color: Colors.white),
        // 顶部背景图（在 Scaffold 外层，位于状态栏下方，覆盖到 AppBar 区域后面）
        Positioned(
          left: 0,
          right: 0,
          child: SizedBox(
            width: double.infinity,
            height: headerHeight,
            child: Assets.images.headBg.image(
              fit: BoxFit.cover,
              width: double.infinity,
              height: headerHeight,
            ),
          ),
        ),
        // 前景内容
        Scaffold(
          appBar: AppBar(
            centerTitle: false,
            title: Text(
              tmECPabagQRf.trending.tr,
              style: const TextStyle(
                color: Color(0xff333333),
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: Obx(() {
            // 读取 RxList 以触发刷新（切换到 EasyRefresh）
            final List<tW7PAkwH6UD> items =
                List<tW7PAkwH6UD>.from(logic.anchors);
            return Scrollbar(
              controller: _fg6tgabYERUG,
              thumbVisibility: true,
              child: EasyRefresh(
                onRefresh: _fHpLARBD3B4 ? null : logic.refresh,
                onLoad: _fHpLARBD3B4 ? null : logic.loadMore,
                child: CustomScrollView(
                  controller: _fg6tgabYERUG,
                  slivers: [
                    // 顶部 Header：轮播图（占位符），随列表一起滚动
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: trcESScLAt(
                          onInteractionStart: () => setState(() {
                            _fHpLARBD3B4 = true;
                          }),
                          onInteractionEnd: () => setState(() {
                            _fHpLARBD3B4 = false;
                          }),
                        ),
                      ),
                    ),
                    if (items.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 48),
                          child: const _tu7yRla68M9(),
                        ),
                      )
                    else ...[
                      const SliverToBoxAdapter(child: SizedBox(height: 12)),
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        sliver: SliverGrid(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 332 / 458,
                          ),
                          delegate: SliverChildBuilderDelegate(
                            // 使用 builder 懒加载子项
                            (p10Fgpcha2jk, pORT8ebHgAT6) =>
                                _tr8b9rRc4b6(item: items[pORT8ebHgAT6]),
                            childCount: items.length,
                            // 性能优化：不需要为无状态子项保活，减少元素树开销
                            addAutomaticKeepAlives: false,
                            // 保持重绘边界，避免整网格重绘
                            addRepaintBoundaries: true,
                            // 语义索引关闭，略微减少构建开销
                            addSemanticIndexes: false,
                          ),
                        ),
                      ),
                      const SliverToBoxAdapter(child: SizedBox(height: 12)),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// 顶部背景图已移至 HomeView 外层，此处不再需要固定头图委托

class _tr8b9rRc4b6 extends StatelessWidget {
  const _tr8b9rRc4b6({required this.item});

  final tW7PAkwH6UD item;

  String? get _mYH34gcwC15Z {
    final lFHELGbbwgsjb = item.clientShow?.showText;
    if (lFHELGbbwgsjb == null || lFHELGbbwgsjb.trim().isEmpty) return null;
    return lFHELGbbwgsjb.trim();
  }

  Color? get _mSAxuFbBm5Gbb {
    final lGHMdFhImvfb = item.clientShow?.statusColor; // like '#01df85'
    if (lGHMdFhImvfb == null || lGHMdFhImvfb.isEmpty) return null;
    try {
      final lYual0WLLIP = int.parse(lGHMdFhImvfb.replaceFirst(
          _obfStr(<int>[
            109,
            159,
            3,
            117,
            12,
            112,
            231,
            222,
            110,
            82,
            224,
            172
          ], <int>[
            76
          ], <int>[
            72,
            134,
            243,
            83,
            120,
            248,
            240,
            20,
            61,
            62,
            141,
            151,
            63,
            153,
            88,
            33
          ]),
          _obfStr(<int>[
            229,
            162,
            9,
            72,
            32,
            188,
            140,
            150,
            190,
            222,
            3,
            133
          ], <int>[
            53,
            157,
            50,
            4
          ], <int>[
            127,
            236,
            96,
            71,
            179,
            226,
            166,
            88,
            105,
            4,
            99,
            126,
            43,
            4,
            209,
            190
          ])));
      return Color(lYual0WLLIP);
    } catch (_) {
      return null;
    }
  }

  // 是否在线
  bool get _m6V7lyUpYAR =>
      item.clientShow?.status == ef0WJSp6nMS.evnUIXicDSOjfb;

  // 是否忙碌
  bool get _mdK1Axb2O8cib =>
      item.clientShow?.status == ef0WJSp6nMS.evD2vXEbxEo2H;

  // 是否正在通话
  bool get _mnMdRMXTMEbb => item.clientShow?.status == ef0WJSp6nMS.evC3jbHzvXnM;

  ef0WJSp6nMS? get _m0rxFKbOumWO => item.clientShow?.status;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 跳转到用户资料页，携带 uid 与 from（枚举）
        Get.toNamed(
          tQay6fbMW8Oib.userProfile,
          arguments: {'uid': item.uid, 'from': eeA1fTb4Dwzfb.ev150XYjSKagb},
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Cover image
            if (item.portrait.isNotEmpty)
              ExtendedImage.network(
                item.portrait,
                fit: BoxFit.cover,
                cache: true,
                // 性能：失败/加载态使用轻量占位
                loadStateChanged: (state) {
                  switch (state.extendedImageLoadState) {
                    case LoadState.loading:
                      return const _t2uF0pbqajur();
                    case LoadState.failed:
                      return const _t2uF0pbqajur();
                    case LoadState.completed:
                      return null; // 返回默认图片
                  }
                },
              )
            else
              const _t2uF0pbqajur(),

            // Top-left status chip
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: tpjps1OZ9Qgb.opacityColorBlack30,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    if (_m6V7lyUpYAR || _mdK1Axb2O8cib || _mnMdRMXTMEbb)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _mSAxuFbBm5Gbb,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (_mYH34gcwC15Z != null)
                      Text(
                        _mYH34gcwC15Z!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Bottom gradient info bar
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Color.fromARGB(180, 0, 0, 0),
                      Color.fromARGB(0, 0, 0, 0),
                    ],
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.nick,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            spacing: 6,
                            children: [
                              // Country flag placeholder (as small square image if provided)
                              if (item.countryFlag.isNotEmpty)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(2),
                                  child: ExtendedImage.network(
                                    item.countryFlag,
                                    width: 16,
                                    height: 16,
                                    fit: BoxFit.contain,
                                    cache: true,
                                    loadStateChanged: (state) {
                                      if (state.extendedImageLoadState ==
                                          LoadState.failed) {
                                        return const SizedBox.shrink();
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              Expanded(
                                child: Text(
                                  item.countryName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Placeholder for call/chat icon depending on status
                    _tcLSRHbBvBxA(status: _m0rxFKbOumWO),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _tcLSRHbBvBxA extends StatelessWidget {
  const _tcLSRHbBvBxA({required this.status});
  final ef0WJSp6nMS? status;

  @override
  Widget build(BuildContext context) {
    // status==1 show video-call like; otherwise show chat icon
    final bool showCall = status == ef0WJSp6nMS.evnUIXicDSOjfb;
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              showCall ? tmECPabagQRf.call.tr : tmECPabagQRf.chat.tr,
            ),
          ),
        );
      },
      child: SizedBox(
        width: 40,
        height: 40,
        child: Center(
          child: showCall
              ? SizedBox(
                  width: 40,
                  height: 40,
                  // SVGA 不支持 matchTextDirection，这里用 RtlMirror 在 RTL 下自动镜像
                  child: tXZccJy0bxm(
                    child: SVGASimpleImage(
                      assetsName: Assets.images.callBtnSvga,
                    ),
                  ),
                )
              : Assets.images.chatBtn.image(
                  width: 40,
                  height: 40,
                  matchTextDirection: true,
                ),
        ),
      ),
    );
  }
}

class _t2uF0pbqajur extends StatelessWidget {
  const _t2uF0pbqajur();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: Center(child: Assets.images.emptyIco.image(width: 32, height: 32)),
    );
  }
}

class _tu7yRla68M9 extends StatelessWidget {
  const _tu7yRla68M9();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.person_search_outlined,
            size: 48,
            color: Colors.black26,
          ),
          const SizedBox(height: 8),
          Text(
            tmECPabagQRf.noData.tr,
            style: const TextStyle(color: Colors.black45),
          ),
        ],
      ),
    );
  }
}
