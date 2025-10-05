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
// 用户相关模型（由 TS 类型转换）

/// 性别（1:女 2:男）
enum exoecsphlMb {
  evfNjFKt5bHf(1),
  evSYAfXbeGKGj(2);

  final int code;
  const exoecsphlMb(this.code);

  static exoecsphlMb fromCode(int peT2DccGKZJe) =>
      peT2DccGKZJe == 1 ? exoecsphlMb.evfNjFKt5bHf : exoecsphlMb.evSYAfXbeGKGj;
}

/// 会员靓号信息
class tTEwwIbAHTpD {
  final num uid;
  final num premiumNum;
  final String backgroundUrl;
  final num changeColorLevel;
  final num level;
  final num endTime;

  const tTEwwIbAHTpD({
    required this.uid,
    required this.premiumNum,
    required this.backgroundUrl,
    required this.changeColorLevel,
    required this.level,
    required this.endTime,
  });

  factory tTEwwIbAHTpD.fromJson(Map<String, dynamic> pWARbbyqLAE) =>
      tTEwwIbAHTpD(
        uid: pWARbbyqLAE[_obfStr(<int>[
              95,
              82,
              33,
              251,
              255,
              49,
              125,
              69,
              236,
              20,
              150,
              202
            ], <int>[
              95,
              205,
              249
            ], <int>[
              255,
              9,
              48,
              170,
              81,
              119,
              0,
              53,
              71,
              220,
              238,
              67,
              22,
              85,
              15,
              212
            ])] as num? ??
            0,
        premiumNum: pWARbbyqLAE[_obfStr(<int>[
              145,
              56,
              129,
              253,
              98,
              235,
              16,
              142,
              78,
              97,
              103,
              15
            ], <int>[
              118,
              183,
              63,
              53,
              0,
              164,
              50,
              35,
              55,
              192,
              247
            ], <int>[
              143,
              22,
              157,
              81,
              117,
              81,
              215,
              89,
              21,
              99,
              237,
              238,
              89,
              15,
              150,
              102
            ])] as num? ??
            0,
        backgroundUrl: (pWARbbyqLAE[_obfStr(<int>[
              169,
              97,
              239,
              232,
              59,
              3,
              195,
              161,
              228,
              0,
              97,
              154
            ], <int>[
              122,
              159,
              83,
              66,
              156,
              82,
              46,
              18,
              162,
              255,
              94,
              205,
              51,
              200
            ], <int>[
              133,
              0,
              147,
              169,
              63,
              114,
              119,
              102,
              141,
              33,
              103,
              230,
              170,
              153,
              35,
              160
            ])] ??
            '') as String,
        changeColorLevel: pWARbbyqLAE[_obfStr(<int>[
              64,
              24,
              174,
              174,
              157,
              218,
              160,
              58,
              85,
              110,
              171,
              226
            ], <int>[
              240,
              76,
              55,
              156,
              160,
              168,
              22,
              66,
              238,
              195,
              21,
              34,
              216,
              165,
              230,
              159,
              143,
              79
            ], <int>[
              170,
              27,
              67,
              206,
              21,
              157,
              126,
              33,
              210,
              45,
              223,
              253,
              117,
              99,
              108,
              60
            ])] as num? ??
            0,
        level: pWARbbyqLAE[_obfStr(<int>[
              97,
              193,
              170,
              9,
              232,
              150,
              169,
              4,
              187,
              128,
              37,
              235
            ], <int>[
              0,
              134,
              27,
              217,
              251
            ], <int>[
              222,
              254,
              189,
              61,
              128,
              120,
              68,
              30,
              46,
              229,
              197,
              30,
              142,
              137,
              254,
              200
            ])] as num? ??
            0,
        endTime: pWARbbyqLAE[_obfStr(<int>[
              9,
              101,
              199,
              50,
              47,
              218,
              132,
              101,
              83,
              59,
              118,
              187
            ], <int>[
              7,
              174,
              62,
              217,
              98,
              1,
              42,
              60
            ], <int>[
              126,
              222,
              131,
              169,
              196,
              33,
              241,
              42,
              43,
              50,
              233,
              126,
              195,
              45,
              33,
              114
            ])] as num? ??
            0,
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'premium_num': premiumNum,
        'background_url': backgroundUrl,
        'change_color_level': changeColorLevel,
        'level': level,
        'end_time': endTime,
      };
}

/// 基础用户信息（用于搜索结果）
class tVNUrCXgijy {
  final num uid;
  final String nick;
  final String portrait;
  final tTEwwIbAHTpD? premiumNumInfo;

  const tVNUrCXgijy({
    required this.uid,
    required this.nick,
    required this.portrait,
    required this.premiumNumInfo,
  });

