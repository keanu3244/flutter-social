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

/// 顶部轮播图占位组件（PageView + 指示器）
/// 顶部轮播图组件
/// - 拉取后端活动配置（type=11），展示轮播图
/// - 点击处理：按前端约定解析 `jmp_url` 参数并跳转（外部/内部/游戏）
class tYPKP7RHT54 extends StatefulWidget {
  const tYPKP7RHT54({
    this.onInteractionStart,
    this.onInteractionEnd,
    super.key,
  });

  final VoidCallback? onInteractionStart;
  final VoidCallback? onInteractionEnd;

  @override
  State<tYPKP7RHT54> createState() => _tYYxrjcDlO3x();
}

class _tYYxrjcDlO3x extends State<tYPKP7RHT54> {
  final PageController _fsliM31fNajb = PageController(viewportFraction: 1);
  int _fHZdhc7pVrJ = 0;

  // 远端数据
  List<tSYbmm7brdjb> _f9XN099JE4W = <tSYbmm7brdjb>[];
  bool _fR4Q82aBrE3 = false;

  @override
  void initState() {
    super.initState();
    _mk6iutcEi1Qw();
  }

  Future<void> _mk6iutcEi1Qw() async {
    if (_fR4Q82aBrE3) return;
    _fR4Q82aBrE3 = true;
    try {
      // 使用枚举类型（已在 BannerResourceType 中加入 11 对应项）
      final lsgFWmcIZ0Iy = await tjfWvjcfl3T1.getActivityConfig(
        type: ezV95ubunbnd.ev4GyyecdlmPK,
      );
      if (!mounted) return;
      setState(() {
        _f9XN099JE4W = lsgFWmcIZ0Iy.list;
      });
    } catch (e, s) {
      vqdF1kc30Sokb.e('加载活动轮播失败: $e', e, s);
    } finally {
      _fR4Q82aBrE3 = false;
    }
  }

