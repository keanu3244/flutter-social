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

/// 顶部轮播图占位组件（PageView + 指示器）
/// 顶部轮播图组件
/// - 拉取后端活动配置（type=11），展示轮播图
/// - 点击处理：按前端约定解析 `jmp_url` 参数并跳转（外部/内部/游戏）
class t9PbJgbK3bbu extends StatefulWidget {
  const t9PbJgbK3bbu({
    this.onInteractionStart,
    this.onInteractionEnd,
    super.key,
  });

  final VoidCallback? onInteractionStart;
  final VoidCallback? onInteractionEnd;

  @override
  State<t9PbJgbK3bbu> createState() => _togInNbWEWSab();
}

class _togInNbWEWSab extends State<t9PbJgbK3bbu> {
  final PageController _fPTDh5zzCxdb = PageController(viewportFraction: 1);
  int _fYetQ1R5iwC = 0;

  // 远端数据
  List<tOPEykbJ1Cvhb> _fldfREEkkln = <tOPEykbJ1Cvhb>[];
  bool _fP2dJ5nYsffb = false;

  @override
  void initState() {
    super.initState();
    _mfRjKDbe9i8V();
  }

  Future<void> _mfRjKDbe9i8V() async {
    if (_fP2dJ5nYsffb) return;
    _fP2dJ5nYsffb = true;
    try {
      // 使用枚举类型（已在 BannerResourceType 中加入 11 对应项）
      final l7dorrbt6RhK = await tZxYSocBRtMc.getActivityConfig(
        type: eDILX5bFZ3Vt.ev8lysIbycak3,
      );
      if (!mounted) return;
      setState(() {
        _fldfREEkkln = l7dorrbt6RhK.list;
      });
    } catch (e, s) {
      vSHuVqccsSzm.e('加载活动轮播失败: $e', e, s);
    } finally {
      _fP2dJ5nYsffb = false;
    }
  }

