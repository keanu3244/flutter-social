import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../data/models/user_models.dart';
import '../../data/models/status_models.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import 'user_profile_logic.dart';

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

class tiAzc1bCcNVC extends StatefulWidget {
  const tiAzc1bCcNVC({super.key});

  @override
  State<tiAzc1bCcNVC> createState() => _tamBhZDHQRM();
}

class _tamBhZDHQRM extends State<tiAzc1bCcNVC> {
  late final String _fkZGVbBd7XI;
  late final t52jqRFVha7 _fOuOMabUjlZ0;
  final PageController _fcVTYuc8lrxQ = PageController();
  int _fudTmjcp5H0L = 0;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Map) {
      _fkZGVbBd7XI = (args[_obfStr(<int>[
                91,
                67,
                62,
                111,
                177,
                128,
                100,
                11,
                251,
                231,
                228,
                180
              ], <int>[
                222,
                158,
                90
              ], <int>[
                213,
                229,
                186,
                84,
                223,
                20,
                133,
                215,
                170,
                121,
                207,
                221,
                62,
                241,
                137,
                56
              ])] ??
              args[_obfStr(<int>[
                72,
                135,
                223,
                241,
                252,
                117,
                61,
                249,
                233,
                21,
                191,
                74
              ], <int>[
                10,
                63,
                114
              ], <int>[
                30,
                241,
                250,
                91,
                145,
                220,
                35,
                129,
                197,
                212,
                202,
                199,
                241,
                90,
                219,
                94
              ])] ??
              _obfStr(<int>[
                120,
                210,
                237,
                46,
                107,
                185,
                148,
                215,
                120,
                97,
                91,
                20
              ], <int>[
                163,
                219,
                1,
                167,
                218,
                213,
                74,
                69,
                182,
                208,
                162,
                152,
                27,
                156,
                217,
                252,
                78,
                35,
                121,
                160
              ], <int>[
                224,
                44,
                132,
                79,
                156,
                132,
                21,
                194,
                254,
                123,
                158,
                250,
                121,
                236,
                249,
                106
              ]))
          .toString();
    } else {
      _fkZGVbBd7XI = _obfStr(<int>[
        28,
        216,
        195,
        163,
        52,
        74,
        219,
        218,
        221,
        255,
        221,
        249
      ], <int>[
        32,
        138,
        251,
        230,
        209,
        80,
        51,
        150,
        40,
        93,
        223,
        253,
        174,
        44,
        52,
        107,
        0,
        234,
        26,
        79
      ], <int>[
        165,
        110,
        233,
        254,
        35,
        176,
        80,
        65,
        184,
        5,
        56,
        155,
        85,
        244,
        178,
        244
      ]);
    }
    _fOuOMabUjlZ0 = Get.find<t52jqRFVha7>(tag: _fkZGVbBd7XI);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final info = _fOuOMabUjlZ0.user.value;
        final status = _fOuOMabUjlZ0.onlineStatus.value;
        final portrait = info?.portrait ?? '';
        final albums = _fOuOMabUjlZ0.albums;
        final screen = MediaQuery.of(context).size;
        final double topHeight = screen.width * 4 / 3; // 比例近似截图
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              // 下拉内容拉伸
              stretch: true,
              // 使 AppBar 与其 bottom 固定在顶部
              pinned: true,
              expandedHeight: topHeight,
              foregroundColor: Colors.white,
              systemOverlayStyle: SystemUiOverlayStyle.light,
              iconTheme: IconThemeData(color: Colors.white, size: 24),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: Assets.images.moreIco.image(
                    width: 24,
                    height: 24,
                    fit: BoxFit.contain,
                    matchTextDirection: true,
                  ),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: albums.isNotEmpty
                    ? Stack(
                        children: [
                          PageView.builder(
                            controller: _fcVTYuc8lrxQ,
                            itemCount: albums.length,
                            onPageChanged: (pZh8TMa10Zfb) =>
                                setState(() => _fudTmjcp5H0L = pZh8TMa10Zfb),
                            itemBuilder: (p2vV0IbkGcpX, p6Dc2y7LQZp) {
                              final leaD3wCO0x9 = albums[p6Dc2y7LQZp].pic;
                              return ExtendedImage.network(
                                leaD3wCO0x9,
                                fit: BoxFit.cover,
                                cache: true,
                                loadStateChanged: (p9Fg2ObwUont) {
                                  switch (p9Fg2ObwUont.extendedImageLoadState) {
                                    case LoadState.loading:
                                      return const _tgalMvbg5u7G();
                                    case LoadState.failed:
                                      return const _tgalMvbg5u7G();
                                    case LoadState.completed:
                                      return null;
                                  }
                                },
                              );
                            },
                          ),
                          // 指示器
                          if (albums.length > 1)
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 30,
                              child: _tyKnBhbT4w2Z(
                                data: albums,
                                i: _fudTmjcp5H0L,
                                pageController: _fcVTYuc8lrxQ,
                              ),
                            ),
                        ],
                      )
                    : portrait.isEmpty
                        ? const _tgalMvbg5u7G()
                        : ExtendedImage.network(
                            portrait,
                            fit: BoxFit.cover,
                            cache: true,
                            loadStateChanged: (pX2mqsc4MFJjb) {
                              switch (pX2mqsc4MFJjb.extendedImageLoadState) {
                                case LoadState.loading:
                                  return const _tgalMvbg5u7G();
                                case LoadState.failed:
                                  return const _tgalMvbg5u7G();
                                case LoadState.completed:
                                  return null;
                              }
                            },
                          ),
              ),
              // 将“卡片”放在 AppBar 的 bottom 中，并稍微上移以产生重叠
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(140),
                child: Column(
                  children: [
                    Container(
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 0,
                  bottom: 16,
                ),
                child: info != null
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _tJhNlu4pwme(
                            userInfo: info,
                            status: status?.clientShow,
                          ),
                          Container(
                            padding: const EdgeInsets.only(top: 16),
                            child: _t83wIiPy2YL(description: info.description),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ],
        );
      }),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 10,
          bottom: 10 + MediaQuery.of(context).padding.bottom,
        ),
        child: Row(
          spacing: 16,
          children: [
            GestureDetector(
              child: Assets.images.chatBtn2.image(
                width: 50,
                height: 50,
                fit: BoxFit.contain,
                matchTextDirection: true,
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      tvk8DE0tZLG.buttonColorPrimaryBtnDefault,
                      tvk8DE0tZLG.orangeOrange4,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(48),
                ),
                child: Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.images.callIco.image(
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      matchTextDirection: true,
                    ),
                    Text(
                      t6OiTSG7jKr.video.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _fcVTYuc8lrxQ.dispose();
    super.dispose();
  }
}

class _tFjPCCbYf2ty extends StatelessWidget {
  const _tFjPCCbYf2ty({required this.icon, required this.onPressed});
  final IconData icon;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black45,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, color: Colors.white, size: 18),
        ),
      ),
    );
  }
}

