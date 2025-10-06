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

/// 顶部轮播图占位组件（PageView + 指示器）
/// 顶部轮播图组件
/// - 拉取后端活动配置（type=11），展示轮播图
/// - 点击处理：按前端约定解析 `jmp_url` 参数并跳转（外部/内部/游戏）
class trcESScLAt extends StatefulWidget {
  const trcESScLAt({
    this.onInteractionStart,
    this.onInteractionEnd,
    super.key,
  });

  final VoidCallback? onInteractionStart;
  final VoidCallback? onInteractionEnd;

  @override
  State<trcESScLAt> createState() => _tCfVnqcEQI50();
}

class _tCfVnqcEQI50 extends State<trcESScLAt> {
  final PageController _fnrNlfgOmxF = PageController(viewportFraction: 1);
  int _fniiy2EATAl = 0;

  // 远端数据
  List<tfjpoyM4GnX> _f8jkRWoLzAx = <tfjpoyM4GnX>[];
  bool _fqudNjDOYvR = false;

  @override
  void initState() {
    super.initState();
    _mMNyMSbdt9rhb();
  }

  Future<void> _mMNyMSbdt9rhb() async {
    if (_fqudNjDOYvR) return;
    _fqudNjDOYvR = true;
    try {
      // 使用枚举类型（已在 BannerResourceType 中加入 11 对应项）
      final lF9ivSbSWNoy = await tntBvbcWz2bp.getActivityConfig(
        type: eawaadcNO6Bv.evvvVlMbQg8Ov,
      );
      if (!mounted) return;
      setState(() {
        _f8jkRWoLzAx = lF9ivSbSWNoy.list;
      });
    } catch (e, s) {
      vQN4V4bC0alI.e('加载活动轮播失败: $e', e, s);
    } finally {
      _fqudNjDOYvR = false;
    }
  }

