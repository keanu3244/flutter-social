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
    186,
    246,
    25,
    220,
    72,
    223,
    67,
    102,
    48,
    145,
    107,
    150,
    154,
    51,
    181,
    212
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

class tuY3dDbSOqho extends StatefulWidget {
  const tuY3dDbSOqho({super.key});

  @override
  State<tuY3dDbSOqho> createState() => _tnvpjhIsoJab();
}

class _tnvpjhIsoJab extends State<tuY3dDbSOqho> {
  late final String _fGqWsSbz7Z6O;
  // 列表滚动控制器（用于 Scrollbar 绑定）
  late final ScrollController _ffp9ZjbaStC1;
  // 轮播交互期间禁用刷新/加载，避免横滑误触发
  bool _fQniXVXdET = false;

  @override
  void initState() {
    super.initState();
    _fGqWsSbz7Z6O = UniqueKey().toString();
    Get.put(tDKjesc4jU9Y(), tag: _fGqWsSbz7Z6O);
    _ffp9ZjbaStC1 = ScrollController();
  }

  @override
  void dispose() {
    _ffp9ZjbaStC1.dispose();
    Get.delete<tDKjesc4jU9Y>(tag: _fGqWsSbz7Z6O);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<tDKjesc4jU9Y>(tag: _fGqWsSbz7Z6O);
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
              tfuIwebYMTlw.trending.tr,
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
            final List<tZ1yKQlMDt9> items =
                List<tZ1yKQlMDt9>.from(logic.anchors);
            return Scrollbar(
              controller: _ffp9ZjbaStC1,
              thumbVisibility: true,
              child: EasyRefresh(
                onRefresh: _fQniXVXdET ? null : logic.refresh,
                onLoad: _fQniXVXdET ? null : logic.loadMore,
                child: CustomScrollView(
                  controller: _ffp9ZjbaStC1,
                  slivers: [
                    // 顶部 Header：轮播图（占位符），随列表一起滚动
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: tYPKP7RHT54(
                          onInteractionStart: () => setState(() {
                            _fQniXVXdET = true;
                          }),
                          onInteractionEnd: () => setState(() {
                            _fQniXVXdET = false;
                          }),
                        ),
                      ),
                    ),
                    if (items.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 48),
                          child: const _tzjz4fbdjLKhb(),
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
                            (pftpfwbE0mp6, prvONHgPoBw) =>
                                _tLNmtabLYAYbb(item: items[prvONHgPoBw]),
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

class _tLNmtabLYAYbb extends StatelessWidget {
  const _tLNmtabLYAYbb({required this.item});

  final tZ1yKQlMDt9 item;

  String? get _mydeREbqvT0D {
    final lkZycZb1hGgM = item.clientShow?.showText;
    if (lkZycZb1hGgM == null || lkZycZb1hGgM.trim().isEmpty) return null;
    return lkZycZb1hGgM.trim();
  }

  Color? get _mVjxWIbxvBZd {
    final lqgUd3VjlAbb = item.clientShow?.statusColor; // like '#01df85'
    if (lqgUd3VjlAbb == null || lqgUd3VjlAbb.isEmpty) return null;
    try {
      final lbEgZRWKjReb = int.parse(lqgUd3VjlAbb.replaceFirst(
          _obfStr(<int>[
            99,
            206,
            68,
            255,
            40,
            0,
            74,
            236,
            141,
            221,
            242,
            108
          ], <int>[
            92
          ], <int>[
            204,
            102,
            208,
            230,
            23,
            176,
            116,
            158,
            177,
            247,
            83,
            209,
            128,
            52,
            230,
            52
          ]),
          _obfStr(<int>[
            138,
            232,
            246,
            91,
            157,
            207,
            228,
            113,
            49,
            217,
            229,
            159
          ], <int>[
            199,
            127,
            4,
            250
          ], <int>[
            185,
            4,
            239,
            140,
            239,
            1,
            254,
            243,
            91,
            201,
            64,
            140,
            138,
            92,
            236,
            157
          ])));
      return Color(lbEgZRWKjReb);
    } catch (_) {
      return null;
    }
  }

  // 是否在线
  bool get _m3lV7db5dqXT =>
      item.clientShow?.status == exOCSbbIAlBkb.evmXpXucu9T6hb;

  // 是否忙碌
  bool get _mXE6yWbSS9Akb =>
      item.clientShow?.status == exOCSbbIAlBkb.evelhrecXVUffb;

  // 是否正在通话
  bool get _mStOeAZn65l =>
      item.clientShow?.status == exOCSbbIAlBkb.evGSVbJ7P4rhb;

  exOCSbbIAlBkb? get _mRuy5YbkFp2t => item.clientShow?.status;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 跳转到用户资料页，携带 uid 与 from（枚举）
        Get.toNamed(
          t7yBzhbD4Xny.userProfile,
          arguments: {'uid': item.uid, 'from': ewBaIqc6mpJeb.evi8BCibh35a4},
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
                      return const _t3X8fBbS3Bie();
                    case LoadState.failed:
                      return const _t3X8fBbS3Bie();
                    case LoadState.completed:
                      return null; // 返回默认图片
                  }
                },
              )
            else
              const _t3X8fBbS3Bie(),

            // Top-left status chip
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: tIXeTWSySql.opacityColorBlack30,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    if (_m3lV7db5dqXT || _mXE6yWbSS9Akb || _mStOeAZn65l)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _mVjxWIbxvBZd,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (_mydeREbqvT0D != null)
                      Text(
                        _mydeREbqvT0D!,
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
                    _tCMdMFbxmGoM(status: _mRuy5YbkFp2t),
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

class _tCMdMFbxmGoM extends StatelessWidget {
  const _tCMdMFbxmGoM({required this.status});
  final exOCSbbIAlBkb? status;

  @override
  Widget build(BuildContext context) {
    // status==1 show video-call like; otherwise show chat icon
    final bool showCall = status == exOCSbbIAlBkb.evmXpXucu9T6hb;
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              showCall ? tfuIwebYMTlw.call.tr : tfuIwebYMTlw.chat.tr,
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
                  child: trxfwdbGIq9(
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

class _t3X8fBbS3Bie extends StatelessWidget {
  const _t3X8fBbS3Bie();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: Center(child: Assets.images.emptyIco.image(width: 32, height: 32)),
    );
  }
}

class _tzjz4fbdjLKhb extends StatelessWidget {
  const _tzjz4fbdjLKhb();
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
            tfuIwebYMTlw.noData.tr,
            style: const TextStyle(color: Colors.black45),
          ),
        ],
      ),
    );
  }
}