  // 处理 Banner 点击，解析 jmp_url
  Future<void> _mlt50bKt5R4(tOPEykbJ1Cvhb piNyQYbgbJTB) async {
    try {
      final l0HL2bb7bzUz = piNyQYbgbJTB.jmpUrl;
      vSHuVqccsSzm.d(
          'handleBannerClick item=${piNyQYbgbJTB.entranceName}, url=$l0HL2bb7bzUz');
      if (l0HL2bb7bzUz.isEmpty) return;

      // 解析 jmp_url 自身的参数（?后面的部分）
      final lB8pP6nkKzL = Uri.parse(l0HL2bb7bzUz);
      final lJqMJNbr4prD = <String, String>{...lB8pP6nkKzL.queryParameters};
      final ldvP2qbQnTsp = lJqMJNbr4prD[_obfStr(<int>[
        234,
        72,
        109,
        177,
        86,
        147,
        183,
        132,
        101,
        227,
        204,
        244
      ], <int>[
        43,
        1,
        209,
        75,
        112
      ], <int>[
        134,
        100,
        169,
        202,
        115,
        16,
        143,
        39,
        25,
        140,
        112,
        99,
        28,
        50,
        176,
        66
      ])];
      if (ldvP2qbQnTsp ==
          _obfStr(<int>[
            235,
            230,
            125,
            216,
            124,
            210,
            209,
            15,
            126,
            53,
            235,
            163
          ], <int>[
            107,
            119,
            142
          ], <int>[
            67,
            250,
            195,
            26,
            228,
            129,
            192,
            151,
            13,
            80,
            223,
            56,
            125,
            143,
            54,
            222
          ])) {
        final lu8YAHEOT4C = lJqMJNbr4prD[_obfStr(<int>[
          228,
          194,
          239,
          41,
          141,
          243,
          69,
          179,
          254,
          246,
          55,
          84
        ], <int>[
          34,
          135,
          139,
          98,
          131,
          47,
          49
        ], <int>[
          187,
          216,
          146,
          136,
          155,
          242,
          242,
          166,
          137,
          58,
          208,
          72,
          198,
          206,
          35,
          197
        ])];
        final lXKaT1bMP77ab = lJqMJNbr4prD[_obfStr(<int>[
                  166,
                  139,
                  158,
                  69,
                  92,
                  102,
                  47,
                  245,
                  180,
                  173,
                  21,
                  121
                ], <int>[
                  64,
                  27,
                  172
                ], <int>[
                  62,
                  196,
                  89,
                  217,
                  184,
                  124,
                  236,
                  45,
                  7,
                  0,
                  61,
                  108,
                  59,
                  204,
                  27,
                  60
                ])] !=
                null
            ? Uri.decodeComponent(lJqMJNbr4prD[_obfStr(<int>[
                84,
                93,
                118,
                235,
                83,
                148,
                75,
                81,
                65,
                252,
                247,
                32
              ], <int>[
                2,
                6,
                1
              ], <int>[
                151,
                154,
                184,
                244,
                147,
                164,
                211,
                109,
                118,
                249,
                201,
                95,
                40,
                41,
                137,
                251
              ])]!)
            : '';
        if (lXKaT1bMP77ab.isEmpty) return;
        final leQN8EbfQpOi = Uri.parse(lXKaT1bMP77ab);
        if (lu8YAHEOT4C ==
            _obfStr(<int>[
              160,
              124,
              50,
              7,
              51,
              166,
              228,
              177,
              43,
              47,
              151,
              217
            ], <int>[
              171
            ], <int>[
              212,
              163,
              75,
              197,
              87,
              155,
              170,
              163,
              142,
              228,
              68,
              125,
              91,
              177,
              39,
              212
            ])) {
          // 外部浏览器
          await _mG4QyabSvu3B(leQN8EbfQpOi);
        } else if (lu8YAHEOT4C ==
            _obfStr(<int>[
              18,
              10,
              176,
              206,
              43,
              18,
              253,
              154,
              94,
              124,
              122,
              28
            ], <int>[
              230
            ], <int>[
              103,
              70,
              43,
              79,
              209,
              188,
              134,
              230,
              62,
              46,
              34,
              127,
              46,
              254,
              3,
              204
            ])) {
          // 游戏（占位处理：记录日志即可）
          final lsCn1mc46BJz = leQN8EbfQpOi.queryParameters[_obfStr(<int>[
            227,
            49,
            1,
            29,
            96,
            117,
            216,
            191,
            68,
            188,
            22,
            241
          ], <int>[
            129,
            35,
            20,
            153,
            155,
            197,
            81,
            43
          ], <int>[
            120,
            232,
            133,
            29,
            239,
            106,
            92,
            122,
            181,
            194,
            92,
            63,
            68,
            243,
            42,
            75
          ])];
          vSHuVqccsSzm.i('openGame joy_name=$lsCn1mc46BJz, url=$leQN8EbfQpOi');
          // TODO: 集成游戏打开逻辑（useGame.openGame）
        } else {
          // 内部浏览器（使用 url_launcher 的 in-app 模式）
          final lCJ1LYqMa1N = tJbohJtRLM4.currentLanguage;
          final l3y6COsXiIK = _mbtRuoc4pCi6(
              leQN8EbfQpOi,
              _obfStr(<int>[
                112,
                72,
                57,
                84,
                42,
                3,
                250,
                34,
                131,
                250,
                206,
                27
              ], <int>[
                10,
                46,
                46,
                128,
                240,
                40,
                99,
                43
              ], <int>[
                48,
                70,
                163,
                12,
                153,
                121,
                94,
                255,
                232,
                78,
                83,
                240,
                72,
                84,
                221,
                233
              ]),
              lCJ1LYqMa1N);
          await _mg6cpdbhj27F(l3y6COsXiIK);
        }
      }
    } catch (e, s) {
      vSHuVqccsSzm.e('处理 Banner 点击失败: $e', e, s);
    }
  }

  Uri _mbtRuoc4pCi6(Uri pawz0cct3Bmx, String peYoTVueFr9, String pBqP9tbE9BaX) {
    final l5tLOys2JB = Map<String, dynamic>.from(pawz0cct3Bmx.queryParameters);
    l5tLOys2JB[peYoTVueFr9] = pBqP9tbE9BaX;
    return pawz0cct3Bmx.replace(queryParameters: l5tLOys2JB);
  }

  Future<void> _mG4QyabSvu3B(Uri p7yF1GYivtX) async {
    if (!await launchUrl(p7yF1GYivtX, mode: LaunchMode.externalApplication)) {
      vSHuVqccsSzm.w('外部浏览器打开失败: $p7yF1GYivtX');
    }
  }

