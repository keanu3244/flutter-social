import 'package:flutter/material.dart';
import 'package:extended_image/extended_image.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:inke_1v1_demo/core/http/request/app.dart';
import 'package:inke_1v1_demo/data/models/anchor_models.dart';
import 'package:inke_1v1_demo/i18n/translation_service.dart';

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

/// 顶部轮播图占位组件（PageView + 指示器）
/// 顶部轮播图组件
/// - 拉取后端活动配置（type=11），展示轮播图
/// - 点击处理：按前端约定解析 `jmp_url` 参数并跳转（外部/内部/游戏）
class txcrM3YJEA7 extends StatefulWidget {
  const txcrM3YJEA7({
    this.onInteractionStart,
    this.onInteractionEnd,
    super.key,
  });

  final VoidCallback? onInteractionStart;
  final VoidCallback? onInteractionEnd;

  @override
  State<txcrM3YJEA7> createState() => _tQo97ZbHtq68();
}

class _tQo97ZbHtq68 extends State<txcrM3YJEA7> {
  final PageController _fQQQJEmFtct = PageController(viewportFraction: 1);
  int _fkVOUHZ4Rwu = 0;

  // 远端数据
  List<tjhcIFxycf7> _fZTR5CLP0Vg = <tjhcIFxycf7>[];
  bool _f0cbAWQg8vM = false;

  @override
  void initState() {
    super.initState();
    _mTtJ3bckdW8W();
  }

  Future<void> _mTtJ3bckdW8W() async {
    if (_f0cbAWQg8vM) return;
    _f0cbAWQg8vM = true;
    try {
      // 使用枚举类型（已在 BannerResourceType 中加入 11 对应项）
      final lAnT2SbRV2efb = await txrhMLbOtgkb.getActivityConfig(
        type: eWIOASbRCsQcb.evyyON1bJqlh8,
      );
      if (!mounted) return;
      setState(() {
        _fZTR5CLP0Vg = lAnT2SbRV2efb.list;
      });
    } catch (e, s) {
      vv2M49bh76Ol.e('加载活动轮播失败: $e', e, s);
    } finally {
      _f0cbAWQg8vM = false;
    }
  }

