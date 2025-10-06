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
// 用户相关模型（由 TS 类型转换）

/// 性别（1:女 2:男）
enum ek6Yit3YmRm {
  ev93PLhbvVr3w(1),
  evUb94obbEu6p(2);

  final int code;
  const ek6Yit3YmRm(this.code);

  static ek6Yit3YmRm fromCode(int pJuttTbP2oil) =>
      pJuttTbP2oil == 1 ? ek6Yit3YmRm.ev93PLhbvVr3w : ek6Yit3YmRm.evUb94obbEu6p;
}

/// 会员靓号信息
class t2zzL3bcBFpt {
  final num uid;
  final num premiumNum;
  final String backgroundUrl;
  final num changeColorLevel;
  final num level;
  final num endTime;

  const t2zzL3bcBFpt({
    required this.uid,
    required this.premiumNum,
    required this.backgroundUrl,
    required this.changeColorLevel,
    required this.level,
    required this.endTime,
  });

  factory t2zzL3bcBFpt.fromJson(Map<String, dynamic> ppnrWI4Xmtg) =>
      t2zzL3bcBFpt(
        uid: ppnrWI4Xmtg[_obfStr(<int>[
              117,
              172,
              235,
              121,
              22,
              238,
              164,
              183,
              228,
              85,
              118,
              82
            ], <int>[
              176,
              15,
              197
            ], <int>[
              43,
              185,
              207,
              233,
              195,
              86,
              105,
              97,
              199,
              133,
              32,
              227,
              117,
              82,
              14,
              184
            ])] as num? ??
            0,
        premiumNum: ppnrWI4Xmtg[_obfStr(<int>[
              99,
              33,
              109,
              4,
              111,
              13,
              71,
              114,
              148,
              63,
              234,
              158
            ], <int>[
              155,
              175,
              252,
              233,
              157,
              0,
              189,
              11,
              61,
              141,
              189
            ], <int>[
              112,
              1,
              148,
              146,
              219,
              62,
              240,
              92,
              14,
              90,
              1,
              92,
              220,
              55,
              174,
              141
            ])] as num? ??
            0,
        backgroundUrl: (ppnrWI4Xmtg[_obfStr(<int>[
              252,
              137,
              77,
              15,
              61,
              163,
              106,
              145,
              196,
              71,
              92,
              12
            ], <int>[
              139,
              255,
              245,
              177,
              147,
              239,
              111,
              110,
              102,
              76,
              144,
              230,
              84,
              152
            ], <int>[
              182,
              159,
              32,
              216,
              137,
              48,
              212,
              110,
              89,
              13,
              151,
              86,
              157,
              156,
              85,
              98
            ])] ??
            '') as String,
        changeColorLevel: ppnrWI4Xmtg[_obfStr(<int>[
              129,
              40,
              215,
              94,
              226,
              201,
              115,
              133,
              128,
              44,
              115,
              120
            ], <int>[
              254,
              122,
              204,
              212,
              119,
              61,
              248,
              251,
              184,
              211,
              44,
              218,
              187,
              177,
              167,
              50,
              27,
              185
            ], <int>[
              124,
              28,
              78,
              119,
              12,
              68,
              169,
              119,
              19,
              32,
              15,
              87,
              195,
              125,
              102,
              104
            ])] as num? ??
            0,
        level: ppnrWI4Xmtg[_obfStr(<int>[
              26,
              133,
              161,
              51,
              61,
              151,
              51,
              66,
              78,
              240,
              237,
              251
            ], <int>[
              214,
              152,
              174,
              150,
              225
            ], <int>[
              174,
              62,
              114,
              196,
              129,
              193,
              115,
              167,
              89,
              165,
              185,
              134,
              87,
              163,
              11,
              78
            ])] as num? ??
            0,
        endTime: ppnrWI4Xmtg[_obfStr(<int>[
              243,
              59,
              178,
              29,
              207,
              49,
              194,
              255,
              138,
              8,
              6,
              156
            ], <int>[
              241,
              15,
              7,
              230,
              207,
              251,
              228,
              119
            ], <int>[
              102,
              242,
              57,
              157,
              254,
              241,
              15,
              222,
              186,
              4,
              202,
              108,
              23,
              237,
              208,
              94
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
class tz47TabwCLRi {
  final num uid;
  final String nick;
  final String portrait;
  final t2zzL3bcBFpt? premiumNumInfo;

  const tz47TabwCLRi({
    required this.uid,
    required this.nick,
    required this.portrait,
    required this.premiumNumInfo,
  });

  factory tz47TabwCLRi.fromJson(Map<String, dynamic> p5HcV41xjhD) =>
      tz47TabwCLRi(
        uid: p5HcV41xjhD[_obfStr(<int>[
              27,
              37,
              78,
              18,
              118,
              32,
              6,
              36,
              246,
              157,
              249,
              3
            ], <int>[
              122,
              219,
              225
            ], <int>[
              168,
              177,
              113,
              222,
              89,
              42,
              57,
              149,
              208,
              89,
              27,
              194,
              124,
              34,
              156,
              232
            ])] as num? ??
            0,
        nick: (p5HcV41xjhD[_obfStr(<int>[
              107,
              23,
              13,
              64,
              222,
              40,
              61,
              144,
              167,
              192,
              200,
              147
            ], <int>[
              195,
              65,
              42,
              140
            ], <int>[
              2,
              137,
              203,
              120,
              111,
              137,
              30,
              110,
              214,
              56,
              32,
              147,
              177,
              253,
              97,
              202
            ])] ??
            '') as String,
        portrait: (p5HcV41xjhD[_obfStr(<int>[
              110,
              38,
              119,
              63,
              190,
              121,
              56,
              133,
              186,
              50,
              214,
              123
            ], <int>[
              174,
              206,
              240,
              26,
              102,
              61,
              227,
              162
            ], <int>[
              151,
              24,
              216,
              139,
              178,
              179,
              169,
              32,
              213,
              65,
              104,
              3,
              164,
              82,
              215,
              204
            ])] ??
            '') as String,
        premiumNumInfo: p5HcV41xjhD[_obfStr(<int>[
                  189,
                  189,
                  62,
                  81,
                  180,
                  130,
                  212,
                  216,
                  51,
                  145,
                  148,
                  116
                ], <int>[
                  50,
                  233,
                  164,
                  39,
                  98,
                  55,
                  49,
                  65,
                  151,
                  95,
                  221,
                  81,
                  161,
                  114,
                  208,
                  127
                ], <int>[
                  189,
                  107,
                  109,
                  254,
                  153,
                  188,
                  138,
                  183,
                  107,
                  245,
                  169,
                  77,
                  228,
                  245,
                  29,
                  61
                ])] ==
                null
            ? null
            : t2zzL3bcBFpt.fromJson(p5HcV41xjhD[_obfStr(<int>[
                238,
                175,
                166,
                150,
                86,
                131,
                60,
                78,
                78,
                217,
                238,
                75
              ], <int>[
                59,
                185,
                35,
                221,
                110,
                84,
                105,
                1,
                117,
                11,
                90,
                131,
                254,
                172,
                193,
                160
              ], <int>[
                184,
                151,
                34,
                200,
                216,
                201,
                62,
                14,
                234,
                95,
                91,
                23,
                254,
                8,
                198,
                209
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
class t9mJvmYK3UL {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const t9mJvmYK3UL({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t9mJvmYK3UL.fromJson(Map<String, dynamic> p6lo2tcg9ALfb) =>
      t9mJvmYK3UL(
        floatingScreenBottomPic: (p6lo2tcg9ALfb[_obfStr(<int>[
              48,
              185,
              231,
              182,
              41,
              0,
              85,
              191,
              97,
              48,
              37,
              131
            ], <int>[
              92,
              125,
              173,
              168,
              102,
              87,
              22,
              111,
              130,
              1,
              145,
              41,
              239,
              125,
              185,
              235,
              19,
              21,
              102,
              149,
              162,
              75,
              208,
              40,
              74,
              104
            ], <int>[
              222,
              124,
              190,
              219,
              253,
              202,
              26,
              129,
              4,
              17,
              254,
              193,
              37,
              198,
              49,
              14
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p6lo2tcg9ALfb[_obfStr(<int>[
              189,
              121,
              45,
              143,
              189,
              107,
              225,
              222,
              235,
              25,
              7,
              230
            ], <int>[
              179,
              162,
              212,
              213,
              107,
              121,
              159,
              124,
              81,
              87,
              59,
              186,
              7,
              178,
              95,
              139,
              112,
              20,
              249,
              238,
              74,
              109,
              228,
              42,
              226,
              154,
              144,
              71,
              6,
              28,
              129
            ], <int>[
              27,
              75,
              93,
              188,
              9,
              99,
              208,
              168,
              200,
              22,
              246,
              159,
              196,
              158,
              146,
              116
            ])] ??
            '') as String,
        floatingScreenNickColor: (p6lo2tcg9ALfb[_obfStr(<int>[
              225,
              58,
              101,
              152,
              24,
              230,
              185,
              10,
              207,
              240,
              124,
              128
            ], <int>[
              147,
              208,
              71,
              162,
              166,
              33,
              105,
              19,
              194,
              56,
              47,
              205,
              195,
              187,
              171,
              209,
              187,
              237,
              35,
              173,
              58,
              137,
              193,
              107,
              89,
              182
            ], <int>[
              92,
              153,
              40,
              178,
              165,
              147,
              38,
              83,
              162,
              45,
              132,
              41,
              14,
              153,
              79,
              184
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
class txxcVFbARjVt {
  final String url;
  final String previewUrl;
  final num effectType;
  final num resImgType;
  final String resName; // TS 中此处为 string
  final String name;
  final num resId;
  final t9mJvmYK3UL? resExtObj;

  const txxcVFbARjVt({
    required this.url,
    required this.previewUrl,
    required this.effectType,
    required this.resImgType,
    required this.resName,
    required this.name,
    required this.resId,
    required this.resExtObj,
  });

  factory txxcVFbARjVt.fromJson(Map<String, dynamic> p2dyd4AX0u4) =>
      txxcVFbARjVt(
        url: (p2dyd4AX0u4[_obfStr(<int>[
              197,
              136,
              34,
              90,
              134,
              166,
              189,
              191,
              38,
              32,
              98,
              235
            ], <int>[
              172,
              208,
              77
            ], <int>[
              42,
              4,
              212,
              159,
              150,
              211,
              124,
              24,
              104,
              132,
              100,
              237,
              116,
              230,
              179,
              254
            ])] ??
            '') as String,
        previewUrl: (p2dyd4AX0u4[_obfStr(<int>[
              24,
              205,
              173,
              225,
              98,
              174,
              138,
              190,
              237,
              122,
              194,
              97
            ], <int>[
              159,
              11,
              90,
              47,
              150,
              94,
              189,
              194,
              19,
              168,
              53
            ], <int>[
              176,
              187,
              165,
              112,
              158,
              34,
              207,
              63,
              232,
              110,
              249,
              113,
              0,
              41,
              206,
              96
            ])] ??
            '') as String,
        effectType: p2dyd4AX0u4[_obfStr(<int>[
              141,
              28,
              20,
              59,
              116,
              117,
              209,
              82,
              174,
              89,
              231,
              213
            ], <int>[
              190,
              23,
              73,
              248,
              18,
              132,
              106,
              200,
              26,
              186,
              140
            ], <int>[
              28,
              135,
              101,
              137,
              255,
              170,
              16,
              233,
              223,
              96,
              138,
              185,
              50,
              123,
              4,
              252
            ])] as num? ??
            0,
        resImgType: p2dyd4AX0u4[_obfStr(<int>[
              241,
              207,
              136,
              82,
              21,
              186,
              180,
              145,
              239,
              118,
              85,
              83
            ], <int>[
              91,
              164,
              253,
              93,
              153,
              157,
              218,
              114,
              218,
              71,
              123,
              71
            ], <int>[
              189,
              247,
              199,
              30,
              211,
              234,
              223,
              133,
              236,
              74,
              76,
              165,
              65,
              180,
              116,
              163
            ])] as num? ??
            0,
        resName: (p2dyd4AX0u4[_obfStr(<int>[
              210,
              146,
              52,
              12,
              31,
              224,
              202,
              214,
              85,
              116,
              51,
              207
            ], <int>[
              1,
              52,
              132,
              250,
              31,
              230,
              189,
              153
            ], <int>[
              192,
              38,
              208,
              226,
              5,
              236,
              252,
              134,
              17,
              90,
              170,
              115,
              38,
              195,
              124,
              219
            ])] ??
            '') as String,
        name: (p2dyd4AX0u4[_obfStr(<int>[
              177,
              163,
              23,
              24,
              147,
              99,
              121,
              183,
              49,
              20,
              157,
              208
            ], <int>[
              180,
              84,
              90,
              3
            ], <int>[
              16,
              12,
              38,
              170,
              72,
              30,
              117,
              8,
              19,
              178,
              229,
              94,
              231,
              225,
              24,
              52
            ])] ??
            '') as String,
        resId: p2dyd4AX0u4[_obfStr(<int>[
              60,
              91,
              189,
              168,
              212,
              24,
              116,
              6,
              137,
              213,
              250,
              48
            ], <int>[
              47,
              64,
              119,
              9,
              24,
              188
            ], <int>[
              124,
              152,
              163,
              85,
              90,
              7,
              67,
              197,
              93,
              0,
              18,
              215,
              255,
              14,
              134,
              79
            ])] as num? ??
            0,
        resExtObj: p2dyd4AX0u4[_obfStr(<int>[
                  121,
                  149,
                  92,
                  45,
                  139,
                  201,
                  246,
                  117,
                  25,
                  214,
                  68,
                  120
                ], <int>[
                  164,
                  246,
                  44,
                  227,
                  161,
                  46,
                  31,
                  74,
                  193,
                  148,
                  97
                ], <int>[
                  177,
                  232,
                  217,
                  42,
                  90,
                  105,
                  157,
                  183,
                  61,
                  62,
                  143,
                  20,
                  173,
                  4,
                  49,
                  0
                ])] ==
                null
            ? null
            : t9mJvmYK3UL.fromJson(p2dyd4AX0u4[_obfStr(<int>[
                14,
                0,
                119,
                206,
                198,
                54,
                215,
                141,
                123,
                82,
                4,
                43
              ], <int>[
                38,
                189,
                107,
                87,
                33,
                141,
                247,
                19,
                189,
                219,
                110
              ], <int>[
                178,
                195,
                68,
                55,
                32,
                70,
                30,
                28,
                243,
                227,
                91,
                203,
                197,
                110,
                89,
                47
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
class t2FEKYZ0WbO {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const t2FEKYZ0WbO({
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

  factory t2FEKYZ0WbO.fromJson(Map<String, dynamic> pXqIKDac1ykb) =>
      t2FEKYZ0WbO(
        uid: pXqIKDac1ykb[_obfStr(<int>[
              189,
              249,
              161,
              222,
              128,
              230,
              242,
              31,
              121,
              97,
              161,
              165
            ], <int>[
              85,
              24,
              235
            ], <int>[
              92,
              113,
              81,
              168,
              112,
              163,
              141,
              102,
              72,
              247,
              109,
              221,
              7,
              133,
              162,
              69
            ])] as num? ??
            0,
        levelLabel: (pXqIKDac1ykb[_obfStr(<int>[
              106,
              138,
              64,
              155,
              230,
              226,
              132,
              187,
              243,
              241,
              7,
              122
            ], <int>[
              120,
              159,
              229,
              196,
              79,
              152,
              67,
              11,
              79,
              39,
              126
            ], <int>[
              236,
              245,
              255,
              42,
              143,
              38,
              207,
              228,
              215,
              42,
              208,
              45,
              94,
              32,
              44,
              244
            ])] ??
            '') as String,
        levelIcon: (pXqIKDac1ykb[_obfStr(<int>[
              221,
              60,
              74,
              149,
              239,
              64,
              17,
              130,
              178,
              102,
              61,
              150
            ], <int>[
              137,
              122,
              14,
              72,
              160,
              92,
              26,
              97,
              89,
              11
            ], <int>[
              179,
              243,
              8,
              175,
              91,
              215,
              173,
              218,
              250,
              141,
              45,
              89,
              158,
              63,
              165,
              78
            ])] ??
            '') as String,
        levelBackground: (pXqIKDac1ykb[_obfStr(<int>[
              58,
              94,
              195,
              92,
              97,
              4,
              30,
              252,
              121,
              42,
              79,
              178
            ], <int>[
              46,
              21,
              136,
              188,
              224,
              120,
              197,
              7,
              35,
              7,
              231,
              220,
              50,
              61,
              68,
              183
            ], <int>[
              215,
              115,
              137,
              224,
              230,
              113,
              247,
              197,
              175,
              141,
              124,
              58,
              250,
              245,
              105,
              179
            ])] ??
            '') as String,
        currentValue: pXqIKDac1ykb[_obfStr(<int>[
              235,
              13,
              140,
              22,
              202,
              90,
              65,
              215,
              250,
              168,
              85,
              38
            ], <int>[
              133,
              232,
              119,
              200,
              185,
              92,
              206,
              211,
              83,
              229,
              204,
              11,
              63
            ], <int>[
              86,
              159,
              232,
              231,
              162,
              29,
              14,
              33,
              124,
              20,
              62,
              156,
              130,
              97,
              240,
              6
            ])] as num? ??
            0,
        level: pXqIKDac1ykb[_obfStr(<int>[
              235,
              53,
              168,
              135,
              212,
              54,
              219,
              172,
              244,
              202,
              172,
              11
            ], <int>[
              201,
              121,
              153,
              37,
              192
            ], <int>[
              177,
              137,
              185,
              192,
              229,
              245,
              177,
              243,
              163,
              127,
              81,
              153,
              254,
              28,
              125,
              135
            ])] as num? ??
            0,
        currentLevelMin: pXqIKDac1ykb[_obfStr(<int>[
              65,
              75,
              254,
              250,
              51,
              161,
              255,
              236,
              39,
              68,
              25,
              214
            ], <int>[
              224,
              97,
              241,
              110,
              102,
              180,
              251,
              9,
              73,
              117,
              208,
              149,
              232,
              117,
              182,
              83,
              103
            ], <int>[
              139,
              108,
              67,
              135,
              24,
              142,
              3,
              153,
              191,
              160,
              38,
              9,
              177,
              239,
              88,
              156
            ])] as num? ??
            0,
        currentLevelMax: pXqIKDac1ykb[_obfStr(<int>[
              35,
              25,
              163,
              110,
              134,
              42,
              33,
              34,
              214,
              104,
              196,
              142
            ], <int>[
              44,
              140,
              94,
              134,
              59,
              183,
              94,
              239,
              36,
              254,
              118,
              151,
              82,
              232,
              96,
              28,
              87
            ], <int>[
              210,
              121,
              218,
              152,
              79,
              146,
              204,
              96,
              67,
              91,
              146,
              69,
              169,
              172,
              203,
              249
            ])] as num? ??
            0,
        distanceNext: pXqIKDac1ykb[_obfStr(<int>[
              8,
              225,
              34,
              162,
              105,
              72,
              141,
              79,
              162,
              181,
              34,
              91
            ], <int>[
              133,
              141,
              61,
              142,
              211,
              101,
              238,
              64,
              44,
              10,
              147,
              199,
              221
            ], <int>[
              249,
              52,
              232,
              255,
              122,
              0,
              179,
              37,
              175,
              30,
              76,
              195,
              74,
              199,
              245,
              2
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
class tMDNgj9Byidb {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const tMDNgj9Byidb({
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

  factory tMDNgj9Byidb.fromJson(Map<String, dynamic> pneSkqm8NA7) =>
      tMDNgj9Byidb(
        uid: pneSkqm8NA7[_obfStr(<int>[
              229,
              175,
              148,
              11,
              248,
              31,
              226,
              220,
              111,
              199,
              237,
              131
            ], <int>[
              63,
              198,
              159
            ], <int>[
              149,
              83,
              55,
              192,
              94,
              144,
              209,
              185,
              70,
              150,
              131,
              31,
              104,
              226,
              135,
              130
            ])] as num? ??
            0,
        levelLabel: (pneSkqm8NA7[_obfStr(<int>[
              79,
              211,
              2,
              69,
              216,
              38,
              169,
              29,
              96,
              231,
              80,
              41
            ], <int>[
              235,
              82,
              213,
              24,
              173,
              25,
              70,
              172,
              13,
              107,
              194
            ], <int>[
              1,
              109,
              162,
              152,
              194,
              232,
              228,
              189,
              44,
              44,
              33,
              135,
              168,
              197,
              197,
              28
            ])] ??
            '') as String,
        levelIcon: (pneSkqm8NA7[_obfStr(<int>[
              195,
              32,
              99,
              182,
              215,
              169,
              71,
              136,
              6,
              183,
              116,
              221
            ], <int>[
              56,
              89,
              246,
              176,
              208,
              86,
              99,
              234,
              103,
              74
            ], <int>[
              40,
              29,
              252,
              148,
              151,
              244,
              253,
              209,
              225,
              83,
              32,
              111,
              154,
              75,
              24,
              169
            ])] ??
            '') as String,
        levelBackground: (pneSkqm8NA7[_obfStr(<int>[
              154,
              126,
              96,
              225,
              12,
              188,
              216,
              53,
              183,
              106,
              150,
              115
            ], <int>[
              248,
              27,
              146,
              186,
              90,
              31,
              201,
              21,
              45,
              84,
              48,
              95,
              168,
              212,
              65,
              32
            ], <int>[
              104,
              32,
              219,
              236,
              116,
              183,
              118,
              122,
              76,
              49,
              151,
              34,
              134,
              181,
              208,
              137
            ])] ??
            '') as String,
        currentValue: pneSkqm8NA7[_obfStr(<int>[
              164,
              177,
              218,
              238,
              55,
              112,
              144,
              171,
              226,
              118,
              215,
              18
            ], <int>[
              200,
              53,
              140,
              186,
              74,
              194,
              102,
              138,
              250,
              43,
              161,
              255,
              180
            ], <int>[
              145,
              92,
              217,
              249,
              240,
              129,
              38,
              100,
              164,
              5,
              177,
              138,
              41,
              102,
              85,
              126
            ])] as num? ??
            0,
        level: pneSkqm8NA7[_obfStr(<int>[
              138,
              245,
              186,
              46,
              88,
              28,
              108,
              9,
              31,
              33,
              118,
              167
            ], <int>[
              222,
              2,
              129,
              225,
              155
            ], <int>[
              250,
              39,
              236,
              10,
              136,
              224,
              241,
              1,
              5,
              66,
              196,
              15,
              4,
              78,
              224,
              125
            ])] as num? ??
            0,
        currentLevelMin: pneSkqm8NA7[_obfStr(<int>[
              192,
              242,
              13,
              78,
              184,
              200,
              27,
              36,
              147,
              37,
              31,
              30
            ], <int>[
              58,
              182,
              234,
              122,
              23,
              31,
              78,
              151,
              220,
              114,
              198,
              176,
              99,
              243,
              136,
              82,
              9
            ], <int>[
              237,
              199,
              191,
              157,
              70,
              104,
              234,
              122,
              232,
              116,
              44,
              175,
              44,
              99,
              100,
              161
            ])] as num? ??
            0,
        currentLevelMax: pneSkqm8NA7[_obfStr(<int>[
              0,
              122,
              247,
              133,
              101,
              117,
              126,
              15,
              189,
              111,
              75,
              178
            ], <int>[
              251,
              9,
              111,
              235,
              32,
              148,
              219,
              249,
              86,
              166,
              188,
              33,
              158,
              138,
              216,
              207,
              187
            ], <int>[
              87,
              142,
              147,
              161,
              86,
              60,
              44,
              98,
              164,
              172,
              15,
              190,
              31,
              155,
              201,
              29
            ])] as num? ??
            0,
        distanceNext: pneSkqm8NA7[_obfStr(<int>[
              192,
              196,
              215,
              216,
              78,
              186,
              205,
              112,
              193,
              232,
              170,
              18
            ], <int>[
              235,
              182,
              249,
              109,
              237,
              134,
              24,
              98,
              82,
              195,
              29,
              88,
              67
            ], <int>[
              86,
              224,
              51,
              230,
              214,
              174,
              200,
              81,
              76,
              202,
              207,
              177,
              238,
              50,
              49,
              29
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
class tp5plZbjCEHs {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  const tp5plZbjCEHs({
    required this.ar,
    required this.en,
    required this.zh,
    required this.zhTw,
  });

  factory tp5plZbjCEHs.fromJson(Map<String, dynamic> prOc6Db9olF6) =>
      tp5plZbjCEHs(
        ar: (prOc6Db9olF6[_obfStr(<int>[
              101,
              175,
              105,
              244,
              131,
              142,
              230,
              86,
              35,
              79,
              238,
              191
            ], <int>[
              193,
              30
            ], <int>[
              203,
              202,
              167,
              156,
              96,
              67,
              71,
              200,
              250,
              235,
              163,
              151,
              65,
              242,
              223,
              115
            ])] ??
            '') as String,
        en: (prOc6Db9olF6[_obfStr(<int>[
              35,
              250,
              173,
              22,
              76,
              222,
              191,
              203,
              220,
              68,
              178,
              204
            ], <int>[
              195,
              155
            ], <int>[
              122,
              219,
              228,
              182,
              210,
              165,
              70,
              253,
              84,
              123,
              118,
              181,
              92,
              175,
              86,
              78
            ])] ??
            '') as String,
        zh: (prOc6Db9olF6[_obfStr(<int>[
              17,
              55,
              221,
              20,
              77,
              34,
              247,
              86,
              77,
              133,
              121,
              145
            ], <int>[
              41,
              65
            ], <int>[
              43,
              44,
              157,
              251,
              25,
              138,
              211,
              253,
              53,
              28,
              27,
              210,
              26,
              123,
              99,
              68
            ])] ??
            '') as String,
        zhTw: (prOc6Db9olF6[_obfStr(<int>[
              30,
              9,
              45,
              204,
              206,
              219,
              49,
              176,
              190,
              29,
              245,
              207
            ], <int>[
              220,
              71,
              91,
              67,
              251
            ], <int>[
              44,
              46,
              47,
              125,
              122,
              86,
              60,
              179,
              226,
              195,
              210,
              98,
              71,
              171,
              212,
              237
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
class tCQInlzWxCA {
  final num effectType;
  final String name;
  final String previewUrl;
  final tdbGfpcijl2V? resExtObj;
  final num resId;
  final num resImgType;

  /// 标签名称（多语言）
  final tp5plZbjCEHs? resName;
  final String url;

  const tCQInlzWxCA({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tCQInlzWxCA.fromJson(Map<String, dynamic> pzjyZnba6doP) =>
      tCQInlzWxCA(
        effectType: pzjyZnba6doP[_obfStr(<int>[
              119,
              51,
              219,
              49,
              123,
              53,
              156,
              150,
              192,
              110,
              3,
              143
            ], <int>[
              36,
              192,
              200,
              119,
              71,
              168,
              71,
              92,
              238,
              16,
              49
            ], <int>[
              49,
              131,
              135,
              6,
              64,
              205,
              25,
              45,
              178,
              226,
              41,
              142,
              219,
              208,
              207,
              181
            ])] as num? ??
            0,
        name: (pzjyZnba6doP[_obfStr(<int>[
              83,
              53,
              199,
              91,
              134,
              173,
              246,
              97,
              5,
              228,
              253,
              24
            ], <int>[
              55,
              168,
              20,
              192
            ], <int>[
              223,
              185,
              55,
              169,
              141,
              163,
              122,
              70,
              6,
              66,
              37,
              234,
              126,
              201,
              30,
              5
            ])] ??
            '') as String,
        previewUrl: (pzjyZnba6doP[_obfStr(<int>[
              111,
              87,
              39,
              187,
              75,
              108,
              150,
              240,
              76,
              220,
              56,
              176
            ], <int>[
              103,
              190,
              82,
              234,
              81,
              114,
              157,
              54,
              136,
              168,
              221
            ], <int>[
              185,
              30,
              0,
              189,
              59,
              144,
              138,
              88,
              153,
              87,
              67,
              198,
              239,
              9,
              217,
              229
            ])] ??
            '') as String,
        resExtObj: pzjyZnba6doP[_obfStr(<int>[
                  250,
                  177,
                  232,
                  132,
                  204,
                  110,
                  249,
                  93,
                  163,
                  140,
                  188,
                  193
                ], <int>[
                  159,
                  30,
                  239,
                  78,
                  101,
                  201,
                  251,
                  103,
                  0,
                  253,
                  124
                ], <int>[
                  202,
                  238,
                  75,
                  246,
                  129,
                  77,
                  92,
                  64,
                  197,
                  77,
                  36,
                  9,
                  31,
                  214,
                  137,
                  81
                ])] ==
                null
            ? null
            : tdbGfpcijl2V.fromJson(pzjyZnba6doP[_obfStr(<int>[
                239,
                112,
                185,
                212,
                235,
                105,
                104,
                28,
                146,
                204,
                54,
                230
              ], <int>[
                169,
                192,
                228,
                174,
                193,
                213,
                230,
                211,
                164,
                50,
                33
              ], <int>[
                44,
                55,
                131,
                167,
                47,
                49,
                231,
                94,
                209,
                207,
                250,
                19,
                131,
                106,
                41,
                170
              ])] as Map<String, dynamic>),
        resId: pzjyZnba6doP[_obfStr(<int>[
              198,
              195,
              37,
              204,
              126,
              2,
              2,
              70,
              27,
              10,
              85,
              135
            ], <int>[
              38,
              13,
              208,
              122,
              247,
              31
            ], <int>[
              201,
              203,
              248,
              245,
              143,
              159,
              234,
              182,
              202,
              75,
              120,
              179,
              104,
              244,
              16,
              47
            ])] as num? ??
            0,
        resImgType: pzjyZnba6doP[_obfStr(<int>[
              101,
              233,
              170,
              111,
              124,
              206,
              150,
              242,
              60,
              93,
              184,
              118
            ], <int>[
              26,
              152,
              138,
              81,
              13,
              27,
              187,
              126,
              73,
              252,
              241,
              9
            ], <int>[
              45,
              228,
              184,
              118,
              29,
              173,
              253,
              152,
              26,
              151,
              77,
              177,
              229,
              42,
              233,
              169
            ])] as num? ??
            0,
        resName: pzjyZnba6doP[_obfStr(<int>[
                  22,
                  99,
                  17,
                  181,
                  223,
                  110,
                  255,
                  205,
                  142,
                  58,
                  224,
                  244
                ], <int>[
                  243,
                  11,
                  73,
                  69,
                  89,
                  135,
                  78,
                  80
                ], <int>[
                  184,
                  121,
                  180,
                  6,
                  181,
                  84,
                  138,
                  56,
                  0,
                  169,
                  189,
                  126,
                  112,
                  18,
                  89,
                  223
                ])] ==
                null
            ? null
            : tp5plZbjCEHs.fromJson(pzjyZnba6doP[_obfStr(<int>[
                216,
                142,
                6,
                135,
                128,
                77,
                201,
                50,
                199,
                66,
                168,
                48
              ], <int>[
                54,
                225,
                36,
                179,
                28,
                20,
                161,
                157
              ], <int>[
                171,
                241,
                34,
                174,
                158,
                184,
                0,
                139,
                44,
                115,
                198,
                7,
                227,
                50,
                226,
                16
              ])] as Map<String, dynamic>),
        url: (pzjyZnba6doP[_obfStr(<int>[
              115,
              80,
              234,
              27,
              187,
              79,
              150,
              121,
              98,
              112,
              253,
              35
            ], <int>[
              67,
              212,
              80
            ], <int>[
              158,
              116,
              126,
              141,
              29,
              232,
              137,
              222,
              50,
              248,
              70,
              141,
              199,
              152,
              170,
              149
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

class tdbGfpcijl2V {
  final num commentMax;
  final num commentMin;
  final num commentNum;
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const tdbGfpcijl2V({
    required this.commentMax,
    required this.commentMin,
    required this.commentNum,
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tdbGfpcijl2V.fromJson(Map<String, dynamic> pGyTln43RJ1) =>
      tdbGfpcijl2V(
        commentMax: pGyTln43RJ1[_obfStr(<int>[
              102,
              100,
              33,
              191,
              76,
              203,
              7,
              57,
              81,
              28,
              55,
              142
            ], <int>[
              61,
              124,
              127,
              16,
              9,
              229,
              91,
              193,
              148,
              234,
              190
            ], <int>[
              166,
              212,
              106,
              19,
              254,
              115,
              78,
              80,
              248,
              104,
              186,
              137,
              149,
              151,
              241,
              127
            ])] as num? ??
            0,
        commentMin: pGyTln43RJ1[_obfStr(<int>[
              23,
              86,
              242,
              60,
              143,
              247,
              45,
              149,
              244,
              49,
              238,
              50
            ], <int>[
              110,
              255,
              196,
              102,
              68,
              214,
              34,
              44,
              24,
              124,
              173
            ], <int>[
              144,
              239,
              151,
              210,
              205,
              243,
              200,
              208,
              40,
              109,
              14,
              68,
              166,
              92,
              144,
              154
            ])] as num? ??
            0,
        commentNum: pGyTln43RJ1[_obfStr(<int>[
              247,
              213,
              3,
              55,
              240,
              2,
              161,
              173,
              69,
              48,
              15,
              63
            ], <int>[
              194,
              211,
              241,
              37,
              95,
              129,
              228,
              43,
              112,
              227,
              12
            ], <int>[
              19,
              240,
              187,
              1,
              169,
              206,
              46,
              2,
              106,
              3,
              196,
              107,
              121,
              51,
              173,
              211
            ])] as num? ??
            0,
        floatingScreenBottomPic: (pGyTln43RJ1[_obfStr(<int>[
              253,
              236,
              111,
              238,
              106,
              6,
              23,
              0,
              9,
              153,
              250,
              182
            ], <int>[
              80,
              75,
              27,
              151,
              12,
              163,
              80,
              13,
              227,
              54,
              97,
              3,
              69,
              222,
              160,
              216,
              149,
              23,
              76,
              95,
              97,
              142,
              1,
              215,
              45,
              97
            ], <int>[
              58,
              242,
              48,
              209,
              235,
              207,
              117,
              120,
              239,
              31,
              55,
              162,
              233,
              207,
              42,
              85
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pGyTln43RJ1[_obfStr(<int>[
              74,
              18,
              44,
              233,
              95,
              184,
              227,
              71,
              78,
              231,
              188,
              245
            ], <int>[
              135,
              26,
              133,
              27,
              40,
              53,
              52,
              122,
              47,
              146,
              228,
              9,
              231,
              138,
              112,
              73,
              122,
              20,
              20,
              0,
              156,
              108,
              197,
              38,
              19,
              17,
              15,
              164,
              104,
              27,
              71
            ], <int>[
              55,
              149,
              43,
              6,
              235,
              6,
              45,
              155,
              66,
              18,
              37,
              113,
              111,
              181,
              24,
              77
            ])] ??
            '') as String,
        floatingScreenNickColor: (pGyTln43RJ1[_obfStr(<int>[
              239,
              7,
              125,
              34,
              98,
              32,
              21,
              8,
              197,
              192,
              206,
              179
            ], <int>[
              32,
              51,
              162,
              239,
              196,
              45,
              7,
              64,
              211,
              171,
              235,
              224,
              180,
              245,
              31,
              255,
              30,
              119,
              142,
              215,
              161,
              205,
              135,
              84,
              183,
              120
            ], <int>[
              197,
              105,
              105,
              68,
              151,
              253,
              151,
              234,
              108,
              104,
              55,
              190,
              195,
              188,
              120,
              76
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
class tfsDHRbSDiIH {
  // 基础字段（继承自搜索返回）
  final num uid;
  final String nick;
  final String portrait;
  final t2zzL3bcBFpt? premiumNumInfo;

  // 详细资料
  final num age;
  final num beatTime;
  final txxcVFbARjVt? backgroundWall;
  final String birth;
  final t2FEKYZ0WbO? charmLevel;
  final List<String> colorNickRgbList;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final ek6Yit3YmRm? gender; // 1:女 2:男
  final num goodId;
  final txxcVFbARjVt? headFrame;
  final bool isOfficial;
  final bool isSocialAnchor;
  final bool isSuperAdmin;
  final num level;
  final num onlineTs;
  final txxcVFbARjVt? roomCard;
  final txxcVFbARjVt? roomFrame;
  final txxcVFbARjVt? soundPattern;
  final txxcVFbARjVt? vehicle;
  final String vipBackground;
  final num vipLevel;
  final tMDNgj9Byidb? wealthLevel;
  final List<tCQInlzWxCA> titleUser;

  const tfsDHRbSDiIH({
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

  factory tfsDHRbSDiIH.fromJson(Map<String, dynamic> pSWhHQb9ryW7) =>
      tfsDHRbSDiIH(
        // 基础字段
        uid: pSWhHQb9ryW7[_obfStr(<int>[
              71,
              130,
              36,
              8,
              53,
              235,
              124,
              179,
              100,
              203,
              243,
              80
            ], <int>[
              24,
              3,
              7
            ], <int>[
              123,
              185,
              2,
              229,
              138,
              25,
              166,
              199,
              189,
              202,
              99,
              184,
              131,
              29,
              189,
              148
            ])] as num? ??
            0,
        nick: (pSWhHQb9ryW7[_obfStr(<int>[
              83,
              61,
              151,
              123,
              41,
              30,
              102,
              87,
              120,
              222,
              174,
              195
            ], <int>[
              65,
              59,
              120,
              117
            ], <int>[
              195,
              2,
              234,
              237,
              104,
              39,
              198,
              117,
              121,
              119,
              81,
              123,
              236,
              96,
              46,
              0
            ])] ??
            '') as String,
        portrait: (pSWhHQb9ryW7[_obfStr(<int>[
              173,
              186,
              242,
              62,
              134,
              143,
              194,
              68,
              242,
              194,
              181,
              53
            ], <int>[
              137,
              231,
              34,
              54,
              209,
              202,
              153,
              119
            ], <int>[
              182,
              4,
              114,
              124,
              74,
              201,
              121,
              250,
              91,
              153,
              204,
              240,
              51,
              142,
              43,
              94
            ])] ??
            '') as String,
        premiumNumInfo: pSWhHQb9ryW7[_obfStr(<int>[
                  251,
                  186,
                  69,
                  89,
                  220,
                  0,
                  85,
                  20,
                  34,
                  215,
                  171,
                  204
                ], <int>[
                  1,
                  170,
                  149,
                  58,
                  209,
                  130,
                  103,
                  153,
                  97,
                  40,
                  8,
                  87,
                  139,
                  169,
                  91,
                  160
                ], <int>[
                  174,
                  98,
                  216,
                  64,
                  196,
                  85,
                  120,
                  186,
                  124,
                  98,
                  222,
                  145,
                  222,
                  57,
                  113,
                  168
                ])] ==
                null
            ? null
            : t2zzL3bcBFpt.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                11,
                180,
                176,
                54,
                54,
                124,
                79,
                14,
                136,
                48,
                225,
                245
              ], <int>[
                196,
                72,
                12,
                89,
                133,
                145,
                2,
                163,
                191,
                50,
                4,
                54,
                97,
                8,
                137,
                17
              ], <int>[
                236,
                49,
                168,
                242,
                205,
                167,
                246,
                148,
                15,
                29,
                73,
                56,
                5,
                204,
                197,
                142
              ])] as Map<String, dynamic>),
        // 详细资料
        age: pSWhHQb9ryW7[_obfStr(<int>[
              189,
              161,
              58,
              135,
              82,
              190,
              203,
              116,
              213,
              114,
              73,
              171
            ], <int>[
              135,
              155,
              233
            ], <int>[
              53,
              209,
              228,
              221,
              85,
              10,
              159,
              185,
              26,
              246,
              134,
              34,
              218,
              178,
              163,
              185
            ])] as num? ??
            0,
        beatTime: pSWhHQb9ryW7[_obfStr(<int>[
              174,
              191,
              155,
              56,
              153,
              240,
              52,
              103,
              43,
              22,
              164,
              68
            ], <int>[
              236,
              239,
              31,
              75,
              228,
              82,
              132,
              33,
              241
            ], <int>[
              43,
              9,
              196,
              165,
              76,
              175,
              68,
              53,
              186,
              108,
              74,
              72,
              141,
              94,
              97,
              237
            ])] as num? ??
            0,
        backgroundWall: pSWhHQb9ryW7[_obfStr(<int>[
                  136,
                  9,
                  144,
                  87,
                  235,
                  142,
                  224,
                  168,
                  167,
                  229,
                  170,
                  106
                ], <int>[
                  81,
                  78,
                  31,
                  123,
                  199,
                  93,
                  157,
                  34,
                  13,
                  71,
                  119,
                  70,
                  229,
                  240,
                  223
                ], <int>[
                  156,
                  206,
                  147,
                  15,
                  57,
                  138,
                  237,
                  22,
                  146,
                  9,
                  150,
                  134,
                  66,
                  104,
                  244,
                  217
                ])] ==
                null
            ? null
            : txxcVFbARjVt.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                195,
                76,
                120,
                137,
                62,
                64,
                254,
                165,
                224,
                158,
                94,
                235
              ], <int>[
                201,
                56,
                147,
                150,
                73,
                57,
                99,
                197,
                16,
                62,
                78,
                115,
                245,
                137,
                111
              ], <int>[
                161,
                251,
                194,
                58,
                145,
                200,
                222,
                93,
                35,
                147,
                4,
                250,
                77,
                198,
                53,
                61
              ])] as Map<String, dynamic>),
        birth: (pSWhHQb9ryW7[_obfStr(<int>[
              121,
              130,
              46,
              93,
              165,
              128,
              224,
              11,
              22,
              87,
              218,
              153
            ], <int>[
              213,
              131,
              65,
              106,
              63
            ], <int>[
              226,
              246,
              179,
              68,
              2,
              184,
              91,
              130,
              193,
              216,
              91,
              216,
              217,
              182,
              3,
              48
            ])] ??
            '') as String,
        charmLevel: pSWhHQb9ryW7[_obfStr(<int>[
                  22,
                  138,
                  129,
                  54,
                  42,
                  55,
                  174,
                  61,
                  179,
                  233,
                  50,
                  179
                ], <int>[
                  12,
                  230,
                  140,
                  54,
                  159,
                  102,
                  182,
                  153,
                  35,
                  145,
                  140
                ], <int>[
                  148,
                  135,
                  101,
                  18,
                  141,
                  66,
                  78,
                  245,
                  143,
                  162,
                  77,
                  19,
                  118,
                  215,
                  191,
                  125
                ])] ==
                null
            ? null
            : t2FEKYZ0WbO.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                254,
                19,
                72,
                34,
                139,
                193,
                97,
                16,
                212,
                171,
                106,
                207
              ], <int>[
                34,
                131,
                198,
                210,
                84,
                120,
                56,
                243,
                176,
                244,
                194
              ], <int>[
                125,
                97,
                72,
                88,
                26,
                134,
                22,
                44,
                23,
                100,
                148,
                135,
                85,
                181,
                180,
                101
              ])] as Map<String, dynamic>),
        colorNickRgbList: (pSWhHQb9ryW7[_obfStr(<int>[
                  96,
                  206,
                  28,
                  7,
                  46,
                  218,
                  35,
                  235,
                  218,
                  23,
                  248,
                  54
                ], <int>[
                  216,
                  98,
                  197,
                  209,
                  217,
                  145,
                  164,
                  140,
                  148,
                  234,
                  112,
                  91,
                  217,
                  230,
                  227,
                  153,
                  178,
                  173,
                  199
                ], <int>[
                  249,
                  103,
                  24,
                  109,
                  100,
                  190,
                  245,
                  58,
                  163,
                  38,
                  102,
                  67,
                  212,
                  153,
                  145,
                  79
                ])] as List<dynamic>? ??
                [])
            .map((pMNwcs6KkNI) => (pMNwcs6KkNI ?? '').toString())
            .toList(),
        countryCode: (pSWhHQb9ryW7[_obfStr(<int>[
              96,
              67,
              225,
              124,
              201,
              215,
              46,
              40,
              226,
              255,
              241,
              154
            ], <int>[
              96,
              192,
              40,
              2,
              17,
              68,
              245,
              17,
              180,
              209,
              224,
              186
            ], <int>[
              43,
              124,
              7,
              59,
              16,
              246,
              13,
              36,
              78,
              42,
              105,
              120,
              2,
              133,
              92,
              213
            ])] ??
            '') as String,
        countryFlag: (pSWhHQb9ryW7[_obfStr(<int>[
              18,
              126,
              252,
              135,
              44,
              0,
              126,
              64,
              155,
              147,
              246,
              81
            ], <int>[
              139,
              191,
              21,
              159,
              170,
              0,
              62,
              211,
              75,
              22,
              146,
              191
            ], <int>[
              13,
              232,
              210,
              190,
              232,
              231,
              37,
              193,
              114,
              81,
              133,
              164,
              28,
              74,
              11,
              197
            ])] ??
            '') as String,
        countryName: (pSWhHQb9ryW7[_obfStr(<int>[
              114,
              239,
              119,
              68,
              9,
              107,
              90,
              116,
              166,
              144,
              95,
              64
            ], <int>[
              84,
              174,
              61,
              92,
              197,
              102,
              27,
              241,
              154,
              88,
              61,
              160
            ], <int>[
              174,
              197,
              243,
              60,
              128,
              95,
              237,
              235,
              79,
              221,
              170,
              84,
              124,
              100,
              192,
              177
            ])] ??
            '') as String,
        cv: (pSWhHQb9ryW7[_obfStr(<int>[
              205,
              35,
              85,
              65,
              106,
              190,
              18,
              21,
              99,
              5,
              112,
              168
            ], <int>[
              119,
              215
            ], <int>[
              41,
              99,
              101,
              9,
              79,
              226,
              205,
              116,
              47,
              190,
              243,
              117,
              31,
              146,
              1,
              11
            ])] ??
            '') as String,
        description: (pSWhHQb9ryW7[_obfStr(<int>[
              183,
              0,
              62,
              234,
              189,
              248,
              51,
              84,
              108,
              235,
              106,
              128
            ], <int>[
              11,
              160,
              18,
              173,
              72,
              10,
              239,
              119,
              217,
              122,
              22
            ], <int>[
              207,
              67,
              243,
              117,
              189,
              205,
              95,
              180,
              61,
              176,
              72,
              0,
              247,
              77,
              42,
              129
            ])] ??
            '') as String,
        gender: (pSWhHQb9ryW7[_obfStr(<int>[
                  107,
                  152,
                  111,
                  14,
                  37,
                  151,
                  128,
                  93,
                  50,
                  142,
                  19,
                  180
                ], <int>[
                  228,
                  197,
                  15,
                  180,
                  119,
                  116
                ], <int>[
                  13,
                  207,
                  250,
                  69,
                  75,
                  146,
                  87,
                  230,
                  19,
                  120,
                  71,
                  168,
                  70,
                  162,
                  138,
                  7
                ])] ==
                null)
            ? null
            : ek6Yit3YmRm.fromCode((pSWhHQb9ryW7[_obfStr(<int>[
                153,
                184,
                255,
                129,
                174,
                247,
                49,
                4,
                255,
                233,
                206,
                33
              ], <int>[
                164,
                197,
                241,
                115,
                77,
                57
              ], <int>[
                242,
                98,
                103,
                26,
                130,
                63,
                12,
                209,
                219,
                113,
                131,
                110,
                72,
                31,
                110,
                98
              ])] as num)
                .toInt()),
        goodId: pSWhHQb9ryW7[_obfStr(<int>[
              133,
              233,
              45,
              120,
              90,
              78,
              83,
              26,
              6,
              201,
              246,
              196
            ], <int>[
              152,
              175,
              141,
              79,
              48,
              113,
              3
            ], <int>[
              176,
              97,
              112,
              93,
              252,
              130,
              196,
              4,
              152,
              196,
              53,
              246,
              75,
              37,
              91,
              11
            ])] as num? ??
            0,
        headFrame: pSWhHQb9ryW7[_obfStr(<int>[
                  33,
                  84,
                  188,
                  119,
                  110,
                  227,
                  88,
                  85,
                  70,
                  200,
                  118,
                  224
                ], <int>[
                  83,
                  8,
                  131,
                  188,
                  143,
                  69,
                  50,
                  154,
                  0,
                  140
                ], <int>[
                  82,
                  198,
                  95,
                  212,
                  197,
                  133,
                  79,
                  254,
                  130,
                  11,
                  55,
                  187,
                  91,
                  34,
                  6,
                  214
                ])] ==
                null
            ? null
            : txxcVFbARjVt.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                194,
                57,
                93,
                223,
                5,
                255,
                42,
                65,
                123,
                209,
                139,
                251
              ], <int>[
                166,
                245,
                67,
                74,
                79,
                152,
                170,
                125,
                217,
                208
              ], <int>[
                76,
                18,
                192,
                244,
                115,
                209,
                48,
                89,
                85,
                109,
                155,
                159,
                55,
                117,
                244,
                86
              ])] as Map<String, dynamic>),
        isOfficial: (pSWhHQb9ryW7[_obfStr(<int>[
              251,
              170,
              200,
              34,
              177,
              151,
              181,
              173,
              70,
              80,
              29,
              201
            ], <int>[
              105,
              112,
              193,
              139,
              26,
              105,
              11,
              123,
              204,
              205,
              183
            ], <int>[
              253,
              2,
              35,
              77,
              139,
              221,
              143,
              238,
              176,
              97,
              53,
              205,
              33,
              112,
              28,
              75
            ])] ??
            false) as bool,
        isSocialAnchor: (pSWhHQb9ryW7[_obfStr(<int>[
              48,
              230,
              200,
              39,
              98,
              218,
              225,
              176,
              158,
              92,
              65,
              150
            ], <int>[
              184,
              106,
              25,
              12,
              5,
              148,
              103,
              160,
              250,
              27,
              66,
              18,
              40,
              163,
              91,
              151
            ], <int>[
              55,
              95,
              188,
              252,
              123,
              192,
              124,
              221,
              93,
              130,
              58,
              70,
              223,
              219,
              79,
              67
            ])] ??
            false) as bool,
        isSuperAdmin: (pSWhHQb9ryW7[_obfStr(<int>[
              76,
              32,
              148,
              117,
              120,
              97,
              183,
              1,
              191,
              190,
              153,
              7
            ], <int>[
              82,
              50,
              225,
              47,
              67,
              18,
              152,
              68,
              164,
              142,
              236,
              128,
              182,
              246
            ], <int>[
              221,
              74,
              113,
              237,
              154,
              255,
              233,
              88,
              243,
              108,
              95,
              8,
              242,
              172,
              152,
              181
            ])] ??
            false) as bool,
        level: pSWhHQb9ryW7[_obfStr(<int>[
              249,
              87,
              187,
              11,
              131,
              29,
              122,
              142,
              239,
              206,
              17,
              109
            ], <int>[
              68,
              70,
              122,
              120,
              77
            ], <int>[
              93,
              173,
              201,
              145,
              53,
              51,
              196,
              222,
              31,
              127,
              161,
              100,
              124,
              180,
              174,
              78
            ])] as num? ??
            0,
        onlineTs: pSWhHQb9ryW7[_obfStr(<int>[
              39,
              176,
              113,
              96,
              155,
              43,
              184,
              208,
              208,
              212,
              176,
              33
            ], <int>[
              58,
              6,
              193,
              67,
              170,
              177,
              77,
              250,
              80
            ], <int>[
              68,
              53,
              125,
              52,
              41,
              234,
              197,
              247,
              220,
              205,
              136,
              89,
              60,
              254,
              19,
              7
            ])] as num? ??
            0,
        roomCard: pSWhHQb9ryW7[_obfStr(<int>[
                  90,
                  124,
                  194,
                  30,
                  30,
                  158,
                  184,
                  137,
                  172,
                  248,
                  19,
                  196
                ], <int>[
                  122,
                  176,
                  239,
                  246,
                  5,
                  75,
                  21,
                  83,
                  15
                ], <int>[
                  113,
                  153,
                  143,
                  30,
                  38,
                  117,
                  48,
                  109,
                  231,
                  112,
                  180,
                  210,
                  112,
                  203,
                  201,
                  31
                ])] ==
                null
            ? null
            : txxcVFbARjVt.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                221,
                254,
                52,
                38,
                8,
                99,
                222,
                112,
                69,
                65,
                150,
                213
              ], <int>[
                82,
                185,
                40,
                2,
                198,
                154,
                237,
                137,
                7
              ], <int>[
                240,
                170,
                218,
                24,
                173,
                144,
                54,
                248,
                211,
                214,
                234,
                131,
                67,
                133,
                228,
                191
              ])] as Map<String, dynamic>),
        roomFrame: pSWhHQb9ryW7[_obfStr(<int>[
                  186,
                  126,
                  204,
                  150,
                  0,
                  239,
                  104,
                  148,
                  203,
                  109,
                  131,
                  219
                ], <int>[
                  147,
                  189,
                  75,
                  42,
                  69,
                  51,
                  34,
                  23,
                  240,
                  46
                ], <int>[
                  21,
                  142,
                  161,
                  150,
                  47,
                  188,
                  243,
                  208,
                  21,
                  119,
                  167,
                  101,
                  210,
                  187,
                  81,
                  126
                ])] ==
                null
            ? null
            : txxcVFbARjVt.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                26,
                163,
                21,
                6,
                170,
                54,
                94,
                209,
                98,
                185,
                118,
                122
              ], <int>[
                60,
                81,
                56,
                114,
                215,
                156,
                234,
                49,
                13,
                4
              ], <int>[
                149,
                254,
                255,
                88,
                180,
                234,
                128,
                124,
                74,
                1,
                27,
                164,
                82,
                27,
                29,
                9
              ])] as Map<String, dynamic>),
        soundPattern: pSWhHQb9ryW7[_obfStr(<int>[
                  228,
                  229,
                  11,
                  100,
                  152,
                  246,
                  48,
                  188,
                  154,
                  240,
                  38,
                  228
                ], <int>[
                  173,
                  1,
                  0,
                  205,
                  145,
                  57,
                  102,
                  117,
                  157,
                  125,
                  208,
                  0,
                  219
                ], <int>[
                  17,
                  175,
                  174,
                  171,
                  160,
                  129,
                  133,
                  192,
                  74,
                  32,
                  71,
                  175,
                  202,
                  53,
                  210,
                  37
                ])] ==
                null
            ? null
            : txxcVFbARjVt.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                4,
                10,
                98,
                43,
                52,
                26,
                36,
                176,
                65,
                104,
                202,
                76
              ], <int>[
                217,
                102,
                207,
                199,
                56,
                38,
                131,
                61,
                183,
                113,
                7,
                214,
                211
              ], <int>[
                15,
                203,
                224,
                158,
                21,
                36,
                5,
                221,
                226,
                90,
                58,
                237,
                166,
                110,
                73,
                212
              ])] as Map<String, dynamic>),
        vehicle: pSWhHQb9ryW7[_obfStr(<int>[
                  64,
                  255,
                  136,
                  187,
                  50,
                  150,
                  97,
                  212,
                  141,
                  85,
                  111,
                  108
                ], <int>[
                  9,
                  135,
                  226,
                  169,
                  96,
                  100,
                  255
                ], <int>[
                  190,
                  78,
                  84,
                  166,
                  143,
                  220,
                  208,
                  92,
                  53,
                  218,
                  180,
                  133,
                  108,
                  47,
                  56,
                  227
                ])] ==
                null
            ? null
            : txxcVFbARjVt.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                226,
                106,
                142,
                220,
                159,
                189,
                169,
                30,
                8,
                129,
                88,
                16
              ], <int>[
                116,
                63,
                46,
                143,
                13,
                211,
                209
              ], <int>[
                197,
                173,
                83,
                193,
                253,
                49,
                121,
                79,
                196,
                30,
                69,
                112,
                244,
                102,
                217,
                13
              ])] as Map<String, dynamic>),
        vipBackground: (pSWhHQb9ryW7[_obfStr(<int>[
              218,
              146,
              65,
              211,
              116,
              101,
              83,
              184,
              207,
              208,
              48,
              11
            ], <int>[
              61,
              148,
              13,
              165,
              24,
              91,
              11,
              177,
              68,
              120,
              190,
              238,
              222,
              241
            ], <int>[
              205,
              171,
              188,
              40,
              151,
              218,
              120,
              214,
              88,
              70,
              161,
              28,
              218,
              114,
              114,
              57
            ])] ??
            '') as String,
        vipLevel: pSWhHQb9ryW7[_obfStr(<int>[
              79,
              181,
              119,
              233,
              253,
              99,
              2,
              197,
              157,
              117,
              128,
              139
            ], <int>[
              199,
              117,
              177,
              36,
              155,
              185,
              135,
              128,
              136
            ], <int>[
              38,
              247,
              205,
              211,
              101,
              157,
              52,
              149,
              181,
              47,
              95,
              178,
              162,
              36,
              78,
              203
            ])] as num? ??
            0,
        wealthLevel: pSWhHQb9ryW7[_obfStr(<int>[
                  215,
                  207,
                  77,
                  37,
                  157,
                  226,
                  137,
                  37,
                  58,
                  147,
                  86,
                  191
                ], <int>[
                  25,
                  45,
                  155,
                  167,
                  105,
                  96,
                  216,
                  27,
                  155,
                  157,
                  77,
                  194
                ], <int>[
                  126,
                  218,
                  153,
                  221,
                  201,
                  30,
                  236,
                  31,
                  62,
                  192,
                  192,
                  50,
                  46,
                  82,
                  60,
                  117
                ])] ==
                null
            ? null
            : tMDNgj9Byidb.fromJson(pSWhHQb9ryW7[_obfStr(<int>[
                147,
                105,
                126,
                0,
                43,
                70,
                218,
                241,
                60,
                31,
                156,
                10
              ], <int>[
                247,
                240,
                126,
                233,
                8,
                38,
                146,
                192,
                203,
                127,
                66,
                202
              ], <int>[
                135,
                126,
                156,
                112,
                28,
                235,
                171,
                186,
                247,
                93,
                196,
                161,
                237,
                189,
                234,
                244
              ])] as Map<String, dynamic>),
        titleUser: (pSWhHQb9ryW7[_obfStr(<int>[
                  130,
                  235,
                  234,
                  227,
                  111,
                  155,
                  126,
                  49,
                  177,
                  132,
                  86,
                  45
                ], <int>[
                  76,
                  230,
                  208,
                  192,
                  106,
                  130,
                  99,
                  48,
                  243,
                  100
                ], <int>[
                  209,
                  76,
                  116,
                  130,
                  242,
                  116,
                  160,
                  162,
                  168,
                  216,
                  52,
                  242,
                  2,
                  74,
                  3,
                  105
                ])] as List<dynamic>? ??
                [])
            .map((pkkkb0wJerr) =>
                tCQInlzWxCA.fromJson(pkkkb0wJerr as Map<String, dynamic>))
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
            titleUser.map((p5h5dmcfumsab) => p5h5dmcfumsab.toJson()).toList(),
      };
}

/// 查询相册返回数据
class tLKFF4dRkQS {
  final List<tPKrIhbHSnQk> albums;

  const tLKFF4dRkQS({required this.albums});

  factory tLKFF4dRkQS.fromJson(Map<String, dynamic> pADjDGbEIP7u) =>
      tLKFF4dRkQS(
        albums: (pADjDGbEIP7u[_obfStr(<int>[
                  60,
                  68,
                  124,
                  37,
                  153,
                  183,
                  135,
                  113,
                  79,
                  109,
                  18,
                  173
                ], <int>[
                  116,
                  174,
                  247,
                  154,
                  217,
                  238
                ], <int>[
                  211,
                  102,
                  34,
                  2,
                  157,
                  28,
                  236,
                  245,
                  171,
                  120,
                  0,
                  73,
                  40,
                  23,
                  61,
                  192
                ])] as List<dynamic>? ??
                [])
            .map((pficwLq0pqfb) =>
                tPKrIhbHSnQk.fromJson(pficwLq0pqfb as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'albums': albums.map((ptgmiXbbTniH) => ptgmiXbbTniH.toJson()).toList(),
      };
}

/// 相册
class tPKrIhbHSnQk {
  final String pic;

  /// 0：审核中，1-审核通过，2-审核不通过
  final num state;
  final String key;

  const tPKrIhbHSnQk(
      {required this.pic, required this.state, required this.key});

  factory tPKrIhbHSnQk.fromJson(Map<String, dynamic> plhM6Ybkh6Nz) =>
      tPKrIhbHSnQk(
        pic: (plhM6Ybkh6Nz[_obfStr(<int>[
              101,
              243,
              172,
              139,
              85,
              205,
              13,
              142,
              149,
              239,
              105,
              180
            ], <int>[
              134,
              18,
              153
            ], <int>[
              230,
              116,
              50,
              222,
              219,
              84,
              48,
              118,
              127,
              107,
              71,
              156,
              203,
              1,
              116,
              90
            ])] ??
            '') as String,
        state: plhM6Ybkh6Nz[_obfStr(<int>[
              54,
              132,
              10,
              253,
              200,
              116,
              251,
              56,
              193,
              210,
              249,
              177
            ], <int>[
              108,
              241,
              188,
              166,
              202
            ], <int>[
              66,
              117,
              150,
              198,
              234,
              164,
              45,
              0,
              32,
              10,
              16,
              159,
              100,
              100,
              83,
              240
            ])] as num? ??
            0,
        key: (plhM6Ybkh6Nz[_obfStr(<int>[
              140,
              122,
              52,
              20,
              43,
              251,
              252,
              92,
              71,
              2,
              83,
              70
            ], <int>[
              183,
              165,
              207
            ], <int>[
              248,
              81,
              153,
              206,
              214,
              253,
              41,
              254,
              185,
              40,
              148,
              186,
              243,
              30,
              107,
              150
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
class te0lvocHcWUu {
  final num coinerGold;
  final num gold;
  final num point;
  final num silver;
  final num yellowGold;

  const te0lvocHcWUu({
    required this.coinerGold,
    required this.gold,
    required this.point,
    required this.silver,
    required this.yellowGold,
  });

  factory te0lvocHcWUu.fromJson(Map<String, dynamic> pBzy7wbI4K0B) =>
      te0lvocHcWUu(
        coinerGold: pBzy7wbI4K0B[_obfStr(<int>[
              235,
              239,
              231,
              143,
              4,
              49,
              96,
              111,
              74,
              251,
              101,
              26
            ], <int>[
              147,
              236,
              197,
              70,
              229,
              188,
              98,
              246,
              115,
              227,
              46
            ], <int>[
              242,
              142,
              194,
              179,
              81,
              150,
              57,
              223,
              183,
              142,
              74,
              172,
              86,
              188,
              15,
              202
            ])] as num? ??
            0,
        gold: pBzy7wbI4K0B[_obfStr(<int>[
              110,
              35,
              170,
              91,
              146,
              68,
              11,
              173,
              150,
              38,
              59,
              6
            ], <int>[
              142,
              75,
              121,
              245
            ], <int>[
              248,
              67,
              11,
              40,
              237,
              160,
              225,
              21,
              23,
              103,
              146,
              27,
              214,
              162,
              6,
              97
            ])] as num? ??
            0,
        point: pBzy7wbI4K0B[_obfStr(<int>[
              181,
              217,
              83,
              190,
              141,
              26,
              31,
              239,
              244,
              19,
              105,
              192
            ], <int>[
              168,
              80,
              79,
              107,
              46
            ], <int>[
              173,
              42,
              164,
              128,
              165,
              19,
              145,
              71,
              155,
              170,
              6,
              57,
              35,
              225,
              124,
              80
            ])] as num? ??
            0,
        silver: pBzy7wbI4K0B[_obfStr(<int>[
              199,
              111,
              224,
              40,
              24,
              221,
              41,
              150,
              83,
              152,
              6,
              73
            ], <int>[
              239,
              143,
              166,
              211,
              242,
              220
            ], <int>[
              29,
              117,
              3,
              41,
              220,
              65,
              91,
              36,
              217,
              56,
              229,
              61,
              217,
              244,
              218,
              209
            ])] as num? ??
            0,
        yellowGold: pBzy7wbI4K0B[_obfStr(<int>[
              48,
              47,
              204,
              141,
              123,
              57,
              156,
              75,
              178,
              90,
              127,
              175
            ], <int>[
              141,
              228,
              80,
              43,
              98,
              21,
              80,
              11,
              123,
              43,
              171
            ], <int>[
              19,
              81,
              41,
              111,
              30,
              233,
              198,
              170,
              45,
              179,
              126,
              3,
              185,
              37,
              71,
              229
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
class tmDLvMbXxnbT {
  final num uid;
  final te0lvocHcWUu? coinMap;
  final te0lvocHcWUu? aggCoinMap;
  final num pointUsdMoney;
  final String pointUsdMoneyDesc;

  const tmDLvMbXxnbT({
    required this.uid,
    required this.coinMap,
    required this.aggCoinMap,
    required this.pointUsdMoney,
    required this.pointUsdMoneyDesc,
  });

  factory tmDLvMbXxnbT.fromJson(Map<String, dynamic> pJNwLub1ilgP) =>
      tmDLvMbXxnbT(
        uid: pJNwLub1ilgP[_obfStr(<int>[
              219,
              62,
              107,
              220,
              170,
              89,
              79,
              212,
              1,
              86,
              189,
              47
            ], <int>[
              184,
              56,
              47
            ], <int>[
              191,
              244,
              144,
              193,
              68,
              13,
              96,
              211,
              103,
              189,
              93,
              105,
              59,
              157,
              105,
              152
            ])] as num? ??
            0,
        coinMap: pJNwLub1ilgP[_obfStr(<int>[
                  57,
                  177,
                  194,
                  248,
                  109,
                  183,
                  8,
                  44,
                  152,
                  29,
                  58,
                  149
                ], <int>[
                  168,
                  233,
                  173,
                  142,
                  30,
                  62,
                  74,
                  171
                ], <int>[
                  42,
                  208,
                  237,
                  50,
                  233,
                  11,
                  175,
                  53,
                  232,
                  45,
                  197,
                  76,
                  184,
                  70,
                  92,
                  119
                ])] ==
                null
            ? null
            : te0lvocHcWUu.fromJson(pJNwLub1ilgP[_obfStr(<int>[
                245,
                253,
                39,
                218,
                0,
                91,
                194,
                174,
                140,
                103,
                177,
                14
              ], <int>[
                0,
                231,
                160,
                80,
                73,
                236,
                80,
                51
              ], <int>[
                199,
                79,
                30,
                235,
                178,
                148,
                151,
                186,
                231,
                198,
                72,
                182,
                227,
                131,
                179,
                62
              ])] as Map<String, dynamic>),
        aggCoinMap: pJNwLub1ilgP[_obfStr(<int>[
                  203,
                  84,
                  89,
                  3,
                  231,
                  157,
                  127,
                  235,
                  124,
                  35,
                  188,
                  195
                ], <int>[
                  220,
                  36,
                  255,
                  201,
                  133,
                  45,
                  249,
                  107,
                  124,
                  205,
                  7,
                  224
                ], <int>[
                  146,
                  97,
                  79,
                  58,
                  112,
                  150,
                  219,
                  231,
                  6,
                  56,
                  163,
                  69,
                  131,
                  171,
                  219,
                  40
                ])] ==
                null
            ? null
            : te0lvocHcWUu.fromJson(pJNwLub1ilgP[_obfStr(<int>[
                10,
                12,
                6,
                152,
                202,
                193,
                77,
                247,
                232,
                31,
                30,
                32
              ], <int>[
                197,
                176,
                187,
                41,
                223,
                194,
                120,
                64,
                61,
                37,
                144,
                55
              ], <int>[
                189,
                234,
                124,
                86,
                169,
                172,
                20,
                232,
                184,
                215,
                107,
                109,
                175,
                18,
                134,
                138
              ])] as Map<String, dynamic>),
        pointUsdMoney: pJNwLub1ilgP[_obfStr(<int>[
              115,
              169,
              219,
              19,
              194,
              56,
              122,
              163,
              193,
              228,
              51,
              41
            ], <int>[
              65,
              170,
              28,
              156,
              210,
              202,
              32,
              93,
              75,
              60,
              95,
              4,
              246,
              90,
              10
            ], <int>[
              150,
              76,
              159,
              251,
              126,
              30,
              104,
              152,
              132,
              32,
              96,
              130,
              207,
              57,
              184,
              146
            ])] as num? ??
            0,
        pointUsdMoneyDesc: (pJNwLub1ilgP[_obfStr(<int>[
              101,
              83,
              40,
              139,
              92,
              189,
              196,
              127,
              171,
              125,
              28,
              193
            ], <int>[
              228,
              53,
              141,
              228,
              35,
              79,
              184,
              28,
              59,
              217,
              110,
              73,
              93,
              73,
              116,
              93,
              132,
              193,
              147,
              112
            ], <int>[
              63,
              247,
              180,
              36,
              220,
              152,
              103,
              107,
              28,
              211,
              127,
              158,
              231,
              161,
              109,
              162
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
