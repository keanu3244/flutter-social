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

/// 顶部轮播图占位组件（PageView + 指示器）
/// 顶部轮播图组件
/// - 拉取后端活动配置（type=11），展示轮播图
/// - 点击处理：按前端约定解析 `jmp_url` 参数并跳转（外部/内部/游戏）
class t9euOOXHiPC extends StatefulWidget {
  const t9euOOXHiPC({
    this.onInteractionStart,
    this.onInteractionEnd,
    super.key,
  });

  final VoidCallback? onInteractionStart;
  final VoidCallback? onInteractionEnd;

  @override
  State<t9euOOXHiPC> createState() => _tGBx1lbwWiAY();
}

class _tGBx1lbwWiAY extends State<t9euOOXHiPC> {
  final PageController _fOSJAFRsLxi = PageController(viewportFraction: 1);
  int _fWPh2Txq9lt = 0;

  // 远端数据
  List<tc1Zt4GGewU> _fUnXpDgTS3cb = <tc1Zt4GGewU>[];
  bool _fAC1yxkCmDF = false;

  @override
  void initState() {
    super.initState();
    _mqUvjrbIjAVR();
  }

  Future<void> _mqUvjrbIjAVR() async {
    if (_fAC1yxkCmDF) return;
    _fAC1yxkCmDF = true;
    try {
      // 使用枚举类型（已在 BannerResourceType 中加入 11 对应项）
      final lpUkBlbkU8gA = await tUuNjrca1HPL.getActivityConfig(
        type: eiTaFucJInjB.evPgraUbGKwP6,
      );
      if (!mounted) return;
      setState(() {
        _fUnXpDgTS3cb = lpUkBlbkU8gA.list;
      });
    } catch (e, s) {
      vnjXehcyxKuH.e('加载活动轮播失败: $e', e, s);
    } finally {
      _fAC1yxkCmDF = false;
    }
  }