  Future<void> _mg6cpdbhj27F(Uri p9cfSJb15ZtQ) async {
    final ljzJfXbvb2Oo = await launchUrl(
      p9cfSJb15ZtQ,
      mode: LaunchMode
          .inAppBrowserView, // iOS SafariVC / Android Chrome Custom Tabs
      webOnlyWindowName: _obfStr(<int>[
        66,
        186,
        220,
        60,
        45,
        230,
        159,
        103,
        160,
        68,
        241,
        98
      ], <int>[
        178,
        249,
        232,
        119,
        226
      ], <int>[
        55,
        78,
        0,
        171,
        77,
        107,
        150,
        155,
        208,
        85,
        18,
        32,
        77,
        43,
        103,
        109
      ]),
    );
    if (!ljzJfXbvb2Oo) vSHuVqccsSzm.w('内部浏览器打开失败: $p9cfSJb15ZtQ');
  }

  @override
  void dispose() {
    _fPTDh5zzCxdb.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasData = _fldfREEkkln.isNotEmpty;
    if (!hasData) return const SizedBox.shrink();
    final pageCount = _fldfREEkkln.length;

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
              child: _tHizynbidjXt(
                controller: _fPTDh5zzCxdb,
                pageCount: pageCount,
                onStart: widget.onInteractionStart,
                onEnd: widget.onInteractionEnd,
                builder: (context) => PageView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _fPTDh5zzCxdb,
                  itemCount: pageCount,
                  onPageChanged: (ppo3iJbxp5Eb) =>
                      setState(() => _fYetQ1R5iwC = ppo3iJbxp5Eb),
                  itemBuilder: (p3gzf5b4NO31, pPrYEO7Be4C) {
                    final l9kxSeqF16x = _fldfREEkkln[pPrYEO7Be4C];
                    final lbLR05byI2Dhb = l9kxSeqF16x.entrancePic;
                    return GestureDetector(
                      onTap: () => _mlt50bKt5R4(l9kxSeqF16x),
                      child: lbLR05byI2Dhb.isEmpty
                          ? const _twpSWnbqMISV()
                          : ExtendedImage.network(
                              lbLR05byI2Dhb,
                              fit: BoxFit.cover,
                              cache: true,
                              loadStateChanged: (pJgWNicsiiMj) {
                                switch (pJgWNicsiiMj.extendedImageLoadState) {
                                  case LoadState.loading:
                                    return const _twpSWnbqMISV();
                                  case LoadState.failed:
                                    return const _twpSWnbqMISV();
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
                child: _tqjmAkzlUJhb(
                  length: pageCount,
                  index: _fYetQ1R5iwC,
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
class _twpSWnbqMISV extends StatelessWidget {
  const _twpSWnbqMISV();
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
class _tqjmAkzlUJhb extends StatelessWidget {
  const _tqjmAkzlUJhb({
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
class _tHizynbidjXt extends StatefulWidget {
  const _tHizynbidjXt({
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
  State<_tHizynbidjXt> createState() => _tZ8uwsuFRGfb();
}

class _tZ8uwsuFRGfb extends State<_tHizynbidjXt> {
  double? _fIPxzWbgh6nx;
  double _f7KIFmcuSb1p = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (details) {
        widget.onStart?.call();
        _fIPxzWbgh6nx = widget.controller.hasClients
            ? widget.controller.position.pixels
            : 0.0;
        _f7KIFmcuSb1p = 0;
      },
      onHorizontalDragUpdate: (details) {
        if (_fIPxzWbgh6nx == null || !widget.controller.hasClients) return;
        _f7KIFmcuSb1p += details.delta.dx;
        final target = (_fIPxzWbgh6nx! - _f7KIFmcuSb1p)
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
          if (_f7KIFmcuSb1p.abs() > threshold) {
            if (_f7KIFmcuSb1p > 0) {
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
          _fIPxzWbgh6nx = null;
          _f7KIFmcuSb1p = 0;
        }
      },
      onHorizontalDragCancel: () {
        widget.onEnd?.call();
        _fIPxzWbgh6nx = null;
        _f7KIFmcuSb1p = 0;
      },
      child: Builder(builder: widget.builder),
    );
  }
}
