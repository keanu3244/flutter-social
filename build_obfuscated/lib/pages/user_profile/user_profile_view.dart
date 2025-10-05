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

class tEEgwkc2hOtI extends StatefulWidget {
  const tEEgwkc2hOtI({super.key});

  @override
  State<tEEgwkc2hOtI> createState() => _tnv27n3SVKM();
}

class _tnv27n3SVKM extends State<tEEgwkc2hOtI> {
  late final String _fpmQxDEw9P8;
  late final t7Zt5EfMHqW _fLbqsPZPy3A;
  final PageController _fJxuEacVAujM = PageController();
  int _f9aVhvb6zTLib = 0;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Map) {
      _fpmQxDEw9P8 = (args[_obfStr(<int>[
                164,
                124,
                225,
                255,
                16,
                141,
                67,
                53,
                15,
                197,
                67,
                165
              ], <int>[
                29,
                240,
                79
              ], <int>[
                193,
                76,
                239,
                92,
                116,
                132,
                206,
                176,
                191,
                155,
                141,
                180,
                198,
                55,
                213,
                157
              ])] ??
              args[_obfStr(<int>[
                36,
                15,
                112,
                12,
                146,
                15,
                209,
                138,
                223,
                26,
                202,
                196
              ], <int>[
                28,
                93,
                110
              ], <int>[
                2,
                93,
                166,
                202,
                5,
                50,
                155,
                221,
                9,
                71,
                217,
                203,
                157,
                188,
                120,
                245
              ])] ??
              _obfStr(<int>[
                26,
                156,
                235,
                42,
                20,
                202,
                43,
                119,
                231,
                175,
                236,
                32
              ], <int>[
                31,
                127,
                20,
                150,
                176,
                220,
                95,
                89,
                134,
                141,
                122,
                12,
                30,
                26,
                228,
                126,
                71,
                12,
                25,
                118
              ], <int>[
                40,
                223,
                60,
                189,
                39,
                55,
                48,
                159,
                138,
                94,
                219,
                199,
                85,
                93,
                16,
                58
              ]))
          .toString();
    } else {
      _fpmQxDEw9P8 = _obfStr(<int>[
        65,
        119,
        235,
        102,
        222,
        113,
        82,
        196,
        43,
        226,
        143,
        80
      ], <int>[
        105,
        95,
        135,
        62,
        233,
        243,
        51,
        5,
        150,
        239,
        252,
        13,
        75,
        10,
        194,
        13,
        56,
        69,
        243,
        51
      ], <int>[
        210,
        37,
        171,
        233,
        195,
        41,
        104,
        145,
        175,
        64,
        77,
        115,
        115,
        188,
        58,
        242
      ]);
    }
    _fLbqsPZPy3A = Get.find<t7Zt5EfMHqW>(tag: _fpmQxDEw9P8);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final info = _fLbqsPZPy3A.user.value;
        final status = _fLbqsPZPy3A.onlineStatus.value;
        final portrait = info?.portrait ?? '';
        final albums = _fLbqsPZPy3A.albums;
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
                            controller: _fJxuEacVAujM,
                            itemCount: albums.length,
                            onPageChanged: (puilIjbBso2S) =>
                                setState(() => _f9aVhvb6zTLib = puilIjbBso2S),
                            itemBuilder: (powED9bfdiLU, pHcqlesA1RJ) {
                              final lmH49fPeeugb = albums[pHcqlesA1RJ].pic;
                              return ExtendedImage.network(
                                lmH49fPeeugb,
                                fit: BoxFit.cover,
                                cache: true,
                                loadStateChanged: (pIp4k2b6jUleb) {
                                  switch (
                                      pIp4k2b6jUleb.extendedImageLoadState) {
                                    case LoadState.loading:
                                      return const _tGNMLUb5TK0t();
                                    case LoadState.failed:
                                      return const _tGNMLUb5TK0t();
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
                              child: _tVmBRlIA0k8(
                                data: albums,
                                i: _f9aVhvb6zTLib,
                                pageController: _fJxuEacVAujM,
                              ),
                            ),
                        ],
                      )
                    : portrait.isEmpty
                        ? const _tGNMLUb5TK0t()
                        : ExtendedImage.network(
                            portrait,
                            fit: BoxFit.cover,
                            cache: true,
                            loadStateChanged: (pqD3EtbhE4tW) {
                              switch (pqD3EtbhE4tW.extendedImageLoadState) {
                                case LoadState.loading:
                                  return const _tGNMLUb5TK0t();
                                case LoadState.failed:
                                  return const _tGNMLUb5TK0t();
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
                          _tD32cQyfh5o(
                            userInfo: info,
                            status: status?.clientShow,
                          ),
                          Container(
                            padding: const EdgeInsets.only(top: 16),
                            child: _tRhvcgphLcl(description: info.description),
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
                      tLr9G3OziNf.buttonColorPrimaryBtnDefault,
                      tLr9G3OziNf.orangeOrange4,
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
                      t04d77UscPe.video.tr,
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
    _fJxuEacVAujM.dispose();
    super.dispose();
  }
}

class _t0bVrpcE8fTab extends StatelessWidget {
  const _t0bVrpcE8fTab({required this.icon, required this.onPressed});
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

class _tD32cQyfh5o extends StatelessWidget {
  const _tD32cQyfh5o({required this.userInfo, this.status});
  final tvgsvvbO9lMhb userInfo;
  final t7OO7ibCaNMQ? status;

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
                  color: tLr9G3OziNf.textColorText10,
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
                      color: userInfo.gender == egBeXGIyE5eb.ev2HgHglyAN8
                          ? tLr9G3OziNf.secondaryColorSecondaryRed
                          : tLr9G3OziNf.v05BuleV05Bule6,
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
                          userInfo.gender == egBeXGIyE5eb.ev2HgHglyAN8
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
                            color: tLr9G3OziNf.textColorText0,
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
                color: tLr9G3OziNf.fillColorFillGrey1,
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
                      color: tLr9G3OziNf.primaryColorPrimaryLightDefault,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _obfStr(<int>[
                        191,
                        33,
                        11,
                        112,
                        222,
                        102,
                        71,
                        178,
                        156,
                        108,
                        129,
                        228
                      ], <int>[
                        78,
                        23
                      ], <int>[
                        167,
                        227,
                        13,
                        68,
                        83,
                        187,
                        95,
                        160,
                        195,
                        169,
                        96,
                        157,
                        175,
                        83,
                        235,
                        83
                      ]),
                      style: TextStyle(
                        fontSize: 12,
                        color: tLr9G3OziNf.primaryColorPrimary,
                      ),
                    ),
                  ),
                  Text(
                    userInfo.uid.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      color: tLr9G3OziNf.textColorText8,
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
                ).then((pd71zXbraoTX) {
                  SmartDialog.showToast(
                    t04d77UscPe.copySuccess.trParams({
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
              color: tLr9G3OziNf.fillColorFillGrey3,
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
                                  222,
                                  156,
                                  201,
                                  223,
                                  73,
                                  101,
                                  225,
                                  173,
                                  98,
                                  167,
                                  227,
                                  243
                                ], <int>[
                                  243
                                ], <int>[
                                  50,
                                  223,
                                  49,
                                  29,
                                  91,
                                  8,
                                  39,
                                  76,
                                  220,
                                  210,
                                  32,
                                  2,
                                  102,
                                  239,
                                  170,
                                  195
                                ]),
                                _obfStr(<int>[
                                  253,
                                  44,
                                  48,
                                  184,
                                  182,
                                  151,
                                  147,
                                  17,
                                  8,
                                  61,
                                  152,
                                  147
                                ], <int>[
                                  203,
                                  131,
                                  149,
                                  78
                                ], <int>[
                                  4,
                                  251,
                                  154,
                                  90,
                                  48,
                                  121,
                                  84,
                                  240,
                                  66,
                                  5,
                                  21,
                                  38,
                                  136,
                                  101,
                                  108,
                                  225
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
                    _tkbuMwbq9JmO(colorHex: status?.statusColor),
                    Text(
                      _mfVZcRbMFEGeb,
                      style: TextStyle(
                        fontSize: 12,
                        color: _mvjAsIbX3sih,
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

  String get _mfVZcRbMFEGeb {
    final leyNBtcNp5h4 = status?.showText;
    if (leyNBtcNp5h4 == null || leyNBtcNp5h4.trim().isEmpty)
      return t04d77UscPe.online.tr;
    return leyNBtcNp5h4.trim();
  }

  Color get _mvjAsIbX3sih {
    final lkUZBy6sMP = status?.statusColor;
    if (lkUZBy6sMP == null || lkUZBy6sMP.isEmpty)
      return const Color(0xFF24C18E);
    try {
      final l60j59Cwm0v = int.parse(lkUZBy6sMP.replaceFirst(
          _obfStr(<int>[
            208,
            14,
            199,
            34,
            171,
            238,
            90,
            76,
            170,
            56,
            182,
            211
          ], <int>[
            245
          ], <int>[
            253,
            92,
            184,
            112,
            125,
            86,
            196,
            181,
            82,
            53,
            128,
            10,
            28,
            61,
            82,
            7
          ]),
          _obfStr(<int>[
            49,
            235,
            144,
            26,
            92,
            236,
            216,
            186,
            141,
            179,
            170,
            140
          ], <int>[
            191,
            41,
            120,
            183
          ], <int>[
            10,
            93,
            180,
            3,
            172,
            41,
            44,
            93,
            0,
            175,
            133,
            238,
            251,
            239,
            92,
            227
          ])));
      return Color(l60j59Cwm0v);
    } catch (_) {
      return const Color(0xFF24C18E);
    }
  }
}

class _tRhvcgphLcl extends StatelessWidget {
  const _tRhvcgphLcl({required this.description});
  final String description;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          t04d77UscPe.personalSignature.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF222222),
          ),
        ),
        Text(
          description.isEmpty ? t04d77UscPe.noData.tr : description,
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

class _tkbuMwbq9JmO extends StatelessWidget {
  const _tkbuMwbq9JmO({this.colorHex});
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
              14,
              17,
              232,
              20,
              232,
              54,
              159,
              34,
              65,
              90,
              41,
              146
            ], <int>[
              47
            ], <int>[
              130,
              200,
              144,
              209,
              41,
              118,
              212,
              78,
              140,
              253,
              110,
              180,
              114,
              211,
              168,
              15
            ]),
            _obfStr(<int>[
              224,
              152,
              168,
              13,
              64,
              56,
              198,
              16,
              16,
              162,
              204,
              221
            ], <int>[
              84,
              35,
              216,
              130
            ], <int>[
              57,
              189,
              238,
              223,
              103,
              254,
              155,
              19,
              127,
              191,
              78,
              42,
              96,
              253,
              213,
              43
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

class _tGNMLUb5TK0t extends StatelessWidget {
  const _tGNMLUb5TK0t();
  @override
  Widget build(BuildContext context) {
    return Container(color: const Color(0xFFEFEFEF));
  }
}

class _tVmBRlIA0k8 extends StatelessWidget {
  const _tVmBRlIA0k8({
    required this.data,
    required this.i,
    required this.pageController,
  });
  final List<tQWmffbIaiJ> data;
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