class _tJhNlu4pwme extends StatelessWidget {
  const _tJhNlu4pwme({required this.userInfo, this.status});
  final tAZ5r0bEhciV userInfo;
  final tRX9qOgNg6q? status;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: userInfo.nick,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: tvk8DE0tZLG.textColorText10,
                ),
              ),
              WidgetSpan(child: SizedBox(width: 5)),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: IntrinsicWidth(
                  child: Container(
                    height: 16,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: userInfo.gender == exoecsphlMb.evfNjFKt5bHf
                          ? tvk8DE0tZLG.secondaryColorSecondaryRed
                          : tvk8DE0tZLG.v05BuleV05Bule6,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      spacing: 2,
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          userInfo.gender == exoecsphlMb.evfNjFKt5bHf
                              ? Assets.images.femaleIco.path
                              : Assets.images.maleIco.path,
                          width: 12,
                          height: 12,
                          fit: BoxFit.contain,
                          matchTextDirection: true,
                        ),
                        Text(
                          userInfo.age.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            color: tvk8DE0tZLG.textColorText0,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              WidgetSpan(child: SizedBox(width: 5)),
              if (userInfo.countryFlag.isNotEmpty)
                WidgetSpan(
                  child: ExtendedImage.network(
                    userInfo.countryFlag,
                    width: 16,
                    fit: BoxFit.contain,
                    cache: true,
                  ),
                ),
            ],
          ),
        ),
        Row(
          spacing: 8,
          children: [
            Container(
              height: 18,
              decoration: BoxDecoration(
                color: tvk8DE0tZLG.fillColorFillGrey1,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Row(
                spacing: 3,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: tvk8DE0tZLG.primaryColorPrimaryLightDefault,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _obfStr(<int>[
                        210,
                        196,
                        163,
                        189,
                        38,
                        190,
                        191,
                        209,
                        119,
                        217,
                        65,
                        255
                      ], <int>[
                        145,
                        46
                      ], <int>[
                        168,
                        104,
                        126,
                        104,
                        151,
                        243,
                        232,
                        76,
                        182,
                        33,
                        73,
                        114,
                        13,
                        36,
                        229,
                        92
                      ]),
                      style: TextStyle(
                        fontSize: 12,
                        color: tvk8DE0tZLG.primaryColorPrimary,
                      ),
                    ),
                  ),
                  Text(
                    userInfo.uid.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      color: tvk8DE0tZLG.textColorText8,
                      height: 1,
                    ),
                  ),
                  SizedBox(width: 6),
                ],
              ),
            ),
            // copy icon
            GestureDetector(
              onTap: () {
                Clipboard.setData(
                  ClipboardData(text: userInfo.uid.toString()),
                ).then((pvrDZ5bjBowx) {
                  SmartDialog.showToast(
                    t6OiTSG7jKr.copySuccess.trParams({
                      'text': userInfo.uid.toString(),
                    }),
                  );
                });
              },
              child: Assets.images.copyIco.image(
                width: 16,
                height: 16,
                fit: BoxFit.contain,
                matchTextDirection: true,
              ),
            ),
            Container(
              width: 2,
              height: 10,
              color: tvk8DE0tZLG.fillColorFillGrey3,
            ),
            if (status != null)
              Container(
                height: 16,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: status!.statusBgColor.isEmpty
                      ? const Color(0xFF24C18E)
                      : Color(
                          int.parse(
                            status!.statusBgColor.replaceFirst(
                                _obfStr(<int>[
                                  11,
                                  109,
                                  129,
                                  7,
                                  83,
                                  215,
                                  222,
                                  226,
                                  211,
                                  27,
                                  134,
                                  10
                                ], <int>[
                                  62
                                ], <int>[
                                  246,
                                  64,
                                  128,
                                  25,
                                  251,
                                  235,
                                  25,
                                  151,
                                  102,
                                  52,
                                  97,
                                  213,
                                  165,
                                  154,
                                  179,
                                  163
                                ]),
                                _obfStr(<int>[
                                  159,
                                  61,
                                  110,
                                  166,
                                  3,
                                  133,
                                  62,
                                  93,
                                  106,
                                  2,
                                  176,
                                  196
                                ], <int>[
                                  102,
                                  222,
                                  216,
                                  203
                                ], <int>[
                                  111,
                                  72,
                                  208,
                                  25,
                                  193,
                                  24,
                                  158,
                                  137,
                                  33,
                                  164,
                                  47,
                                  226,
                                  103,
                                  74,
                                  152,
                                  116
                                ])),
                          ),
                        ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  spacing: 3,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _t2XpYsbKJ6zO(colorHex: status?.statusColor),
                    Text(
                      _mKc8UacRjoXk,
                      style: TextStyle(
                        fontSize: 12,
                        color: _mDhprJbMTyXT,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  String get _mKc8UacRjoXk {
    final ltaciNbafgyV = status?.showText;
    if (ltaciNbafgyV == null || ltaciNbafgyV.trim().isEmpty)
      return t6OiTSG7jKr.online.tr;
    return ltaciNbafgyV.trim();
  }

  Color get _mDhprJbMTyXT {
    final l7gNLg9mOUg = status?.statusColor;
    if (l7gNLg9mOUg == null || l7gNLg9mOUg.isEmpty)
      return const Color(0xFF24C18E);
    try {
      final lGSs1STLqJn = int.parse(l7gNLg9mOUg.replaceFirst(
          _obfStr(<int>[
            35,
            77,
            142,
            103,
            63,
            159,
            1,
            100,
            91,
            17,
            32,
            119
          ], <int>[
            153
          ], <int>[
            14,
            174,
            221,
            239,
            141,
            215,
            231,
            73,
            250,
            4,
            60,
            138,
            230,
            109,
            240,
            195
          ]),
          _obfStr(<int>[
            112,
            43,
            40,
            92,
            151,
            180,
            158,
            130,
            210,
            248,
            215,
            184
          ], <int>[
            156,
            230,
            109,
            170
          ], <int>[
            228,
            161,
            251,
            241,
            24,
            248,
            197,
            100,
            10,
            114,
            42,
            139,
            102,
            8,
            166,
            187
          ])));
      return Color(lGSs1STLqJn);
    } catch (_) {
      return const Color(0xFF24C18E);
    }
  }
}

class _t83wIiPy2YL extends StatelessWidget {
  const _t83wIiPy2YL({required this.description});
  final String description;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          t6OiTSG7jKr.personalSignature.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF222222),
          ),
        ),
        Text(
          description.isEmpty ? t6OiTSG7jKr.noData.tr : description,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF666666),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _t2XpYsbKJ6zO extends StatelessWidget {
  const _t2XpYsbKJ6zO({this.colorHex});
  final String? colorHex;
  @override
  Widget build(BuildContext context) {
    Color color;
    if (colorHex == null || colorHex!.isEmpty) {
      color = const Color(0xFF24C18E);
    } else {
      try {
        color = Color(int.parse(colorHex!.replaceFirst(
            _obfStr(<int>[
              125,
              135,
              245,
              230,
              61,
              2,
              13,
              108,
              16,
              203,
              97,
              12
            ], <int>[
              66
            ], <int>[
              34,
              56,
              31,
              211,
              172,
              12,
              80,
              248,
              83,
              33,
              118,
              59,
              2,
              175,
              232,
              137
            ]),
            _obfStr(<int>[
              82,
              59,
              113,
              203,
              214,
              217,
              100,
              11,
              221,
              59,
              16,
              250
            ], <int>[
              8,
              14,
              115,
              25
            ], <int>[
              216,
              223,
              114,
              110,
              220,
              116,
              116,
              178,
              201,
              192,
              105,
              79,
              58,
              196,
              175,
              19
            ]))));
      } catch (_) {
        color = const Color(0xFF24C18E);
      }
    }
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _tgalMvbg5u7G extends StatelessWidget {
  const _tgalMvbg5u7G();
  @override
  Widget build(BuildContext context) {
    return Container(color: const Color(0xFFEFEFEF));
  }
}

class _tyKnBhbT4w2Z extends StatelessWidget {
  const _tyKnBhbT4w2Z({
    required this.data,
    required this.i,
    required this.pageController,
  });
  final List<tKcBO2mrCM1> data;
  final int i;
  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 36,
      child: Align(
        alignment: Alignment.centerRight,
        child: ListView.builder(
          itemCount: data.length,
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final active = i == index;
            final double size = 36;
            final double radius = 8;
            final item = data[index];
            final pic = item.pic;
            return GestureDetector(
              onTap: () {
                pageController.jumpToPage(index);
              },
              child: Opacity(
                opacity: active ? 1 : 0.4,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius),
                    border: active
                        ? Border.all(color: Colors.white, width: 2)
                        : null,
                    image: DecorationImage(
                      image: ExtendedNetworkImageProvider(pic, cache: true),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
