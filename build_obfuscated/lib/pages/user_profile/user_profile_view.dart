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

class tlBWeGbL2ruC extends StatefulWidget {
  const tlBWeGbL2ruC({super.key});

  @override
  State<tlBWeGbL2ruC> createState() => _tGyQqUHUZZw();
}

class _tGyQqUHUZZw extends State<tlBWeGbL2ruC> {
  late final String _fMbX2nCmxcL;
  late final tZnyncDUD1N _ffAWoStodFv;
  final PageController _fpT1MncxkCiN = PageController();
  int _fbAiQsbPJbMab = 0;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Map) {
      _fMbX2nCmxcL = (args[_obfStr(<int>[
                88,
                129,
                101,
                67,
                43,
                154,
                198,
                97,
                177,
                238,
                147,
                218
              ], <int>[
                173,
                125,
                153
              ], <int>[
                196,
                39,
                202,
                242,
                228,
                99,
                235,
                255,
                155,
                158,
                179,
                112,
                47,
                58,
                146,
                117
              ])] ??
              args[_obfStr(<int>[
                212,
                130,
                157,
                108,
                177,
                169,
                15,
                233,
                187,
                128,
                237,
                239
              ], <int>[
                14,
                108,
                62
              ], <int>[
                64,
                120,
                171,
                128,
                22,
                129,
                6,
                60,
                178,
                28,
                187,
                159,
                112,
                27,
                32,
                105
              ])] ??
              _obfStr(<int>[
                66,
                236,
                56,
                63,
                145,
                46,
                76,
                223,
                194,
                224,
                63,
                152
              ], <int>[
                203,
                114,
                76,
                59,
                152,
                74,
                155,
                139,
                224,
                183,
                206,
                7,
                225,
                52,
                62,
                151,
                152,
                240,
                233,
                176
              ], <int>[
                252,
                145,
                150,
                10,
                193,
                215,
                64,
                122,
                22,
                190,
                104,
                142,
                104,
                246,
                124,
                32
              ]))
          .toString();
    } else {
      _fMbX2nCmxcL = _obfStr(<int>[
        156,
        43,
        127,
        36,
        56,
        162,
        251,
        182,
        113,
        64,
        66,
        217
      ], <int>[
        61,
        172,
        20,
        147,
        53,
        167,
        4,
        207,
        140,
        190,
        35,
        116,
        136,
        87,
        33,
        251,
        165,
        38,
        245,
        14
      ], <int>[
        55,
        168,
        14,
        183,
        41,
        26,
        170,
        136,
        111,
        26,
        232,
        14,
        226,
        127,
        227,
        41
      ]);
    }
    _ffAWoStodFv = Get.find<tZnyncDUD1N>(tag: _fMbX2nCmxcL);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final info = _ffAWoStodFv.user.value;
        final status = _ffAWoStodFv.onlineStatus.value;
        final portrait = info?.portrait ?? '';
        final albums = _ffAWoStodFv.albums;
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
                            controller: _fpT1MncxkCiN,
                            itemCount: albums.length,
                            onPageChanged: (pmASR1CizRL) =>
                                setState(() => _fbAiQsbPJbMab = pmASR1CizRL),
                            itemBuilder: (pk8Arncnsirbb, pmsfthaVCeD) {
                              final levP1FstTVT = albums[pmsfthaVCeD].pic;
                              return ExtendedImage.network(
                                levP1FstTVT,
                                fit: BoxFit.cover,
                                cache: true,
                                loadStateChanged: (pHw32DbG8Drb) {
                                  switch (pHw32DbG8Drb.extendedImageLoadState) {
                                    case LoadState.loading:
                                      return const _tphXcKbg3V2gb();
                                    case LoadState.failed:
                                      return const _tphXcKbg3V2gb();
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
                              child: _tP0OiRLzu7Z(
                                data: albums,
                                i: _fbAiQsbPJbMab,
                                pageController: _fpT1MncxkCiN,
                              ),
                            ),
                        ],
                      )
                    : portrait.isEmpty
                        ? const _tphXcKbg3V2gb()
                        : ExtendedImage.network(
                            portrait,
                            fit: BoxFit.cover,
                            cache: true,
                            loadStateChanged: (paMUg4bao3Jib) {
                              switch (paMUg4bao3Jib.extendedImageLoadState) {
                                case LoadState.loading:
                                  return const _tphXcKbg3V2gb();
                                case LoadState.failed:
                                  return const _tphXcKbg3V2gb();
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
                          _t7YEqbbjnIgS(
                            userInfo: info,
                            status: status?.clientShow,
                          ),
                          Container(
                            padding: const EdgeInsets.only(top: 16),
                            child: _tq8ZlJBPfhg(description: info.description),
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
                      tz1sjEkoScd.buttonColorPrimaryBtnDefault,
                      tz1sjEkoScd.orangeOrange4,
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
                      tisVcXJ1jBw.video.tr,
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
    _fpT1MncxkCiN.dispose();
    super.dispose();
  }
}

class _twoslSbjKqdn extends StatelessWidget {
  const _twoslSbjKqdn({required this.icon, required this.onPressed});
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

class _t7YEqbbjnIgS extends StatelessWidget {
  const _t7YEqbbjnIgS({required this.userInfo, this.status});
  final thAeTqcsThO1 userInfo;
  final tSrXPsciX6q? status;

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
                  color: tz1sjEkoScd.textColorText10,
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
                      color: userInfo.gender == eiDm3MDihmZ.ev0pUxYE89h1
                          ? tz1sjEkoScd.secondaryColorSecondaryRed
                          : tz1sjEkoScd.v05BuleV05Bule6,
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
                          userInfo.gender == eiDm3MDihmZ.ev0pUxYE89h1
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
                            color: tz1sjEkoScd.textColorText0,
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
                color: tz1sjEkoScd.fillColorFillGrey1,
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
                      color: tz1sjEkoScd.primaryColorPrimaryLightDefault,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _obfStr(<int>[
                        184,
                        110,
                        152,
                        249,
                        98,
                        8,
                        63,
                        170,
                        68,
                        224,
                        43,
                        1
                      ], <int>[
                        239,
                        71
                      ], <int>[
                        230,
                        1,
                        228,
                        115,
                        75,
                        164,
                        58,
                        105,
                        115,
                        218,
                        79,
                        192,
                        228,
                        172,
                        32,
                        10
                      ]),
                      style: TextStyle(
                        fontSize: 12,
                        color: tz1sjEkoScd.primaryColorPrimary,
                      ),
                    ),
                  ),
                  Text(
                    userInfo.uid.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      color: tz1sjEkoScd.textColorText8,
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
                ).then((pBjwj0buga5eb) {
                  SmartDialog.showToast(
                    tisVcXJ1jBw.copySuccess.trParams({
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
              color: tz1sjEkoScd.fillColorFillGrey3,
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
                                  136,
                                  172,
                                  61,
                                  189,
                                  251,
                                  124,
                                  230,
                                  197,
                                  202,
                                  116,
                                  133,
                                  49
                                ], <int>[
                                  97
                                ], <int>[
                                  82,
                                  195,
                                  164,
                                  113,
                                  13,
                                  3,
                                  204,
                                  5,
                                  101,
                                  73,
                                  87,
                                  53,
                                  88,
                                  103,
                                  162,
                                  130
                                ]),
                                _obfStr(<int>[
                                  177,
                                  203,
                                  235,
                                  230,
                                  200,
                                  131,
                                  153,
                                  248,
                                  213,
                                  124,
                                  32,
                                  64
                                ], <int>[
                                  243,
                                  173,
                                  84,
                                  170
                                ], <int>[
                                  97,
                                  218,
                                  43,
                                  30,
                                  74,
                                  180,
                                  224,
                                  255,
                                  202,
                                  219,
                                  69,
                                  246,
                                  36,
                                  171,
                                  199,
                                  214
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
                    _t0RwtEbiZu7N(colorHex: status?.statusColor),
                    Text(
                      _mgVkKAbLTGtkb,
                      style: TextStyle(
                        fontSize: 12,
                        color: _mRFacfcE9EZD,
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

  String get _mgVkKAbLTGtkb {
    final lSBRO8blXisib = status?.showText;
    if (lSBRO8blXisib == null || lSBRO8blXisib.trim().isEmpty)
      return tisVcXJ1jBw.online.tr;
    return lSBRO8blXisib.trim();
  }

  Color get _mRFacfcE9EZD {
    final lg9DBT6MWY3 = status?.statusColor;
    if (lg9DBT6MWY3 == null || lg9DBT6MWY3.isEmpty)
      return const Color(0xFF24C18E);
    try {
      final lYr3Vi7Qkgjb = int.parse(lg9DBT6MWY3.replaceFirst(
          _obfStr(<int>[
            21,
            43,
            245,
            206,
            125,
            59,
            117,
            168,
            22,
            205,
            142,
            104
          ], <int>[
            248
          ], <int>[
            16,
            75,
            229,
            87,
            221,
            8,
            100,
            64,
            44,
            114,
            145,
            98,
            205,
            43,
            154,
            174
          ]),
          _obfStr(<int>[
            210,
            10,
            146,
            245,
            125,
            198,
            143,
            57,
            161,
            97,
            60,
            97
          ], <int>[
            76,
            13,
            199,
            107
          ], <int>[
            207,
            84,
            103,
            173,
            99,
            23,
            198,
            96,
            225,
            72,
            169,
            73,
            121,
            232,
            207,
            3
          ])));
      return Color(lYr3Vi7Qkgjb);
    } catch (_) {
      return const Color(0xFF24C18E);
    }
  }
}

class _tq8ZlJBPfhg extends StatelessWidget {
  const _tq8ZlJBPfhg({required this.description});
  final String description;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          tisVcXJ1jBw.personalSignature.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF222222),
          ),
        ),
        Text(
          description.isEmpty ? tisVcXJ1jBw.noData.tr : description,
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

class _t0RwtEbiZu7N extends StatelessWidget {
  const _t0RwtEbiZu7N({this.colorHex});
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
              246,
              18,
              168,
              156,
              255,
              49,
              234,
              91,
              45,
              114,
              160,
              12
            ], <int>[
              117
            ], <int>[
              185,
              0,
              40,
              34,
              60,
              233,
              123,
              79,
              184,
              82,
              1,
              185,
              38,
              151,
              160,
              253
            ]),
            _obfStr(<int>[
              226,
              241,
              17,
              119,
              128,
              83,
              251,
              102,
              92,
              110,
              202,
              67
            ], <int>[
              162,
              15,
              190,
              53
            ], <int>[
              214,
              229,
              16,
              136,
              39,
              134,
              110,
              178,
              133,
              127,
              7,
              194,
              109,
              51,
              210,
              92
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

class _tphXcKbg3V2gb extends StatelessWidget {
  const _tphXcKbg3V2gb();
  @override
  Widget build(BuildContext context) {
    return Container(color: const Color(0xFFEFEFEF));
  }
}

class _tP0OiRLzu7Z extends StatelessWidget {
  const _tP0OiRLzu7Z({
    required this.data,
    required this.i,
    required this.pageController,
  });
  final List<tnlbuySGiYY> data;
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
