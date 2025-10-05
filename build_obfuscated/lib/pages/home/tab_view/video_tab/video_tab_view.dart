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
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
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

class ttEYNxbu9yis extends StatefulWidget {
  const ttEYNxbu9yis({super.key});

  @override
  State<ttEYNxbu9yis> createState() => _tbZD5abthmmv();
}

class _tbZD5abthmmv extends State<ttEYNxbu9yis> {
  late final String _f928JZblUKUV;
  // 列表滚动控制器（用于 Scrollbar 绑定）
  late final ScrollController _f2SBExC2vSN;
  // 轮播交互期间禁用刷新/加载，避免横滑误触发
  bool _fmvM6rMKeP = false;

  @override
  void initState() {
    super.initState();
    _f928JZblUKUV = UniqueKey().toString();
    Get.put(tC72fybzDXUgb(), tag: _f928JZblUKUV);
    _f2SBExC2vSN = ScrollController();
  }

  @override
  void dispose() {
    _f2SBExC2vSN.dispose();
    Get.delete<tC72fybzDXUgb>(tag: _f928JZblUKUV);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<tC72fybzDXUgb>(tag: _f928JZblUKUV);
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
              tisVcXJ1jBw.trending.tr,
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
            final List<tNUvzSoYewV> items =
                List<tNUvzSoYewV>.from(logic.anchors);
            return Scrollbar(
              controller: _f2SBExC2vSN,
              thumbVisibility: true,
              child: EasyRefresh(
                onRefresh: _fmvM6rMKeP ? null : logic.refresh,
                onLoad: _fmvM6rMKeP ? null : logic.loadMore,
                child: CustomScrollView(
                  controller: _f2SBExC2vSN,
                  slivers: [
                    // 顶部 Header：轮播图（占位符），随列表一起滚动
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: txcrM3YJEA7(
                          onInteractionStart: () => setState(() {
                            _fmvM6rMKeP = true;
                          }),
                          onInteractionEnd: () => setState(() {
                            _fmvM6rMKeP = false;
                          }),
                        ),
                      ),
                    ),
                    if (items.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 48),
                          child: const _tchLILnnSXv(),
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
                            (pAEwXpcv1imJ, p6XVdkeowxg) =>
                                _thpiSkJvENG(item: items[p6XVdkeowxg]),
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

class _thpiSkJvENG extends StatelessWidget {
  const _thpiSkJvENG({required this.item});

  final tNUvzSoYewV item;

  String? get _mUZC8bcxNGK9 {
    final lVXXJmbSOhhJ = item.clientShow?.showText;
    if (lVXXJmbSOhhJ == null || lVXXJmbSOhhJ.trim().isEmpty) return null;
    return lVXXJmbSOhhJ.trim();
  }

  Color? get _mogW0sctoK1e {
    final l2nglsNHaQz = item.clientShow?.statusColor; // like '#01df85'
    if (l2nglsNHaQz == null || l2nglsNHaQz.isEmpty) return null;
    try {
      final lWdZPhbjI8ehb = int.parse(l2nglsNHaQz.replaceFirst(
          _obfStr(<int>[
            118,
            15,
            27,
            204,
            187,
            185,
            210,
            247,
            119,
            16,
            175,
            59
          ], <int>[
            196
          ], <int>[
            94,
            123,
            201,
            162,
            132,
            242,
            150,
            38,
            178,
            16,
            72,
            7,
            165,
            180,
            121,
            128
          ]),
          _obfStr(<int>[
            181,
            148,
            25,
            42,
            60,
            32,
            23,
            77,
            38,
            18,
            15,
            14
          ], <int>[
            242,
            69,
            42,
            217
          ], <int>[
            22,
            169,
            171,
            64,
            183,
            197,
            58,
            92,
            253,
            134,
            201,
            57,
            58,
            30,
            109,
            9
          ])));
      return Color(lWdZPhbjI8ehb);
    } catch (_) {
      return null;
    }
  }

  // 是否在线
  bool get _m8gukjbsIZFs =>
      item.clientShow?.status == eUUm4v9pNxp.evFylB5bmBNaI;

  // 是否忙碌
  bool get _mXuBJfcgc04N =>
      item.clientShow?.status == eUUm4v9pNxp.evWnj6Mbmo7fJ;

  // 是否正在通话
  bool get _mnApfgbbANAD =>
      item.clientShow?.status == eUUm4v9pNxp.evdSxjbbDGT3o;

  eUUm4v9pNxp? get _mGeimBbUSAlj => item.clientShow?.status;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 跳转到用户资料页，携带 uid 与 from（枚举）
        Get.toNamed(
          tVRCK5yxjD0.userProfile,
          arguments: {'uid': item.uid, 'from': epltJlblN1Bb.evJKJg7TLawc},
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
                      return const _t4lV0ccYBO1q();
                    case LoadState.failed:
                      return const _t4lV0ccYBO1q();
                    case LoadState.completed:
                      return null; // 返回默认图片
                  }
                },
              )
            else
              const _t4lV0ccYBO1q(),

            // Top-left status chip
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: tz1sjEkoScd.opacityColorBlack30,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    if (_m8gukjbsIZFs || _mXuBJfcgc04N || _mnApfgbbANAD)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _mogW0sctoK1e,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (_mUZC8bcxNGK9 != null)
                      Text(
                        _mUZC8bcxNGK9!,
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
                    _txX4MscMnfW5(status: _mGeimBbUSAlj),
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

class _txX4MscMnfW5 extends StatelessWidget {
  const _txX4MscMnfW5({required this.status});
  final eUUm4v9pNxp? status;

  @override
  Widget build(BuildContext context) {
    // status==1 show video-call like; otherwise show chat icon
    final bool showCall = status == eUUm4v9pNxp.evFylB5bmBNaI;
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              showCall ? tisVcXJ1jBw.call.tr : tisVcXJ1jBw.chat.tr,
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
                  child: t2NzhVXLvJZ(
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

class _t4lV0ccYBO1q extends StatelessWidget {
  const _t4lV0ccYBO1q();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: Center(child: Assets.images.emptyIco.image(width: 32, height: 32)),
    );
  }
}

class _tchLILnnSXv extends StatelessWidget {
  const _tchLILnnSXv();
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
            tisVcXJ1jBw.noData.tr,
            style: const TextStyle(color: Colors.black45),
          ),
        ],
      ),
    );
  }
}