  // 处理 Banner 点击，解析 jmp_url
  Future<void> _mtxs3gXbnj8(tfjpoyM4GnX ppNHqZbL8o9n) async {
    try {
      final lHBNudmsMfQ = ppNHqZbL8o9n.jmpUrl;
      vQN4V4bC0alI.d(
          'handleBannerClick item=${ppNHqZbL8o9n.entranceName}, url=$lHBNudmsMfQ');
      if (lHBNudmsMfQ.isEmpty) return;

      // 解析 jmp_url 自身的参数（?后面的部分）
      final lZ1OjGrUKGe = Uri.parse(lHBNudmsMfQ);
      final lxrX8Zby3Jjr = <String, String>{...lZ1OjGrUKGe.queryParameters};
      final lvIrHucEhER0 = lxrX8Zby3Jjr[_obfStr(<int>[
        69,
        226,
        111,
        123,
        158,
        122,
        4,
        17,
        86,
        159,
        90,
        14
      ], <int>[
        22,
        167,
        182,
        253,
        70
      ], <int>[
        142,
        19,
        122,
        24,
        67,
        167,
        40,
        146,
        10,
        19,
        241,
        168,
        70,
        252,
        159,
        34
      ])];
      if (lvIrHucEhER0 ==
          _obfStr(<int>[
            98,
            18,
            187,
            144,
            125,
            223,
            108,
            84,
            235,
            255,
            167,
            91
          ], <int>[
            171,
            147,
            227
          ], <int>[
            48,
            165,
            187,
            251,
            7,
            19,
            53,
            197,
            67,
            109,
            105,
            205,
            94,
            164,
            204,
            166
          ])) {
        final ltHQV7p7ylP = lxrX8Zby3Jjr[_obfStr(<int>[
          139,
          234,
          211,
          28,
          25,
          48,
          226,
          141,
          188,
          223,
          198,
          227
        ], <int>[
          83,
          190,
          16,
          185,
          204,
          210,
          232
        ], <int>[
          99,
          147,
          163,
          104,
          82,
          184,
          222,
          51,
          243,
          31,
          10,
          86,
          90,
          30,
          94,
          83
        ])];
        final lUjdhccYWmT0 = lxrX8Zby3Jjr[_obfStr(<int>[
                  62,
                  65,
                  97,
                  198,
                  228,
                  230,
                  180,
                  88,
                  68,
                  63,
                  122,
                  203
                ], <int>[
                  12,
                  53,
                  151
                ], <int>[
                  200,
                  180,
                  52,
                  84,
                  244,
                  252,
                  70,
                  98,
                  128,
                  246,
                  1,
                  156,
                  76,
                  195,
                  87,
                  180
                ])] !=
                null
            ? Uri.decodeComponent(lxrX8Zby3Jjr[_obfStr(<int>[
                77,
                197,
                150,
                26,
                74,
                34,
                249,
                109,
                83,
                201,
                227,
                69
              ], <int>[
                70,
                82,
                192
              ], <int>[
                50,
                203,
                156,
                192,
                145,
                135,
                64,
                182,
                77,
                194,
                38,
                228,
                163,
                101,
                237,
                34
              ])]!)
            : '';
        if (lUjdhccYWmT0.isEmpty) return;
        final lpmwdmcPLSnB = Uri.parse(lUjdhccYWmT0);
        if (ltHQV7p7ylP ==
            _obfStr(<int>[
              51,
              5,
              125,
              210,
              133,
              16,
              173,
              180,
              78,
              173,
              163,
              127
            ], <int>[
              115
            ], <int>[
              70,
              180,
              61,
              175,
              84,
              86,
              241,
              62,
              156,
              19,
              151,
              46,
              108,
              145,
              108,
              187
            ])) {
          // 外部浏览器
          await _m8ijyFoR09w(lpmwdmcPLSnB);
        } else if (ltHQV7p7ylP ==
            _obfStr(<int>[
              165,
              82,
              160,
              8,
              119,
              231,
              156,
              218,
              251,
              120,
              243,
              4
            ], <int>[
              69
            ], <int>[
              64,
              164,
              121,
              149,
              52,
              48,
              63,
              179,
              180,
              122,
              9,
              215,
              126,
              208,
              142,
              129
            ])) {
          // 游戏（占位处理：记录日志即可）
          final lHwTPmcpiYvI = lpmwdmcPLSnB.queryParameters[_obfStr(<int>[
            168,
            141,
            233,
            121,
            70,
            182,
            25,
            55,
            83,
            214,
            4,
            205
          ], <int>[
            130,
            246,
            252,
            71,
            137,
            148,
            41,
            241
          ], <int>[
            143,
            167,
            147,
            124,
            116,
            128,
            207,
            253,
            18,
            254,
            132,
            136,
            174,
            152,
            190,
            63
          ])];
          vQN4V4bC0alI.i('openGame joy_name=$lHwTPmcpiYvI, url=$lpmwdmcPLSnB');
          // TODO: 集成游戏打开逻辑（useGame.openGame）
        } else {
          // 内部浏览器（使用 url_launcher 的 in-app 模式）
          final lgVxRt4VIKw = t8d4EVnyAY1.currentLanguage;
          final lTw6rz6i50db = _mIjqJobA7YEh(
              lpmwdmcPLSnB,
              _obfStr(<int>[
                60,
                254,
                59,
                248,
                245,
                214,
                59,
                1,
                235,
                115,
                86,
                31
              ], <int>[
                224,
                22,
                129,
                63,
                60,
                40,
                198,
                29
              ], <int>[
                199,
                183,
                161,
                232,
                59,
                28,
                208,
                70,
                177,
                101,
                19,
                65,
                1,
                3,
                215,
                16
              ]),
              lgVxRt4VIKw);
          await _m6e6S2uGfAi(lTw6rz6i50db);
        }
      }
    } catch (e, s) {
      vQN4V4bC0alI.e('处理 Banner 点击失败: $e', e, s);
    }
  }

  Uri _mIjqJobA7YEh(Uri p5evy0bKT07Y, String p8Yk1AEJIm6, String pHPiNNb5IXLo) {
    final lkXOxVc5RuT = Map<String, dynamic>.from(p5evy0bKT07Y.queryParameters);
    lkXOxVc5RuT[p8Yk1AEJIm6] = pHPiNNb5IXLo;
    return p5evy0bKT07Y.replace(queryParameters: lkXOxVc5RuT);
  }

  Future<void> _m8ijyFoR09w(Uri pM5NCibsJM0p) async {
    if (!await launchUrl(pM5NCibsJM0p, mode: LaunchMode.externalApplication)) {
      vQN4V4bC0alI.w('外部浏览器打开失败: $pM5NCibsJM0p');
    }
  }