  factory tVNUrCXgijy.fromJson(Map<String, dynamic> peTc4Ljqw9jb) =>
      tVNUrCXgijy(
        uid: peTc4Ljqw9jb[_obfStr(<int>[
              114,
              157,
              126,
              25,
              246,
              100,
              210,
              141,
              95,
              90,
              170,
              99
            ], <int>[
              240,
              165,
              149
            ], <int>[
              122,
              92,
              25,
              225,
              184,
              0,
              20,
              18,
              68,
              111,
              246,
              174,
              187,
              90,
              64,
              132
            ])] as num? ??
            0,
        nick: (peTc4Ljqw9jb[_obfStr(<int>[
              104,
              255,
              97,
              249,
              180,
              183,
              19,
              231,
              58,
              36,
              117,
              108
            ], <int>[
              212,
              60,
              63,
              216
            ], <int>[
              117,
              129,
              180,
              125,
              122,
              243,
              53,
              1,
              152,
              45,
              209,
              214,
              153,
              148,
              246,
              169
            ])] ??
            '') as String,
        portrait: (peTc4Ljqw9jb[_obfStr(<int>[
              223,
              100,
              29,
              203,
              150,
              104,
              91,
              36,
              186,
              155,
              170,
              189
            ], <int>[
              150,
              146,
              27,
              78,
              246,
              227,
              143,
              39
            ], <int>[
              49,
              2,
              167,
              226,
              66,
              42,
              114,
              136,
              192,
              120,
              59,
              204,
              228,
              215,
              59,
              230
            ])] ??
            '') as String,
        premiumNumInfo: peTc4Ljqw9jb[_obfStr(<int>[
                  150,
                  144,
                  97,
                  1,
                  231,
                  54,
                  125,
                  14,
                  98,
                  129,
                  159,
                  210
                ], <int>[
                  24,
                  68,
                  203,
                  112,
                  226,
                  31,
                  49,
                  13,
                  105,
                  153,
                  43,
                  153,
                  218,
                  38,
                  27,
                  137
                ], <int>[
                  119,
                  56,
                  53,
                  241,
                  100,
                  92,
                  27,
                  246,
                  247,
                  230,
                  25,
                  170,
                  137,
                  203,
                  13,
                  248
                ])] ==
                null
            ? null
            : tTEwwIbAHTpD.fromJson(peTc4Ljqw9jb[_obfStr(<int>[
                145,
                203,
                173,
                182,
                178,
                208,
                58,
                121,
                68,
                47,
                132,
                171
              ], <int>[
                5,
                221,
                80,
                72,
                15,
                135,
                1,
                111,
                194,
                106,
                103,
                8,
                77,
                239,
                219,
                122
              ], <int>[
                51,
                144,
                189,
                246,
                158,
                116,
                3,
                223,
                23,
                118,
                119,
                39,
                125,
                87,
                44,
                216
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'nick': nick,
        'portrait': portrait,
        'premium_num_info': premiumNumInfo?.toJson(),
      };
}

/// 资源扩展信息（通用）
class tg9T9ShE7Bgb {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const tg9T9ShE7Bgb({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tg9T9ShE7Bgb.fromJson(Map<String, dynamic> piSUNDbSK7Sg) =>
      tg9T9ShE7Bgb(
        floatingScreenBottomPic: (piSUNDbSK7Sg[_obfStr(<int>[
              22,
              126,
              129,
              15,
              201,
              41,
              106,
              42,
              93,
              216,
              115,
              96
            ], <int>[
              62,
              200,
              195,
              199,
              118,
              18,
              167,
              220,
              203,
              167,
              28,
              40,
              21,
              128,
              151,
              38,
              222,
              175,
              39,
              157,
              231,
              114,
              176,
              162,
              116,
              127
            ], <int>[
              156,
              230,
              79,
              227,
              53,
              87,
              122,
              30,
              129,
              254,
              100,
              145,
              22,
              202,
              235,
              138
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (piSUNDbSK7Sg[_obfStr(<int>[
              234,
              158,
              44,
              181,
              73,
              121,
              104,
              194,
              238,
              51,
              213,
              179
            ], <int>[
              35,
              240,
              2,
              179,
              35,
              156,
              145,
              38,
              179,
              235,
              139,
              19,
              39,
              61,
              174,
              221,
              18,
              68,
              252,
              207,
              119,
              239,
              116,
              121,
              46,
              224,
              194,
              221,
              199,
              56,
              183
            ], <int>[
              236,
              199,
              213,
              84,
              148,
              184,
              115,
              98,
              185,
              66,
              105,
              124,
              104,
              56,
              75,
              42
            ])] ??
            '') as String,
        floatingScreenNickColor: (piSUNDbSK7Sg[_obfStr(<int>[
              201,
              138,
              57,
              245,
              77,
              128,
              113,
              77,
              253,
              126,
              2,
              127
            ], <int>[
              64,
              243,
              91,
              118,
              208,
              196,
              36,
              131,
              35,
              37,
              76,
              77,
              141,
              193,
              60,
              34,
              220,
              136,
              179,
              109,
              245,
              41,
              76,
              141,
              166,
              94
            ], <int>[
              210,
              219,
              141,
              25,
              18,
              164,
              195,
              158,
              88,
              16,
              46,
              66,
              4,
              201,
              115,
              242
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

/// 通用资源（字段与 TS 中 background_wall/head_frame/room_card/room_frame/sound_pattern/vehicle 对齐）
class tpnB7pbjyVrbb {
  final String url;
  final String previewUrl;
  final num effectType;
  final num resImgType;
  final String resName; // TS 中此处为 string
  final String name;
  final num resId;
  final tg9T9ShE7Bgb? resExtObj;

  const tpnB7pbjyVrbb({
    required this.url,
    required this.previewUrl,
    required this.effectType,
    required this.resImgType,
    required this.resName,
    required this.name,
    required this.resId,
    required this.resExtObj,
  });

  factory tpnB7pbjyVrbb.fromJson(Map<String, dynamic> pMn3rXhOZn4) =>
      tpnB7pbjyVrbb(
        url: (pMn3rXhOZn4[_obfStr(<int>[
              27,
              153,
              167,
              18,
              204,
              147,
              63,
              89,
              130,
              215,
              41,
              21
            ], <int>[
              82,
              228,
              63
            ], <int>[
              138,
              146,
              251,
              205,
              254,
              101,
              197,
              239,
              18,
              184,
              210,
              102,
              120,
              81,
              68,
              190
            ])] ??
            '') as String,
        previewUrl: (pMn3rXhOZn4[_obfStr(<int>[
              122,
              127,
              86,
              144,
              219,
              245,
              206,
              218,
              255,
              81,
              118,
              228
            ], <int>[
              70,
              22,
              237,
              144,
              231,
              220,
              253,
              97,
              115,
              216,
              231
            ], <int>[
              4,
              132,
              201,
              33,
              214,
              102,
              140,
              177,
              251,
              95,
              48,
              84,
              241,
              7,
              102,
              144
            ])] ??
            '') as String,
        effectType: pMn3rXhOZn4[_obfStr(<int>[
              159,
              207,
              31,
              221,
              62,
              18,
              234,
              199,
              88,
              227,
              222,
              230
            ], <int>[
              233,
              134,
              81,
              225,
              138,
              192,
              6,
              220,
              221,
              33,
              35
            ], <int>[
              7,
              195,
              30,
              1,
              19,
              173,
              26,
              152,
              170,
              238,
              37,
              115,
              245,
              169,
              45,
              197
            ])] as num? ??
            0,
        resImgType: pMn3rXhOZn4[_obfStr(<int>[
              138,
              14,
              205,
              59,
              32,
              15,
              36,
              23,
              202,
              8,
              79,
              37
            ], <int>[
              209,
              89,
              2,
              51,
              241,
              54,
              161,
              1,
              135,
              177,
              15,
              125
            ], <int>[
              5,
              53,
              177,
              214,
              45,
              41,
              248,
              203,
              77,
              102,
              87,
              140,
              10,
              221,
              169,
              244
            ])] as num? ??
            0,
        resName: (pMn3rXhOZn4[_obfStr(<int>[
              107,
              154,
              218,
              121,
              160,
              202,
              53,
              213,
              177,
              55,
              97,
              123
            ], <int>[
              109,
              21,
              60,
              249,
              73,
              92,
              113,
              55
            ], <int>[
              51,
              162,
              237,
              57,
              38,
              119,
              214,
              216,
              38,
              70,
              191,
              203,
              60,
              215,
              147,
              215
            ])] ??
            '') as String,
        name: (pMn3rXhOZn4[_obfStr(<int>[
              187,
              27,
              173,
              218,
              64,
              151,
              188,
              189,
              165,
              242,
              158,
              176
            ], <int>[
              11,
              47,
              63,
              3
            ], <int>[
              105,
              58,
              10,
              31,
              188,
              107,
              50,
              165,
              177,
              249,
              96,
              242,
              160,
              157,
              167,
              180
            ])] ??
            '') as String,
        resId: pMn3rXhOZn4[_obfStr(<int>[
              65,
              247,
              189,
              189,
              91,
              16,
              112,
              206,
              158,
              138,
              247,
              16
            ], <int>[
              175,
              96,
              80,
              88,
              28,
              180
            ], <int>[
              245,
              66,
              76,
              119,
              209,
              148,
              159,
              193,
              12,
              79,
              175,
              192,
              28,
              244,
              230,
              12
            ])] as num? ??
            0,
        resExtObj: pMn3rXhOZn4[_obfStr(<int>[
                  38,
                  144,
                  108,
                  127,
                  70,
                  245,
                  45,
                  145,
                  3,
                  16,
                  33,
                  219
                ], <int>[
                  36,
                  184,
                  230,
                  150,
                  4,
                  228,
                  154,
                  209,
                  14,
                  30,
                  114
                ], <int>[
                  83,
                  58,
                  143,
                  108,
                  111,
                  204,
                  131,
                  183,
                  149,
                  169,
                  19,
                  223,
                  144,
                  130,
                  223,
                  191
                ])] ==
                null
            ? null
            : tg9T9ShE7Bgb.fromJson(pMn3rXhOZn4[_obfStr(<int>[
                171,
                36,
                71,
                195,
                13,
                64,
                161,
                32,
                80,
                108,
                0,
                210
              ], <int>[
                128,
                94,
                250,
                87,
                203,
                77,
                151,
                171,
                153,
                182,
                204
              ], <int>[
                12,
                181,
                4,
                208,
                73,
                224,
                17,
                175,
                13,
                89,
                210,
                177,
                37,
                9,
                139,
                131
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'url': url,
        'preview_url': previewUrl,
        'effect_type': effectType,
        'res_img_type': resImgType,
        'res_name': resName,
        'name': name,
        'res_id': resId,
        'res_ext_obj': resExtObj?.toJson(),
      };
}

/// 魅力等级（与 TS 字段对齐）
class tMlwGxyDcEM {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const tMlwGxyDcEM({
    required this.uid,
    required this.levelLabel,
    required this.levelIcon,
    required this.levelBackground,
    required this.currentValue,
    required this.level,
    required this.currentLevelMin,
    required this.currentLevelMax,
    required this.distanceNext,
  });

  factory tMlwGxyDcEM.fromJson(Map<String, dynamic> pVZ5AIifDDC) => tMlwGxyDcEM(
        uid: pVZ5AIifDDC[_obfStr(<int>[
              129,
              103,
              0,
              87,
              238,
              205,
              180,
              156,
              149,
              45,
              160,
              202
            ], <int>[
              53,
              3,
              76
            ], <int>[
              247,
              142,
              16,
              206,
              126,
              147,
              115,
              50,
              180,
              41,
              11,
              93,
              225,
              80,
              254,
              98
            ])] as num? ??
            0,
        levelLabel: (pVZ5AIifDDC[_obfStr(<int>[
              135,
              31,
              117,
              233,
              175,
              212,
              72,
              84,
              154,
              110,
              95,
              118
            ], <int>[
              191,
              184,
              1,
              135,
              42,
              119,
              192,
              129,
              164,
              145,
              144
            ], <int>[
              79,
              195,
              202,
              60,
              91,
              99,
              102,
              137,
              73,
              224,
              85,
              152,
              74,
              112,
              183,
              11
            ])] ??
            '') as String,
        levelIcon: (pVZ5AIifDDC[_obfStr(<int>[
              100,
              35,
              238,
              34,
              241,
              151,
              54,
              109,
              88,
              117,
              46,
              216
            ], <int>[
              179,
              236,
              241,
              236,
              236,
              151,
              2,
              23,
              121,
              84
            ], <int>[
              49,
              63,
              86,
              66,
              78,
              142,
              251,
              202,
              104,
              206,
              102,
              60,
              165,
              178,
              173,
              93
            ])] ??
            '') as String,
        levelBackground: (pVZ5AIifDDC[_obfStr(<int>[
              118,
              3,
              159,
              151,
              11,
              252,
              237,
              51,
              65,
              36,
              135,
              106
            ], <int>[
              51,
              53,
              130,
              165,
              151,
              79,
              31,
              26,
              192,
              90,
              84,
              97,
              255,
              224,
              102,
              193
            ], <int>[
              253,
              118,
              227,
              4,
              182,
              74,
              254,
              255,
              55,
              145,
              157,
              16,
              255,
              174,
              41,
              103
            ])] ??
            '') as String,
        currentValue: pVZ5AIifDDC[_obfStr(<int>[
              62,
              19,
              220,
              190,
              97,
              235,
              24,
              203,
              70,
              88,
              4,
              235
            ], <int>[
              187,
              39,
              251,
              241,
              142,
              120,
              253,
              98,
              44,
              56,
              226,
              220,
              139
            ], <int>[
              160,
              204,
              62,
              205,
              230,
              18,
              12,
              151,
              125,
              222,
              206,
              127,
              108,
              23,
              249,
              202
            ])] as num? ??
            0,
        level: pVZ5AIifDDC[_obfStr(<int>[
              43,
              112,
              29,
              243,
              8,
              46,
              181,
              110,
              218,
              235,
              93,
              3
            ], <int>[
              172,
              90,
              186,
              46,
              104
            ], <int>[
              33,
              125,
              65,
              55,
              107,
              175,
              225,
              108,
              178,
              218,
              11,
              234,
              79,
              22,
              63,
              226
            ])] as num? ??
            0,
        currentLevelMin: pVZ5AIifDDC[_obfStr(<int>[
              206,
              198,
              84,
              51,
              36,
              190,
              33,
              115,
              186,
              52,
              192,
              154
            ], <int>[
              188,
              221,
              2,
              177,
              194,
              111,
              86,
              184,
              170,
              241,
              8,
              117,
              82,
              90,
              93,
              181,
              56
            ], <int>[
              235,
              52,
              169,
              173,
              250,
              167,
              52,
              70,
              162,
              88,
              247,
              96,
              110,
              94,
              93,
              88
            ])] as num? ??
            0,
        currentLevelMax: pVZ5AIifDDC[_obfStr(<int>[
              87,
              51,
              104,
              184,
              236,
              42,
              205,
              233,
              184,
              163,
              188,
              199
            ], <int>[
              169,
              219,
              63,
              98,
              204,
              134,
              175,
              93,
              39,
              17,
              97,
              238,
              130,
              206,
              17,
              112,
              165
            ], <int>[
              155,
              198,
              32,
              181,
              104,
              146,
              153,
              12,
              194,
              184,
              232,
              34,
              215,
              162,
              114,
              255
            ])] as num? ??
            0,
        distanceNext: pVZ5AIifDDC[_obfStr(<int>[
              226,
              178,
              132,
              212,
              134,
              105,
              35,
              180,
              49,
              15,
              32,
              173
            ], <int>[
              127,
              104,
              216,
              119,
              253,
              108,
              237,
              126,
              33,
              55,
              63,
              211,
              175
            ], <int>[
              143,
              204,
              195,
              146,
              66,
              199,
              5,
              177,
              49,
              221,
              133,
              70,
              246,
              143,
              98,
              176
            ])] as num? ??
            0,
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'level_label': levelLabel,
        'level_icon': levelIcon,
        'level_background': levelBackground,
        'current_value': currentValue,
        'level': level,
        'current_level_min': currentLevelMin,
        'current_level_max': currentLevelMax,
        'distance_next': distanceNext,
      };
}

/// 财富等级（与 TS 字段对齐）
class tUrcTfb74AFv {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const tUrcTfb74AFv({
    required this.uid,
    required this.levelLabel,
    required this.levelIcon,
    required this.levelBackground,
    required this.currentValue,
    required this.level,
    required this.currentLevelMin,
    required this.currentLevelMax,
    required this.distanceNext,
  });

  factory tUrcTfb74AFv.fromJson(Map<String, dynamic> pciyodM3hQjb) =>
      tUrcTfb74AFv(
        uid: pciyodM3hQjb[_obfStr(<int>[
              235,
              157,
              20,
              196,
              5,
              159,
              31,
              59,
              64,
              121,
              33,
              64
            ], <int>[
              187,
              121,
              159
            ], <int>[
              170,
              250,
              44,
              196,
              78,
              53,
              50,
              238,
              49,
              12,
              62,
              117,
              91,
              205,
              108,
              7
            ])] as num? ??
            0,
        levelLabel: (pciyodM3hQjb[_obfStr(<int>[
              191,
              147,
              212,
              241,
              243,
              106,
              225,
              29,
              64,
              52,
              20,
              54
            ], <int>[
              6,
              93,
              25,
              236,
              6,
              239,
              185,
              56,
              6,
              79,
              177
            ], <int>[
              141,
              224,
              75,
              148,
              49,
              73,
              163,
              75,
              23,
              58,
              80,
              195,
              224,
              245,
              239,
              196
            ])] ??
            '') as String,
        levelIcon: (pciyodM3hQjb[_obfStr(<int>[
              116,
              25,
              128,
              71,
              57,
              237,
              211,
              5,
              170,
              235,
              15,
              106
            ], <int>[
              91,
              240,
              199,
              217,
              21,
              62,
              28,
              48,
              17,
              118
            ], <int>[
              253,
              167,
              58,
              190,
              158,
              175,
              216,
              109,
              218,
              107,
              90,
              231,
              0,
              86,
              43,
              70
            ])] ??
            '') as String,
        levelBackground: (pciyodM3hQjb[_obfStr(<int>[
              60,
              178,
              130,
              34,
              100,
              210,
              82,
              75,
              144,
              25,
              189,
              135
            ], <int>[
              91,
              42,
              219,
              202,
              239,
              92,
              139,
              23,
              234,
              133,
              206,
              221,
              122,
              40,
              190,
              90
            ], <int>[
              164,
              125,
              246,
              213,
              131,
              248,
              119,
              148,
              216,
              244,
              84,
              201,
              11,
              223,
              135,
              222
            ])] ??
            '') as String,
        currentValue: pciyodM3hQjb[_obfStr(<int>[
              117,
              40,
              126,
              100,
              107,
              63,
              66,
              133,
              9,
              108,
              110,
              120
            ], <int>[
              4,
              149,
              222,
              239,
              87,
              223,
              175,
              73,
              154,
              242,
              12,
              193,
              146
            ], <int>[
              82,
              19,
              149,
              87,
              16,
              243,
              51,
              159,
              31,
              218,
              209,
              189,
              1,
              249,
              2,
              208
            ])] as num? ??
            0,
        level: pciyodM3hQjb[_obfStr(<int>[
              132,
              168,
              94,
              144,
              149,
              234,
              243,
              139,
              227,
              242,
              187,
              38
            ], <int>[
              129,
              144,
              135,
              87,
              199
            ], <int>[
              94,
              129,
              240,
              228,
              151,
              103,
              134,
              90,
              72,
              243,
              124,
              17,
              23,
              144,
              57,
              228
            ])] as num? ??
            0,
        currentLevelMin: pciyodM3hQjb[_obfStr(<int>[
              205,
              117,
              163,
              214,
              128,
              12,
              169,
              217,
              244,
              61,
              127,
              172
            ], <int>[
              184,
              228,
              227,
              231,
              9,
              164,
              30,
              106,
              174,
              46,
              23,
              100,
              171,
              113,
              98,
              83,
              116
            ], <int>[
              58,
              110,
              100,
              99,
              198,
              101,
              195,
              247,
              249,
              200,
              88,
              13,
              10,
              3,
              195,
              229
            ])] as num? ??
            0,
        currentLevelMax: pciyodM3hQjb[_obfStr(<int>[
              167,
              188,
              252,
              29,
              41,
              78,
              95,
              253,
              113,
              246,
              27,
              173
            ], <int>[
              216,
              197,
              202,
              41,
              210,
              135,
              184,
              98,
              234,
              154,
              173,
              96,
              92,
              4,
              255,
              125,
              242
            ], <int>[
              79,
              68,
              134,
              161,
              182,
              66,
              66,
              196,
              149,
              5,
              41,
              96,
              22,
              113,
              180,
              61
            ])] as num? ??
            0,
        distanceNext: pciyodM3hQjb[_obfStr(<int>[
              97,
              126,
              245,
              81,
              1,
              98,
              169,
              60,
              76,
              200,
              149,
              82
            ], <int>[
              172,
              224,
              11,
              172,
              76,
              160,
              232,
              90,
              244,
              38,
              249,
              189,
              238
            ], <int>[
              235,
              237,
              113,
              212,
              114,
              5,
              142,
              24,
              25,
              119,
              153,
              133,
              137,
              117,
              42,
              213
            ])] as num? ??
            0,
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'level_label': levelLabel,
        'level_icon': levelIcon,
        'level_background': levelBackground,
        'current_value': currentValue,
        'level': level,
        'current_level_min': currentLevelMin,
        'current_level_max': currentLevelMax,
        'distance_next': distanceNext,
      };
}

/// 用户标签的多语言名称
class tjNblob83n0k {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  const tjNblob83n0k({
    required this.ar,
    required this.en,
    required this.zh,
    required this.zhTw,
  });

  factory tjNblob83n0k.fromJson(Map<String, dynamic> ppWFCVbYa5ER) =>
      tjNblob83n0k(
        ar: (ppWFCVbYa5ER[_obfStr(<int>[
              46,
              131,
              36,
              117,
              88,
              204,
              226,
              24,
              209,
              200,
              23,
              23
            ], <int>[
              3,
              185
            ], <int>[
              247,
              11,
              56,
              132,
              145,
              133,
              90,
              126,
              114,
              117,
              243,
              28,
              229,
              148,
              182,
              247
            ])] ??
            '') as String,
        en: (ppWFCVbYa5ER[_obfStr(<int>[
              190,
              32,
              125,
              107,
              219,
              11,
              205,
              202,
              169,
              176,
              237,
              148
            ], <int>[
              182,
              199
            ], <int>[
              46,
              43,
              215,
              94,
              6,
              62,
              245,
              155,
              171,
              88,
              144,
              221,
              81,
              14,
              68,
              222
            ])] ??
            '') as String,
        zh: (ppWFCVbYa5ER[_obfStr(<int>[
              216,
              252,
              23,
              173,
              178,
              19,
              11,
              42,
              74,
              175,
              41,
              67
            ], <int>[
              251,
              163
            ], <int>[
              84,
              199,
              245,
              109,
              145,
              222,
              222,
              163,
              85,
              170,
              10,
              183,
              190,
              13,
              230,
              43
            ])] ??
            '') as String,
        zhTw: (ppWFCVbYa5ER[_obfStr(<int>[
              227,
              165,
              204,
              71,
              226,
              153,
              35,
              76,
              123,
              235,
              154,
              151
            ], <int>[
              68,
              203,
              15,
              234,
              169
            ], <int>[
              199,
              237,
              187,
              13,
              112,
              198,
              158,
              128,
              35,
              232,
              252,
              45,
              150,
              54,
              224,
              179
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'ar': ar,
        'en': en,
        'zh': zh,
        'zh_tw': zhTw,
      };
}

/// 用户标签
class tr9ONSewTUP {
  final num effectType;
  final String name;
  final String previewUrl;
  final tmCaCRbyHSkD? resExtObj;
  final num resId;
  final num resImgType;

  /// 标签名称（多语言）
  final tjNblob83n0k? resName;
  final String url;

  const tr9ONSewTUP({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tr9ONSewTUP.fromJson(Map<String, dynamic> pRDHsxbG1ZQE) =>
      tr9ONSewTUP(
        effectType: pRDHsxbG1ZQE[_obfStr(<int>[
              83,
              94,
              198,
              172,
              158,
              64,
              62,
              34,
              234,
              108,
              183,
              222
            ], <int>[
              203,
              76,
              214,
              59,
              243,
              73,
              95,
              172,
              201,
              201,
              240
            ], <int>[
              217,
              14,
              61,
              111,
              240,
              97,
              167,
              218,
              50,
              199,
              172,
              28,
              20,
              252,
              104,
              146
            ])] as num? ??
            0,
        name: (pRDHsxbG1ZQE[_obfStr(<int>[
              97,
              142,
              227,
              24,
              130,
              182,
              214,
              11,
              210,
              103,
              127,
              239
            ], <int>[
              0,
              159,
              182,
              228
            ], <int>[
              29,
              103,
              153,
              232,
              52,
              24,
              152,
              145,
              140,
              84,
              252,
              243,
              227,
              31,
              190,
              34
            ])] ??
            '') as String,
        previewUrl: (pRDHsxbG1ZQE[_obfStr(<int>[
              212,
              142,
              157,
              37,
              104,
              136,
              175,
              79,
              77,
              192,
              132,
              166
            ], <int>[
              14,
              181,
              124,
              136,
              35,
              20,
              90,
              35,
              143,
              174,
              208
            ], <int>[
              98,
              86,
              195,
              183,
              107,
              224,
              230,
              51,
              126,
              127,
              243,
              108,
              88,
              172,
              174,
              114
            ])] ??
            '') as String,
        resExtObj: pRDHsxbG1ZQE[_obfStr(<int>[
                  69,
                  156,
                  10,
                  235,
                  103,
                  125,
                  116,
                  239,
                  46,
                  203,
                  170,
                  133
                ], <int>[
                  60,
                  167,
                  52,
                  98,
                  86,
                  216,
                  142,
                  115,
                  91,
                  236,
                  79
                ], <int>[
                  246,
                  196,
                  228,
                  42,
                  99,
                  73,
                  23,
                  27,
                  82,
                  180,
                  90,
                  156,
                  145,
                  186,
                  23,
                  139
                ])] ==
                null
            ? null
            : tmCaCRbyHSkD.fromJson(pRDHsxbG1ZQE[_obfStr(<int>[
                233,
                111,
                227,
                36,
                245,
                34,
                150,
                127,
                150,
                83,
                202,
                115
              ], <int>[
                86,
                62,
                180,
                232,
                89,
                148,
                92,
                2,
                216,
                207,
                69
              ], <int>[
                35,
                127,
                85,
                246,
                147,
                136,
                146,
                183,
                139,
                228,
                127,
                158,
                207,
                169,
                23,
                194
              ])] as Map<String, dynamic>),
        resId: pRDHsxbG1ZQE[_obfStr(<int>[
              39,
              46,
              113,
              126,
              250,
              169,
              93,
              168,
              169,
              102,
              200,
              65
            ], <int>[
              236,
              255,
              119,
              135,
              210,
              6
            ], <int>[
              203,
              122,
              111,
              106,
              84,
              16,
              74,
              144,
              77,
              209,
              135,
              27,
              174,
              220,
              49,
              129
            ])] as num? ??
            0,
        resImgType: pRDHsxbG1ZQE[_obfStr(<int>[
              45,
              239,
              191,
              246,
              111,
              152,
              148,
              171,
              84,
              130,
              113,
              12
            ], <int>[
              210,
              213,
              17,
              22,
              175,
              132,
              155,
              102,
              158,
              130,
              237,
              172
            ], <int>[
              129,
              102,
              181,
              104,
              238,
              177,
              127,
              168,
              147,
              255,
              187,
              196,
              66,
              223,
              178,
              93
            ])] as num? ??
            0,
        resName: pRDHsxbG1ZQE[_obfStr(<int>[
                  149,
                  234,
                  129,
                  19,
                  87,
                  105,
                  31,
                  204,
                  191,
                  225,
                  217,
                  105
                ], <int>[
                  93,
                  206,
                  110,
                  218,
                  207,
                  244,
                  249,
                  6
                ], <int>[
                  237,
                  18,
                  54,
                  212,
                  80,
                  122,
                  184,
                  124,
                  3,
                  244,
                  122,
                  69,
                  239,
                  38,
                  247,
                  215
                ])] ==
                null
            ? null
            : tjNblob83n0k.fromJson(pRDHsxbG1ZQE[_obfStr(<int>[
                206,
                22,
                137,
                244,
                19,
                221,
                33,
                40,
                35,
                6,
                219,
                199
              ], <int>[
                224,
                159,
                124,
                227,
                19,
                22,
                112,
                216
              ], <int>[
                224,
                183,
                201,
                75,
                98,
                229,
                124,
                21,
                104,
                226,
                32,
                136,
                165,
                64,
                87,
                51
              ])] as Map<String, dynamic>),
        url: (pRDHsxbG1ZQE[_obfStr(<int>[
              36,
              163,
              124,
              6,
              170,
              28,
              204,
              221,
              92,
              71,
              225,
              61
            ], <int>[
              179,
              56,
              152
            ], <int>[
              184,
              71,
              146,
              57,
              164,
              45,
              117,
              179,
              38,
              215,
              76,
              187,
              122,
              80,
              241,
              12
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'effect_type': effectType,
        'name': name,
        'preview_url': previewUrl,
        'res_ext_obj': resExtObj?.toJson(),
        'res_id': resId,
        'res_img_type': resImgType,
        'res_name': resName?.toJson(),
        'url': url,
      };
}

class tmCaCRbyHSkD {
  final num commentMax;
  final num commentMin;
  final num commentNum;
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const tmCaCRbyHSkD({
    required this.commentMax,
    required this.commentMin,
    required this.commentNum,
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tmCaCRbyHSkD.fromJson(Map<String, dynamic> pfmlXdoKnHu) =>
      tmCaCRbyHSkD(
        commentMax: pfmlXdoKnHu[_obfStr(<int>[
              124,
              111,
              187,
              137,
              3,
              109,
              25,
              22,
              100,
              50,
              121,
              65
            ], <int>[
              198,
              8,
              151,
              218,
              95,
              144,
              7,
              198,
              148,
              191,
              67
            ], <int>[
              119,
              81,
              69,
              139,
              217,
              112,
              52,
              171,
              23,
              243,
              48,
              41,
              98,
              189,
              207,
              171
            ])] as num? ??
            0,
        commentMin: pfmlXdoKnHu[_obfStr(<int>[
              114,
              154,
              98,
              239,
              252,
              23,
              150,
              150,
              132,
              188,
              56,
              68
            ], <int>[
              181,
              73,
              43,
              107,
              191,
              193,
              113,
              55,
              3,
              107,
              183
            ], <int>[
              155,
              81,
              230,
              114,
              54,
              240,
              56,
              118,
              110,
              42,
              81,
              113,
              124,
              147,
              183,
              54
            ])] as num? ??
            0,
        commentNum: pfmlXdoKnHu[_obfStr(<int>[
              205,
              143,
              52,
              251,
              17,
              132,
              98,
              144,
              208,
              208,
              217,
              127
            ], <int>[
              166,
              248,
              210,
              233,
              95,
              69,
              178,
              255,
              143,
              32,
              207
            ], <int>[
              58,
              211,
              166,
              175,
              147,
              133,
              229,
              208,
              107,
              107,
              63,
              220,
              43,
              136,
              246,
              5
            ])] as num? ??
            0,
        floatingScreenBottomPic: (pfmlXdoKnHu[_obfStr(<int>[
              222,
              232,
              240,
              9,
              186,
              5,
              38,
              155,
              40,
              126,
              108,
              91
            ], <int>[
              254,
              185,
              247,
              0,
              88,
              102,
              190,
              25,
              91,
              175,
              26,
              45,
              99,
              220,
              217,
              40,
              205,
              79,
              102,
              69,
              131,
              247,
              1,
              14,
              202,
              51
            ], <int>[
              21,
              24,
              196,
              123,
              133,
              8,
              231,
              65,
              145,
              211,
              68,
              174,
              217,
              89,
              230,
              94
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pfmlXdoKnHu[_obfStr(<int>[
              135,
              188,
              163,
              33,
              151,
              226,
              232,
              19,
              50,
              62,
              18,
              253
            ], <int>[
              23,
              207,
              90,
              41,
              76,
              61,
              53,
              172,
              209,
              24,
              16,
              187,
              250,
              45,
              103,
              26,
              9,
              138,
              81,
              153,
              173,
              154,
              6,
              24,
              241,
              14,
              35,
              195,
              65,
              249,
              44
            ], <int>[
              158,
              10,
              249,
              70,
              220,
              50,
              132,
              112,
              21,
              238,
              248,
              191,
              192,
              21,
              234,
              54
            ])] ??
            '') as String,
        floatingScreenNickColor: (pfmlXdoKnHu[_obfStr(<int>[
              190,
              255,
              6,
              234,
              106,
              204,
              9,
              235,
              86,
              131,
              124,
              230
            ], <int>[
              198,
              16,
              230,
              254,
              5,
              247,
              196,
              244,
              92,
              245,
              170,
              73,
              5,
              53,
              174,
              77,
              146,
              26,
              231,
              77,
              146,
              127,
              172,
              44,
              97,
              6
            ], <int>[
              14,
              31,
              186,
              166,
              196,
              51,
              12,
              140,
              250,
              131,
              211,
              152,
              50,
              197,
              222,
              211
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'comment_max': commentMax,
        'comment_min': commentMin,
        'comment_num': commentNum,
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

/// 用户详细资料（包含基础搜索返回字段）
class tAZ5r0bEhciV {
  // 基础字段（继承自搜索返回）
  final num uid;
  final String nick;
  final String portrait;
  final tTEwwIbAHTpD? premiumNumInfo;

  // 详细资料
  final num age;
  final num beatTime;
  final tpnB7pbjyVrbb? backgroundWall;
  final String birth;
  final tMlwGxyDcEM? charmLevel;
  final List<String> colorNickRgbList;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final exoecsphlMb? gender; // 1:女 2:男
  final num goodId;
  final tpnB7pbjyVrbb? headFrame;
  final bool isOfficial;
  final bool isSocialAnchor;
  final bool isSuperAdmin;
  final num level;
  final num onlineTs;
  final tpnB7pbjyVrbb? roomCard;
  final tpnB7pbjyVrbb? roomFrame;
  final tpnB7pbjyVrbb? soundPattern;
  final tpnB7pbjyVrbb? vehicle;
  final String vipBackground;
  final num vipLevel;
  final tUrcTfb74AFv? wealthLevel;
  final List<tr9ONSewTUP> titleUser;

  const tAZ5r0bEhciV({
    required this.uid,
    required this.nick,
    required this.portrait,
    required this.premiumNumInfo,
    required this.age,
    required this.beatTime,
    required this.backgroundWall,
    required this.birth,
    required this.charmLevel,
    required this.colorNickRgbList,
    required this.countryCode,
    required this.countryFlag,
    required this.countryName,
    required this.cv,
    required this.description,
    required this.gender,
    required this.goodId,
    required this.headFrame,
    required this.isOfficial,
    required this.isSocialAnchor,
    required this.isSuperAdmin,
    required this.level,
    required this.onlineTs,
    required this.roomCard,
    required this.roomFrame,
    required this.soundPattern,
    required this.vehicle,
    required this.vipBackground,
    required this.vipLevel,
    required this.wealthLevel,
    required this.titleUser,
  });

  factory tAZ5r0bEhciV.fromJson(Map<String, dynamic> pauNWncslrs0) =>
      tAZ5r0bEhciV(
        // 基础字段
        uid: pauNWncslrs0[_obfStr(<int>[
              238,
              16,
              28,
              198,
              126,
              163,
              198,
              118,
              56,
              184,
              125,
              213
            ], <int>[
              127,
              112,
              7
            ], <int>[
              90,
              106,
              74,
              243,
              102,
              220,
              254,
              149,
              194,
              137,
              55,
              131,
              162,
              221,
              137,
              170
            ])] as num? ??
            0,
        nick: (pauNWncslrs0[_obfStr(<int>[
              16,
              184,
              248,
              138,
              71,
              63,
              194,
              192,
              110,
              130,
              51,
              88
            ], <int>[
              0,
              145,
              97,
              183
            ], <int>[
              40,
              153,
              156,
              228,
              128,
              238,
              9,
              29,
              180,
              80,
              44,
              59,
              255,
              41,
              114,
              122
            ])] ??
            '') as String,
        portrait: (pauNWncslrs0[_obfStr(<int>[
              246,
              219,
              10,
              138,
              102,
              33,
              42,
              221,
              129,
              218,
              13,
              119
            ], <int>[
              161,
              200,
              180,
              96,
              197,
              52,
              64,
              223
            ], <int>[
              232,
              63,
              173,
              243,
              72,
              233,
              78,
              178,
              143,
              191,
              172,
              152,
              161,
              114,
              106,
              76
            ])] ??
            '') as String,
        premiumNumInfo: pauNWncslrs0[_obfStr(<int>[
                  73,
                  40,
                  245,
                  187,
                  85,
                  84,
                  18,
                  214,
                  247,
                  180,
                  70,
                  87
                ], <int>[
                  176,
                  18,
                  246,
                  125,
                  249,
                  56,
                  237,
                  166,
                  32,
                  247,
                  26,
                  85,
                  135,
                  32,
                  147,
                  51
                ], <int>[
                  151,
                  205,
                  66,
                  29,
                  192,
                  82,
                  225,
                  68,
                  153,
                  192,
                  251,
                  107,
                  193,
                  20,
                  111,
                  84
                ])] ==
                null
            ? null
            : tTEwwIbAHTpD.fromJson(pauNWncslrs0[_obfStr(<int>[
                239,
                75,
                209,
                85,
                229,
                41,
                107,
                175,
                93,
                175,
                23,
                167
              ], <int>[
                57,
                175,
                162,
                145,
                21,
                203,
                78,
                111,
                158,
                166,
                23,
                40,
                0,
                188,
                169,
                12
              ], <int>[
                211,
                160,
                232,
                160,
                29,
                50,
                85,
                246,
                93,
                125,
                62,
                169,
                253,
                180,
                109,
                38
              ])] as Map<String, dynamic>),
        // 详细资料
        age: pauNWncslrs0[_obfStr(<int>[
              141,
              221,
              178,
              47,
              104,
              141,
              70,
              54,
              175,
              152,
              236,
              193
            ], <int>[
              123,
              30,
              24
            ], <int>[
              155,
              36,
              103,
              100,
              50,
              240,
              42,
              122,
              40,
              4,
              88,
              22,
              78,
              121,
              149,
              19
            ])] as num? ??
            0,
        beatTime: pauNWncslrs0[_obfStr(<int>[
              192,
              219,
              80,
              200,
              140,
              25,
              108,
              20,
              7,
              133,
              40,
              148
            ], <int>[
              5,
              84,
              49,
              10,
              107,
              153,
              182,
              42,
              45
            ], <int>[
              35,
              213,
              154,
              96,
              183,
              156,
              76,
              255,
              138,
              76,
              231,
              114,
              25,
              124,
              121,
              121
            ])] as num? ??
            0,
        backgroundWall: pauNWncslrs0[_obfStr(<int>[
                  155,
                  210,
                  239,
                  19,
                  181,
                  61,
                  176,
                  232,
                  60,
                  13,
                  23,
                  40
                ], <int>[
                  69,
                  172,
                  202,
                  66,
                  139,
                  94,
                  211,
                  184,
                  124,
                  59,
                  146,
                  228,
                  4,
                  254,
                  145
                ], <int>[
                  68,
                  56,
                  63,
                  245,
                  146,
                  84,
                  214,
                  139,
                  176,
                  15,
                  131,
                  12,
                  144,
                  164,
                  231,
                  77
                ])] ==
                null
            ? null
            : tpnB7pbjyVrbb.fromJson(pauNWncslrs0[_obfStr(<int>[
                183,
                229,
                216,
                158,
                89,
                20,
                248,
                186,
                164,
                156,
                95,
                139
              ], <int>[
                150,
                6,
                145,
                19,
                208,
                22,
                145,
                100,
                63,
                35,
                152,
                223,
                88,
                27,
                134
              ], <int>[
                216,
                229,
                4,
                69,
                177,
                91,
                137,
                204,
                151,
                213,
                99,
                162,
                248,
                58,
                40,
                150
              ])] as Map<String, dynamic>),
        birth: (pauNWncslrs0[_obfStr(<int>[
              150,
              154,
              79,
              23,
              229,
              146,
              158,
              170,
              220,
              129,
              144,
              21
            ], <int>[
              181,
              45,
              12,
              89,
              237
            ], <int>[
              121,
              78,
              194,
              192,
              91,
              150,
              85,
              126,
              15,
              128,
              173,
              199,
              59,
              143,
              151,
              235
            ])] ??
            '') as String,
        charmLevel: pauNWncslrs0[_obfStr(<int>[
                  81,
                  78,
                  174,
                  17,
                  148,
                  196,
                  174,
                  180,
                  25,
                  72,
                  214,
                  22
                ], <int>[
                  29,
                  143,
                  176,
                  142,
                  83,
                  191,
                  185,
                  229,
                  189,
                  72,
                  155
                ], <int>[
                  24,
                  6,
                  9,
                  108,
                  188,
                  60,
                  188,
                  234,
                  167,
                  201,
                  203,
                  92,
                  205,
                  172,
                  38,
                  243
                ])] ==
                null
            ? null
            : tMlwGxyDcEM.fromJson(pauNWncslrs0[_obfStr(<int>[
                253,
                162,
                71,
                44,
                88,
                194,
                221,
                227,
                234,
                178,
                204,
                124
              ], <int>[
                140,
                254,
                244,
                52,
                230,
                201,
                191,
                249,
                95,
                101,
                163
              ], <int>[
                145,
                144,
                167,
                107,
                49,
                155,
                130,
                115,
                199,
                64,
                65,
                69,
                241,
                120,
                79,
                54
              ])] as Map<String, dynamic>),
        colorNickRgbList: (pauNWncslrs0[_obfStr(<int>[
                  71,
                  7,
                  108,
                  245,
                  211,
                  131,
                  58,
                  67,
                  163,
                  207,
                  69,
                  237
                ], <int>[
                  78,
                  166,
                  212,
                  251,
                  122,
                  225,
                  62,
                  131,
                  66,
                  206,
                  100,
                  216,
                  147,
                  169,
                  241,
                  202,
                  1,
                  48,
                  56
                ], <int>[
                  17,
                  101,
                  186,
                  132,
                  123,
                  181,
                  37,
                  142,
                  241,
                  249,
                  10,
                  105,
                  162,
                  226,
                  3,
                  205
                ])] as List<dynamic>? ??
                [])
            .map((pU35T8g7YN8) => (pU35T8g7YN8 ?? '').toString())
            .toList(),
        countryCode: (pauNWncslrs0[_obfStr(<int>[
              63,
              230,
              203,
              90,
              45,
              168,
              203,
              167,
              101,
              180,
              221,
              222
            ], <int>[
              63,
              74,
              1,
              106,
              238,
              128,
              93,
              17,
              140,
              205,
              46,
              147
            ], <int>[
              168,
              25,
              130,
              203,
              33,
              77,
              220,
              153,
              182,
              36,
              174,
              115,
              133,
              99,
              194,
              148
            ])] ??
            '') as String,
        countryFlag: (pauNWncslrs0[_obfStr(<int>[
              240,
              192,
              86,
              51,
              67,
              207,
              65,
              183,
              227,
              104,
              146,
              141
            ], <int>[
              170,
              12,
              116,
              113,
              55,
              209,
              55,
              152,
              169,
              235,
              122,
              250
            ], <int>[
              233,
              215,
              125,
              138,
              227,
              104,
              167,
              57,
              209,
              71,
              210,
              249,
              10,
              246,
              128,
              1
            ])] ??
            '') as String,
        countryName: (pauNWncslrs0[_obfStr(<int>[
              149,
              1,
              231,
              59,
              148,
              56,
              178,
              20,
              230,
              42,
              254,
              3
            ], <int>[
              73,
              80,
              242,
              64,
              192,
              65,
              215,
              65,
              181,
              226,
              106,
              196
            ], <int>[
              147,
              97,
              50,
              231,
              38,
              80,
              123,
              134,
              85,
              93,
              255,
              113,
              29,
              93,
              100,
              229
            ])] ??
            '') as String,
        cv: (pauNWncslrs0[_obfStr(<int>[
              162,
              200,
              52,
              186,
              170,
              162,
              205,
              191,
              123,
              41,
              218,
              250
            ], <int>[
              95,
              204
            ], <int>[
              183,
              114,
              171,
              209,
              78,
              102,
              178,
              214,
              216,
              17,
              56,
              148,
              157,
              138,
              136,
              46
            ])] ??
            '') as String,
        description: (pauNWncslrs0[_obfStr(<int>[
              251,
              255,
              64,
              141,
              115,
              127,
              38,
              221,
              8,
              137,
              216,
              7
            ], <int>[
              172,
              65,
              43,
              131,
              180,
              34,
              108,
              117,
              135,
              212,
              36
            ], <int>[
              68,
              13,
              40,
              125,
              98,
              129,
              90,
              156,
              43,
              112,
              55,
              129,
              133,
              205,
              75,
              243
            ])] ??
            '') as String,
        gender: (pauNWncslrs0[_obfStr(<int>[
                  41,
                  128,
                  41,
                  100,
                  161,
                  242,
                  54,
                  79,
                  118,
                  3,
                  214,
                  208
                ], <int>[
                  189,
                  20,
                  232,
                  228,
                  143,
                  212
                ], <int>[
                  123,
                  86,
                  131,
                  88,
                  73,
                  145,
                  37,
                  145,
                  0,
                  219,
                  170,
                  227,
                  66,
                  67,
                  97,
                  160
                ])] ==
                null)
            ? null
            : exoecsphlMb.fromCode((pauNWncslrs0[_obfStr(<int>[
                127,
                66,
                204,
                87,
                24,
                218,
                197,
                72,
                47,
                100,
                43,
                244
              ], <int>[
                151,
                18,
                154,
                213,
                56,
                134
              ], <int>[
                56,
                123,
                219,
                220,
                80,
                114,
                68,
                211,
                248,
                109,
                15,
                242,
                219,
                121,
                120,
                23
              ])] as num)
                .toInt()),
        goodId: pauNWncslrs0[_obfStr(<int>[
              53,
              147,
              211,
              83,
              72,
              53,
              76,
              166,
              142,
              18,
              199,
              203
            ], <int>[
              122,
              62,
              148,
              234,
              185,
              36,
              143
            ], <int>[
              112,
              7,
              57,
              218,
              239,
              226,
              112,
              172,
              183,
              246,
              204,
              219,
              180,
              178,
              34,
              6
            ])] as num? ??
            0,
        headFrame: pauNWncslrs0[_obfStr(<int>[
                  215,
                  207,
                  94,
                  115,
                  13,
                  74,
                  190,
                  95,
                  207,
                  18,
                  183,
                  228
                ], <int>[
                  237,
                  84,
                  243,
                  238,
                  38,
                  197,
                  65,
                  68,
                  75,
                  239
                ], <int>[
                  165,
                  155,
                  73,
                  140,
                  167,
                  245,
                  205,
                  110,
                  31,
                  157,
                  64,
                  217,
                  31,
                  214,
                  89,
                  118
                ])] ==
                null
            ? null
            : tpnB7pbjyVrbb.fromJson(pauNWncslrs0[_obfStr(<int>[
                196,
                253,
                20,
                131,
                251,
                252,
                188,
                48,
                40,
                128,
                198,
                1
              ], <int>[
                202,
                112,
                91,
                201,
                253,
                74,
                135,
                160,
                245,
                141
              ], <int>[
                172,
                214,
                194,
                215,
                129,
                31,
                121,
                246,
                148,
                122,
                54,
                172,
                232,
                182,
                33,
                117
              ])] as Map<String, dynamic>),
        isOfficial: (pauNWncslrs0[_obfStr(<int>[
              207,
              59,
              54,
              3,
              105,
              47,
              36,
              50,
              101,
              144,
              132,
              113
            ], <int>[
              177,
              100,
              169,
              152,
              76,
              86,
              104,
              2,
              244,
              26,
              202
            ], <int>[
              105,
              36,
              121,
              116,
              179,
              52,
              225,
              236,
              176,
              181,
              246,
              197,
              103,
              140,
              92,
              101
            ])] ??
            false) as bool,
        isSocialAnchor: (pauNWncslrs0[_obfStr(<int>[
              206,
              44,
              61,
              91,
              76,
              244,
              162,
              196,
              59,
              0,
              252,
              131
            ], <int>[
              154,
              74,
              86,
              8,
              214,
              200,
              210,
              13,
              189,
              112,
              43,
              232,
              228,
              114,
              175,
              222
            ], <int>[
              45,
              65,
              176,
              167,
              108,
              81,
              100,
              10,
              48,
              62,
              107,
              127,
              23,
              205,
              12,
              229
            ])] ??
            false) as bool,
        isSuperAdmin: (pauNWncslrs0[_obfStr(<int>[
              18,
              26,
              31,
              137,
              62,
              124,
              116,
              110,
              199,
              182,
              204,
              245
            ], <int>[
              246,
              43,
              85,
              248,
              165,
              0,
              199,
              87,
              148,
              124,
              160,
              205,
              26,
              192
            ], <int>[
              188,
              189,
              151,
              98,
              58,
              231,
              123,
              64,
              134,
              82,
              253,
              201,
              105,
              141,
              24,
              142
            ])] ??
            false) as bool,
        level: pauNWncslrs0[_obfStr(<int>[
              197,
              163,
              238,
              189,
              182,
              150,
              216,
              18,
              236,
              58,
              124,
              2
            ], <int>[
              243,
              52,
              37,
              5,
              28
            ], <int>[
              199,
              167,
              178,
              177,
              134,
              138,
              76,
              207,
              15,
              146,
              206,
              73,
              51,
              159,
              52,
              54
            ])] as num? ??
            0,
        onlineTs: pauNWncslrs0[_obfStr(<int>[
              214,
              163,
              155,
              232,
              8,
              77,
              217,
              98,
              23,
              192,
              164,
              35
            ], <int>[
              38,
              128,
              17,
              76,
              6,
              203,
              12,
              158,
              68
            ], <int>[
              208,
              153,
              115,
              124,
              244,
              107,
              230,
              21,
              182,
              14,
              154,
              153,
              200,
              170,
              92,
              84
            ])] as num? ??
            0,
        roomCard: pauNWncslrs0[_obfStr(<int>[
                  111,
                  182,
                  219,
                  107,
                  180,
                  21,
                  177,
                  137,
                  40,
                  48,
                  183,
                  92
                ], <int>[
                  146,
                  149,
                  149,
                  67,
                  240,
                  221,
                  165,
                  29,
                  173
                ], <int>[
                  162,
                  57,
                  73,
                  78,
                  226,
                  159,
                  71,
                  5,
                  143,
                  61,
                  22,
                  3,
                  37,
                  113,
                  204,
                  152
                ])] ==
                null
            ? null
            : tpnB7pbjyVrbb.fromJson(pauNWncslrs0[_obfStr(<int>[
                36,
                61,
                214,
                83,
                10,
                90,
                191,
                34,
                197,
                106,
                79,
                156
              ], <int>[
                247,
                183,
                16,
                119,
                219,
                79,
                170,
                5,
                50
              ], <int>[
                5,
                8,
                226,
                90,
                169,
                70,
                51,
                191,
                170,
                123,
                135,
                201,
                26,
                125,
                206,
                127
              ])] as Map<String, dynamic>),
        roomFrame: pauNWncslrs0[_obfStr(<int>[
                  201,
                  239,
                  98,
                  238,
                  5,
                  79,
                  189,
                  39,
                  141,
                  195,
                  153,
                  131
                ], <int>[
                  5,
                  149,
                  51,
                  221,
                  31,
                  107,
                  45,
                  24,
                  122,
                  104
                ], <int>[
                  136,
                  222,
                  237,
                  45,
                  40,
                  233,
                  111,
                  202,
                  128,
                  22,
                  174,
                  32,
                  57,
                  105,
                  172,
                  210
                ])] ==
                null
            ? null
            : tpnB7pbjyVrbb.fromJson(pauNWncslrs0[_obfStr(<int>[
                215,
                170,
                212,
                248,
                43,
                38,
                111,
                49,
                127,
                194,
                41,
                93
              ], <int>[
                217,
                129,
                226,
                40,
                63,
                72,
                203,
                154,
                123,
                109
              ], <int>[
                31,
                141,
                55,
                224,
                60,
                89,
                73,
                249,
                233,
                90,
                46,
                23,
                252,
                143,
                167,
                117
              ])] as Map<String, dynamic>),
        soundPattern: pauNWncslrs0[_obfStr(<int>[
                  173,
                  66,
                  72,
                  45,
                  227,
                  119,
                  226,
                  195,
                  50,
                  61,
                  22,
                  41
                ], <int>[
                  141,
                  159,
                  210,
                  27,
                  111,
                  58,
                  60,
                  143,
                  250,
                  170,
                  92,
                  43,
                  219
                ], <int>[
                  73,
                  193,
                  192,
                  115,
                  252,
                  224,
                  11,
                  158,
                  191,
                  96,
                  235,
                  62,
                  176,
                  252,
                  182,
                  88
                ])] ==
                null
            ? null
            : tpnB7pbjyVrbb.fromJson(pauNWncslrs0[_obfStr(<int>[
                235,
                217,
                80,
                62,
                72,
                191,
                222,
                246,
                97,
                94,
                128,
                156
              ], <int>[
                50,
                53,
                9,
                79,
                7,
                3,
                109,
                67,
                171,
                92,
                11,
                36,
                158
              ], <int>[
                87,
                137,
                186,
                67,
                3,
                227,
                83,
                49,
                242,
                114,
                185,
                130,
                183,
                25,
                241,
                12
              ])] as Map<String, dynamic>),
        vehicle: pauNWncslrs0[_obfStr(<int>[
                  240,
                  209,
                  68,
                  253,
                  221,
                  200,
                  45,
                  89,
                  193,
                  42,
                  74,
                  100
                ], <int>[
                  190,
                  1,
                  134,
                  72,
                  161,
                  232,
                  185
                ], <int>[
                  243,
                  197,
                  71,
                  223,
                  139,
                  146,
                  241,
                  182,
                  125,
                  116,
                  64,
                  27,
                  192,
                  185,
                  93,
                  244
                ])] ==
                null
            ? null
            : tpnB7pbjyVrbb.fromJson(pauNWncslrs0[_obfStr(<int>[
                66,
                127,
                223,
                147,
                219,
                66,
                250,
                248,
                186,
                0,
                212,
                104
              ], <int>[
                89,
                27,
                246,
                151,
                223,
                245,
                253
              ], <int>[
                109,
                98,
                80,
                169,
                141,
                44,
                29,
                144,
                83,
                211,
                129,
                118,
                99,
                107,
                29,
                79
              ])] as Map<String, dynamic>),
        vipBackground: (pauNWncslrs0[_obfStr(<int>[
              120,
              73,
              200,
              212,
              47,
              195,
              1,
              139,
              243,
              231,
              177,
              79
            ], <int>[
              188,
              22,
              119,
              192,
              4,
              209,
              106,
              117,
              35,
              249,
              156,
              196,
              253,
              238
            ], <int>[
              162,
              215,
              105,
              114,
              239,
              88,
              128,
              186,
              104,
              200,
              17,
              89,
              54,
              150,
              239,
              9
            ])] ??
            '') as String,
        vipLevel: pauNWncslrs0[_obfStr(<int>[
              119,
              109,
              214,
              195,
              248,
              170,
              44,
              121,
              170,
              4,
              10,
              91
            ], <int>[
              91,
              81,
              100,
              78,
              171,
              19,
              174,
              69,
              61
            ], <int>[
              243,
              154,
              96,
              237,
              5,
              172,
              67,
              216,
              129,
              121,
              250,
              35,
              240,
              44,
              179,
              164
            ])] as num? ??
            0,
        wealthLevel: pauNWncslrs0[_obfStr(<int>[
                  51,
                  51,
                  81,
                  221,
                  170,
                  142,
                  248,
                  66,
                  248,
                  238,
                  22,
                  200
                ], <int>[
                  225,
                  99,
                  241,
                  87,
                  166,
                  116,
                  233,
                  218,
                  13,
                  39,
                  147,
                  24
                ], <int>[
                  47,
                  33,
                  125,
                  20,
                  13,
                  133,
                  240,
                  80,
                  6,
                  94,
                  38,
                  8,
                  170,
                  56,
                  125,
                  119
                ])] ==
                null
            ? null
            : tUrcTfb74AFv.fromJson(pauNWncslrs0[_obfStr(<int>[
                170,
                88,
                54,
                20,
                161,
                84,
                146,
                222,
                206,
                126,
                80,
                71
              ], <int>[
                140,
                170,
                210,
                218,
                34,
                59,
                134,
                23,
                225,
                215,
                216,
                158
              ], <int>[
                9,
                249,
                96,
                202,
                233,
                175,
                126,
                78,
                239,
                0,
                245,
                112,
                51,
                228,
                91,
                2
              ])] as Map<String, dynamic>),
        titleUser: (pauNWncslrs0[_obfStr(<int>[
                  61,
                  123,
                  49,
                  152,
                  209,
                  208,
                  98,
                  136,
                  118,
                  233,
                  194,
                  183
                ], <int>[
                  70,
                  107,
                  151,
                  170,
                  26,
                  91,
                  179,
                  152,
                  33,
                  62
                ], <int>[
                  8,
                  175,
                  121,
                  79,
                  183,
                  73,
                  155,
                  125,
                  200,
                  71,
                  192,
                  182,
                  53,
                  120,
                  200,
                  53
                ])] as List<dynamic>? ??
                [])
            .map((p8G2SjbZyqQjb) =>
                tr9ONSewTUP.fromJson(p8G2SjbZyqQjb as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'nick': nick,
        'portrait': portrait,
        'premium_num_info': premiumNumInfo?.toJson(),
        'age': age,
        'beat_time': beatTime,
        'background_wall': backgroundWall?.toJson(),
        'birth': birth,
        'charm_level': charmLevel?.toJson(),
        'color_nick_rgb_list': colorNickRgbList,
        'country_code': countryCode,
        'country_flag': countryFlag,
        'country_name': countryName,
        'cv': cv,
        'description': description,
        'gender': gender?.code,
        'good_id': goodId,
        'head_frame': headFrame?.toJson(),
        'is_official': isOfficial,
        'is_social_anchor': isSocialAnchor,
        'is_super_admin': isSuperAdmin,
        'level': level,
        'online_ts': onlineTs,
        'room_card': roomCard?.toJson(),
        'room_frame': roomFrame?.toJson(),
        'sound_pattern': soundPattern?.toJson(),
        'vehicle': vehicle?.toJson(),
        'vip_background': vipBackground,
        'vip_level': vipLevel,
        'wealth_level': wealthLevel?.toJson(),
        'title_user':
            titleUser.map((pVlWlMbvjYoab) => pVlWlMbvjYoab.toJson()).toList(),
      };
}

/// 查询相册返回数据
class tBIruOJ0Ua8 {
  final List<tKcBO2mrCM1> albums;

  const tBIruOJ0Ua8({required this.albums});

  factory tBIruOJ0Ua8.fromJson(Map<String, dynamic> pm4fGJbkDJwg) =>
      tBIruOJ0Ua8(
        albums: (pm4fGJbkDJwg[_obfStr(<int>[
                  24,
                  88,
                  115,
                  45,
                  76,
                  77,
                  78,
                  219,
                  217,
                  131,
                  64,
                  78
                ], <int>[
                  91,
                  27,
                  108,
                  61,
                  86,
                  236
                ], <int>[
                  203,
                  190,
                  0,
                  229,
                  45,
                  94,
                  133,
                  243,
                  197,
                  44,
                  114,
                  138,
                  1,
                  40,
                  80,
                  110
                ])] as List<dynamic>? ??
                [])
            .map((psaDdvJWYMm) =>
                tKcBO2mrCM1.fromJson(psaDdvJWYMm as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'albums': albums.map((pK9hrNbDBDQU) => pK9hrNbDBDQU.toJson()).toList(),
      };
}

/// 相册
class tKcBO2mrCM1 {
  final String pic;

  /// 0：审核中，1-审核通过，2-审核不通过
  final num state;
  final String key;

  const tKcBO2mrCM1(
      {required this.pic, required this.state, required this.key});

  factory tKcBO2mrCM1.fromJson(Map<String, dynamic> pqSlbpclBX2Z) =>
      tKcBO2mrCM1(
        pic: (pqSlbpclBX2Z[_obfStr(<int>[
              68,
              124,
              65,
              7,
              8,
              26,
              171,
              75,
              181,
              252,
              63,
              157
            ], <int>[
              39,
              147,
              101
            ], <int>[
              241,
              219,
              161,
              26,
              253,
              255,
              185,
              247,
              153,
              227,
              229,
              0,
              82,
              251,
              145,
              90
            ])] ??
            '') as String,
        state: pqSlbpclBX2Z[_obfStr(<int>[
              44,
              56,
              192,
              114,
              37,
              101,
              21,
              193,
              120,
              234,
              134,
              206
            ], <int>[
              202,
              117,
              183,
              45,
              251
            ], <int>[
              201,
              97,
              26,
              164,
              156,
              65,
              211,
              131,
              94,
              178,
              165,
              96,
              206,
              130,
              56,
              118
            ])] as num? ??
            0,
        key: (pqSlbpclBX2Z[_obfStr(<int>[
              70,
              135,
              116,
              234,
              2,
              202,
              101,
              101,
              166,
              109,
              217,
              176
            ], <int>[
              107,
              180,
              43
            ], <int>[
              69,
              168,
              186,
              231,
              253,
              240,
              88,
              218,
              56,
              238,
              215,
              152,
              175,
              125,
              235,
              46
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'pic': pic,
        'state': state,
        'key': key,
      };
}

/// 金币余额映射
class t7enSgcLZGHh {
  final num coinerGold;
  final num gold;
  final num point;
  final num silver;
  final num yellowGold;

  const t7enSgcLZGHh({
    required this.coinerGold,
    required this.gold,
    required this.point,
    required this.silver,
    required this.yellowGold,
  });

  factory t7enSgcLZGHh.fromJson(Map<String, dynamic> puVKYsccHSlS) =>
      t7enSgcLZGHh(
        coinerGold: puVKYsccHSlS[_obfStr(<int>[
              124,
              236,
              235,
              91,
              97,
              238,
              79,
              152,
              127,
              153,
              76,
              75
            ], <int>[
              205,
              133,
              150,
              46,
              162,
              231,
              25,
              152,
              154,
              26,
              18
            ], <int>[
              221,
              191,
              166,
              247,
              253,
              50,
              39,
              200,
              16,
              192,
              89,
              254,
              62,
              35,
              63,
              32
            ])] as num? ??
            0,
        gold: puVKYsccHSlS[_obfStr(<int>[
              247,
              3,
              122,
              58,
              55,
              182,
              234,
              217,
              125,
              181,
              230,
              91
            ], <int>[
              191,
              73,
              152,
              45
            ], <int>[
              247,
              34,
              8,
              213,
              34,
              85,
              41,
              64,
              2,
              162,
              164,
              182,
              188,
              44,
              29,
              253
            ])] as num? ??
            0,
        point: puVKYsccHSlS[_obfStr(<int>[
              153,
              105,
              196,
              4,
              0,
              124,
              176,
              30,
              126,
              240,
              213,
              199
            ], <int>[
              61,
              242,
              140,
              92,
              240
            ], <int>[
              162,
              235,
              212,
              164,
              67,
              237,
              52,
              186,
              136,
              166,
              239,
              157,
              169,
              129,
              170,
              13
            ])] as num? ??
            0,
        silver: puVKYsccHSlS[_obfStr(<int>[
              182,
              57,
              43,
              144,
              41,
              212,
              150,
              196,
              255,
              42,
              9,
              39
            ], <int>[
              30,
              62,
              25,
              52,
              175,
              105
            ], <int>[
              160,
              243,
              124,
              214,
              240,
              112,
              27,
              34,
              123,
              18,
              171,
              252,
              242,
              29,
              139,
              84
            ])] as num? ??
            0,
        yellowGold: puVKYsccHSlS[_obfStr(<int>[
              12,
              37,
              42,
              49,
              206,
              43,
              4,
              134,
              52,
              23,
              100,
              236
            ], <int>[
              156,
              104,
              73,
              70,
              110,
              245,
              174,
              131,
              144,
              249,
              34
            ], <int>[
              143,
              38,
              169,
              247,
              78,
              201,
              206,
              217,
              207,
              245,
              73,
              79,
              43,
              9,
              15,
              63
            ])] as num? ??
            0,
      );

  Map<String, dynamic> toJson() => {
        'coiner_gold': coinerGold,
        'gold': gold,
        'point': point,
        'silver': silver,
        'yellow_gold': yellowGold,
      };
}

/// 获取金币余额返回数据
class tsJv48bJsCjT {
  final num uid;
  final t7enSgcLZGHh? coinMap;
  final t7enSgcLZGHh? aggCoinMap;
  final num pointUsdMoney;
  final String pointUsdMoneyDesc;

  const tsJv48bJsCjT({
    required this.uid,
    required this.coinMap,
    required this.aggCoinMap,
    required this.pointUsdMoney,
    required this.pointUsdMoneyDesc,
  });

  factory tsJv48bJsCjT.fromJson(Map<String, dynamic> pd8BkjcQuJnF) =>
      tsJv48bJsCjT(
        uid: pd8BkjcQuJnF[_obfStr(<int>[
              68,
              168,
              156,
              195,
              26,
              77,
              81,
              130,
              110,
              176,
              147,
              1
            ], <int>[
              70,
              173,
              201
            ], <int>[
              14,
              57,
              100,
              103,
              77,
              245,
              34,
              131,
              171,
              152,
              103,
              156,
              74,
              175,
              240,
              216
            ])] as num? ??
            0,
        coinMap: pd8BkjcQuJnF[_obfStr(<int>[
                  253,
                  37,
                  200,
                  82,
                  140,
                  146,
                  74,
                  74,
                  21,
                  19,
                  33,
                  62
                ], <int>[
                  203,
                  17,
                  227,
                  142,
                  187,
                  227,
                  209,
                  48
                ], <int>[
                  119,
                  174,
                  78,
                  214,
                  209,
                  62,
                  60,
                  10,
                  137,
                  185,
                  40,
                  213,
                  63,
                  73,
                  66,
                  213
                ])] ==
                null
            ? null
            : t7enSgcLZGHh.fromJson(pd8BkjcQuJnF[_obfStr(<int>[
                218,
                245,
                137,
                87,
                32,
                206,
                102,
                28,
                97,
                199,
                22,
                63
              ], <int>[
                134,
                218,
                36,
                83,
                151,
                13,
                163,
                204
              ], <int>[
                119,
                17,
                186,
                221,
                47,
                5,
                136,
                240,
                182,
                114,
                182,
                57,
                224,
                240,
                145,
                126
              ])] as Map<String, dynamic>),
        aggCoinMap: pd8BkjcQuJnF[_obfStr(<int>[
                  52,
                  237,
                  192,
                  13,
                  72,
                  242,
                  157,
                  252,
                  112,
                  82,
                  245,
                  184
                ], <int>[
                  30,
                  219,
                  84,
                  253,
                  46,
                  169,
                  70,
                  211,
                  217,
                  203,
                  114,
                  80
                ], <int>[
                  215,
                  64,
                  29,
                  217,
                  206,
                  241,
                  189,
                  122,
                  27,
                  190,
                  166,
                  180,
                  62,
                  38,
                  93,
                  10
                ])] ==
                null
            ? null
            : t7enSgcLZGHh.fromJson(pd8BkjcQuJnF[_obfStr(<int>[
                28,
                166,
                192,
                220,
                47,
                12,
                70,
                3,
                188,
                119,
                129,
                104
              ], <int>[
                207,
                253,
                94,
                236,
                106,
                173,
                169,
                98,
                40,
                156,
                237,
                241
              ], <int>[
                181,
                183,
                91,
                180,
                89,
                189,
                46,
                162,
                141,
                85,
                12,
                47,
                43,
                230,
                52,
                182
              ])] as Map<String, dynamic>),
        pointUsdMoney: pd8BkjcQuJnF[_obfStr(<int>[
              152,
              200,
              104,
              243,
              154,
              92,
              174,
              128,
              90,
              73,
              34,
              224
            ], <int>[
              255,
              1,
              51,
              130,
              113,
              210,
              105,
              157,
              246,
              175,
              240,
              7,
              6,
              23,
              7
            ], <int>[
              147,
              198,
              168,
              88,
              219,
              38,
              91,
              18,
              202,
              136,
              139,
              112,
              180,
              174,
              213,
              197
            ])] as num? ??
            0,
        pointUsdMoneyDesc: (pd8BkjcQuJnF[_obfStr(<int>[
              95,
              91,
              70,
              14,
              231,
              114,
              113,
              228,
              66,
              243,
              185,
              218
            ], <int>[
              235,
              84,
              40,
              75,
              213,
              253,
              196,
              9,
              186,
              50,
              48,
              245,
              231,
              174,
              4,
              0,
              85,
              195,
              128,
              151
            ], <int>[
              20,
              48,
              76,
              131,
              156,
              75,
              86,
              192,
              90,
              33,
              2,
              179,
              57,
              231,
              143,
              114
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'coin_map': coinMap?.toJson(),
        'agg_coin_map': aggCoinMap?.toJson(),
        'point_usd_money': pointUsdMoney,
        'point_usd_money_desc': pointUsdMoneyDesc,
      };
}
