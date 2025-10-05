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
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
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

class tfppnGbqr0xw extends StatefulWidget {
  const tfppnGbqr0xw({super.key});

  @override
  State<tfppnGbqr0xw> createState() => _tuFlHCF4FmW();
}

class _tuFlHCF4FmW extends State<tfppnGbqr0xw> {
  late final String _fp0neJbKRVo9;
  // 列表滚动控制器（用于 Scrollbar 绑定）
  late final ScrollController _fUXrdFf555d;
  // 轮播交互期间禁用刷新/加载，避免横滑误触发
  bool _fplbIW99NSW = false;

  @override
  void initState() {
    super.initState();
    _fp0neJbKRVo9 = UniqueKey().toString();
    Get.put(tB9wt4bYLt2i(), tag: _fp0neJbKRVo9);
    _fUXrdFf555d = ScrollController();
  }

  @override
  void dispose() {
    _fUXrdFf555d.dispose();
    Get.delete<tB9wt4bYLt2i>(tag: _fp0neJbKRVo9);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<tB9wt4bYLt2i>(tag: _fp0neJbKRVo9);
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
              t6OiTSG7jKr.trending.tr,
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
            final List<tVvxuhbJkv2z> items =
                List<tVvxuhbJkv2z>.from(logic.anchors);
            return Scrollbar(
              controller: _fUXrdFf555d,
              thumbVisibility: true,
              child: EasyRefresh(
                onRefresh: _fplbIW99NSW ? null : logic.refresh,
                onLoad: _fplbIW99NSW ? null : logic.loadMore,
                child: CustomScrollView(
                  controller: _fUXrdFf555d,
                  slivers: [
                    // 顶部 Header：轮播图（占位符），随列表一起滚动
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: t9euOOXHiPC(
                          onInteractionStart: () => setState(() {
                            _fplbIW99NSW = true;
                          }),
                          onInteractionEnd: () => setState(() {
                            _fplbIW99NSW = false;
                          }),
                        ),
                      ),
                    ),
                    if (items.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 48),
                          child: const _toY7hbktyyP(),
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
                            (p1alEubC7dBcb, pqcC1fbmwQjo) =>
                                _tn5ZUKyE22L(item: items[pqcC1fbmwQjo]),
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

class _tn5ZUKyE22L extends StatelessWidget {
  const _tn5ZUKyE22L({required this.item});

  final tVvxuhbJkv2z item;

  String? get _m1rGpub7zQCgb {
    final lJjve3bEB4Efb = item.clientShow?.showText;
    if (lJjve3bEB4Efb == null || lJjve3bEB4Efb.trim().isEmpty) return null;
    return lJjve3bEB4Efb.trim();
  }

  Color? get _m0qVnlbXI3iP {
    final lKkw4L6AXmW = item.clientShow?.statusColor; // like '#01df85'
    if (lKkw4L6AXmW == null || lKkw4L6AXmW.isEmpty) return null;
    try {
      final lsqn4jfvhlu = int.parse(lKkw4L6AXmW.replaceFirst(
          _obfStr(<int>[
            46,
            223,
            120,
            121,
            0,
            252,
            152,
            201,
            130,
            97,
            218,
            189
          ], <int>[
            165
          ], <int>[
            214,
            36,
            14,
            223,
            224,
            223,
            78,
            230,
            225,
            58,
            176,
            174,
            172,
            57,
            98,
            243
          ]),
          _obfStr(<int>[
            115,
            187,
            15,
            106,
            198,
            157,
            244,
            2,
            205,
            247,
            69,
            114
          ], <int>[
            10,
            197,
            121,
            220
          ], <int>[
            2,
            65,
            94,
            251,
            122,
            38,
            13,
            137,
            104,
            93,
            139,
            40,
            43,
            83,
            140,
            143
          ])));
      return Color(lsqn4jfvhlu);
    } catch (_) {
      return null;
    }
  }

  // 是否在线
  bool get _mv3MljbBLeijb =>
      item.clientShow?.status == efxSxNMFM0e.ev86csacKx5Mcb;

  // 是否忙碌
  bool get _mpEnFsbr2CMD =>
      item.clientShow?.status == efxSxNMFM0e.evLlQQncakRgw;

  // 是否正在通话
  bool get _miIPMGFGWlW => item.clientShow?.status == efxSxNMFM0e.evbcTojbZum6g;

  efxSxNMFM0e? get _mjFCsXbM8CPK => item.clientShow?.status;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 跳转到用户资料页，携带 uid 与 from（枚举）
        Get.toNamed(
          twwNknGA4Pt.userProfile,
          arguments: {'uid': item.uid, 'from': emIITncYZNOjb.evJqrfH9g3Nh},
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
                      return const _tDyUqscw2qnkb();
                    case LoadState.failed:
                      return const _tDyUqscw2qnkb();
                    case LoadState.completed:
                      return null; // 返回默认图片
                  }
                },
              )
            else
              const _tDyUqscw2qnkb(),

            // Top-left status chip
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: tvk8DE0tZLG.opacityColorBlack30,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    if (_mv3MljbBLeijb || _mpEnFsbr2CMD || _miIPMGFGWlW)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _m0qVnlbXI3iP,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (_m1rGpub7zQCgb != null)
                      Text(
                        _m1rGpub7zQCgb!,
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
                    _tRDEqucEPKVg(status: _mjFCsXbM8CPK),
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

class _tRDEqucEPKVg extends StatelessWidget {
  const _tRDEqucEPKVg({required this.status});
  final efxSxNMFM0e? status;

  @override
  Widget build(BuildContext context) {
    // status==1 show video-call like; otherwise show chat icon
    final bool showCall = status == efxSxNMFM0e.ev86csacKx5Mcb;
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              showCall ? t6OiTSG7jKr.call.tr : t6OiTSG7jKr.chat.tr,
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
                  child: tErnRk3hWs(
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

class _tDyUqscw2qnkb extends StatelessWidget {
  const _tDyUqscw2qnkb();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: Center(child: Assets.images.emptyIco.image(width: 32, height: 32)),
    );
  }
}

class _toY7hbktyyP extends StatelessWidget {
  const _toY7hbktyyP();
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
            t6OiTSG7jKr.noData.tr,
            style: const TextStyle(color: Colors.black45),
          ),
        ],
      ),
    );
  }
}