  Future<void> _m6e6S2uGfAi(Uri pCTR3Cb7Ms6H) async {
    final lf67RSbQlvu = await launchUrl(
      pCTR3Cb7Ms6H,
      mode: LaunchMode
          .inAppBrowserView, // iOS SafariVC / Android Chrome Custom Tabs
      webOnlyWindowName: _obfStr(<int>[
        148,
        147,
        47,
        7,
        150,
        175,
        141,
        2,
        233,
        153,
        103,
        74
      ], <int>[
        170,
        49,
        210,
        24,
        17
      ], <int>[
        186,
        103,
        147,
        165,
        206,
        108,
        80,
        29,
        229,
        242,
        249,
        197,
        98,
        96,
        99,
        226
      ]),
    );
    if (!lf67RSbQlvu) vQN4V4bC0alI.w('内部浏览器打开失败: $pCTR3Cb7Ms6H');
  }

  @override
  void dispose() {
    _fnrNlfgOmxF.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasData = _f8jkRWoLzAx.isNotEmpty;
    if (!hasData) return const SizedBox.shrink();
    final pageCount = _f8jkRWoLzAx.length;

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
              child: _tczdedcwLfum(
                controller: _fnrNlfgOmxF,
                pageCount: pageCount,
                onStart: widget.onInteractionStart,
                onEnd: widget.onInteractionEnd,
                builder: (context) => PageView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _fnrNlfgOmxF,
                  itemCount: pageCount,
                  onPageChanged: (pKE2Ymc7X7Y7) =>
                      setState(() => _fniiy2EATAl = pKE2Ymc7X7Y7),
                  itemBuilder: (pF8AIKbkzjeq, pNre5z7WTEW) {
                    final l8p4vA5yT0M = _f8jkRWoLzAx[pNre5z7WTEW];
                    final lIsKsqcaI72s = l8p4vA5yT0M.entrancePic;
                    return GestureDetector(
                      onTap: () => _mtxs3gXbnj8(l8p4vA5yT0M),
                      child: lIsKsqcaI72s.isEmpty
                          ? const _tu1Cyuc4OQoS()
                          : ExtendedImage.network(
                              lIsKsqcaI72s,
                              fit: BoxFit.cover,
                              cache: true,
                              loadStateChanged: (plWBfCbYKL37) {
                                switch (plWBfCbYKL37.extendedImageLoadState) {
                                  case LoadState.loading:
                                    return const _tu1Cyuc4OQoS();
                                  case LoadState.failed:
                                    return const _tu1Cyuc4OQoS();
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
                child: _ttz5IzvRYci(
                  length: pageCount,
                  index: _fniiy2EATAl,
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
class _tu1Cyuc4OQoS extends StatelessWidget {
  const _tu1Cyuc4OQoS();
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
class _ttz5IzvRYci extends StatelessWidget {
  const _ttz5IzvRYci({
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
class _tczdedcwLfum extends StatefulWidget {
  const _tczdedcwLfum({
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
  State<_tczdedcwLfum> createState() => _troLYjbBoBGC();
}

class _troLYjbBoBGC extends State<_tczdedcwLfum> {
  double? _f5u9gicfA2xN;
  double _fcxurXbdIItQ = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (details) {
        widget.onStart?.call();
        _f5u9gicfA2xN = widget.controller.hasClients
            ? widget.controller.position.pixels
            : 0.0;
        _fcxurXbdIItQ = 0;
      },
      onHorizontalDragUpdate: (details) {
        if (_f5u9gicfA2xN == null || !widget.controller.hasClients) return;
        _fcxurXbdIItQ += details.delta.dx;
        final target = (_f5u9gicfA2xN! - _fcxurXbdIItQ)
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
          if (_fcxurXbdIItQ.abs() > threshold) {
            if (_fcxurXbdIItQ > 0) {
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
          _f5u9gicfA2xN = null;
          _fcxurXbdIItQ = 0;
        }
      },
      onHorizontalDragCancel: () {
        widget.onEnd?.call();
        _f5u9gicfA2xN = null;
        _fcxurXbdIItQ = 0;
      },
      child: Builder(builder: widget.builder),
    );
  }
}