  // 处理 Banner 点击，解析 jmp_url
  Future<void> _mvoGer9ffYp(tc1Zt4GGewU p7Lrdjcc4bJq) async {
    try {
      final lBGsNvEDSUQ = p7Lrdjcc4bJq.jmpUrl;
      vnjXehcyxKuH.d(
          'handleBannerClick item=${p7Lrdjcc4bJq.entranceName}, url=$lBGsNvEDSUQ');
      if (lBGsNvEDSUQ.isEmpty) return;

      // 解析 jmp_url 自身的参数（?后面的部分）
      final l1SJxyhcwlz = Uri.parse(lBGsNvEDSUQ);
      final lCW73ub6xV91 = <String, String>{...l1SJxyhcwlz.queryParameters};
      final lkF9qwbhaeg2 = lCW73ub6xV91[_obfStr(<int>[
        74,
        101,
        95,
        59,
        61,
        197,
        243,
        100,
        135,
        115,
        17,
        83
      ], <int>[
        117,
        223,
        132,
        200,
        115
      ], <int>[
        72,
        247,
        219,
        143,
        255,
        36,
        26,
        94,
        214,
        140,
        242,
        154,
        51,
        139,
        116,
        143
      ])];
      if (lkF9qwbhaeg2 ==
          _obfStr(<int>[
            199,
            87,
            178,
            218,
            91,
            208,
            161,
            58,
            1,
            240,
            238,
            209
          ], <int>[
            107,
            90,
            8
          ], <int>[
            243,
            47,
            116,
            182,
            150,
            63,
            137,
            226,
            20,
            41,
            154,
            173,
            217,
            80,
            136,
            133
          ])) {
        final lkShtbaKh27 = lCW73ub6xV91[_obfStr(<int>[
          249,
          221,
          172,
          2,
          51,
          88,
          10,
          10,
          114,
          202,
          53,
          242
        ], <int>[
          45,
          197,
          80,
          180,
          156,
          186,
          188
        ], <int>[
          86,
          99,
          68,
          71,
          233,
          64,
          0,
          130,
          173,
          230,
          133,
          0,
          93,
          120,
          244,
          247
        ])];
        final l71PVmbMsU9b = lCW73ub6xV91[_obfStr(<int>[
                  229,
                  198,
                  97,
                  72,
                  74,
                  222,
                  42,
                  96,
                  186,
                  162,
                  99,
                  233
                ], <int>[
                  242,
                  166,
                  218
                ], <int>[
                  71,
                  56,
                  101,
                  121,
                  254,
                  135,
                  118,
                  159,
                  190,
                  149,
                  78,
                  223,
                  122,
                  107,
                  177,
                  108
                ])] !=
                null
            ? Uri.decodeComponent(lCW73ub6xV91[_obfStr(<int>[
                228,
                134,
                245,
                138,
                242,
                65,
                10,
                123,
                107,
                134,
                164,
                116
              ], <int>[
                101,
                172,
                20
              ], <int>[
                191,
                75,
                248,
                189,
                2,
                67,
                186,
                123,
                153,
                52,
                15,
                179,
                69,
                111,
                115,
                57
              ])]!)
            : '';
        if (l71PVmbMsU9b.isEmpty) return;
        final lHE8TncxwIiL = Uri.parse(l71PVmbMsU9b);
        if (lkShtbaKh27 ==
            _obfStr(<int>[
              255,
              103,
              43,
              242,
              50,
              154,
              234,
              184,
              33,
              33,
              27,
              69
            ], <int>[
              101
            ], <int>[
              112,
              80,
              2,
              110,
              45,
              16,
              237,
              123,
              6,
              156,
              23,
              145,
              3,
              89,
              159,
              98
            ])) {
          // 外部浏览器
          await _m6BQbtgYxRg(lHE8TncxwIiL);
        } else if (lkShtbaKh27 ==
            _obfStr(<int>[
              101,
              240,
              188,
              237,
              116,
              220,
              163,
              205,
              137,
              11,
              86,
              130
            ], <int>[
              4
            ], <int>[
              115,
              196,
              43,
              101,
              221,
              84,
              80,
              155,
              133,
              26,
              192,
              58,
              253,
              34,
              195,
              159
            ])) {
          // 游戏（占位处理：记录日志即可）
          final lfRA7jcCCRfZ = lHE8TncxwIiL.queryParameters[_obfStr(<int>[
            240,
            129,
            195,
            118,
            140,
            213,
            42,
            149,
            36,
            84,
            32,
            199
          ], <int>[
            221,
            146,
            219,
            103,
            69,
            155,
            170,
            153
          ], <int>[
            13,
            221,
            175,
            225,
            4,
            40,
            232,
            25,
            34,
            250,
            205,
            242,
            71,
            51,
            26,
            30
          ])];
          vnjXehcyxKuH.i('openGame joy_name=$lfRA7jcCCRfZ, url=$lHE8TncxwIiL');
          // TODO: 集成游戏打开逻辑（useGame.openGame）
        } else {
          // 内部浏览器（使用 url_launcher 的 in-app 模式）
          final lIQwGibDfcA2 = txzhULU2syw.currentLanguage;
          final lMNpucuxq9P = _mJxzLKbAYhcE(
              lHE8TncxwIiL,
              _obfStr(<int>[
                63,
                253,
                172,
                79,
                48,
                237,
                56,
                241,
                148,
                137,
                70,
                115
              ], <int>[
                50,
                29,
                126,
                115,
                107,
                186,
                216,
                204
              ], <int>[
                39,
                139,
                159,
                132,
                24,
                174,
                226,
                230,
                67,
                195,
                26,
                98,
                180,
                121,
                145,
                81
              ]),
              lIQwGibDfcA2);
          await _m01HyK1vMXS(lMNpucuxq9P);
        }
      }
    } catch (e, s) {
      vnjXehcyxKuH.e('处理 Banner 点击失败: $e', e, s);
    }
  }

  Uri _mJxzLKbAYhcE(
      Uri pmN1qrbKrgjz, String p7hG5VApfzK, String pIJTBYbm4Jkab) {
    final l3Rtvva1TWS = Map<String, dynamic>.from(pmN1qrbKrgjz.queryParameters);
    l3Rtvva1TWS[p7hG5VApfzK] = pIJTBYbm4Jkab;
    return pmN1qrbKrgjz.replace(queryParameters: l3Rtvva1TWS);
  }

  Future<void> _m6BQbtgYxRg(Uri pfcfG813H4N) async {
    if (!await launchUrl(pfcfG813H4N, mode: LaunchMode.externalApplication)) {
      vnjXehcyxKuH.w('外部浏览器打开失败: $pfcfG813H4N');
    }
  }