  // 处理 Banner 点击，解析 jmp_url
  Future<void> _meP2No11Chx(tjhcIFxycf7 pQah4nbwGiLjb) async {
    try {
      final lHNjcdbL5Vrib = pQah4nbwGiLjb.jmpUrl;
      vv2M49bh76Ol.d(
          'handleBannerClick item=${pQah4nbwGiLjb.entranceName}, url=$lHNjcdbL5Vrib');
      if (lHNjcdbL5Vrib.isEmpty) return;

      // 解析 jmp_url 自身的参数（?后面的部分）
      final lsqX74zRp0P = Uri.parse(lHNjcdbL5Vrib);
      final lAmc74bwc5so = <String, String>{...lsqX74zRp0P.queryParameters};
      final lfZGviccNPNgb = lAmc74bwc5so[_obfStr(<int>[
        33,
        161,
        35,
        254,
        193,
        252,
        242,
        137,
        22,
        96,
        65,
        252
      ], <int>[
        4,
        77,
        182,
        99,
        98
      ], <int>[
        179,
        211,
        168,
        27,
        208,
        19,
        81,
        16,
        61,
        171,
        97,
        42,
        244,
        41,
        12,
        2
      ])];
      if (lfZGviccNPNgb ==
          _obfStr(<int>[
            23,
            79,
            49,
            221,
            99,
            177,
            232,
            18,
            2,
            181,
            133,
            192
          ], <int>[
            112,
            64,
            174
          ], <int>[
            44,
            167,
            10,
            147,
            146,
            63,
            239,
            101,
            6,
            239,
            123,
            230,
            145,
            123,
            70,
            119
          ])) {
        final lg2YtYoMJL2 = lAmc74bwc5so[_obfStr(<int>[
          252,
          7,
          36,
          57,
          62,
          159,
          209,
          109,
          50,
          175,
          230,
          61
        ], <int>[
          244,
          123,
          222,
          242,
          64,
          220,
          193
        ], <int>[
          62,
          127,
          97,
          33,
          51,
          199,
          94,
          254,
          67,
          97,
          84,
          122,
          227,
          254,
          142,
          76
        ])];
        final lXa6g3b4hU4ab = lAmc74bwc5so[_obfStr(<int>[
                  76,
                  110,
                  50,
                  234,
                  219,
                  209,
                  59,
                  175,
                  225,
                  49,
                  203,
                  61
                ], <int>[
                  32,
                  156,
                  208
                ], <int>[
                  75,
                  162,
                  254,
                  39,
                  10,
                  176,
                  1,
                  179,
                  227,
                  164,
                  105,
                  174,
                  56,
                  237,
                  248,
                  137
                ])] !=
                null
            ? Uri.decodeComponent(lAmc74bwc5so[_obfStr(<int>[
                131,
                6,
                139,
                198,
                155,
                70,
                73,
                13,
                78,
                175,
                176,
                197
              ], <int>[
                88,
                161,
                66
              ], <int>[
                225,
                199,
                1,
                50,
                182,
                90,
                122,
                14,
                228,
                169,
                14,
                114,
                253,
                138,
                77,
                230
              ])]!)
            : '';
        if (lXa6g3b4hU4ab.isEmpty) return;
        final l8bMBPbngygO = Uri.parse(lXa6g3b4hU4ab);
        if (lg2YtYoMJL2 ==
            _obfStr(<int>[
              51,
              141,
              173,
              144,
              74,
              136,
              118,
              82,
              108,
              163,
              106,
              148
            ], <int>[
              35
            ], <int>[
              148,
              226,
              249,
              104,
              92,
              173,
              117,
              132,
              180,
              169,
              249,
              154,
              220,
              64,
              193,
              191
            ])) {
          // 外部浏览器
          await _msaE5VtoXRcb(l8bMBPbngygO);
        } else if (lg2YtYoMJL2 ==
            _obfStr(<int>[
              35,
              26,
              206,
              19,
              50,
              175,
              226,
              35,
              38,
              189,
              68,
              146
            ], <int>[
              162
            ], <int>[
              246,
              81,
              166,
              183,
              169,
              160,
              155,
              153,
              56,
              175,
              200,
              203,
              102,
              171,
              85,
              164
            ])) {
          // 游戏（占位处理：记录日志即可）
          final lWFtqlbAbOLo = l8bMBPbngygO.queryParameters[_obfStr(<int>[
            205,
            31,
            250,
            8,
            54,
            226,
            165,
            215,
            142,
            3,
            6,
            49
          ], <int>[
            185,
            36,
            52,
            156,
            161,
            147,
            45,
            136
          ], <int>[
            65,
            18,
            192,
            189,
            218,
            223,
            149,
            106,
            187,
            169,
            99,
            203,
            32,
            137,
            180,
            37
          ])];
          vv2M49bh76Ol.i('openGame joy_name=$lWFtqlbAbOLo, url=$l8bMBPbngygO');
          // TODO: 集成游戏打开逻辑（useGame.openGame）
        } else {
          // 内部浏览器（使用 url_launcher 的 in-app 模式）
          final lpcUZRDPLU = tk4wb4AVXJN.currentLanguage;
          final lZlNdUyvo7c = _mFJXKzbdrb6jb(
              l8bMBPbngygO,
              _obfStr(<int>[
                28,
                69,
                158,
                76,
                248,
                50,
                57,
                42,
                228,
                75,
                175,
                86
              ], <int>[
                203,
                229,
                6,
                224,
                33,
                32,
                50,
                144
              ], <int>[
                55,
                44,
                82,
                56,
                82,
                14,
                188,
                219,
                182,
                99,
                93,
                226,
                192,
                32,
                65,
                30
              ]),
              lpcUZRDPLU);
          await _mUnPkHi5oV0(lZlNdUyvo7c);
        }
      }
    } catch (e, s) {
      vv2M49bh76Ol.e('处理 Banner 点击失败: $e', e, s);
    }
  }

  Uri _mFJXKzbdrb6jb(
      Uri pAD4RKbXVj2ab, String p4GwVNnVjLc, String pfkW7ncSLMo9) {
    final lqNs8hbs3KsR =
        Map<String, dynamic>.from(pAD4RKbXVj2ab.queryParameters);
    lqNs8hbs3KsR[p4GwVNnVjLc] = pfkW7ncSLMo9;
    return pAD4RKbXVj2ab.replace(queryParameters: lqNs8hbs3KsR);
  }

