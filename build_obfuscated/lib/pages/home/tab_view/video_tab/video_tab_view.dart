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
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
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

class tpxTbsc70dIL extends StatefulWidget {
  const tpxTbsc70dIL({super.key});

  @override
  State<tpxTbsc70dIL> createState() => _tBrcbXT8vG9();
}

class _tBrcbXT8vG9 extends State<tpxTbsc70dIL> {
  late final String _fJgbUucR9PWI;
  // 列表滚动控制器（用于 Scrollbar 绑定）
  late final ScrollController _fKFbGd6CT4jb;
  // 轮播交互期间禁用刷新/加载，避免横滑误触发
  bool _f9z1A4WphyT = false;

  @override
  void initState() {
    super.initState();
    _fJgbUucR9PWI = UniqueKey().toString();
    Get.put(tX0HBVbA3Q3o(), tag: _fJgbUucR9PWI);
    _fKFbGd6CT4jb = ScrollController();
  }

  @override
  void dispose() {
    _fKFbGd6CT4jb.dispose();
    Get.delete<tX0HBVbA3Q3o>(tag: _fJgbUucR9PWI);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<tX0HBVbA3Q3o>(tag: _fJgbUucR9PWI);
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
              t04d77UscPe.trending.tr,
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
            final List<tOc2WonT5a1> items =
                List<tOc2WonT5a1>.from(logic.anchors);
            return Scrollbar(
              controller: _fKFbGd6CT4jb,
              thumbVisibility: true,
              child: EasyRefresh(
                onRefresh: _f9z1A4WphyT ? null : logic.refresh,
                onLoad: _f9z1A4WphyT ? null : logic.loadMore,
                child: CustomScrollView(
                  controller: _fKFbGd6CT4jb,
                  slivers: [
                    // 顶部 Header：轮播图（占位符），随列表一起滚动
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: t9PbJgbK3bbu(
                          onInteractionStart: () => setState(() {
                            _f9z1A4WphyT = true;
                          }),
                          onInteractionEnd: () => setState(() {
                            _f9z1A4WphyT = false;
                          }),
                        ),
                      ),
                    ),
                    if (items.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 48),
                          child: const _tgU5SROhnmu(),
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
                            (pgBY1hci0vye, p2dtoDrh56y) =>
                                _tTjax8K7YjB(item: items[p2dtoDrh56y]),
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

class _tTjax8K7YjB extends StatelessWidget {
  const _tTjax8K7YjB({required this.item});

  final tOc2WonT5a1 item;

  String? get _mUnhKocVZYgh {
    final lQdorwbk7Vm1 = item.clientShow?.showText;
    if (lQdorwbk7Vm1 == null || lQdorwbk7Vm1.trim().isEmpty) return null;
    return lQdorwbk7Vm1.trim();
  }

  Color? get _mCaBvRb7Bkik {
    final lGsWdcbsr54t = item.clientShow?.statusColor; // like '#01df85'
    if (lGsWdcbsr54t == null || lGsWdcbsr54t.isEmpty) return null;
    try {
      final lS3FewGbAhI = int.parse(lGsWdcbsr54t.replaceFirst(
          _obfStr(<int>[
            65,
            247,
            25,
            159,
            187,
            52,
            97,
            77,
            252,
            137,
            235,
            241
          ], <int>[
            44
          ], <int>[
            53,
            185,
            87,
            6,
            218,
            76,
            169,
            215,
            96,
            164,
            104,
            202,
            108,
            51,
            72,
            17
          ]),
          _obfStr(<int>[
            245,
            197,
            93,
            116,
            110,
            201,
            254,
            129,
            113,
            224,
            22,
            18
          ], <int>[
            117,
            81,
            73,
            128
          ], <int>[
            153,
            116,
            122,
            243,
            210,
            12,
            248,
            236,
            79,
            151,
            246,
            241,
            94,
            51,
            166,
            26
          ])));
      return Color(lS3FewGbAhI);
    } catch (_) {
      return null;
    }
  }

  // 是否在线
  bool get _mifqR1P0qg0 =>
      item.clientShow?.status == e9TG2hbgn9EF.evEA34ocYotJl;

  // 是否忙碌
  bool get _macd8UbHDNnE =>
      item.clientShow?.status == e9TG2hbgn9EF.evGTkY2bY73vR;

  // 是否正在通话
  bool get _m1gNMd2LudJ =>
      item.clientShow?.status == e9TG2hbgn9EF.evuIBpmwZ2acb;

  e9TG2hbgn9EF? get _mqtLhLbgMgUW => item.clientShow?.status;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 跳转到用户资料页，携带 uid 与 from（枚举）
        Get.toNamed(
          tSCXRu63Vob.userProfile,
          arguments: {'uid': item.uid, 'from': eKjFZlcBUW2V.evbFdvWRSVkd},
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
                      return const _tMjPiZbQMoK3();
                    case LoadState.failed:
                      return const _tMjPiZbQMoK3();
                    case LoadState.completed:
                      return null; // 返回默认图片
                  }
                },
              )
            else
              const _tMjPiZbQMoK3(),

            // Top-left status chip
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: tLr9G3OziNf.opacityColorBlack30,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    if (_mifqR1P0qg0 || _macd8UbHDNnE || _m1gNMd2LudJ)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _mCaBvRb7Bkik,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (_mUnhKocVZYgh != null)
                      Text(
                        _mUnhKocVZYgh!,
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
                    _tya8fDbH62zdb(status: _mqtLhLbgMgUW),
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

class _tya8fDbH62zdb extends StatelessWidget {
  const _tya8fDbH62zdb({required this.status});
  final e9TG2hbgn9EF? status;

  @override
  Widget build(BuildContext context) {
    // status==1 show video-call like; otherwise show chat icon
    final bool showCall = status == e9TG2hbgn9EF.evEA34ocYotJl;
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              showCall ? t04d77UscPe.call.tr : t04d77UscPe.chat.tr,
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
                  child: tNMp9J24pJB(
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

class _tMjPiZbQMoK3 extends StatelessWidget {
  const _tMjPiZbQMoK3();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: Center(child: Assets.images.emptyIco.image(width: 32, height: 32)),
    );
  }
}

class _tgU5SROhnmu extends StatelessWidget {
  const _tgU5SROhnmu();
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
            t04d77UscPe.noData.tr,
            style: const TextStyle(color: Colors.black45),
          ),
        ],
      ),
    );
  }
}