  // 处理 Banner 点击，解析 jmp_url
  Future<void> _mBwVOb7H5kw(tSYbmm7brdjb p3qJbccI4OuB) async {
    try {
      final l549V3kSYd = p3qJbccI4OuB.jmpUrl;
      vqdF1kc30Sokb.d(
          'handleBannerClick item=${p3qJbccI4OuB.entranceName}, url=$l549V3kSYd');
      if (l549V3kSYd.isEmpty) return;

      // 解析 jmp_url 自身的参数（?后面的部分）
      final leUu9NLHo0s = Uri.parse(l549V3kSYd);
      final lIDS1lc2fywd = <String, String>{...leUu9NLHo0s.queryParameters};
      final lMoYjkcdyyr3 = lIDS1lc2fywd[_obfStr(<int>[
        153,
        188,
        190,
        93,
        176,
        90,
        51,
        149,
        154,
        39,
        23,
        160
      ], <int>[
        107,
        184,
        32,
        74,
        64
      ], <int>[
        237,
        195,
        240,
        147,
        81,
        111,
        46,
        243,
        69,
        238,
        154,
        75,
        139,
        19,
        213,
        231
      ])];
      if (lMoYjkcdyyr3 ==
          _obfStr(<int>[
            97,
            45,
            149,
            27,
            17,
            147,
            29,
            153,
            87,
            180,
            154,
            218
          ], <int>[
            186,
            156,
            18
          ], <int>[
            134,
            107,
            114,
            213,
            212,
            159,
            186,
            254,
            49,
            202,
            100,
            77,
            182,
            181,
            48,
            108
          ])) {
        final l9uSlhbWasQjb = lIDS1lc2fywd[_obfStr(<int>[
          23,
          132,
          154,
          158,
          206,
          254,
          195,
          123,
          220,
          190,
          101,
          55
        ], <int>[
          189,
          226,
          90,
          139,
          55,
          212,
          22
        ], <int>[
          74,
          94,
          122,
          200,
          90,
          62,
          75,
          225,
          131,
          51,
          5,
          93,
          219,
          117,
          166,
          109
        ])];
        final lZ5Nq4briBEd = lIDS1lc2fywd[_obfStr(<int>[
                  50,
                  100,
                  162,
                  77,
                  35,
                  108,
                  18,
                  28,
                  145,
                  136,
                  135,
                  55
                ], <int>[
                  204,
                  124,
                  175
                ], <int>[
                  36,
                  3,
                  8,
                  234,
                  150,
                  176,
                  62,
                  55,
                  86,
                  87,
                  6,
                  112,
                  249,
                  65,
                  187,
                  225
                ])] !=
                null
            ? Uri.decodeComponent(lIDS1lc2fywd[_obfStr(<int>[
                212,
                206,
                171,
                70,
                121,
                186,
                116,
                103,
                7,
                227,
                186,
                143
              ], <int>[
                212,
                239,
                226
              ], <int>[
                101,
                81,
                26,
                8,
                83,
                82,
                227,
                189,
                22,
                95,
                90,
                47,
                239,
                248,
                197,
                9
              ])]!)
            : '';
        if (lZ5Nq4briBEd.isEmpty) return;
        final lkKWagc2R8Hg = Uri.parse(lZ5Nq4briBEd);
        if (l9uSlhbWasQjb ==
            _obfStr(<int>[
              93,
              117,
              63,
              148,
              228,
              211,
              48,
              199,
              110,
              237,
              183,
              46
            ], <int>[
              231
            ], <int>[
              193,
              190,
              110,
              138,
              88,
              235,
              79,
              191,
              248,
              154,
              77,
              240,
              215,
              226,
              152,
              48
            ])) {
          // 外部浏览器
          await _mRZAFkZumff(lkKWagc2R8Hg);
        } else if (l9uSlhbWasQjb ==
            _obfStr(<int>[
              137,
              215,
              20,
              191,
              55,
              240,
              48,
              200,
              211,
              106,
              180,
              111
            ], <int>[
              5
            ], <int>[
              236,
              150,
              210,
              117,
              144,
              90,
              65,
              28,
              230,
              229,
              77,
              225,
              104,
              110,
              234,
              214
            ])) {
          // 游戏（占位处理：记录日志即可）
          final l39FYhcqRgiU = lkKWagc2R8Hg.queryParameters[_obfStr(<int>[
            97,
            104,
            226,
            238,
            91,
            8,
            73,
            174,
            243,
            61,
            93,
            244
          ], <int>[
            205,
            46,
            83,
            176,
            86,
            232,
            53,
            98
          ], <int>[
            43,
            221,
            41,
            18,
            187,
            51,
            62,
            24,
            91,
            147,
            227,
            101,
            108,
            106,
            233,
            247
          ])];
          vqdF1kc30Sokb.i('openGame joy_name=$l39FYhcqRgiU, url=$lkKWagc2R8Hg');
          // TODO: 集成游戏打开逻辑（useGame.openGame）
        } else {
          // 内部浏览器（使用 url_launcher 的 in-app 模式）
          final lnd7cJvwntdb = t7cIxhwAGpZ.currentLanguage;
          final lEMg4tGy9Fh = _miiXItcW5Mmm(
              lkKWagc2R8Hg,
              _obfStr(<int>[
                87,
                136,
                48,
                133,
                192,
                170,
                186,
                60,
                101,
                113,
                136,
                57
              ], <int>[
                133,
                168,
                130,
                172,
                87,
                139,
                32,
                2
              ], <int>[
                52,
                172,
                18,
                201,
                36,
                92,
                24,
                16,
                188,
                93,
                168,
                233,
                146,
                158,
                186,
                116
              ]),
              lnd7cJvwntdb);
          await _mNTpkfbVYF6L(lEMg4tGy9Fh);
        }
      }
    } catch (e, s) {
      vqdF1kc30Sokb.e('处理 Banner 点击失败: $e', e, s);
    }
  }

  Uri _miiXItcW5Mmm(Uri pUgvoAbUg4Ad, String pYSTcMCqimF, String pl9VPHbhECK) {
    final lFMoGQHwrvs = Map<String, dynamic>.from(pUgvoAbUg4Ad.queryParameters);
    lFMoGQHwrvs[pYSTcMCqimF] = pl9VPHbhECK;
    return pUgvoAbUg4Ad.replace(queryParameters: lFMoGQHwrvs);
  }

  Future<void> _mRZAFkZumff(Uri p1bigdbslnNbb) async {
    if (!await launchUrl(p1bigdbslnNbb, mode: LaunchMode.externalApplication)) {
      vqdF1kc30Sokb.w('外部浏览器打开失败: $p1bigdbslnNbb');
    }
  }

