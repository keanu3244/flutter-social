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
// 用户相关模型（由 TS 类型转换）

/// 性别（1:女 2:男）
enum eSC7r4KKLsC {
  ev1nYoK7Gsli(1),
  evgx7mncqgVqib(2);

  final int code;
  const eSC7r4KKLsC(this.code);

  static eSC7r4KKLsC fromCode(int pA56zlbkXd4c) =>
      pA56zlbkXd4c == 1 ? eSC7r4KKLsC.ev1nYoK7Gsli : eSC7r4KKLsC.evgx7mncqgVqib;
}

/// 会员靓号信息
class tLoHoVbi14cW {
  final num uid;
  final num premiumNum;
  final String backgroundUrl;
  final num changeColorLevel;
  final num level;
  final num endTime;

  const tLoHoVbi14cW({
    required this.uid,
    required this.premiumNum,
    required this.backgroundUrl,
    required this.changeColorLevel,
    required this.level,
    required this.endTime,
  });

  factory tLoHoVbi14cW.fromJson(Map<String, dynamic> pHg4yShcJ4) =>
      tLoHoVbi14cW(
        uid: pHg4yShcJ4[_obfStr(<int>[
              5,
              135,
              181,
              242,
              16,
              223,
              33,
              245,
              208,
              176,
              100,
              40
            ], <int>[
              0,
              190,
              62
            ], <int>[
              2,
              113,
              191,
              189,
              254,
              112,
              239,
              200,
              209,
              166,
              211,
              139,
              214,
              179,
              13,
              102
            ])] as num? ??
            0,
        premiumNum: pHg4yShcJ4[_obfStr(<int>[
              135,
              168,
              17,
              98,
              48,
              206,
              48,
              135,
              19,
              232,
              7,
              36
            ], <int>[
              192,
              154,
              179,
              167,
              65,
              54,
              4,
              32,
              251,
              219,
              55
            ], <int>[
              234,
              229,
              181,
              245,
              190,
              91,
              97,
              107,
              240,
              246,
              166,
              54,
              7,
              248,
              98,
              133
            ])] as num? ??
            0,
        backgroundUrl: (pHg4yShcJ4[_obfStr(<int>[
              41,
              249,
              174,
              46,
              49,
              56,
              109,
              53,
              152,
              106,
              159,
              65
            ], <int>[
              129,
              221,
              114,
              191,
              222,
              20,
              48,
              45,
              152,
              12,
              106,
              66,
              186,
              113
            ], <int>[
              249,
              239,
              243,
              25,
              201,
              31,
              216,
              16,
              249,
              28,
              138,
              185,
              90,
              232,
              76,
              5
            ])] ??
            '') as String,
        changeColorLevel: pHg4yShcJ4[_obfStr(<int>[
              162,
              180,
              175,
              182,
              228,
              191,
              211,
              27,
              197,
              218,
              65,
              169
            ], <int>[
              0,
              124,
              49,
              209,
              187,
              96,
              94,
              20,
              161,
              172,
              160,
              186,
              255,
              2,
              7,
              20,
              195,
              157
            ], <int>[
              27,
              38,
              241,
              204,
              20,
              69,
              18,
              24,
              42,
              98,
              99,
              127,
              236,
              67,
              210,
              10
            ])] as num? ??
            0,
        level: pHg4yShcJ4[_obfStr(<int>[
              107,
              100,
              176,
              116,
              221,
              9,
              228,
              227,
              122,
              24,
              254,
              138
            ], <int>[
              63,
              242,
              236,
              89,
              128
            ], <int>[
              237,
              255,
              4,
              155,
              53,
              230,
              18,
              107,
              32,
              185,
              103,
              81,
              2,
              170,
              98,
              240
            ])] as num? ??
            0,
        endTime: pHg4yShcJ4[_obfStr(<int>[
              103,
              242,
              144,
              172,
              102,
              198,
              242,
              226,
              110,
              37,
              117,
              53
            ], <int>[
              166,
              164,
              90,
              251,
              44,
              12,
              229,
              179
            ], <int>[
              20,
              107,
              240,
              140,
              88,
              92,
              215,
              242,
              4,
              248,
              45,
              239,
              36,
              25,
              210,
              214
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
class t2rhRn3RITJ {
  final num uid;
  final String nick;
  final String portrait;
  final tLoHoVbi14cW? premiumNumInfo;

  const t2rhRn3RITJ({
    required this.uid,
    required this.nick,
    required this.portrait,
    required this.premiumNumInfo,
  });

  factory t2rhRn3RITJ.fromJson(Map<String, dynamic> pXAUmJoJxMu) => t2rhRn3RITJ(
        uid: pXAUmJoJxMu[_obfStr(<int>[
              107,
              54,
              88,
              247,
              16,
              124,
              140,
              123,
              196,
              233,
              31,
              169
            ], <int>[
              60,
              34,
              111
            ], <int>[
              68,
              116,
              163,
              238,
              159,
              92,
              181,
              132,
              145,
              116,
              245,
              119,
              220,
              56,
              190,
              176
            ])] as num? ??
            0,
        nick: (pXAUmJoJxMu[_obfStr(<int>[
              131,
              239,
              42,
              169,
              197,
              28,
              223,
              108,
              25,
              92,
              106,
              153
            ], <int>[
              90,
              165,
              163,
              42
            ], <int>[
              121,
              32,
              209,
              234,
              163,
              224,
              90,
              91,
              76,
              203,
              66,
              78,
              91,
              110,
              250,
              195
            ])] ??
            '') as String,
        portrait: (pXAUmJoJxMu[_obfStr(<int>[
              102,
              191,
              183,
              46,
              113,
              90,
              117,
              156,
              81,
              10,
              182,
              15
            ], <int>[
              20,
              43,
              93,
              14,
              209,
              236,
              194,
              206
            ], <int>[
              148,
              243,
              116,
              95,
              99,
              97,
              210,
              122,
              68,
              67,
              150,
              66,
              179,
              241,
              118,
              230
            ])] ??
            '') as String,
        premiumNumInfo: pXAUmJoJxMu[_obfStr(<int>[
                  206,
                  56,
                  178,
                  200,
                  9,
                  124,
                  18,
                  28,
                  60,
                  99,
                  8,
                  212
                ], <int>[
                  45,
                  145,
                  36,
                  240,
                  244,
                  152,
                  62,
                  174,
                  29,
                  59,
                  1,
                  170,
                  54,
                  71,
                  2,
                  75
                ], <int>[
                  252,
                  0,
                  176,
                  156,
                  46,
                  94,
                  222,
                  91,
                  67,
                  182,
                  229,
                  123,
                  11,
                  230,
                  129,
                  21
                ])] ==
                null
            ? null
            : tLoHoVbi14cW.fromJson(pXAUmJoJxMu[_obfStr(<int>[
                246,
                40,
                124,
                39,
                39,
                136,
                10,
                159,
                182,
                72,
                102,
                167
              ], <int>[
                45,
                14,
                56,
                28,
                244,
                38,
                71,
                186,
                94,
                75,
                146,
                206,
                202,
                3,
                211,
                227
              ], <int>[
                208,
                198,
                189,
                254,
                134,
                20,
                156,
                34,
                31,
                118,
                182,
                17,
                246,
                244,
                217,
                238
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
class txn0tSmHKMbb {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const txn0tSmHKMbb({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory txn0tSmHKMbb.fromJson(Map<String, dynamic> p0i5YTbq5XCR) =>
      txn0tSmHKMbb(
        floatingScreenBottomPic: (p0i5YTbq5XCR[_obfStr(<int>[
              35,
              248,
              7,
              127,
              220,
              181,
              235,
              131,
              174,
              41,
              49,
              226
            ], <int>[
              243,
              28,
              239,
              211,
              165,
              212,
              134,
              110,
              174,
              101,
              17,
              132,
              85,
              84,
              139,
              250,
              79,
              37,
              1,
              237,
              35,
              155,
              184,
              252,
              80,
              120
            ], <int>[
              43,
              226,
              189,
              103,
              45,
              112,
              233,
              40,
              191,
              35,
              141,
              183,
              250,
              81,
              123,
              69
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p0i5YTbq5XCR[_obfStr(<int>[
              139,
              79,
              166,
              144,
              90,
              141,
              167,
              11,
              78,
              241,
              135,
              50
            ], <int>[
              113,
              144,
              167,
              27,
              72,
              247,
              167,
              118,
              166,
              151,
              121,
              102,
              82,
              57,
              36,
              61,
              50,
              127,
              130,
              88,
              202,
              191,
              253,
              77,
              38,
              48,
              171,
              255,
              251,
              86,
              102
            ], <int>[
              201,
              201,
              185,
              73,
              122,
              178,
              203,
              235,
              238,
              229,
              156,
              114,
              189,
              219,
              128,
              164
            ])] ??
            '') as String,
        floatingScreenNickColor: (p0i5YTbq5XCR[_obfStr(<int>[
              77,
              93,
              25,
              59,
              71,
              139,
              162,
              119,
              133,
              15,
              97,
              19
            ], <int>[
              200,
              190,
              0,
              205,
              125,
              152,
              179,
              239,
              146,
              119,
              191,
              4,
              126,
              95,
              119,
              151,
              49,
              139,
              196,
              224,
              146,
              51,
              237,
              34,
              5,
              19
            ], <int>[
              13,
              185,
              148,
              216,
              116,
              207,
              78,
              128,
              197,
              13,
              45,
              20,
              17,
              10,
              210,
              90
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
class tCclW7bXPXAt {
  final String url;
  final String previewUrl;
  final num effectType;
  final num resImgType;
  final String resName; // TS 中此处为 string
  final String name;
  final num resId;
  final txn0tSmHKMbb? resExtObj;

  const tCclW7bXPXAt({
    required this.url,
    required this.previewUrl,
    required this.effectType,
    required this.resImgType,
    required this.resName,
    required this.name,
    required this.resId,
    required this.resExtObj,
  });

  factory tCclW7bXPXAt.fromJson(Map<String, dynamic> pewPP0IKstu) =>
      tCclW7bXPXAt(
        url: (pewPP0IKstu[_obfStr(<int>[
              150,
              4,
              26,
              72,
              206,
              104,
              123,
              80,
              35,
              146,
              0,
              137
            ], <int>[
              91,
              149,
              225
            ], <int>[
              106,
              111,
              29,
              187,
              45,
              165,
              33,
              235,
              197,
              168,
              30,
              240,
              138,
              27,
              141,
              159
            ])] ??
            '') as String,
        previewUrl: (pewPP0IKstu[_obfStr(<int>[
              51,
              252,
              250,
              34,
              163,
              207,
              146,
              63,
              187,
              123,
              3,
              111
            ], <int>[
              127,
              27,
              197,
              97,
              188,
              15,
              212,
              37,
              182,
              0,
              161
            ], <int>[
              4,
              149,
              21,
              31,
              32,
              174,
              32,
              157,
              76,
              161,
              50,
              19,
              135,
              120,
              177,
              174
            ])] ??
            '') as String,
        effectType: pewPP0IKstu[_obfStr(<int>[
              21,
              135,
              84,
              48,
              208,
              98,
              160,
              216,
              25,
              107,
              80,
              77
            ], <int>[
              224,
              193,
              96,
              187,
              67,
              194,
              132,
              7,
              230,
              253,
              18
            ], <int>[
              56,
              221,
              116,
              215,
              103,
              253,
              205,
              253,
              28,
              104,
              222,
              38,
              32,
              254,
              48,
              135
            ])] as num? ??
            0,
        resImgType: pewPP0IKstu[_obfStr(<int>[
              214,
              195,
              155,
              241,
              177,
              21,
              211,
              2,
              35,
              233,
              112,
              33
            ], <int>[
              160,
              20,
              85,
              145,
              83,
              27,
              215,
              91,
              198,
              107,
              38,
              110
            ], <int>[
              90,
              41,
              253,
              204,
              77,
              49,
              234,
              123,
              219,
              74,
              230,
              55,
              60,
              209,
              28,
              27
            ])] as num? ??
            0,
        resName: (pewPP0IKstu[_obfStr(<int>[
              55,
              34,
              188,
              213,
              13,
              10,
              39,
              4,
              25,
              7,
              42,
              252
            ], <int>[
              152,
              22,
              177,
              175,
              43,
              223,
              92,
              74
            ], <int>[
              65,
              4,
              239,
              131,
              63,
              144,
              100,
              22,
              20,
              199,
              100,
              161,
              31,
              191,
              33,
              251
            ])] ??
            '') as String,
        name: (pewPP0IKstu[_obfStr(<int>[
              214,
              2,
              148,
              47,
              85,
              231,
              190,
              73,
              178,
              156,
              111,
              118
            ], <int>[
              104,
              48,
              219,
              34
            ], <int>[
              43,
              201,
              92,
              54,
              17,
              217,
              20,
              218,
              226,
              128,
              143,
              160,
              5,
              210,
              232,
              125
            ])] ??
            '') as String,
        resId: pewPP0IKstu[_obfStr(<int>[
              241,
              255,
              38,
              56,
              244,
              187,
              91,
              11,
              42,
              238,
              7,
              157
            ], <int>[
              200,
              114,
              239,
              100,
              81,
              198
            ], <int>[
              245,
              11,
              22,
              136,
              106,
              131,
              29,
              128,
              174,
              82,
              226,
              27,
              175,
              62,
              95,
              82
            ])] as num? ??
            0,
        resExtObj: pewPP0IKstu[_obfStr(<int>[
                  75,
                  85,
                  171,
                  177,
                  108,
                  177,
                  64,
                  98,
                  121,
                  255,
                  147,
                  252
                ], <int>[
                  38,
                  197,
                  200,
                  63,
                  4,
                  144,
                  202,
                  147,
                  20,
                  245,
                  159
                ], <int>[
                  147,
                  238,
                  165,
                  213,
                  159,
                  7,
                  163,
                  157,
                  187,
                  91,
                  211,
                  162,
                  128,
                  253,
                  255,
                  159
                ])] ==
                null
            ? null
            : txn0tSmHKMbb.fromJson(pewPP0IKstu[_obfStr(<int>[
                182,
                90,
                87,
                182,
                238,
                240,
                187,
                245,
                130,
                230,
                122,
                12
              ], <int>[
                196,
                196,
                242,
                203,
                167,
                212,
                65,
                163,
                224,
                160,
                11
              ], <int>[
                146,
                70,
                234,
                11,
                28,
                93,
                64,
                173,
                160,
                253,
                187,
                77,
                121,
                161,
                60,
                32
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
class tfHFcgbUEkQm {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const tfHFcgbUEkQm({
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

  factory tfHFcgbUEkQm.fromJson(Map<String, dynamic> pmvPjeYgFeW) =>
      tfHFcgbUEkQm(
        uid: pmvPjeYgFeW[_obfStr(<int>[
              148,
              158,
              112,
              172,
              22,
              183,
              12,
              59,
              68,
              100,
              109,
              213
            ], <int>[
              126,
              19,
              86
            ], <int>[
              42,
              148,
              29,
              135,
              208,
              92,
              5,
              58,
              8,
              227,
              97,
              126,
              51,
              112,
              38,
              27
            ])] as num? ??
            0,
        levelLabel: (pmvPjeYgFeW[_obfStr(<int>[
              251,
              212,
              116,
              150,
              212,
              222,
              184,
              196,
              255,
              178,
              171,
              128
            ], <int>[
              77,
              184,
              172,
              41,
              158,
              98,
              206,
              6,
              8,
              19,
              183
            ], <int>[
              117,
              119,
              102,
              157,
              126,
              101,
              4,
              122,
              17,
              206,
              168,
              135,
              199,
              5,
              112,
              212
            ])] ??
            '') as String,
        levelIcon: (pmvPjeYgFeW[_obfStr(<int>[
              231,
              26,
              118,
              214,
              101,
              89,
              205,
              230,
              5,
              94,
              190,
              81
            ], <int>[
              66,
              58,
              135,
              193,
              57,
              102,
              7,
              207,
              246,
              0
            ], <int>[
              187,
              166,
              43,
              221,
              58,
              194,
              79,
              202,
              69,
              152,
              253,
              12,
              203,
              235,
              19,
              174
            ])] ??
            '') as String,
        levelBackground: (pmvPjeYgFeW[_obfStr(<int>[
              40,
              83,
              106,
              15,
              233,
              12,
              248,
              196,
              0,
              103,
              202,
              5
            ], <int>[
              91,
              28,
              71,
              85,
              172,
              172,
              73,
              213,
              45,
              44,
              195,
              118,
              140,
              93,
              126,
              48
            ], <int>[
              208,
              206,
              139,
              243,
              75,
              96,
              153,
              97,
              123,
              227,
              204,
              249,
              137,
              149,
              88,
              97
            ])] ??
            '') as String,
        currentValue: pmvPjeYgFeW[_obfStr(<int>[
              104,
              98,
              10,
              193,
              212,
              181,
              183,
              17,
              214,
              183,
              20,
              123
            ], <int>[
              20,
              7,
              55,
              212,
              83,
              95,
              109,
              197,
              206,
              56,
              21,
              166,
              51
            ], <int>[
              19,
              185,
              77,
              249,
              60,
              242,
              234,
              22,
              87,
              0,
              23,
              55,
              210,
              23,
              182,
              156
            ])] as num? ??
            0,
        level: pmvPjeYgFeW[_obfStr(<int>[
              76,
              179,
              130,
              173,
              59,
              111,
              233,
              6,
              212,
              211,
              76,
              252
            ], <int>[
              147,
              53,
              112,
              127,
              121
            ], <int>[
              171,
              186,
              92,
              229,
              152,
              149,
              219,
              225,
              212,
              3,
              101,
              70,
              105,
              245,
              64,
              245
            ])] as num? ??
            0,
        currentLevelMin: pmvPjeYgFeW[_obfStr(<int>[
              250,
              101,
              237,
              47,
              61,
              12,
              165,
              234,
              237,
              46,
              120,
              219
            ], <int>[
              5,
              9,
              164,
              216,
              138,
              159,
              215,
              254,
              130,
              50,
              3,
              44,
              250,
              188,
              27,
              216,
              61
            ], <int>[
              119,
              37,
              45,
              186,
              124,
              224,
              50,
              100,
              93,
              57,
              65,
              171,
              255,
              74,
              109,
              140
            ])] as num? ??
            0,
        currentLevelMax: pmvPjeYgFeW[_obfStr(<int>[
              72,
              79,
              150,
              163,
              61,
              46,
              160,
              132,
              241,
              223,
              59,
              205
            ], <int>[
              111,
              118,
              25,
              228,
              220,
              210,
              173,
              102,
              249,
              55,
              128,
              93,
              168,
              234,
              8,
              225,
              238
            ], <int>[
              107,
              57,
              93,
              150,
              13,
              49,
              7,
              125,
              234,
              205,
              165,
              243,
              29,
              67,
              113,
              121
            ])] as num? ??
            0,
        distanceNext: pmvPjeYgFeW[_obfStr(<int>[
              222,
              218,
              110,
              248,
              198,
              179,
              144,
              221,
              147,
              91,
              90,
              193
            ], <int>[
              200,
              184,
              16,
              144,
              114,
              11,
              182,
              18,
              151,
              206,
              159,
              38,
              163
            ], <int>[
              81,
              71,
              6,
              107,
              86,
              114,
              144,
              65,
              167,
              136,
              122,
              169,
              130,
              229,
              230,
              155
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
class tWcjhyLhv6t {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const tWcjhyLhv6t({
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

  factory tWcjhyLhv6t.fromJson(Map<String, dynamic> pW96Ji4qfdm) => tWcjhyLhv6t(
        uid: pW96Ji4qfdm[_obfStr(<int>[
              202,
              95,
              137,
              246,
              108,
              41,
              52,
              190,
              57,
              76,
              255,
              217
            ], <int>[
              66,
              83,
              239
            ], <int>[
              100,
              62,
              135,
              39,
              202,
              201,
              136,
              251,
              140,
              240,
              107,
              143,
              53,
              81,
              12,
              99
            ])] as num? ??
            0,
        levelLabel: (pW96Ji4qfdm[_obfStr(<int>[
              135,
              103,
              210,
              215,
              21,
              66,
              159,
              33,
              115,
              40,
              159,
              174
            ], <int>[
              107,
              242,
              251,
              2,
              99,
              3,
              228,
              186,
              242,
              16,
              212
            ], <int>[
              162,
              43,
              224,
              7,
              14,
              249,
              217,
              229,
              216,
              136,
              14,
              109,
              212,
              188,
              87,
              44
            ])] ??
            '') as String,
        levelIcon: (pW96Ji4qfdm[_obfStr(<int>[
              45,
              40,
              229,
              156,
              178,
              191,
              59,
              199,
              46,
              132,
              49,
              237
            ], <int>[
              168,
              214,
              92,
              153,
              218,
              51,
              150,
              100,
              168,
              146
            ], <int>[
              203,
              178,
              128,
              254,
              181,
              157,
              255,
              130,
              69,
              201,
              95,
              80,
              0,
              187,
              254,
              238
            ])] ??
            '') as String,
        levelBackground: (pW96Ji4qfdm[_obfStr(<int>[
              242,
              193,
              133,
              200,
              192,
              184,
              211,
              178,
              7,
              90,
              3,
              248
            ], <int>[
              21,
              73,
              164,
              109,
              10,
              139,
              219,
              86,
              61,
              192,
              156,
              152,
              4,
              142,
              4,
              138
            ], <int>[
              0,
              224,
              132,
              215,
              138,
              225,
              53,
              3,
              181,
              104,
              1,
              88,
              243,
              211,
              242,
              41
            ])] ??
            '') as String,
        currentValue: pW96Ji4qfdm[_obfStr(<int>[
              160,
              203,
              43,
              164,
              66,
              185,
              100,
              29,
              185,
              101,
              241,
              234
            ], <int>[
              147,
              162,
              75,
              58,
              6,
              133,
              211,
              1,
              63,
              158,
              148,
              170,
              236
            ], <int>[
              168,
              7,
              52,
              138,
              72,
              7,
              16,
              222,
              170,
              63,
              235,
              60,
              49,
              174,
              191,
              82
            ])] as num? ??
            0,
        level: pW96Ji4qfdm[_obfStr(<int>[
              20,
              17,
              43,
              243,
              151,
              84,
              4,
              109,
              57,
              12,
              93,
              108
            ], <int>[
              105,
              125,
              131,
              51,
              8
            ], <int>[
              9,
              224,
              4,
              234,
              30,
              69,
              2,
              17,
              255,
              32,
              70,
              74,
              4,
              30,
              229,
              172
            ])] as num? ??
            0,
        currentLevelMin: pW96Ji4qfdm[_obfStr(<int>[
              176,
              84,
              160,
              213,
              207,
              40,
              22,
              248,
              46,
              146,
              135,
              107
            ], <int>[
              9,
              157,
              172,
              143,
              11,
              225,
              189,
              205,
              104,
              7,
              137,
              216,
              104,
              17,
              149,
              121,
              210
            ], <int>[
              219,
              130,
              228,
              24,
              63,
              158,
              68,
              15,
              236,
              227,
              226,
              25,
              236,
              87,
              231,
              217
            ])] as num? ??
            0,
        currentLevelMax: pW96Ji4qfdm[_obfStr(<int>[
              244,
              244,
              40,
              133,
              45,
              194,
              139,
              25,
              251,
              222,
              242,
              119
            ], <int>[
              254,
              8,
              173,
              210,
              89,
              149,
              114,
              35,
              139,
              117,
              36,
              55,
              43,
              169,
              27,
              52,
              85
            ], <int>[
              204,
              1,
              217,
              150,
              60,
              253,
              127,
              201,
              174,
              24,
              245,
              162,
              100,
              91,
              19,
              59
            ])] as num? ??
            0,
        distanceNext: pW96Ji4qfdm[_obfStr(<int>[
              96,
              23,
              171,
              93,
              90,
              236,
              58,
              168,
              231,
              27,
              63,
              136
            ], <int>[
              198,
              203,
              255,
              68,
              251,
              72,
              216,
              65,
              233,
              0,
              93,
              48,
              15
            ], <int>[
              1,
              84,
              207,
              113,
              41,
              63,
              184,
              248,
              128,
              214,
              118,
              168,
              55,
              127,
              19,
              194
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
class tKefOGbSX23A {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  const tKefOGbSX23A({
    required this.ar,
    required this.en,
    required this.zh,
    required this.zhTw,
  });

  factory tKefOGbSX23A.fromJson(Map<String, dynamic> p6HlMzbuRzpab) =>
      tKefOGbSX23A(
        ar: (p6HlMzbuRzpab[_obfStr(<int>[
              124,
              99,
              57,
              189,
              44,
              179,
              138,
              94,
              56,
              221,
              132,
              120
            ], <int>[
              13,
              151
            ], <int>[
              7,
              8,
              246,
              171,
              246,
              70,
              238,
              226,
              92,
              10,
              35,
              41,
              67,
              0,
              74,
              142
            ])] ??
            '') as String,
        en: (p6HlMzbuRzpab[_obfStr(<int>[
              243,
              211,
              251,
              106,
              138,
              200,
              138,
              224,
              73,
              52,
              60,
              119
            ], <int>[
              185,
              0
            ], <int>[
              88,
              89,
              11,
              118,
              83,
              234,
              95,
              35,
              194,
              215,
              5,
              51,
              34,
              87,
              100,
              124
            ])] ??
            '') as String,
        zh: (p6HlMzbuRzpab[_obfStr(<int>[
              102,
              180,
              58,
              94,
              246,
              255,
              201,
              28,
              199,
              231,
              80,
              108
            ], <int>[
              72,
              161
            ], <int>[
              24,
              130,
              60,
              220,
              189,
              180,
              134,
              124,
              235,
              133,
              27,
              137,
              150,
              221,
              45,
              133
            ])] ??
            '') as String,
        zhTw: (p6HlMzbuRzpab[_obfStr(<int>[
              91,
              169,
              193,
              203,
              162,
              92,
              177,
              144,
              127,
              236,
              251,
              39
            ], <int>[
              45,
              62,
              95,
              65,
              106
            ], <int>[
              92,
              154,
              247,
              99,
              80,
              145,
              54,
              132,
              100,
              180,
              223,
              134,
              42,
              32,
              126,
              158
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
class tyzDNjsMADB {
  final num effectType;
  final String name;
  final String previewUrl;
  final txntzpb5HVM? resExtObj;
  final num resId;
  final num resImgType;

  /// 标签名称（多语言）
  final tKefOGbSX23A? resName;
  final String url;

  const tyzDNjsMADB({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tyzDNjsMADB.fromJson(Map<String, dynamic> paVFAgcuHH7M) =>
      tyzDNjsMADB(
        effectType: paVFAgcuHH7M[_obfStr(<int>[
              226,
              195,
              33,
              80,
              153,
              15,
              223,
              122,
              44,
              223,
              234,
              229
            ], <int>[
              96,
              63,
              98,
              201,
              255,
              46,
              67,
              27,
              124,
              101,
              252
            ], <int>[
              156,
              202,
              5,
              122,
              74,
              153,
              26,
              180,
              43,
              51,
              152,
              127,
              9,
              192,
              48,
              89
            ])] as num? ??
            0,
        name: (paVFAgcuHH7M[_obfStr(<int>[
              115,
              218,
              13,
              110,
              70,
              118,
              247,
              157,
              89,
              163,
              225,
              215
            ], <int>[
              80,
              79,
              100,
              125
            ], <int>[
              254,
              169,
              80,
              163,
              163,
              172,
              77,
              46,
              65,
              1,
              136,
              104,
              0,
              243,
              54,
              216
            ])] ??
            '') as String,
        previewUrl: (paVFAgcuHH7M[_obfStr(<int>[
              204,
              181,
              158,
              181,
              224,
              246,
              204,
              238,
              125,
              86,
              87,
              27
            ], <int>[
              214,
              111,
              179,
              238,
              211,
              47,
              17,
              38,
              178,
              55,
              90
            ], <int>[
              238,
              76,
              200,
              130,
              62,
              87,
              247,
              58,
              88,
              1,
              245,
              90,
              102,
              240,
              198,
              130
            ])] ??
            '') as String,
        resExtObj: paVFAgcuHH7M[_obfStr(<int>[
                  112,
                  14,
                  202,
                  218,
                  220,
                  11,
                  37,
                  137,
                  216,
                  84,
                  125,
                  249
                ], <int>[
                  23,
                  190,
                  53,
                  196,
                  168,
                  165,
                  134,
                  71,
                  135,
                  28,
                  251
                ], <int>[
                  47,
                  183,
                  163,
                  190,
                  86,
                  188,
                  214,
                  205,
                  195,
                  199,
                  56,
                  229,
                  232,
                  82,
                  138,
                  227
                ])] ==
                null
            ? null
            : txntzpb5HVM.fromJson(paVFAgcuHH7M[_obfStr(<int>[
                101,
                2,
                50,
                94,
                251,
                17,
                206,
                92,
                106,
                235,
                211,
                65
              ], <int>[
                181,
                54,
                138,
                121,
                244,
                76,
                190,
                135,
                224,
                103,
                12
              ], <int>[
                117,
                76,
                67,
                200,
                176,
                213,
                214,
                225,
                123,
                95,
                196,
                204,
                191,
                255,
                171,
                37
              ])] as Map<String, dynamic>),
        resId: paVFAgcuHH7M[_obfStr(<int>[
              76,
              162,
              19,
              196,
              131,
              83,
              196,
              12,
              193,
              155,
              211,
              4
            ], <int>[
              28,
              91,
              182,
              176,
              202,
              83
            ], <int>[
              24,
              53,
              213,
              251,
              132,
              119,
              68,
              209,
              208,
              90,
              212,
              32,
              7,
              103,
              29,
              103
            ])] as num? ??
            0,
        resImgType: paVFAgcuHH7M[_obfStr(<int>[
              156,
              5,
              25,
              20,
              42,
              140,
              55,
              30,
              96,
              89,
              102,
              6
            ], <int>[
              247,
              230,
              106,
              22,
              132,
              1,
              84,
              80,
              83,
              160,
              6,
              87
            ], <int>[
              80,
              203,
              72,
              202,
              246,
              182,
              136,
              178,
              166,
              133,
              235,
              106,
              253,
              190,
              192,
              212
            ])] as num? ??
            0,
        resName: paVFAgcuHH7M[_obfStr(<int>[
                  154,
                  167,
                  216,
                  10,
                  98,
                  204,
                  19,
                  138,
                  70,
                  150,
                  255,
                  112
                ], <int>[
                  148,
                  96,
                  200,
                  144,
                  196,
                  106,
                  43,
                  17
                ], <int>[
                  28,
                  109,
                  121,
                  180,
                  196,
                  235,
                  163,
                  91,
                  28,
                  183,
                  222,
                  124,
                  189,
                  238,
                  88,
                  244
                ])] ==
                null
            ? null
            : tKefOGbSX23A.fromJson(paVFAgcuHH7M[_obfStr(<int>[
                158,
                196,
                63,
                102,
                51,
                191,
                144,
                27,
                197,
                133,
                86,
                141
              ], <int>[
                143,
                67,
                10,
                225,
                101,
                157,
                213,
                127
              ], <int>[
                120,
                36,
                89,
                81,
                185,
                59,
                131,
                191,
                6,
                10,
                100,
                101,
                192,
                37,
                240,
                50
              ])] as Map<String, dynamic>),
        url: (paVFAgcuHH7M[_obfStr(<int>[
              62,
              211,
              92,
              194,
              226,
              245,
              73,
              150,
              232,
              9,
              3,
              120
            ], <int>[
              37,
              129,
              181
            ], <int>[
              216,
              111,
              1,
              232,
              191,
              6,
              136,
              197,
              21,
              3,
              201,
              148,
              127,
              73,
              27,
              43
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

class txntzpb5HVM {
  final num commentMax;
  final num commentMin;
  final num commentNum;
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const txntzpb5HVM({
    required this.commentMax,
    required this.commentMin,
    required this.commentNum,
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory txntzpb5HVM.fromJson(Map<String, dynamic> p5Peb59VBbr) => txntzpb5HVM(
        commentMax: p5Peb59VBbr[_obfStr(<int>[
              150,
              150,
              252,
              214,
              253,
              113,
              62,
              24,
              75,
              7,
              75,
              247
            ], <int>[
              165,
              153,
              3,
              103,
              253,
              191,
              181,
              196,
              44,
              200,
              108
            ], <int>[
              193,
              199,
              136,
              154,
              79,
              170,
              32,
              185,
              186,
              50,
              234,
              159,
              70,
              215,
              5,
              200
            ])] as num? ??
            0,
        commentMin: p5Peb59VBbr[_obfStr(<int>[
              94,
              90,
              229,
              229,
              155,
              113,
              192,
              199,
              4,
              93,
              148,
              249
            ], <int>[
              175,
              194,
              115,
              85,
              215,
              234,
              123,
              74,
              69,
              151,
              15
            ], <int>[
              149,
              232,
              144,
              97,
              146,
              209,
              56,
              174,
              52,
              42,
              176,
              132,
              0,
              24,
              147,
              173
            ])] as num? ??
            0,
        commentNum: p5Peb59VBbr[_obfStr(<int>[
              231,
              176,
              220,
              173,
              33,
              37,
              244,
              47,
              8,
              58,
              176,
              132
            ], <int>[
              90,
              95,
              81,
              254,
              20,
              128,
              221,
              7,
              184,
              198,
              247
            ], <int>[
              6,
              4,
              5,
              100,
              225,
              234,
              162,
              205,
              106,
              88,
              222,
              4,
              2,
              179,
              88,
              3
            ])] as num? ??
            0,
        floatingScreenBottomPic: (p5Peb59VBbr[_obfStr(<int>[
              190,
              226,
              168,
              248,
              146,
              93,
              208,
              132,
              229,
              14,
              206,
              0
            ], <int>[
              224,
              91,
              202,
              149,
              1,
              182,
              187,
              29,
              110,
              168,
              119,
              43,
              140,
              184,
              173,
              49,
              240,
              51,
              184,
              71,
              228,
              88,
              150,
              250,
              104,
              126
            ], <int>[
              134,
              75,
              243,
              78,
              244,
              105,
              209,
              54,
              86,
              171,
              19,
              81,
              160,
              22,
              245,
              218
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p5Peb59VBbr[_obfStr(<int>[
              23,
              151,
              119,
              236,
              134,
              47,
              139,
              177,
              188,
              154,
              124,
              197
            ], <int>[
              0,
              117,
              103,
              236,
              202,
              23,
              218,
              79,
              115,
              57,
              50,
              59,
              145,
              110,
              167,
              37,
              125,
              85,
              155,
              168,
              215,
              165,
              107,
              17,
              19,
              165,
              208,
              18,
              254,
              64,
              100
            ], <int>[
              32,
              251,
              149,
              79,
              198,
              71,
              190,
              168,
              72,
              22,
              49,
              142,
              239,
              156,
              139,
              90
            ])] ??
            '') as String,
        floatingScreenNickColor: (p5Peb59VBbr[_obfStr(<int>[
              241,
              202,
              120,
              75,
              57,
              93,
              175,
              178,
              64,
              201,
              167,
              30
            ], <int>[
              197,
              43,
              162,
              193,
              130,
              114,
              83,
              44,
              90,
              56,
              127,
              170,
              65,
              15,
              229,
              217,
              107,
              157,
              183,
              71,
              2,
              248,
              143,
              162,
              48,
              223
            ], <int>[
              199,
              12,
              185,
              14,
              221,
              35,
              50,
              151,
              54,
              23,
              122,
              155,
              43,
              137,
              175,
              160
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
class tWIu9pcGQhyz {
  // 基础字段（继承自搜索返回）
  final num uid;
  final String nick;
  final String portrait;
  final tLoHoVbi14cW? premiumNumInfo;

  // 详细资料
  final num age;
  final num beatTime;
  final tCclW7bXPXAt? backgroundWall;
  final String birth;
  final tfHFcgbUEkQm? charmLevel;
  final List<String> colorNickRgbList;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final eSC7r4KKLsC? gender; // 1:女 2:男
  final num goodId;
  final tCclW7bXPXAt? headFrame;
  final bool isOfficial;
  final bool isSocialAnchor;
  final bool isSuperAdmin;
  final num level;
  final num onlineTs;
  final tCclW7bXPXAt? roomCard;
  final tCclW7bXPXAt? roomFrame;
  final tCclW7bXPXAt? soundPattern;
  final tCclW7bXPXAt? vehicle;
  final String vipBackground;
  final num vipLevel;
  final tWcjhyLhv6t? wealthLevel;
  final List<tyzDNjsMADB> titleUser;

  const tWIu9pcGQhyz({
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

  factory tWIu9pcGQhyz.fromJson(Map<String, dynamic> pYmWJEbE9n82) =>
      tWIu9pcGQhyz(
        // 基础字段
        uid: pYmWJEbE9n82[_obfStr(<int>[
              91,
              242,
              92,
              46,
              99,
              230,
              60,
              133,
              4,
              18,
              206,
              104
            ], <int>[
              200,
              76,
              201
            ], <int>[
              226,
              17,
              167,
              156,
              205,
              183,
              39,
              176,
              217,
              224,
              101,
              254,
              10,
              6,
              143,
              240
            ])] as num? ??
            0,
        nick: (pYmWJEbE9n82[_obfStr(<int>[
              175,
              30,
              4,
              75,
              144,
              55,
              98,
              109,
              62,
              64,
              179,
              247
            ], <int>[
              229,
              125,
              252,
              48
            ], <int>[
              39,
              65,
              186,
              110,
              210,
              40,
              56,
              71,
              185,
              178,
              133,
              32,
              10,
              16,
              206,
              186
            ])] ??
            '') as String,
        portrait: (pYmWJEbE9n82[_obfStr(<int>[
              171,
              168,
              207,
              61,
              151,
              241,
              179,
              38,
              219,
              113,
              26,
              160
            ], <int>[
              138,
              17,
              163,
              101,
              64,
              191,
              215,
              140
            ], <int>[
              246,
              33,
              57,
              192,
              136,
              7,
              67,
              150,
              125,
              108,
              0,
              94,
              196,
              56,
              227,
              70
            ])] ??
            '') as String,
        premiumNumInfo: pYmWJEbE9n82[_obfStr(<int>[
                  89,
                  39,
                  69,
                  153,
                  204,
                  65,
                  32,
                  165,
                  55,
                  22,
                  235,
                  79
                ], <int>[
                  135,
                  180,
                  201,
                  201,
                  205,
                  57,
                  176,
                  15,
                  43,
                  181,
                  161,
                  68,
                  152,
                  139,
                  59,
                  186
                ], <int>[
                  177,
                  44,
                  116,
                  168,
                  51,
                  20,
                  35,
                  154,
                  203,
                  117,
                  90,
                  84,
                  163,
                  212,
                  222,
                  146
                ])] ==
                null
            ? null
            : tLoHoVbi14cW.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                0,
                12,
                7,
                122,
                171,
                33,
                90,
                116,
                65,
                234,
                23,
                216
              ], <int>[
                155,
                9,
                84,
                96,
                42,
                226,
                63,
                36,
                116,
                191,
                117,
                134,
                226,
                177,
                183,
                168
              ], <int>[
                129,
                73,
                48,
                155,
                135,
                121,
                59,
                190,
                129,
                133,
                96,
                96,
                137,
                83,
                107,
                196
              ])] as Map<String, dynamic>),
        // 详细资料
        age: pYmWJEbE9n82[_obfStr(<int>[
              100,
              127,
              69,
              92,
              239,
              81,
              11,
              239,
              178,
              153,
              255,
              2
            ], <int>[
              128,
              218,
              164
            ], <int>[
              75,
              212,
              232,
              122,
              172,
              180,
              174,
              134,
              225,
              25,
              109,
              184,
              18,
              222,
              94,
              14
            ])] as num? ??
            0,
        beatTime: pYmWJEbE9n82[_obfStr(<int>[
              236,
              138,
              227,
              245,
              67,
              145,
              153,
              113,
              123,
              122,
              136,
              163
            ], <int>[
              60,
              84,
              68,
              133,
              139,
              157,
              60,
              83,
              108
            ], <int>[
              103,
              235,
              72,
              154,
              76,
              53,
              18,
              169,
              119,
              229,
              86,
              77,
              199,
              16,
              139,
              190
            ])] as num? ??
            0,
        backgroundWall: pYmWJEbE9n82[_obfStr(<int>[
                  228,
                  231,
                  176,
                  166,
                  6,
                  126,
                  172,
                  134,
                  171,
                  213,
                  50,
                  98
                ], <int>[
                  231,
                  179,
                  80,
                  239,
                  171,
                  219,
                  169,
                  157,
                  65,
                  5,
                  7,
                  55,
                  8,
                  255,
                  28
                ], <int>[
                  163,
                  240,
                  236,
                  183,
                  148,
                  192,
                  157,
                  150,
                  4,
                  180,
                  59,
                  238,
                  52,
                  66,
                  174,
                  74
                ])] ==
                null
            ? null
            : tCclW7bXPXAt.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                112,
                37,
                219,
                90,
                225,
                241,
                189,
                105,
                117,
                176,
                54,
                137
              ], <int>[
                187,
                169,
                74,
                163,
                156,
                231,
                51,
                168,
                12,
                143,
                15,
                9,
                245,
                44,
                123
              ], <int>[
                69,
                12,
                8,
                163,
                55,
                208,
                106,
                148,
                53,
                203,
                223,
                126,
                216,
                33,
                206,
                234
              ])] as Map<String, dynamic>),
        birth: (pYmWJEbE9n82[_obfStr(<int>[
              179,
              201,
              241,
              143,
              97,
              170,
              7,
              55,
              106,
              110,
              247,
              168
            ], <int>[
              8,
              78,
              71,
              178,
              152
            ], <int>[
              97,
              176,
              78,
              135,
              253,
              244,
              161,
              217,
              60,
              249,
              142,
              115,
              55,
              140,
              0,
              96
            ])] ??
            '') as String,
        charmLevel: pYmWJEbE9n82[_obfStr(<int>[
                  31,
                  19,
                  26,
                  236,
                  193,
                  10,
                  119,
                  211,
                  194,
                  150,
                  73,
                  194
                ], <int>[
                  24,
                  5,
                  21,
                  203,
                  35,
                  25,
                  131,
                  114,
                  45,
                  116,
                  100
                ], <int>[
                  13,
                  103,
                  52,
                  18,
                  143,
                  135,
                  88,
                  15,
                  196,
                  107,
                  189,
                  196,
                  93,
                  41,
                  165,
                  46
                ])] ==
                null
            ? null
            : tfHFcgbUEkQm.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                148,
                173,
                19,
                232,
                30,
                120,
                235,
                212,
                57,
                162,
                106,
                140
              ], <int>[
                6,
                158,
                27,
                10,
                63,
                88,
                159,
                47,
                108,
                115,
                234
              ], <int>[
                51,
                84,
                224,
                30,
                115,
                240,
                79,
                87,
                31,
                116,
                239,
                103,
                32,
                37,
                231,
                5
              ])] as Map<String, dynamic>),
        colorNickRgbList: (pYmWJEbE9n82[_obfStr(<int>[
                  207,
                  253,
                  152,
                  215,
                  194,
                  226,
                  220,
                  96,
                  197,
                  250,
                  147,
                  191
                ], <int>[
                  199,
                  236,
                  242,
                  204,
                  141,
                  196,
                  82,
                  201,
                  196,
                  200,
                  167,
                  95,
                  152,
                  206,
                  218,
                  11,
                  107,
                  252,
                  235
                ], <int>[
                  189,
                  216,
                  64,
                  194,
                  2,
                  159,
                  4,
                  232,
                  217,
                  110,
                  57,
                  59,
                  50,
                  246,
                  199,
                  189
                ])] as List<dynamic>? ??
                [])
            .map((p5Fbly0sk43) => (p5Fbly0sk43 ?? '').toString())
            .toList(),
        countryCode: (pYmWJEbE9n82[_obfStr(<int>[
              215,
              13,
              243,
              93,
              37,
              34,
              185,
              203,
              118,
              213,
              225,
              194
            ], <int>[
              250,
              57,
              227,
              126,
              5,
              103,
              235,
              238,
              218,
              161,
              91,
              210
            ], <int>[
              1,
              140,
              102,
              199,
              197,
              121,
              13,
              101,
              188,
              176,
              175,
              59,
              74,
              184,
              245,
              144
            ])] ??
            '') as String,
        countryFlag: (pYmWJEbE9n82[_obfStr(<int>[
              129,
              160,
              98,
              90,
              59,
              147,
              4,
              47,
              163,
              115,
              2,
              196
            ], <int>[
              192,
              162,
              60,
              163,
              246,
              172,
              160,
              213,
              21,
              104,
              91,
              183
            ], <int>[
              188,
              78,
              48,
              2,
              195,
              224,
              139,
              69,
              152,
              150,
              214,
              246,
              29,
              168,
              31,
              208
            ])] ??
            '') as String,
        countryName: (pYmWJEbE9n82[_obfStr(<int>[
              1,
              186,
              174,
              2,
              32,
              213,
              44,
              227,
              159,
              189,
              126,
              82
            ], <int>[
              185,
              156,
              152,
              7,
              203,
              43,
              17,
              234,
              172,
              134,
              142,
              160
            ], <int>[
              163,
              219,
              208,
              52,
              16,
              184,
              52,
              249,
              185,
              8,
              227,
              81,
              158,
              193,
              142,
              3
            ])] ??
            '') as String,
        cv: (pYmWJEbE9n82[_obfStr(<int>[
              11,
              146,
              6,
              62,
              210,
              145,
              109,
              154,
              226,
              152,
              178,
              29
            ], <int>[
              104,
              241
            ], <int>[
              112,
              68,
              193,
              197,
              238,
              102,
              215,
              66,
              88,
              32,
              186,
              238,
              61,
              51,
              240,
              11
            ])] ??
            '') as String,
        description: (pYmWJEbE9n82[_obfStr(<int>[
              61,
              110,
              204,
              195,
              217,
              36,
              214,
              199,
              43,
              164,
              254,
              53
            ], <int>[
              3,
              120,
              112,
              45,
              180,
              61,
              25,
              250,
              9,
              149,
              175
            ], <int>[
              104,
              254,
              78,
              127,
              2,
              185,
              65,
              47,
              136,
              18,
              112,
              211,
              89,
              82,
              194,
              198
            ])] ??
            '') as String,
        gender: (pYmWJEbE9n82[_obfStr(<int>[
                  125,
                  33,
                  151,
                  240,
                  128,
                  88,
                  44,
                  3,
                  182,
                  55,
                  60,
                  238
                ], <int>[
                  85,
                  26,
                  111,
                  83,
                  30,
                  65
                ], <int>[
                  162,
                  151,
                  209,
                  42,
                  143,
                  84,
                  11,
                  42,
                  53,
                  38,
                  253,
                  125,
                  221,
                  155,
                  23,
                  243
                ])] ==
                null)
            ? null
            : eSC7r4KKLsC.fromCode((pYmWJEbE9n82[_obfStr(<int>[
                237,
                72,
                211,
                222,
                151,
                144,
                226,
                100,
                103,
                116,
                36,
                139
              ], <int>[
                59,
                95,
                117,
                105,
                191,
                55
              ], <int>[
                137,
                49,
                150,
                92,
                2,
                251,
                99,
                130,
                34,
                29,
                158,
                227,
                216,
                131,
                77,
                166
              ])] as num)
                .toInt()),
        goodId: pYmWJEbE9n82[_obfStr(<int>[
              143,
              175,
              146,
              154,
              0,
              42,
              11,
              120,
              108,
              72,
              192,
              129
            ], <int>[
              103,
              48,
              234,
              187,
              115,
              135,
              177
            ], <int>[
              81,
              14,
              195,
              164,
              131,
              22,
              27,
              124,
              124,
              235,
              32,
              1,
              52,
              87,
              170,
              135
            ])] as num? ??
            0,
        headFrame: pYmWJEbE9n82[_obfStr(<int>[
                  25,
                  1,
                  153,
                  77,
                  119,
                  95,
                  120,
                  212,
                  24,
                  18,
                  112,
                  5
                ], <int>[
                  130,
                  215,
                  140,
                  171,
                  38,
                  59,
                  86,
                  23,
                  150,
                  250
                ], <int>[
                  80,
                  199,
                  48,
                  139,
                  154,
                  175,
                  177,
                  25,
                  125,
                  170,
                  146,
                  7,
                  64,
                  72,
                  94,
                  3
                ])] ==
                null
            ? null
            : tCclW7bXPXAt.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                138,
                136,
                249,
                112,
                146,
                69,
                188,
                145,
                211,
                161,
                128,
                206
              ], <int>[
                84,
                175,
                228,
                224,
                212,
                56,
                59,
                93,
                150,
                205
              ], <int>[
                0,
                33,
                244,
                120,
                253,
                85,
                169,
                144,
                30,
                31,
                124,
                222,
                249,
                210,
                85,
                131
              ])] as Map<String, dynamic>),
        isOfficial: (pYmWJEbE9n82[_obfStr(<int>[
              156,
              141,
              122,
              236,
              26,
              232,
              146,
              234,
              229,
              13,
              215,
              251
            ], <int>[
              166,
              226,
              127,
              52,
              199,
              65,
              224,
              66,
              144,
              155,
              116
            ], <int>[
              248,
              12,
              143,
              235,
              253,
              177,
              119,
              166,
              177,
              42,
              119,
              212,
              235,
              224,
              72,
              1
            ])] ??
            false) as bool,
        isSocialAnchor: (pYmWJEbE9n82[_obfStr(<int>[
              172,
              224,
              211,
              171,
              146,
              15,
              170,
              189,
              172,
              182,
              202,
              177
            ], <int>[
              98,
              230,
              192,
              245,
              174,
              40,
              237,
              212,
              108,
              38,
              174,
              225,
              104,
              57,
              35,
              72
            ], <int>[
              200,
              124,
              43,
              170,
              222,
              250,
              231,
              200,
              48,
              55,
              243,
              228,
              48,
              142,
              140,
              219
            ])] ??
            false) as bool,
        isSuperAdmin: (pYmWJEbE9n82[_obfStr(<int>[
              151,
              86,
              180,
              32,
              72,
              142,
              143,
              201,
              86,
              237,
              159,
              164
            ], <int>[
              248,
              254,
              120,
              111,
              53,
              234,
              115,
              88,
              104,
              196,
              88,
              138,
              204,
              132
            ], <int>[
              184,
              46,
              169,
              194,
              161,
              209,
              176,
              178,
              91,
              27,
              197,
              59,
              135,
              0,
              248,
              158
            ])] ??
            false) as bool,
        level: pYmWJEbE9n82[_obfStr(<int>[
              60,
              97,
              115,
              86,
              73,
              53,
              185,
              101,
              219,
              221,
              11,
              190
            ], <int>[
              10,
              86,
              9,
              239,
              118
            ], <int>[
              126,
              39,
              234,
              138,
              111,
              202,
              205,
              185,
              133,
              254,
              90,
              91,
              93,
              142,
              249,
              103
            ])] as num? ??
            0,
        onlineTs: pYmWJEbE9n82[_obfStr(<int>[
              228,
              158,
              2,
              101,
              148,
              124,
              166,
              41,
              107,
              68,
              16,
              76
            ], <int>[
              122,
              207,
              67,
              52,
              74,
              215,
              101,
              36,
              90
            ], <int>[
              154,
              159,
              140,
              206,
              44,
              49,
              137,
              94,
              188,
              138,
              124,
              250,
              52,
              233,
              133,
              78
            ])] as num? ??
            0,
        roomCard: pYmWJEbE9n82[_obfStr(<int>[
                  40,
                  103,
                  51,
                  138,
                  43,
                  56,
                  202,
                  202,
                  224,
                  71,
                  189,
                  89
                ], <int>[
                  29,
                  146,
                  106,
                  47,
                  177,
                  12,
                  136,
                  65,
                  172
                ], <int>[
                  123,
                  66,
                  96,
                  244,
                  244,
                  143,
                  172,
                  227,
                  131,
                  73,
                  26,
                  56,
                  114,
                  37,
                  232,
                  96
                ])] ==
                null
            ? null
            : tCclW7bXPXAt.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                33,
                0,
                47,
                31,
                79,
                62,
                30,
                230,
                17,
                89,
                23,
                208
              ], <int>[
                25,
                208,
                5,
                55,
                148,
                66,
                77,
                171,
                152
              ], <int>[
                222,
                170,
                83,
                32,
                211,
                89,
                27,
                197,
                187,
                72,
                206,
                110,
                67,
                226,
                70,
                169
              ])] as Map<String, dynamic>),
        roomFrame: pYmWJEbE9n82[_obfStr(<int>[
                  51,
                  246,
                  235,
                  125,
                  54,
                  240,
                  109,
                  132,
                  65,
                  0,
                  247,
                  138
                ], <int>[
                  158,
                  46,
                  86,
                  87,
                  12,
                  32,
                  156,
                  156,
                  87,
                  235
                ], <int>[
                  250,
                  232,
                  56,
                  186,
                  113,
                  165,
                  106,
                  148,
                  114,
                  84,
                  157,
                  225,
                  141,
                  236,
                  95,
                  172
                ])] ==
                null
            ? null
            : tCclW7bXPXAt.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                127,
                87,
                232,
                213,
                68,
                203,
                56,
                223,
                47,
                45,
                78,
                190
              ], <int>[
                219,
                242,
                45,
                200,
                188,
                80,
                156,
                68,
                239,
                182
              ], <int>[
                51,
                94,
                135,
                141,
                192,
                203,
                219,
                238,
                132,
                36,
                233,
                135,
                121,
                244,
                42,
                58
              ])] as Map<String, dynamic>),
        soundPattern: pYmWJEbE9n82[_obfStr(<int>[
                  223,
                  124,
                  143,
                  254,
                  76,
                  52,
                  28,
                  164,
                  246,
                  41,
                  13,
                  59
                ], <int>[
                  97,
                  139,
                  117,
                  0,
                  99,
                  31,
                  12,
                  117,
                  78,
                  241,
                  224,
                  77,
                  223
                ], <int>[
                  94,
                  10,
                  35,
                  88,
                  30,
                  227,
                  13,
                  168,
                  199,
                  84,
                  43,
                  120,
                  120,
                  190,
                  12,
                  189
                ])] ==
                null
            ? null
            : tCclW7bXPXAt.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                138,
                193,
                118,
                239,
                231,
                202,
                227,
                20,
                142,
                37,
                8,
                161
              ], <int>[
                58,
                37,
                161,
                25,
                195,
                150,
                65,
                222,
                203,
                191,
                114,
                111,
                241
              ], <int>[
                151,
                23,
                244,
                114,
                137,
                42,
                118,
                142,
                149,
                179,
                182,
                196,
                24,
                182,
                157,
                41
              ])] as Map<String, dynamic>),
        vehicle: pYmWJEbE9n82[_obfStr(<int>[
                  220,
                  164,
                  193,
                  51,
                  56,
                  41,
                  153,
                  204,
                  208,
                  48,
                  80,
                  132
                ], <int>[
                  201,
                  106,
                  104,
                  221,
                  73,
                  106,
                  162
                ], <int>[
                  140,
                  180,
                  3,
                  20,
                  170,
                  127,
                  159,
                  64,
                  6,
                  214,
                  142,
                  47,
                  11,
                  218,
                  147,
                  205
                ])] ==
                null
            ? null
            : tCclW7bXPXAt.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                47,
                227,
                224,
                241,
                5,
                153,
                118,
                215,
                57,
                92,
                110,
                176
              ], <int>[
                232,
                99,
                212,
                225,
                162,
                0,
                202
              ], <int>[
                201,
                166,
                76,
                33,
                211,
                175,
                156,
                83,
                238,
                40,
                119,
                16,
                11,
                68,
                16,
                233
              ])] as Map<String, dynamic>),
        vipBackground: (pYmWJEbE9n82[_obfStr(<int>[
              225,
              0,
              139,
              2,
              200,
              70,
              38,
              106,
              33,
              16,
              0,
              253
            ], <int>[
              63,
              209,
              78,
              254,
              202,
              158,
              146,
              4,
              237,
              228,
              241,
              156,
              51,
              51
            ], <int>[
              114,
              107,
              76,
              16,
              91,
              26,
              197,
              252,
              32,
              67,
              155,
              145,
              248,
              42,
              110,
              89
            ])] ??
            '') as String,
        vipLevel: pYmWJEbE9n82[_obfStr(<int>[
              146,
              174,
              6,
              201,
              20,
              253,
              171,
              57,
              122,
              62,
              149,
              147
            ], <int>[
              103,
              6,
              29,
              76,
              161,
              205,
              245,
              112,
              139
            ], <int>[
              192,
              240,
              252,
              226,
              37,
              12,
              218,
              206,
              189,
              254,
              0,
              145,
              97,
              7,
              253,
              143
            ])] as num? ??
            0,
        wealthLevel: pYmWJEbE9n82[_obfStr(<int>[
                  5,
                  118,
                  163,
                  39,
                  4,
                  250,
                  184,
                  209,
                  231,
                  240,
                  16,
                  61
                ], <int>[
                  178,
                  150,
                  161,
                  210,
                  239,
                  169,
                  139,
                  76,
                  37,
                  140,
                  38,
                  85
                ], <int>[
                  7,
                  111,
                  78,
                  88,
                  216,
                  187,
                  222,
                  80,
                  88,
                  222,
                  95,
                  220,
                  252,
                  124,
                  12,
                  71
                ])] ==
                null
            ? null
            : tWcjhyLhv6t.fromJson(pYmWJEbE9n82[_obfStr(<int>[
                245,
                246,
                135,
                244,
                91,
                157,
                32,
                224,
                18,
                44,
                180,
                188
              ], <int>[
                120,
                29,
                200,
                57,
                118,
                168,
                176,
                90,
                34,
                38,
                141,
                75
              ], <int>[
                26,
                11,
                249,
                158,
                43,
                138,
                0,
                219,
                217,
                72,
                183,
                216,
                199,
                119,
                135,
                254
              ])] as Map<String, dynamic>),
        titleUser: (pYmWJEbE9n82[_obfStr(<int>[
                  250,
                  69,
                  26,
                  29,
                  121,
                  228,
                  174,
                  7,
                  0,
                  192,
                  148,
                  29
                ], <int>[
                  221,
                  250,
                  29,
                  1,
                  159,
                  32,
                  57,
                  60,
                  3,
                  38
                ], <int>[
                  84,
                  133,
                  120,
                  213,
                  213,
                  116,
                  3,
                  34,
                  47,
                  245,
                  62,
                  72,
                  22,
                  75,
                  173,
                  230
                ])] as List<dynamic>? ??
                [])
            .map((pNeIesI9JShb) =>
                tyzDNjsMADB.fromJson(pNeIesI9JShb as Map<String, dynamic>))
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
            titleUser.map((p4ZOilbaH2OJ) => p4ZOilbaH2OJ.toJson()).toList(),
      };
}

/// 查询相册返回数据
class tRdQoab4UYjw {
  final List<tcsGubZBsmV> albums;

  const tRdQoab4UYjw({required this.albums});

  factory tRdQoab4UYjw.fromJson(Map<String, dynamic> pKVoIacosNwz) =>
      tRdQoab4UYjw(
        albums: (pKVoIacosNwz[_obfStr(<int>[
                  71,
                  190,
                  0,
                  58,
                  145,
                  1,
                  133,
                  12,
                  74,
                  172,
                  230,
                  128
                ], <int>[
                  188,
                  53,
                  88,
                  120,
                  248,
                  218
                ], <int>[
                  22,
                  203,
                  182,
                  244,
                  137,
                  22,
                  97,
                  91,
                  199,
                  108,
                  57,
                  149,
                  216,
                  120,
                  36,
                  43
                ])] as List<dynamic>? ??
                [])
            .map((pgUm3Yuz9Gfb) =>
                tcsGubZBsmV.fromJson(pgUm3Yuz9Gfb as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'albums': albums.map((pyxCfLbqWN7R) => pyxCfLbqWN7R.toJson()).toList(),
      };
}

/// 相册
class tcsGubZBsmV {
  final String pic;

  /// 0：审核中，1-审核通过，2-审核不通过
  final num state;
  final String key;

  const tcsGubZBsmV(
      {required this.pic, required this.state, required this.key});

  factory tcsGubZBsmV.fromJson(Map<String, dynamic> pjQ8dlbPbR4f) =>
      tcsGubZBsmV(
        pic: (pjQ8dlbPbR4f[_obfStr(<int>[
              97,
              76,
              67,
              183,
              36,
              226,
              43,
              128,
              181,
              175,
              54,
              74
            ], <int>[
              15,
              32,
              95
            ], <int>[
              175,
              161,
              158,
              160,
              220,
              243,
              193,
              36,
              170,
              186,
              186,
              174,
              149,
              234,
              177,
              7
            ])] ??
            '') as String,
        state: pjQ8dlbPbR4f[_obfStr(<int>[
              11,
              217,
              240,
              63,
              200,
              0,
              190,
              229,
              90,
              17,
              252,
              187
            ], <int>[
              88,
              246,
              72,
              45,
              171
            ], <int>[
              144,
              249,
              144,
              236,
              251,
              13,
              177,
              216,
              216,
              45,
              149,
              192,
              143,
              105,
              189,
              137
            ])] as num? ??
            0,
        key: (pjQ8dlbPbR4f[_obfStr(<int>[
              95,
              103,
              253,
              78,
              49,
              116,
              249,
              11,
              132,
              6,
              126,
              85
            ], <int>[
              189,
              35,
              41
            ], <int>[
              229,
              39,
              196,
              42,
              118,
              81,
              169,
              177,
              247,
              199,
              108,
              63,
              18,
              27,
              66,
              209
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
class tNlLulcv7Y5r {
  final num coinerGold;
  final num gold;
  final num point;
  final num silver;
  final num yellowGold;

  const tNlLulcv7Y5r({
    required this.coinerGold,
    required this.gold,
    required this.point,
    required this.silver,
    required this.yellowGold,
  });

  factory tNlLulcv7Y5r.fromJson(Map<String, dynamic> pBq8QqbodFYI) =>
      tNlLulcv7Y5r(
        coinerGold: pBq8QqbodFYI[_obfStr(<int>[
              155,
              190,
              131,
              232,
              7,
              226,
              21,
              66,
              176,
              178,
              85,
              223
            ], <int>[
              30,
              14,
              71,
              9,
              48,
              166,
              95,
              25,
              173,
              18,
              98
            ], <int>[
              52,
              213,
              131,
              134,
              121,
              197,
              84,
              226,
              115,
              59,
              172,
              22,
              134,
              239,
              168,
              209
            ])] as num? ??
            0,
        gold: pBq8QqbodFYI[_obfStr(<int>[
              220,
              110,
              192,
              242,
              159,
              175,
              95,
              236,
              145,
              199,
              225,
              139
            ], <int>[
              252,
              29,
              105,
              252
            ], <int>[
              127,
              148,
              112,
              42,
              101,
              112,
              103,
              200,
              106,
              119,
              188,
              182,
              158,
              38,
              239,
              84
            ])] as num? ??
            0,
        point: pBq8QqbodFYI[_obfStr(<int>[
              237,
              225,
              181,
              105,
              125,
              203,
              12,
              228,
              69,
              248,
              199,
              206
            ], <int>[
              78,
              80,
              97,
              233,
              88
            ], <int>[
              208,
              84,
              21,
              187,
              228,
              99,
              181,
              180,
              57,
              166,
              131,
              128,
              72,
              44,
              109,
              80
            ])] as num? ??
            0,
        silver: pBq8QqbodFYI[_obfStr(<int>[
              99,
              69,
              155,
              114,
              141,
              189,
              61,
              78,
              216,
              15,
              253,
              32
            ], <int>[
              151,
              37,
              28,
              34,
              212,
              121
            ], <int>[
              195,
              77,
              220,
              48,
              243,
              143,
              205,
              14,
              137,
              69,
              69,
              217,
              86,
              140,
              211,
              229
            ])] as num? ??
            0,
        yellowGold: pBq8QqbodFYI[_obfStr(<int>[
              183,
              3,
              13,
              248,
              194,
              123,
              146,
              25,
              207,
              113,
              79,
              217
            ], <int>[
              79,
              43,
              220,
              208,
              18,
              185,
              232,
              5,
              184,
              99,
              249
            ], <int>[
              130,
              174,
              239,
              142,
              67,
              241,
              112,
              61,
              181,
              203,
              247,
              208,
              94,
              72,
              81,
              164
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
class tPy49tbxwdZab {
  final num uid;
  final tNlLulcv7Y5r? coinMap;
  final tNlLulcv7Y5r? aggCoinMap;
  final num pointUsdMoney;
  final String pointUsdMoneyDesc;

  const tPy49tbxwdZab({
    required this.uid,
    required this.coinMap,
    required this.aggCoinMap,
    required this.pointUsdMoney,
    required this.pointUsdMoneyDesc,
  });

  factory tPy49tbxwdZab.fromJson(Map<String, dynamic> p1TfXzbtrPme) =>
      tPy49tbxwdZab(
        uid: p1TfXzbtrPme[_obfStr(<int>[
              59,
              158,
              223,
              56,
              57,
              57,
              70,
              169,
              221,
              127,
              148,
              76
            ], <int>[
              81,
              132,
              60
            ], <int>[
              125,
              249,
              144,
              206,
              132,
              152,
              92,
              171,
              211,
              138,
              247,
              200,
              174,
              163,
              92,
              169
            ])] as num? ??
            0,
        coinMap: p1TfXzbtrPme[_obfStr(<int>[
                  207,
                  42,
                  43,
                  164,
                  81,
                  152,
                  71,
                  14,
                  87,
                  238,
                  133,
                  198
                ], <int>[
                  35,
                  33,
                  227,
                  96,
                  231,
                  218,
                  163,
                  4
                ], <int>[
                  37,
                  160,
                  76,
                  18,
                  68,
                  5,
                  159,
                  68,
                  74,
                  138,
                  244,
                  109,
                  206,
                  40,
                  34,
                  237
                ])] ==
                null
            ? null
            : tNlLulcv7Y5r.fromJson(p1TfXzbtrPme[_obfStr(<int>[
                119,
                44,
                185,
                192,
                53,
                99,
                220,
                141,
                54,
                16,
                165,
                47
              ], <int>[
                255,
                18,
                142,
                205,
                1,
                252,
                230,
                110
              ], <int>[
                240,
                72,
                40,
                237,
                63,
                43,
                136,
                248,
                40,
                63,
                111,
                105,
                97,
                193,
                69,
                241
              ])] as Map<String, dynamic>),
        aggCoinMap: p1TfXzbtrPme[_obfStr(<int>[
                  115,
                  154,
                  93,
                  157,
                  34,
                  66,
                  105,
                  191,
                  255,
                  150,
                  254,
                  96
                ], <int>[
                  97,
                  184,
                  126,
                  119,
                  225,
                  121,
                  136,
                  11,
                  224,
                  205,
                  85,
                  87
                ], <int>[
                  38,
                  212,
                  197,
                  72,
                  177,
                  0,
                  141,
                  230,
                  100,
                  1,
                  166,
                  195,
                  236,
                  53,
                  15,
                  33
                ])] ==
                null
            ? null
            : tNlLulcv7Y5r.fromJson(p1TfXzbtrPme[_obfStr(<int>[
                242,
                163,
                78,
                20,
                99,
                144,
                2,
                197,
                124,
                20,
                35,
                109
              ], <int>[
                3,
                206,
                201,
                180,
                243,
                28,
                140,
                76,
                53,
                238,
                171,
                88
              ], <int>[
                142,
                120,
                227,
                107,
                246,
                188,
                220,
                215,
                253,
                88,
                66,
                75,
                255,
                84,
                185,
                9
              ])] as Map<String, dynamic>),
        pointUsdMoney: p1TfXzbtrPme[_obfStr(<int>[
              209,
              173,
              46,
              101,
              66,
              76,
              50,
              212,
              60,
              60,
              81,
              39
            ], <int>[
              232,
              216,
              129,
              191,
              245,
              244,
              178,
              104,
              231,
              161,
              58,
              129,
              61,
              33,
              28
            ], <int>[
              161,
              198,
              121,
              9,
              69,
              1,
              139,
              38,
              217,
              252,
              104,
              151,
              123,
              222,
              218,
              59
            ])] as num? ??
            0,
        pointUsdMoneyDesc: (p1TfXzbtrPme[_obfStr(<int>[
              89,
              96,
              70,
              152,
              97,
              239,
              51,
              75,
              106,
              2,
              149,
              233
            ], <int>[
              69,
              33,
              219,
              222,
              33,
              253,
              221,
              44,
              71,
              112,
              180,
              137,
              22,
              109,
              241,
              185,
              58,
              201,
              104,
              131
            ], <int>[
              16,
              135,
              172,
              171,
              231,
              165,
              107,
              107,
              215,
              40,
              222,
              132,
              0,
              26,
              135,
              55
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
