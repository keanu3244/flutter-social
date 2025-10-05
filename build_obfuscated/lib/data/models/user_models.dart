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
// 用户相关模型（由 TS 类型转换）

/// 性别（1:女 2:男）
enum eiDm3MDihmZ {
  ev0pUxYE89h1(1),
  evVtTZFbLJ7ZL(2);

  final int code;
  const eiDm3MDihmZ(this.code);

  static eiDm3MDihmZ fromCode(int p3UlU5bkcZi4) =>
      p3UlU5bkcZi4 == 1 ? eiDm3MDihmZ.ev0pUxYE89h1 : eiDm3MDihmZ.evVtTZFbLJ7ZL;
}

/// 会员靓号信息
class tihVJFbN9o1O {
  final num uid;
  final num premiumNum;
  final String backgroundUrl;
  final num changeColorLevel;
  final num level;
  final num endTime;

  const tihVJFbN9o1O({
    required this.uid,
    required this.premiumNum,
    required this.backgroundUrl,
    required this.changeColorLevel,
    required this.level,
    required this.endTime,
  });

  factory tihVJFbN9o1O.fromJson(Map<String, dynamic> pGGmxgUKCeH) =>
      tihVJFbN9o1O(
        uid: pGGmxgUKCeH[_obfStr(<int>[
              0,
              236,
              87,
              7,
              254,
              194,
              193,
              195,
              248,
              3,
              5,
              77
            ], <int>[
              148,
              154,
              80
            ], <int>[
              181,
              206,
              230,
              42,
              133,
              25,
              173,
              169,
              44,
              94,
              15,
              144,
              7,
              35,
              150,
              3
            ])] as num? ??
            0,
        premiumNum: pGGmxgUKCeH[_obfStr(<int>[
              6,
              205,
              61,
              50,
              168,
              107,
              246,
              66,
              84,
              47,
              93,
              64
            ], <int>[
              143,
              187,
              203,
              98,
              86,
              23,
              35,
              23,
              142,
              209,
              85
            ], <int>[
              193,
              118,
              13,
              185,
              76,
              57,
              128,
              132,
              200,
              225,
              38,
              68,
              140,
              78,
              8,
              151
            ])] as num? ??
            0,
        backgroundUrl: (pGGmxgUKCeH[_obfStr(<int>[
              177,
              24,
              181,
              88,
              29,
              148,
              14,
              142,
              185,
              38,
              164,
              35
            ], <int>[
              106,
              124,
              169,
              154,
              233,
              68,
              128,
              215,
              29,
              199,
              217,
              36,
              99,
              51
            ], <int>[
              52,
              144,
              168,
              244,
              82,
              174,
              63,
              191,
              245,
              75,
              108,
              0,
              68,
              173,
              87,
              207
            ])] ??
            '') as String,
        changeColorLevel: pGGmxgUKCeH[_obfStr(<int>[
              55,
              187,
              48,
              176,
              229,
              71,
              126,
              72,
              235,
              229,
              69,
              162
            ], <int>[
              112,
              131,
              215,
              16,
              44,
              63,
              252,
              252,
              14,
              14,
              119,
              55,
              82,
              65,
              170,
              173,
              65,
              132
            ], <int>[
              35,
              140,
              185,
              84,
              63,
              187,
              171,
              240,
              182,
              6,
              100,
              166,
              16,
              255,
              73,
              206
            ])] as num? ??
            0,
        level: pGGmxgUKCeH[_obfStr(<int>[
              226,
              163,
              180,
              71,
              2,
              245,
              35,
              77,
              31,
              48,
              147,
              213
            ], <int>[
              13,
              172,
              93,
              78,
              85
            ], <int>[
              239,
              192,
              211,
              211,
              68,
              176,
              176,
              51,
              47,
              122,
              15,
              214,
              213,
              240,
              79,
              152
            ])] as num? ??
            0,
        endTime: pGGmxgUKCeH[_obfStr(<int>[
              83,
              33,
              30,
              154,
              69,
              176,
              86,
              65,
              118,
              192,
              97,
              88
            ], <int>[
              154,
              61,
              202,
              39,
              133,
              109,
              86,
              252
            ], <int>[
              178,
              73,
              6,
              245,
              40,
              66,
              214,
              170,
              146,
              136,
              66,
              204,
              1,
              227,
              127,
              197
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
class t6Jz345Muyf {
  final num uid;
  final String nick;
  final String portrait;
  final tihVJFbN9o1O? premiumNumInfo;

  const t6Jz345Muyf({
    required this.uid,
    required this.nick,
    required this.portrait,
    required this.premiumNumInfo,
  });

  factory t6Jz345Muyf.fromJson(Map<String, dynamic> pasaaVBL55W) => t6Jz345Muyf(
        uid: pasaaVBL55W[_obfStr(<int>[
              18,
              204,
              127,
              42,
              99,
              121,
              218,
              136,
              139,
              91,
              72,
              58
            ], <int>[
              93,
              41,
              13
            ], <int>[
              63,
              37,
              60,
              34,
              221,
              250,
              32,
              108,
              55,
              9,
              153,
              59,
              119,
              121,
              164,
              181
            ])] as num? ??
            0,
        nick: (pasaaVBL55W[_obfStr(<int>[
              121,
              47,
              163,
              139,
              82,
              225,
              122,
              250,
              86,
              152,
              63,
              8
            ], <int>[
              55,
              121,
              193,
              12
            ], <int>[
              205,
              18,
              199,
              75,
              187,
              181,
              231,
              119,
              243,
              14,
              103,
              120,
              40,
              123,
              246,
              75
            ])] ??
            '') as String,
        portrait: (pasaaVBL55W[_obfStr(<int>[
              90,
              245,
              161,
              206,
              192,
              73,
              111,
              56,
              89,
              36,
              58,
              159
            ], <int>[
              16,
              54,
              160,
              127,
              83,
              183,
              197,
              101
            ], <int>[
              145,
              160,
              68,
              180,
              193,
              221,
              130,
              178,
              242,
              217,
              31,
              28,
              93,
              47,
              109,
              160
            ])] ??
            '') as String,
        premiumNumInfo: pasaaVBL55W[_obfStr(<int>[
                  114,
                  247,
                  12,
                  137,
                  71,
                  112,
                  57,
                  16,
                  11,
                  37,
                  166,
                  12
                ], <int>[
                  142,
                  140,
                  255,
                  145,
                  24,
                  27,
                  234,
                  117,
                  11,
                  21,
                  124,
                  242,
                  102,
                  109,
                  47,
                  169
                ], <int>[
                  169,
                  121,
                  62,
                  255,
                  198,
                  166,
                  146,
                  131,
                  183,
                  74,
                  210,
                  233,
                  5,
                  188,
                  101,
                  212
                ])] ==
                null
            ? null
            : tihVJFbN9o1O.fromJson(pasaaVBL55W[_obfStr(<int>[
                75,
                27,
                109,
                169,
                141,
                190,
                249,
                36,
                185,
                219,
                112,
                13
              ], <int>[
                99,
                179,
                211,
                119,
                166,
                152,
                98,
                91,
                21,
                198,
                216,
                136,
                88,
                85,
                163,
                52
              ], <int>[
                238,
                90,
                146,
                44,
                107,
                165,
                221,
                153,
                196,
                48,
                141,
                133,
                247,
                28,
                216,
                37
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
class tkbbrhbdhAv6 {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const tkbbrhbdhAv6({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tkbbrhbdhAv6.fromJson(Map<String, dynamic> p8VafHbqRKdg) =>
      tkbbrhbdhAv6(
        floatingScreenBottomPic: (p8VafHbqRKdg[_obfStr(<int>[
              54,
              197,
              17,
              196,
              13,
              64,
              161,
              93,
              35,
              59,
              222,
              98
            ], <int>[
              75,
              38,
              142,
              88,
              82,
              146,
              179,
              45,
              224,
              173,
              73,
              251,
              247,
              190,
              213,
              10,
              218,
              96,
              146,
              84,
              207,
              148,
              47,
              199,
              48,
              254
            ], <int>[
              203,
              172,
              98,
              42,
              126,
              122,
              70,
              14,
              178,
              68,
              134,
              221,
              166,
              200,
              246,
              97
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p8VafHbqRKdg[_obfStr(<int>[
              196,
              59,
              229,
              25,
              3,
              161,
              3,
              187,
              191,
              202,
              244,
              187
            ], <int>[
              25,
              29,
              65,
              118,
              75,
              16,
              113,
              120,
              116,
              29,
              81,
              173,
              86,
              101,
              7,
              206,
              136,
              185,
              49,
              183,
              100,
              208,
              188,
              16,
              216,
              75,
              78,
              121,
              225,
              32,
              190
            ], <int>[
              159,
              91,
              109,
              16,
              19,
              80,
              210,
              40,
              11,
              178,
              110,
              230,
              197,
              142,
              51,
              50
            ])] ??
            '') as String,
        floatingScreenNickColor: (p8VafHbqRKdg[_obfStr(<int>[
              131,
              29,
              153,
              44,
              119,
              244,
              5,
              113,
              187,
              139,
              74,
              115
            ], <int>[
              58,
              4,
              83,
              210,
              192,
              91,
              154,
              100,
              84,
              50,
              185,
              81,
              204,
              253,
              108,
              246,
              84,
              21,
              178,
              104,
              248,
              41,
              48,
              189,
              3,
              219
            ], <int>[
              223,
              255,
              11,
              1,
              42,
              26,
              203,
              246,
              18,
              61,
              6,
              195,
              153,
              187,
              240,
              213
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
class t7SUH3bVkjWl {
  final String url;
  final String previewUrl;
  final num effectType;
  final num resImgType;
  final String resName; // TS 中此处为 string
  final String name;
  final num resId;
  final tkbbrhbdhAv6? resExtObj;

  const t7SUH3bVkjWl({
    required this.url,
    required this.previewUrl,
    required this.effectType,
    required this.resImgType,
    required this.resName,
    required this.name,
    required this.resId,
    required this.resExtObj,
  });

  factory t7SUH3bVkjWl.fromJson(Map<String, dynamic> p0RF1qzws1o) =>
      t7SUH3bVkjWl(
        url: (p0RF1qzws1o[_obfStr(<int>[
              187,
              138,
              205,
              61,
              77,
              106,
              40,
              15,
              225,
              126,
              148,
              240
            ], <int>[
              38,
              217,
              14
            ], <int>[
              165,
              72,
              107,
              20,
              205,
              207,
              176,
              95,
              105,
              30,
              255,
              186,
              80,
              216,
              48,
              242
            ])] ??
            '') as String,
        previewUrl: (p0RF1qzws1o[_obfStr(<int>[
              213,
              123,
              154,
              52,
              49,
              151,
              25,
              25,
              53,
              232,
              182,
              50
            ], <int>[
              85,
              37,
              236,
              78,
              127,
              201,
              167,
              188,
              30,
              114,
              228
            ], <int>[
              37,
              113,
              37,
              13,
              223,
              20,
              141,
              123,
              217,
              209,
              169,
              35,
              117,
              251,
              83,
              63
            ])] ??
            '') as String,
        effectType: p0RF1qzws1o[_obfStr(<int>[
              216,
              96,
              127,
              107,
              102,
              13,
              112,
              183,
              106,
              76,
              147,
              75
            ], <int>[
              230,
              160,
              33,
              233,
              85,
              176,
              209,
              129,
              78,
              216,
              151
            ], <int>[
              60,
              139,
              35,
              208,
              3,
              50,
              4,
              70,
              136,
              148,
              156,
              107,
              62,
              174,
              174,
              62
            ])] as num? ??
            0,
        resImgType: p0RF1qzws1o[_obfStr(<int>[
              94,
              58,
              160,
              47,
              97,
              240,
              51,
              167,
              23,
              165,
              119,
              233
            ], <int>[
              8,
              29,
              199,
              119,
              89,
              12,
              93,
              203,
              127,
              86,
              169,
              243
            ], <int>[
              127,
              107,
              94,
              127,
              177,
              222,
              212,
              107,
              124,
              145,
              247,
              192,
              119,
              51,
              136,
              255
            ])] as num? ??
            0,
        resName: (p0RF1qzws1o[_obfStr(<int>[
              1,
              18,
              204,
              3,
              143,
              129,
              208,
              110,
              13,
              55,
              220,
              229
            ], <int>[
              92,
              35,
              28,
              221,
              235,
              251,
              163,
              252
            ], <int>[
              166,
              16,
              12,
              247,
              244,
              175,
              19,
              138,
              63,
              185,
              63,
              213,
              15,
              184,
              238,
              200
            ])] ??
            '') as String,
        name: (p0RF1qzws1o[_obfStr(<int>[
              171,
              104,
              72,
              78,
              4,
              97,
              2,
              53,
              104,
              27,
              186,
              22
            ], <int>[
              95,
              36,
              42,
              143
            ], <int>[
              251,
              254,
              69,
              252,
              156,
              65,
              219,
              124,
              166,
              153,
              232,
              220,
              176,
              242,
              255,
              8
            ])] ??
            '') as String,
        resId: p0RF1qzws1o[_obfStr(<int>[
              161,
              1,
              120,
              211,
              109,
              155,
              140,
              85,
              252,
              137,
              79,
              72
            ], <int>[
              231,
              207,
              159,
              193,
              189,
              84
            ], <int>[
              67,
              165,
              190,
              182,
              139,
              237,
              244,
              162,
              88,
              34,
              66,
              11,
              103,
              7,
              148,
              6
            ])] as num? ??
            0,
        resExtObj: p0RF1qzws1o[_obfStr(<int>[
                  152,
                  205,
                  159,
                  48,
                  65,
                  45,
                  160,
                  226,
                  30,
                  161,
                  255,
                  63
                ], <int>[
                  134,
                  234,
                  230,
                  205,
                  98,
                  134,
                  166,
                  247,
                  35,
                  62,
                  205
                ], <int>[
                  74,
                  245,
                  233,
                  55,
                  188,
                  130,
                  16,
                  238,
                  43,
                  24,
                  237,
                  96,
                  205,
                  116,
                  196,
                  190
                ])] ==
                null
            ? null
            : tkbbrhbdhAv6.fromJson(p0RF1qzws1o[_obfStr(<int>[
                81,
                72,
                48,
                31,
                242,
                227,
                214,
                186,
                212,
                132,
                11,
                159
              ], <int>[
                110,
                141,
                216,
                63,
                58,
                181,
                70,
                39,
                151,
                124,
                162
              ], <int>[
                38,
                81,
                240,
                162,
                30,
                228,
                212,
                86,
                67,
                50,
                160,
                112,
                129,
                179,
                106,
                16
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
class tADUMBlPFKc {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const tADUMBlPFKc({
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

  factory tADUMBlPFKc.fromJson(Map<String, dynamic> p0tlFcrrk7eb) =>
      tADUMBlPFKc(
        uid: p0tlFcrrk7eb[_obfStr(<int>[
              14,
              132,
              132,
              115,
              15,
              137,
              216,
              161,
              165,
              91,
              204,
              81
            ], <int>[
              27,
              48,
              10
            ], <int>[
              222,
              53,
              121,
              55,
              115,
              90,
              164,
              17,
              26,
              225,
              46,
              14,
              47,
              236,
              70,
              159
            ])] as num? ??
            0,
        levelLabel: (p0tlFcrrk7eb[_obfStr(<int>[
              206,
              145,
              146,
              24,
              225,
              66,
              216,
              46,
              206,
              25,
              84,
              92
            ], <int>[
              100,
              168,
              0,
              16,
              213,
              64,
              45,
              142,
              204,
              28,
              236
            ], <int>[
              7,
              146,
              20,
              212,
              122,
              136,
              161,
              33,
              255,
              67,
              182,
              103,
              238,
              124,
              43,
              92
            ])] ??
            '') as String,
        levelIcon: (p0tlFcrrk7eb[_obfStr(<int>[
              177,
              98,
              196,
              178,
              175,
              141,
              219,
              41,
              112,
              231,
              155,
              176
            ], <int>[
              158,
              253,
              92,
              177,
              209,
              101,
              148,
              201,
              119,
              66
            ], <int>[
              175,
              30,
              88,
              38,
              216,
              72,
              192,
              237,
              230,
              200,
              120,
              38,
              155,
              253,
              57,
              171
            ])] ??
            '') as String,
        levelBackground: (p0tlFcrrk7eb[_obfStr(<int>[
              243,
              92,
              247,
              20,
              236,
              141,
              157,
              135,
              74,
              164,
              72,
              82
            ], <int>[
              51,
              61,
              194,
              158,
              61,
              178,
              184,
              153,
              55,
              58,
              221,
              190,
              191,
              108,
              170,
              99
            ], <int>[
              27,
              107,
              21,
              39,
              194,
              99,
              136,
              47,
              132,
              152,
              101,
              126,
              35,
              179,
              112,
              227
            ])] ??
            '') as String,
        currentValue: p0tlFcrrk7eb[_obfStr(<int>[
              4,
              20,
              149,
              59,
              164,
              90,
              152,
              138,
              101,
              150,
              20,
              228
            ], <int>[
              176,
              107,
              105,
              149,
              29,
              92,
              86,
              181,
              74,
              185,
              100,
              226,
              8
            ], <int>[
              21,
              209,
              75,
              56,
              175,
              100,
              226,
              219,
              187,
              153,
              252,
              245,
              48,
              101,
              138,
              248
            ])] as num? ??
            0,
        level: p0tlFcrrk7eb[_obfStr(<int>[
              201,
              153,
              48,
              54,
              116,
              68,
              43,
              87,
              64,
              112,
              37,
              108
            ], <int>[
              150,
              119,
              115,
              201,
              119
            ], <int>[
              67,
              50,
              128,
              152,
              157,
              85,
              33,
              122,
              136,
              67,
              101,
              200,
              51,
              205,
              55,
              136
            ])] as num? ??
            0,
        currentLevelMin: p0tlFcrrk7eb[_obfStr(<int>[
              246,
              139,
              199,
              208,
              105,
              159,
              158,
              5,
              93,
              96,
              253,
              19
            ], <int>[
              65,
              173,
              47,
              202,
              13,
              18,
              57,
              178,
              189,
              222,
              177,
              205,
              190,
              208,
              150,
              64,
              99
            ], <int>[
              93,
              17,
              3,
              55,
              19,
              91,
              73,
              62,
              124,
              184,
              65,
              239,
              139,
              36,
              227,
              152
            ])] as num? ??
            0,
        currentLevelMax: p0tlFcrrk7eb[_obfStr(<int>[
              74,
              175,
              8,
              214,
              197,
              24,
              128,
              124,
              50,
              150,
              15,
              238
            ], <int>[
              39,
              30,
              3,
              166,
              126,
              139,
              252,
              182,
              170,
              33,
              175,
              67,
              112,
              156,
              94,
              102,
              56
            ], <int>[
              188,
              153,
              209,
              224,
              86,
              48,
              144,
              19,
              78,
              237,
              230,
              119,
              32,
              225,
              163,
              231
            ])] as num? ??
            0,
        distanceNext: p0tlFcrrk7eb[_obfStr(<int>[
              169,
              104,
              139,
              219,
              31,
              25,
              251,
              26,
              61,
              50,
              152,
              239
            ], <int>[
              15,
              208,
              120,
              54,
              53,
              93,
              0,
              88,
              211,
              208,
              212,
              223,
              241
            ], <int>[
              233,
              190,
              183,
              253,
              94,
              233,
              147,
              221,
              106,
              217,
              253,
              243,
              74,
              227,
              143,
              219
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
class t0xc6SC0F3c {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const t0xc6SC0F3c({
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

  factory t0xc6SC0F3c.fromJson(Map<String, dynamic> p9IHpVK76xab) =>
      t0xc6SC0F3c(
        uid: p9IHpVK76xab[_obfStr(<int>[
              208,
              113,
              96,
              211,
              99,
              250,
              53,
              221,
              219,
              225,
              102,
              2
            ], <int>[
              39,
              238,
              163
            ], <int>[
              101,
              54,
              102,
              52,
              148,
              0,
              135,
              2,
              182,
              200,
              155,
              29,
              28,
              244,
              136,
              143
            ])] as num? ??
            0,
        levelLabel: (p9IHpVK76xab[_obfStr(<int>[
              223,
              241,
              5,
              166,
              237,
              122,
              169,
              66,
              231,
              116,
              211,
              114
            ], <int>[
              87,
              144,
              138,
              16,
              88,
              143,
              41,
              205,
              230,
              149,
              210
            ], <int>[
              191,
              45,
              108,
              39,
              152,
              207,
              80,
              45,
              188,
              62,
              43,
              65,
              218,
              85,
              57,
              121
            ])] ??
            '') as String,
        levelIcon: (p9IHpVK76xab[_obfStr(<int>[
              75,
              127,
              84,
              26,
              34,
              42,
              149,
              229,
              198,
              207,
              62,
              76
            ], <int>[
              225,
              35,
              78,
              201,
              225,
              45,
              5,
              101,
              163,
              130
            ], <int>[
              20,
              21,
              170,
              185,
              78,
              238,
              44,
              194,
              107,
              39,
              221,
              99,
              123,
              149,
              85,
              45
            ])] ??
            '') as String,
        levelBackground: (p9IHpVK76xab[_obfStr(<int>[
              232,
              19,
              110,
              74,
              12,
              115,
              45,
              29,
              14,
              5,
              223,
              229
            ], <int>[
              198,
              140,
              174,
              18,
              162,
              77,
              193,
              190,
              14,
              206,
              82,
              95,
              159,
              253,
              197,
              254
            ], <int>[
              199,
              200,
              167,
              144,
              171,
              91,
              216,
              130,
              190,
              70,
              238,
              120,
              140,
              215,
              172,
              29
            ])] ??
            '') as String,
        currentValue: p9IHpVK76xab[_obfStr(<int>[
              3,
              228,
              16,
              51,
              190,
              66,
              66,
              224,
              123,
              60,
              150,
              1
            ], <int>[
              139,
              202,
              151,
              12,
              56,
              42,
              113,
              52,
              124,
              58,
              56,
              29,
              97
            ], <int>[
              20,
              77,
              163,
              33,
              157,
              63,
              14,
              137,
              198,
              205,
              170,
              120,
              94,
              153,
              61,
              30
            ])] as num? ??
            0,
        level: p9IHpVK76xab[_obfStr(<int>[
              27,
              198,
              195,
              113,
              58,
              101,
              170,
              111,
              135,
              172,
              202,
              43
            ], <int>[
              80,
              57,
              74,
              41,
              244
            ], <int>[
              52,
              98,
              209,
              148,
              153,
              44,
              85,
              209,
              1,
              209,
              98,
              118,
              209,
              61,
              254,
              248
            ])] as num? ??
            0,
        currentLevelMin: p9IHpVK76xab[_obfStr(<int>[
              160,
              148,
              69,
              36,
              22,
              198,
              132,
              181,
              203,
              3,
              78,
              51
            ], <int>[
              254,
              212,
              213,
              235,
              19,
              22,
              47,
              1,
              204,
              166,
              97,
              127,
              1,
              225,
              36,
              75,
              55
            ], <int>[
              210,
              98,
              27,
              204,
              81,
              125,
              48,
              16,
              148,
              114,
              185,
              30,
              5,
              117,
              115,
              58
            ])] as num? ??
            0,
        currentLevelMax: p9IHpVK76xab[_obfStr(<int>[
              179,
              103,
              75,
              207,
              7,
              183,
              221,
              48,
              77,
              223,
              214,
              109
            ], <int>[
              221,
              216,
              78,
              242,
              229,
              137,
              5,
              220,
              31,
              160,
              244,
              239,
              228,
              242,
              160,
              10,
              56
            ], <int>[
              121,
              168,
              117,
              12,
              82,
              201,
              238,
              188,
              199,
              164,
              121,
              30,
              74,
              33,
              75,
              64
            ])] as num? ??
            0,
        distanceNext: p9IHpVK76xab[_obfStr(<int>[
              56,
              219,
              80,
              36,
              132,
              97,
              120,
              21,
              160,
              253,
              198,
              195
            ], <int>[
              51,
              13,
              67,
              106,
              80,
              84,
              66,
              84,
              91,
              185,
              230,
              0,
              4
            ], <int>[
              198,
              220,
              62,
              213,
              193,
              209,
              80,
              6,
              171,
              17,
              22,
              236,
              27,
              43,
              69,
              171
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
class tN5owvbTzbe7 {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  const tN5owvbTzbe7({
    required this.ar,
    required this.en,
    required this.zh,
    required this.zhTw,
  });

  factory tN5owvbTzbe7.fromJson(Map<String, dynamic> ptPpOmc3aKSU) =>
      tN5owvbTzbe7(
        ar: (ptPpOmc3aKSU[_obfStr(<int>[
              221,
              192,
              122,
              55,
              206,
              142,
              228,
              208,
              197,
              112,
              255,
              75
            ], <int>[
              168,
              239
            ], <int>[
              230,
              120,
              131,
              227,
              127,
              64,
              17,
              234,
              182,
              184,
              97,
              5,
              233,
              195,
              50,
              143
            ])] ??
            '') as String,
        en: (ptPpOmc3aKSU[_obfStr(<int>[
              196,
              73,
              93,
              69,
              19,
              213,
              172,
              207,
              155,
              186,
              48,
              115
            ], <int>[
              75,
              146
            ], <int>[
              214,
              115,
              76,
              156,
              129,
              115,
              112,
              6,
              79,
              169,
              169,
              175,
              125,
              14,
              224,
              131
            ])] ??
            '') as String,
        zh: (ptPpOmc3aKSU[_obfStr(<int>[
              189,
              165,
              24,
              95,
              252,
              79,
              201,
              132,
              47,
              25,
              72,
              222
            ], <int>[
              145,
              82
            ], <int>[
              162,
              226,
              214,
              21,
              201,
              78,
              38,
              49,
              193,
              127,
              165,
              181,
              212,
              234,
              181,
              26
            ])] ??
            '') as String,
        zhTw: (ptPpOmc3aKSU[_obfStr(<int>[
              79,
              0,
              216,
              182,
              149,
              35,
              147,
              226,
              90,
              150,
              66,
              36
            ], <int>[
              186,
              102,
              124,
              2,
              45
            ], <int>[
              76,
              101,
              93,
              80,
              120,
              58,
              149,
              180,
              42,
              195,
              67,
              134,
              249,
              210,
              122,
              172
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
class tPEh0pRKZcT {
  final num effectType;
  final String name;
  final String previewUrl;
  final t6eMx7bNkltp? resExtObj;
  final num resId;
  final num resImgType;

  /// 标签名称（多语言）
  final tN5owvbTzbe7? resName;
  final String url;

  const tPEh0pRKZcT({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tPEh0pRKZcT.fromJson(Map<String, dynamic> pGwTjsch0ZcV) =>
      tPEh0pRKZcT(
        effectType: pGwTjsch0ZcV[_obfStr(<int>[
              104,
              162,
              224,
              178,
              201,
              176,
              61,
              213,
              255,
              115,
              223,
              156
            ], <int>[
              101,
              1,
              1,
              154,
              185,
              249,
              22,
              118,
              111,
              38,
              114
            ], <int>[
              48,
              149,
              253,
              160,
              253,
              227,
              112,
              47,
              74,
              85,
              113,
              147,
              51,
              74,
              48,
              75
            ])] as num? ??
            0,
        name: (pGwTjsch0ZcV[_obfStr(<int>[
              62,
              5,
              193,
              252,
              61,
              190,
              44,
              223,
              254,
              130,
              234,
              22
            ], <int>[
              83,
              238,
              16,
              83
            ], <int>[
              244,
              99,
              5,
              109,
              115,
              172,
              207,
              24,
              52,
              149,
              148,
              231,
              63,
              251,
              148,
              135
            ])] ??
            '') as String,
        previewUrl: (pGwTjsch0ZcV[_obfStr(<int>[
              93,
              237,
              31,
              54,
              94,
              177,
              47,
              230,
              220,
              85,
              245,
              92
            ], <int>[
              134,
              30,
              137,
              39,
              54,
              149,
              95,
              51,
              81,
              60,
              210
            ], <int>[
              99,
              174,
              1,
              184,
              181,
              215,
              106,
              136,
              73,
              206,
              217,
              179,
              113,
              119,
              82,
              103
            ])] ??
            '') as String,
        resExtObj: pGwTjsch0ZcV[_obfStr(<int>[
                  154,
                  197,
                  32,
                  118,
                  1,
                  146,
                  139,
                  108,
                  36,
                  128,
                  180,
                  9
                ], <int>[
                  13,
                  66,
                  201,
                  48,
                  134,
                  251,
                  228,
                  171,
                  107,
                  108,
                  100
                ], <int>[
                  108,
                  132,
                  132,
                  133,
                  60,
                  93,
                  214,
                  44,
                  46,
                  176,
                  21,
                  92,
                  185,
                  235,
                  6,
                  69
                ])] ==
                null
            ? null
            : t6eMx7bNkltp.fromJson(pGwTjsch0ZcV[_obfStr(<int>[
                182,
                227,
                62,
                106,
                2,
                149,
                215,
                247,
                28,
                152,
                245,
                70
              ], <int>[
                206,
                74,
                198,
                187,
                187,
                164,
                21,
                184,
                186,
                158,
                221
              ], <int>[
                193,
                4,
                156,
                20,
                79,
                65,
                222,
                115,
                182,
                186,
                183,
                59,
                48,
                126,
                235,
                201
              ])] as Map<String, dynamic>),
        resId: pGwTjsch0ZcV[_obfStr(<int>[
              47,
              206,
              242,
              120,
              80,
              150,
              59,
              52,
              220,
              218,
              63,
              199
            ], <int>[
              55,
              3,
              177,
              106,
              146,
              167
            ], <int>[
              228,
              229,
              66,
              234,
              52,
              243,
              220,
              128,
              205,
              168,
              197,
              218,
              139,
              150,
              34,
              228
            ])] as num? ??
            0,
        resImgType: pGwTjsch0ZcV[_obfStr(<int>[
              100,
              29,
              153,
              107,
              81,
              229,
              139,
              198,
              47,
              198,
              83,
              147
            ], <int>[
              126,
              56,
              45,
              113,
              241,
              200,
              89,
              239,
              28,
              95,
              55,
              150
            ], <int>[
              180,
              58,
              154,
              182,
              176,
              118,
              93,
              77,
              194,
              85,
              112,
              51,
              55,
              36,
              105,
              182
            ])] as num? ??
            0,
        resName: pGwTjsch0ZcV[_obfStr(<int>[
                  16,
                  2,
                  87,
                  244,
                  139,
                  162,
                  114,
                  56,
                  100,
                  8,
                  251,
                  196
                ], <int>[
                  81,
                  79,
                  158,
                  168,
                  89,
                  78,
                  88,
                  172
                ], <int>[
                  114,
                  248,
                  229,
                  108,
                  205,
                  124,
                  25,
                  220,
                  111,
                  32,
                  82,
                  143,
                  115,
                  120,
                  251,
                  165
                ])] ==
                null
            ? null
            : tN5owvbTzbe7.fromJson(pGwTjsch0ZcV[_obfStr(<int>[
                77,
                78,
                186,
                87,
                94,
                78,
                140,
                67,
                22,
                159,
                108,
                30
              ], <int>[
                113,
                61,
                94,
                178,
                113,
                160,
                140,
                117
              ], <int>[
                109,
                192,
                80,
                91,
                105,
                130,
                129,
                62,
                184,
                56,
                154,
                238,
                154,
                28,
                128,
                183
              ])] as Map<String, dynamic>),
        url: (pGwTjsch0ZcV[_obfStr(<int>[
              196,
              156,
              104,
              148,
              3,
              234,
              38,
              193,
              134,
              176,
              16,
              118
            ], <int>[
              235,
              172,
              237
            ], <int>[
              225,
              50,
              79,
              129,
              95,
              110,
              96,
              232,
              214,
              107,
              218,
              155,
              112,
              141,
              21,
              65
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

class t6eMx7bNkltp {
  final num commentMax;
  final num commentMin;
  final num commentNum;
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const t6eMx7bNkltp({
    required this.commentMax,
    required this.commentMin,
    required this.commentNum,
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t6eMx7bNkltp.fromJson(Map<String, dynamic> p05O6B96VVX) =>
      t6eMx7bNkltp(
        commentMax: p05O6B96VVX[_obfStr(<int>[
              252,
              36,
              20,
              150,
              37,
              190,
              179,
              68,
              241,
              236,
              89,
              221
            ], <int>[
              110,
              7,
              231,
              37,
              61,
              171,
              215,
              98,
              51,
              160,
              75
            ], <int>[
              52,
              245,
              65,
              170,
              172,
              195,
              16,
              150,
              12,
              76,
              121,
              3,
              233,
              195,
              44,
              59
            ])] as num? ??
            0,
        commentMin: p05O6B96VVX[_obfStr(<int>[
              60,
              38,
              143,
              122,
              98,
              235,
              17,
              92,
              246,
              30,
              147,
              196
            ], <int>[
              87,
              48,
              253,
              190,
              108,
              147,
              169,
              157,
              156,
              41,
              117
            ], <int>[
              26,
              81,
              9,
              130,
              112,
              219,
              129,
              74,
              129,
              156,
              19,
              17,
              59,
              189,
              46,
              115
            ])] as num? ??
            0,
        commentNum: p05O6B96VVX[_obfStr(<int>[
              225,
              182,
              117,
              53,
              199,
              61,
              247,
              130,
              57,
              42,
              196,
              132
            ], <int>[
              3,
              7,
              196,
              30,
              107,
              125,
              95,
              8,
              205,
              238,
              7
            ], <int>[
              104,
              60,
              188,
              131,
              108,
              68,
              93,
              240,
              59,
              255,
              56,
              237,
              89,
              188,
              87,
              9
            ])] as num? ??
            0,
        floatingScreenBottomPic: (p05O6B96VVX[_obfStr(<int>[
              44,
              75,
              127,
              176,
              27,
              19,
              200,
              65,
              31,
              254,
              168,
              96
            ], <int>[
              88,
              232,
              165,
              150,
              188,
              35,
              188,
              1,
              111,
              177,
              21,
              115,
              57,
              64,
              73,
              100,
              94,
              163,
              81,
              87,
              215,
              67,
              55,
              188,
              75,
              253
            ], <int>[
              214,
              130,
              229,
              164,
              32,
              16,
              87,
              150,
              160,
              133,
              175,
              242,
              140,
              64,
              227,
              208
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p05O6B96VVX[_obfStr(<int>[
              168,
              70,
              157,
              121,
              199,
              229,
              145,
              155,
              252,
              46,
              181,
              8
            ], <int>[
              157,
              201,
              192,
              208,
              133,
              184,
              124,
              7,
              247,
              16,
              195,
              179,
              253,
              206,
              17,
              196,
              193,
              145,
              63,
              50,
              66,
              13,
              99,
              82,
              168,
              12,
              33,
              168,
              245,
              147,
              182
            ], <int>[
              142,
              177,
              37,
              144,
              221,
              235,
              117,
              23,
              58,
              240,
              206,
              112,
              213,
              107,
              134,
              221
            ])] ??
            '') as String,
        floatingScreenNickColor: (p05O6B96VVX[_obfStr(<int>[
              172,
              90,
              47,
              160,
              173,
              143,
              139,
              60,
              239,
              71,
              97,
              112
            ], <int>[
              206,
              86,
              107,
              203,
              64,
              163,
              252,
              209,
              190,
              231,
              150,
              171,
              47,
              72,
              28,
              253,
              20,
              46,
              30,
              204,
              103,
              38,
              82,
              110,
              220,
              174
            ], <int>[
              87,
              131,
              173,
              191,
              11,
              203,
              229,
              181,
              57,
              176,
              71,
              80,
              219,
              114,
              15,
              107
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
class thAeTqcsThO1 {
  // 基础字段（继承自搜索返回）
  final num uid;
  final String nick;
  final String portrait;
  final tihVJFbN9o1O? premiumNumInfo;

  // 详细资料
  final num age;
  final num beatTime;
  final t7SUH3bVkjWl? backgroundWall;
  final String birth;
  final tADUMBlPFKc? charmLevel;
  final List<String> colorNickRgbList;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final eiDm3MDihmZ? gender; // 1:女 2:男
  final num goodId;
  final t7SUH3bVkjWl? headFrame;
  final bool isOfficial;
  final bool isSocialAnchor;
  final bool isSuperAdmin;
  final num level;
  final num onlineTs;
  final t7SUH3bVkjWl? roomCard;
  final t7SUH3bVkjWl? roomFrame;
  final t7SUH3bVkjWl? soundPattern;
  final t7SUH3bVkjWl? vehicle;
  final String vipBackground;
  final num vipLevel;
  final t0xc6SC0F3c? wealthLevel;
  final List<tPEh0pRKZcT> titleUser;

  const thAeTqcsThO1({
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

  factory thAeTqcsThO1.fromJson(Map<String, dynamic> pdxv25bDViyU) =>
      thAeTqcsThO1(
        // 基础字段
        uid: pdxv25bDViyU[_obfStr(<int>[
              173,
              177,
              34,
              202,
              244,
              177,
              195,
              158,
              146,
              27,
              107,
              67
            ], <int>[
              244,
              35,
              64
            ], <int>[
              32,
              25,
              21,
              253,
              15,
              75,
              73,
              124,
              140,
              201,
              65,
              206,
              168,
              86,
              28,
              162
            ])] as num? ??
            0,
        nick: (pdxv25bDViyU[_obfStr(<int>[
              174,
              85,
              27,
              244,
              3,
              253,
              63,
              48,
              150,
              161,
              93,
              38
            ], <int>[
              95,
              73,
              18,
              111
            ], <int>[
              255,
              66,
              27,
              216,
              105,
              251,
              237,
              7,
              58,
              146,
              61,
              123,
              210,
              76,
              44,
              31
            ])] ??
            '') as String,
        portrait: (pdxv25bDViyU[_obfStr(<int>[
              251,
              246,
              159,
              39,
              215,
              75,
              2,
              66,
              22,
              147,
              13,
              229
            ], <int>[
              67,
              146,
              26,
              237,
              170,
              20,
              35,
              143
            ], <int>[
              238,
              105,
              151,
              82,
              194,
              121,
              15,
              72,
              165,
              67,
              36,
              239,
              248,
              145,
              93,
              122
            ])] ??
            '') as String,
        premiumNumInfo: pdxv25bDViyU[_obfStr(<int>[
                  216,
                  119,
                  152,
                  31,
                  218,
                  128,
                  238,
                  155,
                  207,
                  170,
                  234,
                  224
                ], <int>[
                  117,
                  214,
                  134,
                  255,
                  88,
                  190,
                  132,
                  237,
                  233,
                  107,
                  167,
                  168,
                  124,
                  37,
                  185,
                  47
                ], <int>[
                  1,
                  5,
                  28,
                  215,
                  99,
                  95,
                  229,
                  0,
                  204,
                  6,
                  130,
                  30,
                  137,
                  211,
                  91,
                  48
                ])] ==
                null
            ? null
            : tihVJFbN9o1O.fromJson(pdxv25bDViyU[_obfStr(<int>[
                110,
                113,
                244,
                13,
                227,
                78,
                243,
                190,
                39,
                228,
                12,
                164
              ], <int>[
                60,
                229,
                160,
                101,
                152,
                35,
                42,
                225,
                145,
                99,
                226,
                200,
                15,
                47,
                253,
                46
              ], <int>[
                63,
                123,
                236,
                199,
                100,
                66,
                218,
                75,
                22,
                123,
                237,
                196,
                119,
                31,
                242,
                64
              ])] as Map<String, dynamic>),
        // 详细资料
        age: pdxv25bDViyU[_obfStr(<int>[
              185,
              166,
              57,
              55,
              217,
              237,
              221,
              208,
              114,
              13,
              167,
              138
            ], <int>[
              169,
              89,
              116
            ], <int>[
              119,
              35,
              251,
              112,
              212,
              147,
              112,
              68,
              125,
              191,
              57,
              180,
              131,
              224,
              22,
              218
            ])] as num? ??
            0,
        beatTime: pdxv25bDViyU[_obfStr(<int>[
              135,
              59,
              87,
              176,
              77,
              151,
              46,
              56,
              147,
              144,
              74,
              127
            ], <int>[
              131,
              79,
              49,
              56,
              9,
              224,
              42,
              75,
              254
            ], <int>[
              21,
              102,
              246,
              160,
              211,
              197,
              56,
              60,
              150,
              73,
              220,
              1,
              85,
              206,
              49,
              1
            ])] as num? ??
            0,
        backgroundWall: pdxv25bDViyU[_obfStr(<int>[
                  172,
                  65,
                  134,
                  206,
                  89,
                  163,
                  162,
                  204,
                  203,
                  0,
                  70,
                  2
                ], <int>[
                  0,
                  0,
                  178,
                  52,
                  229,
                  73,
                  181,
                  80,
                  167,
                  109,
                  202,
                  194,
                  178,
                  93,
                  96
                ], <int>[
                  211,
                  115,
                  17,
                  163,
                  195,
                  235,
                  244,
                  48,
                  161,
                  207,
                  83,
                  17,
                  71,
                  136,
                  96,
                  124
                ])] ==
                null
            ? null
            : t7SUH3bVkjWl.fromJson(pdxv25bDViyU[_obfStr(<int>[
                172,
                230,
                94,
                145,
                68,
                20,
                158,
                179,
                23,
                133,
                226,
                81
              ], <int>[
                151,
                62,
                45,
                23,
                86,
                179,
                7,
                37,
                115,
                60,
                21,
                154,
                111,
                255,
                36
              ], <int>[
                224,
                87,
                94,
                154,
                46,
                116,
                180,
                215,
                125,
                216,
                28,
                85,
                237,
                64,
                97,
                116
              ])] as Map<String, dynamic>),
        birth: (pdxv25bDViyU[_obfStr(<int>[
              102,
              193,
              168,
              124,
              3,
              33,
              208,
              38,
              144,
              16,
              91,
              87
            ], <int>[
              12,
              220,
              174,
              168,
              197
            ], <int>[
              48,
              94,
              254,
              51,
              60,
              147,
              30,
              158,
              50,
              210,
              104,
              197,
              5,
              240,
              125,
              158
            ])] ??
            '') as String,
        charmLevel: pdxv25bDViyU[_obfStr(<int>[
                  131,
                  98,
                  154,
                  204,
                  84,
                  252,
                  47,
                  40,
                  127,
                  222,
                  178,
                  170
                ], <int>[
                  50,
                  120,
                  34,
                  26,
                  139,
                  141,
                  120,
                  160,
                  196,
                  193,
                  42
                ], <int>[
                  50,
                  31,
                  24,
                  103,
                  188,
                  218,
                  187,
                  151,
                  194,
                  146,
                  215,
                  131,
                  225,
                  236,
                  222,
                  66
                ])] ==
                null
            ? null
            : tADUMBlPFKc.fromJson(pdxv25bDViyU[_obfStr(<int>[
                142,
                169,
                237,
                25,
                156,
                27,
                96,
                245,
                13,
                2,
                0,
                151
              ], <int>[
                171,
                186,
                96,
                2,
                78,
                175,
                0,
                12,
                120,
                150,
                244
              ], <int>[
                161,
                146,
                50,
                128,
                248,
                170,
                151,
                34,
                131,
                43,
                71,
                213,
                19,
                175,
                70,
                242
              ])] as Map<String, dynamic>),
        colorNickRgbList: (pdxv25bDViyU[_obfStr(<int>[
                  168,
                  71,
                  151,
                  203,
                  135,
                  144,
                  82,
                  111,
                  61,
                  85,
                  21,
                  92
                ], <int>[
                  78,
                  208,
                  13,
                  236,
                  76,
                  134,
                  75,
                  167,
                  151,
                  187,
                  249,
                  61,
                  171,
                  23,
                  141,
                  34,
                  201,
                  55,
                  84
                ], <int>[
                  66,
                  239,
                  37,
                  144,
                  150,
                  80,
                  233,
                  220,
                  173,
                  1,
                  13,
                  58,
                  39,
                  81,
                  172,
                  75
                ])] as List<dynamic>? ??
                [])
            .map((pr6MWgEmgr8) => (pr6MWgEmgr8 ?? '').toString())
            .toList(),
        countryCode: (pdxv25bDViyU[_obfStr(<int>[
              74,
              126,
              63,
              61,
              104,
              76,
              49,
              183,
              254,
              96,
              123,
              9
            ], <int>[
              241,
              138,
              43,
              102,
              59,
              59,
              139,
              124,
              22,
              21,
              34,
              81
            ], <int>[
              131,
              73,
              244,
              252,
              231,
              164,
              248,
              156,
              77,
              78,
              9,
              178,
              197,
              201,
              142,
              154
            ])] ??
            '') as String,
        countryFlag: (pdxv25bDViyU[_obfStr(<int>[
              245,
              217,
              18,
              225,
              211,
              94,
              176,
              11,
              194,
              166,
              188,
              35
            ], <int>[
              60,
              71,
              146,
              246,
              17,
              159,
              69,
              125,
              169,
              142,
              0,
              211
            ], <int>[
              163,
              31,
              118,
              196,
              144,
              186,
              90,
              9,
              68,
              70,
              216,
              112,
              167,
              14,
              71,
              87
            ])] ??
            '') as String,
        countryName: (pdxv25bDViyU[_obfStr(<int>[
              166,
              107,
              76,
              68,
              76,
              103,
              71,
              20,
              120,
              249,
              3,
              136
            ], <int>[
              59,
              166,
              143,
              179,
              165,
              207,
              173,
              235,
              223,
              17,
              157,
              102
            ], <int>[
              240,
              17,
              97,
              156,
              153,
              183,
              98,
              192,
              168,
              8,
              152,
              128,
              88,
              80,
              149,
              216
            ])] ??
            '') as String,
        cv: (pdxv25bDViyU[_obfStr(<int>[
              185,
              104,
              190,
              250,
              30,
              174,
              214,
              215,
              216,
              79,
              93,
              152
            ], <int>[
              67,
              178
            ], <int>[
              74,
              9,
              216,
              30,
              116,
              130,
              104,
              6,
              92,
              40,
              243,
              200,
              223,
              109,
              191,
              16
            ])] ??
            '') as String,
        description: (pdxv25bDViyU[_obfStr(<int>[
              43,
              194,
              93,
              129,
              199,
              117,
              252,
              58,
              97,
              203,
              20,
              14
            ], <int>[
              80,
              168,
              152,
              185,
              26,
              40,
              40,
              212,
              64,
              153,
              47
            ], <int>[
              49,
              98,
              170,
              140,
              240,
              150,
              237,
              253,
              203,
              206,
              248,
              228,
              166,
              217,
              105,
              101
            ])] ??
            '') as String,
        gender: (pdxv25bDViyU[_obfStr(<int>[
                  127,
                  87,
                  17,
                  194,
                  43,
                  33,
                  18,
                  130,
                  245,
                  224,
                  14,
                  56
                ], <int>[
                  127,
                  214,
                  4,
                  169,
                  139,
                  41
                ], <int>[
                  202,
                  141,
                  133,
                  228,
                  236,
                  69,
                  58,
                  83,
                  246,
                  193,
                  199,
                  80,
                  180,
                  127,
                  44,
                  238
                ])] ==
                null)
            ? null
            : eiDm3MDihmZ.fromCode((pdxv25bDViyU[_obfStr(<int>[
                105,
                163,
                100,
                85,
                101,
                128,
                17,
                122,
                116,
                234,
                97,
                112
              ], <int>[
                254,
                94,
                161,
                5,
                177,
                133
              ], <int>[
                241,
                207,
                141,
                40,
                28,
                195,
                106,
                11,
                45,
                240,
                85,
                50,
                58,
                161,
                22,
                35
              ])] as num)
                .toInt()),
        goodId: pdxv25bDViyU[_obfStr(<int>[
              63,
              201,
              156,
              65,
              38,
              168,
              193,
              170,
              143,
              248,
              48,
              86
            ], <int>[
              100,
              102,
              238,
              65,
              188,
              253,
              9
            ], <int>[
              62,
              83,
              174,
              185,
              14,
              176,
              170,
              33,
              131,
              35,
              208,
              66,
              128,
              182,
              202,
              29
            ])] as num? ??
            0,
        headFrame: pdxv25bDViyU[_obfStr(<int>[
                  155,
                  15,
                  70,
                  252,
                  175,
                  57,
                  13,
                  62,
                  226,
                  22,
                  59,
                  119
                ], <int>[
                  44,
                  252,
                  99,
                  194,
                  112,
                  10,
                  107,
                  248,
                  212,
                  184
                ], <int>[
                  66,
                  60,
                  163,
                  59,
                  241,
                  83,
                  243,
                  124,
                  169,
                  75,
                  6,
                  163,
                  203,
                  208,
                  179,
                  62
                ])] ==
                null
            ? null
            : t7SUH3bVkjWl.fromJson(pdxv25bDViyU[_obfStr(<int>[
                66,
                87,
                151,
                78,
                125,
                101,
                61,
                18,
                177,
                71,
                147,
                0
              ], <int>[
                60,
                81,
                48,
                147,
                129,
                81,
                37,
                52,
                121,
                94
              ], <int>[
                204,
                11,
                33,
                10,
                159,
                175,
                128,
                128,
                25,
                80,
                38,
                118,
                103,
                186,
                160,
                143
              ])] as Map<String, dynamic>),
        isOfficial: (pdxv25bDViyU[_obfStr(<int>[
              202,
              15,
              125,
              164,
              169,
              194,
              140,
              26,
              142,
              216,
              11,
              58
            ], <int>[
              163,
              112,
              80,
              35,
              237,
              43,
              249,
              242,
              48,
              132,
              213
            ], <int>[
              192,
              40,
              125,
              150,
              180,
              59,
              207,
              188,
              130,
              253,
              113,
              159,
              52,
              74,
              167,
              98
            ])] ??
            false) as bool,
        isSocialAnchor: (pdxv25bDViyU[_obfStr(<int>[
              118,
              129,
              115,
              245,
              249,
              30,
              184,
              17,
              115,
              175,
              183,
              69
            ], <int>[
              168,
              192,
              55,
              232,
              65,
              26,
              192,
              38,
              201,
              64,
              90,
              243,
              217,
              118,
              171,
              250
            ], <int>[
              201,
              199,
              36,
              110,
              17,
              213,
              60,
              116,
              165,
              93,
              94,
              48,
              62,
              137,
              51,
              162
            ])] ??
            false) as bool,
        isSuperAdmin: (pdxv25bDViyU[_obfStr(<int>[
              132,
              101,
              250,
              188,
              84,
              55,
              80,
              254,
              252,
              184,
              206,
              155
            ], <int>[
              63,
              51,
              95,
              145,
              191,
              27,
              40,
              40,
              128,
              112,
              26,
              31,
              39,
              218
            ], <int>[
              76,
              1,
              12,
              104,
              163,
              33,
              39,
              252,
              131,
              239,
              32,
              64,
              69,
              70,
              118,
              69
            ])] ??
            false) as bool,
        level: pdxv25bDViyU[_obfStr(<int>[
              45,
              138,
              212,
              229,
              43,
              231,
              232,
              77,
              119,
              203,
              126,
              155
            ], <int>[
              207,
              226,
              158,
              175,
              173
            ], <int>[
              158,
              175,
              232,
              225,
              95,
              126,
              72,
              19,
              26,
              181,
              12,
              204,
              173,
              79,
              96,
              80
            ])] as num? ??
            0,
        onlineTs: pdxv25bDViyU[_obfStr(<int>[
              207,
              136,
              9,
              58,
              152,
              73,
              148,
              230,
              129,
              176,
              155,
              75
            ], <int>[
              152,
              57,
              88,
              84,
              122,
              243,
              27,
              132,
              136
            ], <int>[
              153,
              12,
              161,
              117,
              153,
              120,
              135,
              93,
              18,
              147,
              102,
              255,
              15,
              176,
              195,
              104
            ])] as num? ??
            0,
        roomCard: pdxv25bDViyU[_obfStr(<int>[
                  117,
                  189,
                  60,
                  81,
                  142,
                  176,
                  55,
                  240,
                  103,
                  239,
                  72,
                  153
                ], <int>[
                  172,
                  30,
                  91,
                  188,
                  103,
                  43,
                  12,
                  18,
                  36
                ], <int>[
                  101,
                  5,
                  135,
                  59,
                  237,
                  219,
                  210,
                  55,
                  238,
                  57,
                  58,
                  226,
                  14,
                  105,
                  104,
                  239
                ])] ==
                null
            ? null
            : t7SUH3bVkjWl.fromJson(pdxv25bDViyU[_obfStr(<int>[
                114,
                159,
                19,
                57,
                191,
                239,
                249,
                49,
                121,
                132,
                164,
                44
              ], <int>[
                225,
                153,
                252,
                235,
                207,
                205,
                151,
                221,
                32
              ], <int>[
                70,
                79,
                237,
                138,
                13,
                204,
                7,
                221,
                74,
                130,
                250,
                224,
                160,
                42,
                75,
                87
              ])] as Map<String, dynamic>),
        roomFrame: pdxv25bDViyU[_obfStr(<int>[
                  239,
                  4,
                  7,
                  193,
                  68,
                  134,
                  4,
                  165,
                  124,
                  93,
                  77,
                  151
                ], <int>[
                  17,
                  184,
                  216,
                  57,
                  20,
                  83,
                  111,
                  234,
                  97,
                  120
                ], <int>[
                  227,
                  96,
                  130,
                  146,
                  97,
                  175,
                  220,
                  96,
                  12,
                  68,
                  132,
                  49,
                  145,
                  213,
                  86,
                  125
                ])] ==
                null
            ? null
            : t7SUH3bVkjWl.fromJson(pdxv25bDViyU[_obfStr(<int>[
                94,
                199,
                90,
                255,
                191,
                67,
                207,
                134,
                92,
                63,
                229,
                0
              ], <int>[
                223,
                73,
                24,
                56,
                241,
                23,
                3,
                177,
                180,
                3
              ], <int>[
                209,
                218,
                227,
                231,
                192,
                75,
                139,
                168,
                156,
                252,
                207,
                177,
                49,
                244,
                129,
                223
              ])] as Map<String, dynamic>),
        soundPattern: pdxv25bDViyU[_obfStr(<int>[
                  14,
                  139,
                  56,
                  176,
                  117,
                  18,
                  229,
                  218,
                  129,
                  235,
                  95,
                  204
                ], <int>[
                  171,
                  97,
                  88,
                  13,
                  242,
                  57,
                  19,
                  85,
                  76,
                  79,
                  58,
                  38,
                  117
                ], <int>[
                  93,
                  187,
                  99,
                  251,
                  6,
                  160,
                  225,
                  228,
                  232,
                  250,
                  192,
                  239,
                  142,
                  184,
                  210,
                  93
                ])] ==
                null
            ? null
            : t7SUH3bVkjWl.fromJson(pdxv25bDViyU[_obfStr(<int>[
                100,
                171,
                36,
                255,
                39,
                36,
                224,
                133,
                235,
                173,
                11,
                234
              ], <int>[
                248,
                152,
                124,
                161,
                113,
                59,
                236,
                244,
                141,
                173,
                59,
                159,
                73
              ], <int>[
                203,
                123,
                121,
                170,
                153,
                109,
                203,
                81,
                206,
                30,
                72,
                161,
                170,
                215,
                81,
                185
              ])] as Map<String, dynamic>),
        vehicle: pdxv25bDViyU[_obfStr(<int>[
                  250,
                  30,
                  214,
                  111,
                  189,
                  200,
                  56,
                  53,
                  48,
                  142,
                  166,
                  40
                ], <int>[
                  168,
                  118,
                  244,
                  24,
                  122,
                  235,
                  99
                ], <int>[
                  139,
                  220,
                  224,
                  148,
                  72,
                  161,
                  21,
                  45,
                  42,
                  3,
                  148,
                  89,
                  207,
                  92,
                  247,
                  119
                ])] ==
                null
            ? null
            : t7SUH3bVkjWl.fromJson(pdxv25bDViyU[_obfStr(<int>[
                127,
                175,
                143,
                14,
                80,
                152,
                75,
                131,
                13,
                225,
                218,
                137
              ], <int>[
                215,
                157,
                50,
                37,
                0,
                86,
                3
              ], <int>[
                31,
                154,
                7,
                2,
                190,
                110,
                127,
                254,
                4,
                227,
                103,
                191,
                226,
                74,
                148,
                166
              ])] as Map<String, dynamic>),
        vipBackground: (pdxv25bDViyU[_obfStr(<int>[
              36,
              49,
              177,
              240,
              105,
              210,
              217,
              146,
              140,
              147,
              14,
              32
            ], <int>[
              53,
              38,
              239,
              35,
              100,
              118,
              91,
              214,
              161,
              246,
              102,
              251,
              4,
              248
            ], <int>[
              175,
              218,
              30,
              66,
              179,
              162,
              206,
              38,
              124,
              240,
              10,
              42,
              164,
              52,
              8,
              72
            ])] ??
            '') as String,
        vipLevel: pdxv25bDViyU[_obfStr(<int>[
              106,
              225,
              34,
              31,
              115,
              189,
              60,
              201,
              155,
              22,
              75,
              26
            ], <int>[
              178,
              117,
              142,
              87,
              88,
              73,
              207,
              208,
              208
            ], <int>[
              67,
              46,
              176,
              40,
              149,
              192,
              6,
              1,
              177,
              133,
              183,
              24,
              152,
              64,
              225,
              217
            ])] as num? ??
            0,
        wealthLevel: pdxv25bDViyU[_obfStr(<int>[
                  88,
                  32,
                  234,
                  65,
                  10,
                  152,
                  129,
                  237,
                  162,
                  53,
                  113,
                  108
                ], <int>[
                  60,
                  8,
                  77,
                  166,
                  175,
                  129,
                  155,
                  148,
                  145,
                  189,
                  178,
                  182
                ], <int>[
                  171,
                  91,
                  183,
                  178,
                  38,
                  166,
                  236,
                  21,
                  249,
                  154,
                  117,
                  36,
                  133,
                  107,
                  31,
                  60
                ])] ==
                null
            ? null
            : t0xc6SC0F3c.fromJson(pdxv25bDViyU[_obfStr(<int>[
                20,
                168,
                54,
                203,
                169,
                69,
                66,
                140,
                56,
                0,
                242,
                51
              ], <int>[
                153,
                1,
                115,
                167,
                201,
                90,
                208,
                237,
                115,
                165,
                66,
                197
              ], <int>[
                9,
                164,
                162,
                211,
                46,
                50,
                22,
                203,
                208,
                201,
                157,
                21,
                23,
                173,
                198,
                120
              ])] as Map<String, dynamic>),
        titleUser: (pdxv25bDViyU[_obfStr(<int>[
                  81,
                  225,
                  14,
                  68,
                  89,
                  206,
                  132,
                  85,
                  91,
                  205,
                  70,
                  213
                ], <int>[
                  244,
                  151,
                  37,
                  71,
                  48,
                  59,
                  250,
                  168,
                  84,
                  57
                ], <int>[
                  53,
                  188,
                  75,
                  30,
                  161,
                  222,
                  54,
                  211,
                  148,
                  218,
                  132,
                  226,
                  132,
                  33,
                  48,
                  158
                ])] as List<dynamic>? ??
                [])
            .map((pNupbW1EvQp) =>
                tPEh0pRKZcT.fromJson(pNupbW1EvQp as Map<String, dynamic>))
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
            titleUser.map((pVVmnicK9hUR) => pVVmnicK9hUR.toJson()).toList(),
      };
}

/// 查询相册返回数据
class t4KQ14OxV0bb {
  final List<tnlbuySGiYY> albums;

  const t4KQ14OxV0bb({required this.albums});

  factory t4KQ14OxV0bb.fromJson(Map<String, dynamic> pEaaHNbRFJWs) =>
      t4KQ14OxV0bb(
        albums: (pEaaHNbRFJWs[_obfStr(<int>[
                  66,
                  104,
                  186,
                  61,
                  76,
                  71,
                  176,
                  70,
                  62,
                  172,
                  11,
                  131
                ], <int>[
                  48,
                  13,
                  7,
                  165,
                  67,
                  99
                ], <int>[
                  130,
                  63,
                  65,
                  123,
                  11,
                  164,
                  255,
                  216,
                  98,
                  131,
                  185,
                  187,
                  101,
                  7,
                  3,
                  36
                ])] as List<dynamic>? ??
                [])
            .map((pK5nmkbO5kejb) =>
                tnlbuySGiYY.fromJson(pK5nmkbO5kejb as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'albums': albums.map((pNUAAubZLsER) => pNUAAubZLsER.toJson()).toList(),
      };
}

/// 相册
class tnlbuySGiYY {
  final String pic;

  /// 0：审核中，1-审核通过，2-审核不通过
  final num state;
  final String key;

  const tnlbuySGiYY(
      {required this.pic, required this.state, required this.key});

  factory tnlbuySGiYY.fromJson(Map<String, dynamic> poiXarcs45RS) =>
      tnlbuySGiYY(
        pic: (poiXarcs45RS[_obfStr(<int>[
              130,
              235,
              237,
              232,
              179,
              91,
              63,
              128,
              127,
              218,
              71,
              148
            ], <int>[
              64,
              222,
              72
            ], <int>[
              78,
              170,
              129,
              176,
              224,
              232,
              231,
              62,
              222,
              245,
              24,
              179,
              195,
              225,
              60,
              43
            ])] ??
            '') as String,
        state: poiXarcs45RS[_obfStr(<int>[
              1,
              210,
              213,
              229,
              207,
              148,
              100,
              156,
              53,
              81,
              211,
              106
            ], <int>[
              236,
              218,
              229,
              207,
              55
            ], <int>[
              143,
              164,
              213,
              131,
              11,
              24,
              94,
              229,
              200,
              64,
              213,
              67,
              0,
              118,
              155,
              223
            ])] as num? ??
            0,
        key: (poiXarcs45RS[_obfStr(<int>[
              153,
              149,
              173,
              114,
              246,
              225,
              49,
              163,
              90,
              235,
              31,
              186
            ], <int>[
              29,
              74,
              201
            ], <int>[
              229,
              216,
              18,
              215,
              252,
              201,
              192,
              162,
              118,
              136,
              231,
              148,
              19,
              8,
              39,
              216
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
class trSsI4bi9kq0 {
  final num coinerGold;
  final num gold;
  final num point;
  final num silver;
  final num yellowGold;

  const trSsI4bi9kq0({
    required this.coinerGold,
    required this.gold,
    required this.point,
    required this.silver,
    required this.yellowGold,
  });

  factory trSsI4bi9kq0.fromJson(Map<String, dynamic> p5zUp4bAm1jd) =>
      trSsI4bi9kq0(
        coinerGold: p5zUp4bAm1jd[_obfStr(<int>[
              150,
              189,
              131,
              225,
              11,
              207,
              119,
              136,
              6,
              159,
              240,
              240
            ], <int>[
              175,
              202,
              107,
              36,
              91,
              232,
              243,
              66,
              86,
              2,
              65
            ], <int>[
              136,
              159,
              12,
              226,
              30,
              86,
              156,
              252,
              124,
              41,
              209,
              90,
              34,
              84,
              207,
              215
            ])] as num? ??
            0,
        gold: p5zUp4bAm1jd[_obfStr(<int>[
              102,
              188,
              236,
              37,
              199,
              227,
              244,
              61,
              136,
              182,
              98,
              152
            ], <int>[
              45,
              144,
              216,
              70
            ], <int>[
              247,
              20,
              118,
              155,
              5,
              217,
              104,
              238,
              17,
              162,
              44,
              33,
              189,
              28,
              249,
              158
            ])] as num? ??
            0,
        point: p5zUp4bAm1jd[_obfStr(<int>[
              177,
              167,
              247,
              80,
              200,
              209,
              58,
              44,
              61,
              0,
              86,
              139
            ], <int>[
              103,
              177,
              241,
              125,
              57
            ], <int>[
              249,
              243,
              2,
              147,
              92,
              98,
              62,
              133,
              3,
              191,
              43,
              132,
              252,
              226,
              13,
              107
            ])] as num? ??
            0,
        silver: p5zUp4bAm1jd[_obfStr(<int>[
              193,
              204,
              123,
              91,
              160,
              219,
              10,
              210,
              183,
              16,
              222,
              37
            ], <int>[
              114,
              222,
              73,
              84,
              98,
              0
            ], <int>[
              56,
              54,
              217,
              31,
              149,
              104,
              81,
              247,
              230,
              121,
              228,
              186,
              100,
              156,
              71,
              151
            ])] as num? ??
            0,
        yellowGold: p5zUp4bAm1jd[_obfStr(<int>[
              212,
              66,
              202,
              98,
              94,
              115,
              219,
              161,
              6,
              161,
              115,
              178
            ], <int>[
              214,
              92,
              1,
              237,
              13,
              212,
              18,
              176,
              173,
              119,
              228
            ], <int>[
              197,
              29,
              165,
              167,
              38,
              37,
              230,
              31,
              87,
              224,
              160,
              172,
              47,
              14,
              232,
              111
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
class tKYJKVbI5pB1 {
  final num uid;
  final trSsI4bi9kq0? coinMap;
  final trSsI4bi9kq0? aggCoinMap;
  final num pointUsdMoney;
  final String pointUsdMoneyDesc;

  const tKYJKVbI5pB1({
    required this.uid,
    required this.coinMap,
    required this.aggCoinMap,
    required this.pointUsdMoney,
    required this.pointUsdMoneyDesc,
  });

  factory tKYJKVbI5pB1.fromJson(Map<String, dynamic> p4lsRFbIVWyR) =>
      tKYJKVbI5pB1(
        uid: p4lsRFbIVWyR[_obfStr(<int>[
              229,
              30,
              100,
              105,
              220,
              249,
              152,
              173,
              207,
              116,
              126,
              74
            ], <int>[
              114,
              126,
              143
            ], <int>[
              191,
              150,
              242,
              23,
              200,
              122,
              21,
              84,
              173,
              37,
              91,
              148,
              71,
              59,
              97,
              73
            ])] as num? ??
            0,
        coinMap: p4lsRFbIVWyR[_obfStr(<int>[
                  85,
                  195,
                  242,
                  9,
                  88,
                  213,
                  15,
                  81,
                  12,
                  176,
                  179,
                  23
                ], <int>[
                  107,
                  198,
                  207,
                  174,
                  80,
                  185,
                  190,
                  98
                ], <int>[
                  151,
                  38,
                  202,
                  175,
                  140,
                  134,
                  227,
                  169,
                  213,
                  181,
                  56,
                  186,
                  160,
                  102,
                  167,
                  59
                ])] ==
                null
            ? null
            : trSsI4bi9kq0.fromJson(p4lsRFbIVWyR[_obfStr(<int>[
                187,
                38,
                94,
                152,
                236,
                6,
                14,
                44,
                117,
                224,
                14,
                21
              ], <int>[
                147,
                201,
                185,
                202,
                61,
                62,
                223,
                167
              ], <int>[
                92,
                57,
                139,
                160,
                175,
                90,
                45,
                0,
                77,
                154,
                231,
                191,
                225,
                209,
                161,
                105
              ])] as Map<String, dynamic>),
        aggCoinMap: p4lsRFbIVWyR[_obfStr(<int>[
                  145,
                  33,
                  64,
                  27,
                  42,
                  135,
                  104,
                  55,
                  243,
                  235,
                  115,
                  154
                ], <int>[
                  115,
                  24,
                  163,
                  110,
                  66,
                  59,
                  210,
                  149,
                  125,
                  207,
                  200,
                  73
                ], <int>[
                  196,
                  203,
                  58,
                  249,
                  7,
                  110,
                  1,
                  219,
                  202,
                  240,
                  59,
                  8,
                  224,
                  17,
                  235,
                  1
                ])] ==
                null
            ? null
            : trSsI4bi9kq0.fromJson(p4lsRFbIVWyR[_obfStr(<int>[
                95,
                106,
                147,
                195,
                1,
                69,
                97,
                213,
                26,
                149,
                9,
                26
              ], <int>[
                63,
                8,
                165,
                38,
                205,
                163,
                245,
                243,
                195,
                147,
                15,
                210
              ], <int>[
                88,
                82,
                90,
                9,
                108,
                249,
                166,
                108,
                102,
                243,
                197,
                96,
                212,
                243,
                104,
                235
              ])] as Map<String, dynamic>),
        pointUsdMoney: p4lsRFbIVWyR[_obfStr(<int>[
              174,
              37,
              63,
              153,
              198,
              14,
              63,
              17,
              100,
              69,
              179,
              185
            ], <int>[
              21,
              117,
              164,
              190,
              231,
              165,
              105,
              4,
              231,
              237,
              61,
              55,
              186,
              34,
              250
            ], <int>[
              100,
              194,
              191,
              242,
              98,
              121,
              75,
              69,
              128,
              251,
              238,
              0,
              117,
              168,
              171,
              70
            ])] as num? ??
            0,
        pointUsdMoneyDesc: (p4lsRFbIVWyR[_obfStr(<int>[
              154,
              28,
              233,
              171,
              15,
              254,
              99,
              170,
              184,
              135,
              22,
              66
            ], <int>[
              86,
              192,
              62,
              195,
              248,
              139,
              243,
              77,
              213,
              74,
              100,
              88,
              46,
              236,
              128,
              72,
              59,
              46,
              147,
              187
            ], <int>[
              142,
              114,
              196,
              205,
              212,
              43,
              34,
              188,
              119,
              81,
              194,
              79,
              55,
              210,
              95,
              214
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