  Future<void> _mNTpkfbVYF6L(Uri pNY0NFbDV6CH) async {
    final lg3dEPbf2rZj = await launchUrl(
      pNY0NFbDV6CH,
      mode: LaunchMode
          .inAppBrowserView, // iOS SafariVC / Android Chrome Custom Tabs
      webOnlyWindowName: _obfStr(<int>[
        10,
        12,
        49,
        133,
        213,
        115,
        97,
        83,
        173,
        41,
        100,
        138
      ], <int>[
        55,
        244,
        90,
        117,
        227
      ], <int>[
        240,
        45,
        37,
        166,
        95,
        118,
        148,
        9,
        94,
        58,
        250,
        166,
        53,
        32,
        126,
        71
      ]),
    );
    if (!lg3dEPbf2rZj) vqdF1kc30Sokb.w('内部浏览器打开失败: $pNY0NFbDV6CH');
  }

  @override
  void dispose() {
    _fsliM31fNajb.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasData = _f9XN099JE4W.isNotEmpty;
    if (!hasData) return const SizedBox.shrink();
    final pageCount = _f9XN099JE4W.length;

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
              child: _t0Lc9YbbYiR5(
                controller: _fsliM31fNajb,
                pageCount: pageCount,
                onStart: widget.onInteractionStart,
                onEnd: widget.onInteractionEnd,
                builder: (context) => PageView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _fsliM31fNajb,
                  itemCount: pageCount,
                  onPageChanged: (puZv1cccbijQ) =>
                      setState(() => _fHZdhc7pVrJ = puZv1cccbijQ),
                  itemBuilder: (pEISmTbRyYGk, pbp8UCwhOP7) {
                    final lj6hAVrkrZ4 = _f9XN099JE4W[pbp8UCwhOP7];
                    final lwN9fuco86TC = lj6hAVrkrZ4.entrancePic;
                    return GestureDetector(
                      onTap: () => _mBwVOb7H5kw(lj6hAVrkrZ4),
                      child: lwN9fuco86TC.isEmpty
                          ? const _tGfFGub2cLOK()
                          : ExtendedImage.network(
                              lwN9fuco86TC,
                              fit: BoxFit.cover,
                              cache: true,
                              loadStateChanged: (psgK9kcoQ670) {
                                switch (psgK9kcoQ670.extendedImageLoadState) {
                                  case LoadState.loading:
                                    return const _tGfFGub2cLOK();
                                  case LoadState.failed:
                                    return const _tGfFGub2cLOK();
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
                child: _trrHtBtOzv8(
                  length: pageCount,
                  index: _fHZdhc7pVrJ,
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
class _tGfFGub2cLOK extends StatelessWidget {
  const _tGfFGub2cLOK();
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
class _trrHtBtOzv8 extends StatelessWidget {
  const _trrHtBtOzv8({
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
class _t0Lc9YbbYiR5 extends StatefulWidget {
  const _t0Lc9YbbYiR5({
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
  State<_t0Lc9YbbYiR5> createState() => _tOpUDbbdJmYd();
}

class _tOpUDbbdJmYd extends State<_t0Lc9YbbYiR5> {
  double? _f5Cy4vbUfg8W;
  double _fZLctMbcll8y = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (details) {
        widget.onStart?.call();
        _f5Cy4vbUfg8W = widget.controller.hasClients
            ? widget.controller.position.pixels
            : 0.0;
        _fZLctMbcll8y = 0;
      },
      onHorizontalDragUpdate: (details) {
        if (_f5Cy4vbUfg8W == null || !widget.controller.hasClients) return;
        _fZLctMbcll8y += details.delta.dx;
        final target = (_f5Cy4vbUfg8W! - _fZLctMbcll8y)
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
          if (_fZLctMbcll8y.abs() > threshold) {
            if (_fZLctMbcll8y > 0) {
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
          _f5Cy4vbUfg8W = null;
          _fZLctMbcll8y = 0;
        }
      },
      onHorizontalDragCancel: () {
        widget.onEnd?.call();
        _f5Cy4vbUfg8W = null;
        _fZLctMbcll8y = 0;
      },
      child: Builder(builder: widget.builder),
    );
  }
}