  Future<void> _msaE5VtoXRcb(Uri pek0kpfcmzH) async {
    if (!await launchUrl(pek0kpfcmzH, mode: LaunchMode.externalApplication)) {
      vv2M49bh76Ol.w('外部浏览器打开失败: $pek0kpfcmzH');
    }
  }

  Future<void> _mUnPkHi5oV0(Uri pKDmifcrZvVZ) async {
    final lY1QOhc9CaOC = await launchUrl(
      pKDmifcrZvVZ,
      mode: LaunchMode
          .inAppBrowserView, // iOS SafariVC / Android Chrome Custom Tabs
      webOnlyWindowName: _obfStr(<int>[
        74,
        187,
        201,
        19,
        168,
        15,
        78,
        225,
        210,
        186,
        113,
        201
      ], <int>[
        236,
        47,
        123,
        251,
        140
      ], <int>[
        55,
        188,
        126,
        81,
        99,
        149,
        104,
        137,
        149,
        140,
        121,
        187,
        92,
        153,
        148,
        248
      ]),
    );
    if (!lY1QOhc9CaOC) vv2M49bh76Ol.w('内部浏览器打开失败: $pKDmifcrZvVZ');
  }

  @override
  void dispose() {
    _fQQQJEmFtct.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasData = _fZTR5CLP0Vg.isNotEmpty;
    if (!hasData) return const SizedBox.shrink();
    final pageCount = _fZTR5CLP0Vg.length;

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
              child: _t5gpslcG3kRp(
                controller: _fQQQJEmFtct,
                pageCount: pageCount,
                onStart: widget.onInteractionStart,
                onEnd: widget.onInteractionEnd,
                builder: (context) => PageView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _fQQQJEmFtct,
                  itemCount: pageCount,
                  onPageChanged: (pXRTYvb3k5BO) =>
                      setState(() => _fkVOUHZ4Rwu = pXRTYvb3k5BO),
                  itemBuilder: (pQYfrIb8THC6, pLfUihOZl30) {
                    final lZi19BUCZxI = _fZTR5CLP0Vg[pLfUihOZl30];
                    final li94ZzbLexvib = lZi19BUCZxI.entrancePic;
                    return GestureDetector(
                      onTap: () => _meP2No11Chx(lZi19BUCZxI),
                      child: li94ZzbLexvib.isEmpty
                          ? const _tk1wRAbDcRjv()
                          : ExtendedImage.network(
                              li94ZzbLexvib,
                              fit: BoxFit.cover,
                              cache: true,
                              loadStateChanged: (pRNKhZbSc4N) {
                                switch (pRNKhZbSc4N.extendedImageLoadState) {
                                  case LoadState.loading:
                                    return const _tk1wRAbDcRjv();
                                  case LoadState.failed:
                                    return const _tk1wRAbDcRjv();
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
                child: _tLsLzUkse6U(
                  length: pageCount,
                  index: _fkVOUHZ4Rwu,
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
class _tk1wRAbDcRjv extends StatelessWidget {
  const _tk1wRAbDcRjv();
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
class _tLsLzUkse6U extends StatelessWidget {
  const _tLsLzUkse6U({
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
class _t5gpslcG3kRp extends StatefulWidget {
  const _t5gpslcG3kRp({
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
  State<_t5gpslcG3kRp> createState() => _tnyxTX87au6();
}

class _tnyxTX87au6 extends State<_t5gpslcG3kRp> {
  double? _f35KNncUtmr;
  double _faEvfxbI21td = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (details) {
        widget.onStart?.call();
        _f35KNncUtmr = widget.controller.hasClients
            ? widget.controller.position.pixels
            : 0.0;
        _faEvfxbI21td = 0;
      },
      onHorizontalDragUpdate: (details) {
        if (_f35KNncUtmr == null || !widget.controller.hasClients) return;
        _faEvfxbI21td += details.delta.dx;
        final target = (_f35KNncUtmr! - _faEvfxbI21td)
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
          if (_faEvfxbI21td.abs() > threshold) {
            if (_faEvfxbI21td > 0) {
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
          _f35KNncUtmr = null;
          _faEvfxbI21td = 0;
        }
      },
      onHorizontalDragCancel: () {
        widget.onEnd?.call();
        _f35KNncUtmr = null;
        _faEvfxbI21td = 0;
      },
      child: Builder(builder: widget.builder),
    );
  }
}