  Future<void> _m01HyK1vMXS(Uri pvjuRccr2agA) async {
    final lBRwDIbvSwao = await launchUrl(
      pvjuRccr2agA,
      mode: LaunchMode
          .inAppBrowserView, // iOS SafariVC / Android Chrome Custom Tabs
      webOnlyWindowName: _obfStr(<int>[
        245,
        39,
        130,
        68,
        21,
        143,
        59,
        60,
        53,
        163,
        133,
        83
      ], <int>[
        228,
        117,
        198,
        146,
        230
      ], <int>[
        6,
        74,
        137,
        21,
        105,
        251,
        98,
        57,
        227,
        245,
        190,
        82,
        48,
        126,
        221,
        101
      ]),
    );
    if (!lBRwDIbvSwao) vnjXehcyxKuH.w('内部浏览器打开失败: $pvjuRccr2agA');
  }

  @override
  void dispose() {
    _fOSJAFRsLxi.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasData = _fUnXpDgTS3cb.isNotEmpty;
    if (!hasData) return const SizedBox.shrink();
    final pageCount = _fUnXpDgTS3cb.length;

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
              child: _tOwkAlb34j0H(
                controller: _fOSJAFRsLxi,
                pageCount: pageCount,
                onStart: widget.onInteractionStart,
                onEnd: widget.onInteractionEnd,
                builder: (context) => PageView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _fOSJAFRsLxi,
                  itemCount: pageCount,
                  onPageChanged: (pxXqqXb9pjNX) =>
                      setState(() => _fWPh2Txq9lt = pxXqqXb9pjNX),
                  itemBuilder: (psCiHobLnHv9, phUxSty459V) {
                    final lqEiEEqaNNeb = _fUnXpDgTS3cb[phUxSty459V];
                    final lkAaKzbqljcy = lqEiEEqaNNeb.entrancePic;
                    return GestureDetector(
                      onTap: () => _mvoGer9ffYp(lqEiEEqaNNeb),
                      child: lkAaKzbqljcy.isEmpty
                          ? const _tCCLoQb71Sxdb()
                          : ExtendedImage.network(
                              lkAaKzbqljcy,
                              fit: BoxFit.cover,
                              cache: true,
                              loadStateChanged: (pMiAQkbDslOd) {
                                switch (pMiAQkbDslOd.extendedImageLoadState) {
                                  case LoadState.loading:
                                    return const _tCCLoQb71Sxdb();
                                  case LoadState.failed:
                                    return const _tCCLoQb71Sxdb();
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
                child: _tVLLZDh5ahO(
                  length: pageCount,
                  index: _fWPh2Txq9lt,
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
class _tCCLoQb71Sxdb extends StatelessWidget {
  const _tCCLoQb71Sxdb();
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
class _tVLLZDh5ahO extends StatelessWidget {
  const _tVLLZDh5ahO({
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
class _tOwkAlb34j0H extends StatefulWidget {
  const _tOwkAlb34j0H({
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
  State<_tOwkAlb34j0H> createState() => _tixd3jbeXR2fb();
}

class _tixd3jbeXR2fb extends State<_tOwkAlb34j0H> {
  double? _feJoOYbLGlTg;
  double _fBa5wTbBnfcq = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (details) {
        widget.onStart?.call();
        _feJoOYbLGlTg = widget.controller.hasClients
            ? widget.controller.position.pixels
            : 0.0;
        _fBa5wTbBnfcq = 0;
      },
      onHorizontalDragUpdate: (details) {
        if (_feJoOYbLGlTg == null || !widget.controller.hasClients) return;
        _fBa5wTbBnfcq += details.delta.dx;
        final target = (_feJoOYbLGlTg! - _fBa5wTbBnfcq)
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
          if (_fBa5wTbBnfcq.abs() > threshold) {
            if (_fBa5wTbBnfcq > 0) {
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
          _feJoOYbLGlTg = null;
          _fBa5wTbBnfcq = 0;
        }
      },
      onHorizontalDragCancel: () {
        widget.onEnd?.call();
        _feJoOYbLGlTg = null;
        _fBa5wTbBnfcq = 0;
      },
      child: Builder(builder: widget.builder),
    );
  }
}
