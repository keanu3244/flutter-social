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

class tjyeMtcgvLFo extends StatefulWidget {
  const tjyeMtcgvLFo({super.key});

  @override
  State<tjyeMtcgvLFo> createState() => _tgJ7FcQY782();
}

class _tgJ7FcQY782 extends State<tjyeMtcgvLFo> {
  late final String _ftsmrkbYb0s9;
  late final tBkBzHmboCD _fzxqW5BZDZdb;
  final PageController _fZekcEbgkTrP = PageController();
  int _f2QqQ5bmbqbib = 0;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Map) {
      _ftsmrkbYb0s9 = (args[_obfStr(<int>[
                231,
                173,
                143,
                73,
                47,
                185,
                82,
                202,
                230,
                149,
                199,
                213
              ], <int>[
                184,
                185,
                157
              ], <int>[
                244,
                27,
                182,
                113,
                86,
                249,
                171,
                158,
                249,
                151,
                54,
                255,
                40,
                77,
                225,
                131
              ])] ??
              args[_obfStr(<int>[
                173,
                132,
                96,
                68,
                212,
                154,
                163,
                89,
                107,
                61,
                14,
                253
              ], <int>[
                36,
                148,
                220
              ], <int>[
                189,
                245,
                246,
                205,
                211,
                183,
                171,
                82,
                79,
                166,
                35,
                184,
                128,
                134,
                219,
                202
              ])] ??
              _obfStr(<int>[
                49,
                204,
                162,
                113,
                191,
                18,
                205,
                105,
                140,
                169,
                19,
                64
              ], <int>[
                117,
                210,
                21,
                221,
                207,
                160,
                57,
                138,
                53,
                179,
                133,
                26,
                207,
                30,
                91,
                88,
                211,
                78,
                138,
                46
              ], <int>[
                76,
                193,
                130,
                132,
                223,
                174,
                44,
                56,
                237,
                241,
                70,
                137,
                43,
                166,
                16,
                74
              ]))
          .toString();
    } else {
      _ftsmrkbYb0s9 = _obfStr(<int>[
        106,
        36,
        169,
        1,
        194,
        78,
        54,
        144,
        45,
        39,
        87,
        252
      ], <int>[
        202,
        187,
        144,
        86,
        82,
        220,
        130,
        220,
        171,
        64,
        124,
        57,
        56,
        153,
        71,
        140,
        145,
        184,
        221,
        116
      ], <int>[
        198,
        136,
        84,
        101,
        162,
        169,
        134,
        61,
        157,
        248,
        151,
        176,
        250,
        104,
        245,
        222
      ]);
    }
    _fzxqW5BZDZdb = Get.find<tBkBzHmboCD>(tag: _ftsmrkbYb0s9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final info = _fzxqW5BZDZdb.user.value;
        final status = _fzxqW5BZDZdb.onlineStatus.value;
        final portrait = info?.portrait ?? '';
        final albums = _fzxqW5BZDZdb.albums;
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
                            controller: _fZekcEbgkTrP,
                            itemCount: albums.length,
                            onPageChanged: (pnYWEfNUMQw) =>
                                setState(() => _f2QqQ5bmbqbib = pnYWEfNUMQw),
                            itemBuilder: (pgIzs6bhxQTz, pp0WvqunLJx) {
                              final lHph4qXSOdW = albums[pp0WvqunLJx].pic;
                              return ExtendedImage.network(
                                lHph4qXSOdW,
                                fit: BoxFit.cover,
                                cache: true,
                                loadStateChanged: (pH9expcN8mFY) {
                                  switch (pH9expcN8mFY.extendedImageLoadState) {
                                    case LoadState.loading:
                                      return const _tJVzhRbdqV7cb();
                                    case LoadState.failed:
                                      return const _tJVzhRbdqV7cb();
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
                              child: _tuZ8uwHJx7g(
                                data: albums,
                                i: _f2QqQ5bmbqbib,
                                pageController: _fZekcEbgkTrP,
                              ),
                            ),
                        ],
                      )
                    : portrait.isEmpty
                        ? const _tJVzhRbdqV7cb()
                        : ExtendedImage.network(
                            portrait,
                            fit: BoxFit.cover,
                            cache: true,
                            loadStateChanged: (p45dembvJh5fb) {
                              switch (p45dembvJh5fb.extendedImageLoadState) {
                                case LoadState.loading:
                                  return const _tJVzhRbdqV7cb();
                                case LoadState.failed:
                                  return const _tJVzhRbdqV7cb();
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
                          _tmgZMfbloeSk(
                            userInfo: info,
                            status: status?.clientShow,
                          ),
                          Container(
                            padding: const EdgeInsets.only(top: 16),
                            child:
                                _tacyCjblaRoab(description: info.description),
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
                      tIXeTWSySql.buttonColorPrimaryBtnDefault,
                      tIXeTWSySql.orangeOrange4,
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
                      tfuIwebYMTlw.video.tr,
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
    _fZekcEbgkTrP.dispose();
    super.dispose();
  }
}

class _tFrajLbbCeFo extends StatelessWidget {
  const _tFrajLbbCeFo({required this.icon, required this.onPressed});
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

class _tmgZMfbloeSk extends StatelessWidget {
  const _tmgZMfbloeSk({required this.userInfo, this.status});
  final tWIu9pcGQhyz userInfo;
  final tFM17NAxU96? status;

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
                  color: tIXeTWSySql.textColorText10,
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
                      color: userInfo.gender == eSC7r4KKLsC.ev1nYoK7Gsli
                          ? tIXeTWSySql.secondaryColorSecondaryRed
                          : tIXeTWSySql.v05BuleV05Bule6,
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
                          userInfo.gender == eSC7r4KKLsC.ev1nYoK7Gsli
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
                            color: tIXeTWSySql.textColorText0,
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
                color: tIXeTWSySql.fillColorFillGrey1,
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
                      color: tIXeTWSySql.primaryColorPrimaryLightDefault,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _obfStr(<int>[
                        87,
                        10,
                        102,
                        135,
                        231,
                        218,
                        19,
                        217,
                        69,
                        82,
                        184,
                        135
                      ], <int>[
                        134,
                        27
                      ], <int>[
                        222,
                        68,
                        55,
                        238,
                        184,
                        38,
                        36,
                        149,
                        76,
                        113,
                        168,
                        143,
                        222,
                        82,
                        89,
                        179
                      ]),
                      style: TextStyle(
                        fontSize: 12,
                        color: tIXeTWSySql.primaryColorPrimary,
                      ),
                    ),
                  ),
                  Text(
                    userInfo.uid.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      color: tIXeTWSySql.textColorText8,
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
                ).then((pU2t1wbnZwzp) {
                  SmartDialog.showToast(
                    tfuIwebYMTlw.copySuccess.trParams({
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
              color: tIXeTWSySql.fillColorFillGrey3,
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
                                  65,
                                  102,
                                  135,
                                  156,
                                  154,
                                  193,
                                  134,
                                  229,
                                  37,
                                  40,
                                  71,
                                  221
                                ], <int>[
                                  75
                                ], <int>[
                                  117,
                                  143,
                                  134,
                                  182,
                                  213,
                                  48,
                                  243,
                                  135,
                                  128,
                                  35,
                                  143,
                                  219,
                                  175,
                                  55,
                                  196,
                                  176
                                ]),
                                _obfStr(<int>[
                                  86,
                                  206,
                                  114,
                                  186,
                                  36,
                                  118,
                                  130,
                                  85,
                                  60,
                                  230,
                                  116,
                                  70
                                ], <int>[
                                  70,
                                  61,
                                  65,
                                  179
                                ], <int>[
                                  223,
                                  73,
                                  145,
                                  43,
                                  235,
                                  189,
                                  79,
                                  107,
                                  39,
                                  7,
                                  35,
                                  86,
                                  121,
                                  242,
                                  161,
                                  201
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
                    _t7bpUFbCcvSv(colorHex: status?.statusColor),
                    Text(
                      _m60uenbdfBdF,
                      style: TextStyle(
                        fontSize: 12,
                        color: _mZOrNRb44lxG,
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

  String get _m60uenbdfBdF {
    final lMWLvSbnHEVS = status?.showText;
    if (lMWLvSbnHEVS == null || lMWLvSbnHEVS.trim().isEmpty)
      return tfuIwebYMTlw.online.tr;
    return lMWLvSbnHEVS.trim();
  }

  Color get _mZOrNRb44lxG {
    final lPYtOp8ASyy = status?.statusColor;
    if (lPYtOp8ASyy == null || lPYtOp8ASyy.isEmpty)
      return const Color(0xFF24C18E);
    try {
      final lgxkccbc6ITA = int.parse(lPYtOp8ASyy.replaceFirst(
          _obfStr(<int>[
            243,
            202,
            109,
            183,
            11,
            133,
            190,
            17,
            82,
            44,
            33,
            34
          ], <int>[
            121
          ], <int>[
            154,
            65,
            7,
            114,
            31,
            95,
            185,
            99,
            207,
            12,
            193,
            143,
            251,
            44,
            174,
            99
          ]),
          _obfStr(<int>[
            185,
            190,
            232,
            110,
            77,
            26,
            39,
            101,
            103,
            27,
            150,
            198
          ], <int>[
            205,
            130,
            27,
            25
          ], <int>[
            118,
            131,
            6,
            37,
            127,
            105,
            3,
            82,
            25,
            12,
            98,
            41,
            9,
            241,
            37,
            238
          ])));
      return Color(lgxkccbc6ITA);
    } catch (_) {
      return const Color(0xFF24C18E);
    }
  }
}

class _tacyCjblaRoab extends StatelessWidget {
  const _tacyCjblaRoab({required this.description});
  final String description;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          tfuIwebYMTlw.personalSignature.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF222222),
          ),
        ),
        Text(
          description.isEmpty ? tfuIwebYMTlw.noData.tr : description,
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

class _t7bpUFbCcvSv extends StatelessWidget {
  const _t7bpUFbCcvSv({this.colorHex});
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
              109,
              87,
              251,
              36,
              146,
              139,
              117,
              218,
              144,
              174,
              226,
              175
            ], <int>[
              213
            ], <int>[
              65,
              253,
              171,
              41,
              88,
              239,
              101,
              20,
              113,
              165,
              64,
              92,
              3,
              68,
              70,
              75
            ]),
            _obfStr(<int>[
              66,
              42,
              54,
              66,
              250,
              175,
              175,
              248,
              58,
              206,
              251,
              249
            ], <int>[
              53,
              11,
              173,
              248
            ], <int>[
              237,
              227,
              27,
              21,
              86,
              30,
              242,
              245,
              97,
              29,
              6,
              218,
              163,
              241,
              161,
              186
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

class _tJVzhRbdqV7cb extends StatelessWidget {
  const _tJVzhRbdqV7cb();
  @override
  Widget build(BuildContext context) {
    return Container(color: const Color(0xFFEFEFEF));
  }
}

class _tuZ8uwHJx7g extends StatelessWidget {
  const _tuZ8uwHJx7g({
    required this.data,
    required this.i,
    required this.pageController,
  });
  final List<tcsGubZBsmV> data;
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
