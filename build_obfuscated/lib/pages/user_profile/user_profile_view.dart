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

class tQDEvXbnA6ly extends StatefulWidget {
  const tQDEvXbnA6ly({super.key});

  @override
  State<tQDEvXbnA6ly> createState() => _tMeeBiEvdhp();
}

class _tMeeBiEvdhp extends State<tQDEvXbnA6ly> {
  late final String _fOaSyhbgrtoY;
  late final tBtyr3f8cUo _f5TZjcbQLQReb;
  final PageController _fDDR2obn06tf = PageController();
  int _f4T5hEb0g0Ol = 0;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Map) {
      _fOaSyhbgrtoY = (args[_obfStr(<int>[
                50,
                162,
                239,
                163,
                42,
                212,
                18,
                212,
                20,
                105,
                14,
                11
              ], <int>[
                0,
                78,
                229
              ], <int>[
                26,
                178,
                40,
                254,
                21,
                21,
                215,
                157,
                30,
                128,
                67,
                156,
                62,
                48,
                57,
                0
              ])] ??
              args[_obfStr(<int>[
                136,
                55,
                212,
                205,
                110,
                32,
                102,
                203,
                21,
                59,
                53,
                167
              ], <int>[
                212,
                93,
                110
              ], <int>[
                57,
                216,
                218,
                34,
                248,
                47,
                62,
                75,
                150,
                9,
                117,
                120,
                149,
                117,
                16,
                194
              ])] ??
              _obfStr(<int>[
                215,
                124,
                178,
                187,
                246,
                160,
                10,
                124,
                189,
                40,
                159,
                100
              ], <int>[
                153,
                203,
                138,
                29,
                153,
                56,
                177,
                110,
                189,
                231,
                92,
                165,
                86,
                70,
                13,
                203,
                242,
                102,
                253,
                66
              ], <int>[
                73,
                34,
                182,
                168,
                208,
                30,
                243,
                109,
                80,
                63,
                81,
                41,
                21,
                0,
                125,
                105
              ]))
          .toString();
    } else {
      _fOaSyhbgrtoY = _obfStr(<int>[
        139,
        180,
        237,
        226,
        166,
        227,
        138,
        196,
        160,
        76,
        199,
        26
      ], <int>[
        163,
        53,
        5,
        60,
        206,
        55,
        225,
        22,
        232,
        219,
        207,
        186,
        111,
        246,
        11,
        61,
        20,
        180,
        99,
        32
      ], <int>[
        3,
        232,
        227,
        149,
        98,
        189,
        124,
        13,
        182,
        186,
        221,
        35,
        236,
        57,
        44,
        65
      ]);
    }
    _f5TZjcbQLQReb = Get.find<tBtyr3f8cUo>(tag: _fOaSyhbgrtoY);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final info = _f5TZjcbQLQReb.user.value;
        final status = _f5TZjcbQLQReb.onlineStatus.value;
        final portrait = info?.portrait ?? '';
        final albums = _f5TZjcbQLQReb.albums;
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
                            controller: _fDDR2obn06tf,
                            itemCount: albums.length,
                            onPageChanged: (pXq7udb3QXC5) =>
                                setState(() => _f4T5hEb0g0Ol = pXq7udb3QXC5),
                            itemBuilder: (p7J32xbKqYDy, pEXJNcVycJl) {
                              final lPMxq74vOng = albums[pEXJNcVycJl].pic;
                              return ExtendedImage.network(
                                lPMxq74vOng,
                                fit: BoxFit.cover,
                                cache: true,
                                loadStateChanged: (pvmhYCbwXyAA) {
                                  switch (pvmhYCbwXyAA.extendedImageLoadState) {
                                    case LoadState.loading:
                                      return const _ts1fztbvCMSI();
                                    case LoadState.failed:
                                      return const _ts1fztbvCMSI();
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
                              child: _tOwaipvpE8M(
                                data: albums,
                                i: _f4T5hEb0g0Ol,
                                pageController: _fDDR2obn06tf,
                              ),
                            ),
                        ],
                      )
                    : portrait.isEmpty
                        ? const _ts1fztbvCMSI()
                        : ExtendedImage.network(
                            portrait,
                            fit: BoxFit.cover,
                            cache: true,
                            loadStateChanged: (p9LGYic1tVgL) {
                              switch (p9LGYic1tVgL.extendedImageLoadState) {
                                case LoadState.loading:
                                  return const _ts1fztbvCMSI();
                                case LoadState.failed:
                                  return const _ts1fztbvCMSI();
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
                          _t5BPR9aWnlcb(
                            userInfo: info,
                            status: status?.clientShow,
                          ),
                          Container(
                            padding: const EdgeInsets.only(top: 16),
                            child: _tUlScuQbIBJ(description: info.description),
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
                      tpjps1OZ9Qgb.buttonColorPrimaryBtnDefault,
                      tpjps1OZ9Qgb.orangeOrange4,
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
                      tmECPabagQRf.video.tr,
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
    _fDDR2obn06tf.dispose();
    super.dispose();
  }
}

class _t4aWlacicm2q extends StatelessWidget {
  const _t4aWlacicm2q({required this.icon, required this.onPressed});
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

class _t5BPR9aWnlcb extends StatelessWidget {
  const _t5BPR9aWnlcb({required this.userInfo, this.status});
  final tfsDHRbSDiIH userInfo;
  final tP6OoRapTt4? status;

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
                  color: tpjps1OZ9Qgb.textColorText10,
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
                      color: userInfo.gender == ek6Yit3YmRm.ev93PLhbvVr3w
                          ? tpjps1OZ9Qgb.secondaryColorSecondaryRed
                          : tpjps1OZ9Qgb.v05BuleV05Bule6,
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
                          userInfo.gender == ek6Yit3YmRm.ev93PLhbvVr3w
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
                            color: tpjps1OZ9Qgb.textColorText0,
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
                color: tpjps1OZ9Qgb.fillColorFillGrey1,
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
                      color: tpjps1OZ9Qgb.primaryColorPrimaryLightDefault,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _obfStr(<int>[
                        10,
                        82,
                        42,
                        146,
                        72,
                        139,
                        21,
                        158,
                        34,
                        248,
                        237,
                        230
                      ], <int>[
                        53,
                        30
                      ], <int>[
                        253,
                        181,
                        10,
                        129,
                        94,
                        30,
                        27,
                        207,
                        21,
                        60,
                        63,
                        0,
                        109,
                        112,
                        18,
                        146
                      ]),
                      style: TextStyle(
                        fontSize: 12,
                        color: tpjps1OZ9Qgb.primaryColorPrimary,
                      ),
                    ),
                  ),
                  Text(
                    userInfo.uid.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      color: tpjps1OZ9Qgb.textColorText8,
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
                ).then((pMK6hAbnFmht) {
                  SmartDialog.showToast(
                    tmECPabagQRf.copySuccess.trParams({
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
              color: tpjps1OZ9Qgb.fillColorFillGrey3,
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
                                  42,
                                  171,
                                  212,
                                  18,
                                  219,
                                  82,
                                  201,
                                  81,
                                  228,
                                  208,
                                  15,
                                  181
                                ], <int>[
                                  140
                                ], <int>[
                                  107,
                                  183,
                                  215,
                                  26,
                                  126,
                                  19,
                                  29,
                                  135,
                                  23,
                                  147,
                                  11,
                                  110,
                                  215,
                                  255,
                                  52,
                                  0
                                ]),
                                _obfStr(<int>[
                                  219,
                                  95,
                                  54,
                                  126,
                                  28,
                                  151,
                                  37,
                                  96,
                                  43,
                                  176,
                                  114,
                                  239
                                ], <int>[
                                  129,
                                  166,
                                  202,
                                  177
                                ], <int>[
                                  101,
                                  14,
                                  115,
                                  160,
                                  97,
                                  102,
                                  120,
                                  200,
                                  210,
                                  74,
                                  62,
                                  184,
                                  203,
                                  19,
                                  79,
                                  51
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
                    _tu7yzpctBVRC(colorHex: status?.statusColor),
                    Text(
                      _m4bBufcfeQQs,
                      style: TextStyle(
                        fontSize: 12,
                        color: _mY7MmdcmXzt1,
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

  String get _m4bBufcfeQQs {
    final lQKFk4bS8n65 = status?.showText;
    if (lQKFk4bS8n65 == null || lQKFk4bS8n65.trim().isEmpty)
      return tmECPabagQRf.online.tr;
    return lQKFk4bS8n65.trim();
  }

  Color get _mY7MmdcmXzt1 {
    final lU2n8vtsfx7 = status?.statusColor;
    if (lU2n8vtsfx7 == null || lU2n8vtsfx7.isEmpty)
      return const Color(0xFF24C18E);
    try {
      final l853g4CwDQu = int.parse(lU2n8vtsfx7.replaceFirst(
          _obfStr(<int>[
            123,
            124,
            20,
            27,
            146,
            150,
            133,
            25,
            95,
            82,
            124,
            216
          ], <int>[
            106
          ], <int>[
            210,
            4,
            39,
            112,
            121,
            73,
            79,
            152,
            0,
            245,
            147,
            162,
            92,
            32,
            43,
            167
          ]),
          _obfStr(<int>[
            133,
            130,
            20,
            47,
            220,
            166,
            253,
            216,
            243,
            249,
            194,
            255
          ], <int>[
            123,
            131,
            8,
            133
          ], <int>[
            196,
            241,
            19,
            196,
            146,
            13,
            245,
            93,
            244,
            101,
            203,
            19,
            124,
            89,
            34,
            125
          ])));
      return Color(l853g4CwDQu);
    } catch (_) {
      return const Color(0xFF24C18E);
    }
  }
}

class _tUlScuQbIBJ extends StatelessWidget {
  const _tUlScuQbIBJ({required this.description});
  final String description;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          tmECPabagQRf.personalSignature.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF222222),
          ),
        ),
        Text(
          description.isEmpty ? tmECPabagQRf.noData.tr : description,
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

class _tu7yzpctBVRC extends StatelessWidget {
  const _tu7yzpctBVRC({this.colorHex});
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
              218,
              102,
              223,
              144,
              147,
              215,
              28,
              199,
              55,
              137,
              218,
              153
            ], <int>[
              113
            ], <int>[
              101,
              144,
              250,
              17,
              206,
              241,
              198,
              151,
              91,
              159,
              58,
              189,
              41,
              198,
              157,
              19
            ]),
            _obfStr(<int>[
              58,
              81,
              255,
              53,
              54,
              143,
              48,
              189,
              102,
              158,
              204,
              173
            ], <int>[
              130,
              18,
              203,
              35
            ], <int>[
              91,
              101,
              237,
              239,
              144,
              9,
              26,
              122,
              149,
              233,
              52,
              118,
              75,
              218,
              143,
              91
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

class _ts1fztbvCMSI extends StatelessWidget {
  const _ts1fztbvCMSI();
  @override
  Widget build(BuildContext context) {
    return Container(color: const Color(0xFFEFEFEF));
  }
}

class _tOwaipvpE8M extends StatelessWidget {
  const _tOwaipvpE8M({
    required this.data,
    required this.i,
    required this.pageController,
  });
  final List<tPKrIhbHSnQk> data;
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
