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
// 用户相关模型（由 TS 类型转换）

/// 性别（1:女 2:男）
enum egBeXGIyE5eb {
  ev2HgHglyAN8(1),
  ev7kBPkcodb1G(2);

  final int code;
  const egBeXGIyE5eb(this.code);

  static egBeXGIyE5eb fromCode(int pxK0CsbiZuPd) => pxK0CsbiZuPd == 1
      ? egBeXGIyE5eb.ev2HgHglyAN8
      : egBeXGIyE5eb.ev7kBPkcodb1G;
}

/// 会员靓号信息
class tA61bfcu9T94 {
  final num uid;
  final num premiumNum;
  final String backgroundUrl;
  final num changeColorLevel;
  final num level;
  final num endTime;

  const tA61bfcu9T94({
    required this.uid,
    required this.premiumNum,
    required this.backgroundUrl,
    required this.changeColorLevel,
    required this.level,
    required this.endTime,
  });

  factory tA61bfcu9T94.fromJson(Map<String, dynamic> pcigJz318HW) =>
      tA61bfcu9T94(
        uid: pcigJz318HW[_obfStr(<int>[
              48,
              251,
              132,
              248,
              191,
              207,
              182,
              242,
              151,
              169,
              94,
              80
            ], <int>[
              152,
              18,
              57
            ], <int>[
              142,
              98,
              156,
              74,
              46,
              194,
              172,
              152,
              221,
              150,
              78,
              218,
              166,
              5,
              43,
              249
            ])] as num? ??
            0,
        premiumNum: pcigJz318HW[_obfStr(<int>[
              214,
              52,
              129,
              124,
              111,
              140,
              135,
              230,
              252,
              105,
              198,
              151
            ], <int>[
              52,
              221,
              10,
              240,
              242,
              141,
              143,
              193,
              199,
              126,
              240
            ], <int>[
              242,
              119,
              139,
              6,
              37,
              245,
              80,
              169,
              13,
              157,
              178,
              21,
              241,
              175,
              185,
              196
            ])] as num? ??
            0,
        backgroundUrl: (pcigJz318HW[_obfStr(<int>[
              163,
              181,
              51,
              69,
              248,
              39,
              15,
              186,
              128,
              98,
              124,
              75
            ], <int>[
              183,
              206,
              16,
              104,
              6,
              100,
              38,
              129,
              136,
              123,
              209,
              214,
              23,
              171
            ], <int>[
              154,
              231,
              50,
              191,
              74,
              116,
              172,
              199,
              214,
              173,
              199,
              54,
              130,
              224,
              209,
              168
            ])] ??
            '') as String,
        changeColorLevel: pcigJz318HW[_obfStr(<int>[
              57,
              163,
              11,
              175,
              102,
              215,
              135,
              228,
              200,
              231,
              153,
              152
            ], <int>[
              133,
              171,
              95,
              102,
              140,
              153,
              230,
              186,
              219,
              218,
              117,
              125,
              237,
              137,
              68,
              214,
              53,
              178
            ], <int>[
              69,
              104,
              45,
              98,
              18,
              134,
              247,
              103,
              18,
              194,
              192,
              152,
              84,
              200,
              221,
              160
            ])] as num? ??
            0,
        level: pcigJz318HW[_obfStr(<int>[
              54,
              81,
              147,
              168,
              24,
              209,
              97,
              136,
              19,
              146,
              145,
              56
            ], <int>[
              169,
              191,
              59,
              11,
              202
            ], <int>[
              109,
              40,
              114,
              115,
              70,
              183,
              6,
              16,
              80,
              229,
              59,
              188,
              83,
              242,
              195,
              105
            ])] as num? ??
            0,
        endTime: pcigJz318HW[_obfStr(<int>[
              84,
              217,
              213,
              244,
              183,
              200,
              106,
              231,
              50,
              230,
              123,
              192
            ], <int>[
              146,
              160,
              209,
              104,
              175,
              202,
              120,
              35
            ], <int>[
              65,
              103,
              203,
              229,
              117,
              190,
              111,
              45,
              142,
              154,
              14,
              193,
              57,
              252,
              101,
              129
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
class thaj65EybMc {
  final num uid;
  final String nick;
  final String portrait;
  final tA61bfcu9T94? premiumNumInfo;

  const thaj65EybMc({
    required this.uid,
    required this.nick,
    required this.portrait,
    required this.premiumNumInfo,
  });

  factory thaj65EybMc.fromJson(Map<String, dynamic> pPBTygbNJLXab) =>
      thaj65EybMc(
        uid: pPBTygbNJLXab[_obfStr(<int>[
              162,
              196,
              146,
              81,
              174,
              206,
              83,
              99,
              8,
              2,
              219,
              2
            ], <int>[
              203,
              93,
              165
            ], <int>[
              227,
              197,
              8,
              227,
              45,
              162,
              52,
              150,
              79,
              227,
              37,
              178,
              61,
              131,
              224,
              110
            ])] as num? ??
            0,
        nick: (pPBTygbNJLXab[_obfStr(<int>[
              44,
              3,
              169,
              10,
              18,
              184,
              155,
              159,
              14,
              160,
              218,
              130
            ], <int>[
              152,
              180,
              175,
              244
            ], <int>[
              63,
              44,
              166,
              198,
              85,
              232,
              118,
              21,
              2,
              69,
              90,
              255,
              78,
              85,
              166,
              193
            ])] ??
            '') as String,
        portrait: (pPBTygbNJLXab[_obfStr(<int>[
              14,
              23,
              50,
              166,
              208,
              85,
              151,
              172,
              83,
              11,
              110,
              80
            ], <int>[
              69,
              98,
              239,
              193,
              246,
              129,
              185,
              177
            ], <int>[
              117,
              147,
              209,
              66,
              192,
              11,
              170,
              38,
              219,
              255,
              145,
              57,
              174,
              204,
              192,
              75
            ])] ??
            '') as String,
        premiumNumInfo: pPBTygbNJLXab[_obfStr(<int>[
                  241,
                  242,
                  191,
                  59,
                  101,
                  113,
                  77,
                  142,
                  7,
                  43,
                  43,
                  231
                ], <int>[
                  80,
                  146,
                  183,
                  85,
                  214,
                  123,
                  94,
                  52,
                  215,
                  168,
                  41,
                  209,
                  208,
                  118,
                  242,
                  234
                ], <int>[
                  29,
                  205,
                  41,
                  171,
                  77,
                  194,
                  230,
                  157,
                  242,
                  88,
                  85,
                  206,
                  81,
                  255,
                  32,
                  163
                ])] ==
                null
            ? null
            : tA61bfcu9T94.fromJson(pPBTygbNJLXab[_obfStr(<int>[
                19,
                185,
                144,
                200,
                189,
                102,
                169,
                164,
                219,
                172,
                166,
                130
              ], <int>[
                11,
                126,
                147,
                75,
                32,
                237,
                224,
                89,
                26,
                20,
                5,
                186,
                140,
                55,
                122,
                11
              ], <int>[
                194,
                163,
                80,
                71,
                211,
                74,
                167,
                128,
                226,
                101,
                82,
                126,
                123,
                26,
                78,
                190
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
class tZkUExVhknjb {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const tZkUExVhknjb({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tZkUExVhknjb.fromJson(Map<String, dynamic> pPgH7nbJ2Gnbb) =>
      tZkUExVhknjb(
        floatingScreenBottomPic: (pPgH7nbJ2Gnbb[_obfStr(<int>[
              251,
              6,
              98,
              111,
              104,
              70,
              245,
              121,
              86,
              136,
              126,
              221
            ], <int>[
              137,
              118,
              105,
              180,
              179,
              2,
              230,
              76,
              11,
              190,
              123,
              35,
              4,
              171,
              131,
              96,
              148,
              74,
              15,
              159,
              187,
              232,
              63,
              30,
              238,
              177
            ], <int>[
              176,
              94,
              83,
              218,
              160,
              140,
              86,
              76,
              77,
              19,
              185,
              48,
              79,
              236,
              62,
              169
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pPgH7nbJ2Gnbb[_obfStr(<int>[
              97,
              63,
              36,
              45,
              132,
              93,
              48,
              221,
              29,
              93,
              164,
              24
            ], <int>[
              253,
              145,
              43,
              249,
              130,
              63,
              173,
              121,
              222,
              181,
              237,
              90,
              185,
              142,
              24,
              77,
              98,
              172,
              89,
              251,
              132,
              134,
              22,
              161,
              8,
              192,
              163,
              83,
              24,
              172,
              85
            ], <int>[
              167,
              176,
              237,
              170,
              35,
              194,
              190,
              188,
              97,
              230,
              114,
              180,
              147,
              216,
              139,
              78
            ])] ??
            '') as String,
        floatingScreenNickColor: (pPgH7nbJ2Gnbb[_obfStr(<int>[
              166,
              202,
              147,
              29,
              96,
              17,
              89,
              85,
              201,
              255,
              248,
              88
            ], <int>[
              35,
              118,
              109,
              154,
              51,
              180,
              145,
              183,
              243,
              76,
              153,
              248,
              63,
              116,
              94,
              22,
              6,
              253,
              127,
              189,
              164,
              164,
              36,
              98,
              28,
              214
            ], <int>[
              167,
              114,
              152,
              154,
              78,
              129,
              144,
              83,
              72,
              70,
              182,
              159,
              136,
              103,
              51,
              62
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
class tpd96RbQ1kUb {
  final String url;
  final String previewUrl;
  final num effectType;
  final num resImgType;
  final String resName; // TS 中此处为 string
  final String name;
  final num resId;
  final tZkUExVhknjb? resExtObj;

  const tpd96RbQ1kUb({
    required this.url,
    required this.previewUrl,
    required this.effectType,
    required this.resImgType,
    required this.resName,
    required this.name,
    required this.resId,
    required this.resExtObj,
  });

  factory tpd96RbQ1kUb.fromJson(Map<String, dynamic> paUwasIhdEab) =>
      tpd96RbQ1kUb(
        url: (paUwasIhdEab[_obfStr(<int>[
              166,
              46,
              89,
              100,
              12,
              193,
              23,
              160,
              60,
              200,
              172,
              202
            ], <int>[
              44,
              82,
              35
            ], <int>[
              143,
              214,
              117,
              75,
              209,
              203,
              153,
              193,
              88,
              129,
              130,
              112,
              186,
              129,
              25,
              165
            ])] ??
            '') as String,
        previewUrl: (paUwasIhdEab[_obfStr(<int>[
              152,
              245,
              51,
              225,
              123,
              217,
              72,
              75,
              157,
              165,
              136,
              54
            ], <int>[
              150,
              244,
              19,
              57,
              182,
              0,
              216,
              97,
              67,
              173,
              88
            ], <int>[
              255,
              99,
              39,
              8,
              232,
              111,
              79,
              226,
              152,
              26,
              75,
              113,
              180,
              22,
              159,
              19
            ])] ??
            '') as String,
        effectType: paUwasIhdEab[_obfStr(<int>[
              99,
              133,
              253,
              126,
              74,
              134,
              150,
              29,
              248,
              255,
              21,
              15
            ], <int>[
              152,
              83,
              116,
              8,
              221,
              2,
              230,
              165,
              144,
              101,
              143
            ], <int>[
              213,
              201,
              246,
              97,
              239,
              173,
              231,
              127,
              167,
              187,
              187,
              118,
              170,
              65,
              26,
              9
            ])] as num? ??
            0,
        resImgType: paUwasIhdEab[_obfStr(<int>[
              190,
              25,
              108,
              137,
              73,
              101,
              133,
              209,
              120,
              71,
              129,
              243
            ], <int>[
              87,
              119,
              238,
              109,
              146,
              85,
              180,
              162,
              112,
              249,
              93,
              237
            ], <int>[
              177,
              172,
              40,
              65,
              53,
              145,
              124,
              86,
              80,
              65,
              130,
              179,
              231,
              46,
              214,
              203
            ])] as num? ??
            0,
        resName: (paUwasIhdEab[_obfStr(<int>[
              69,
              93,
              190,
              175,
              136,
              16,
              46,
              134,
              98,
              220,
              222,
              90
            ], <int>[
              57,
              119,
              99,
              54,
              242,
              6,
              99,
              81
            ], <int>[
              169,
              87,
              71,
              179,
              191,
              3,
              106,
              85,
              35,
              40,
              77,
              177,
              197,
              141,
              46,
              146
            ])] ??
            '') as String,
        name: (paUwasIhdEab[_obfStr(<int>[
              82,
              120,
              252,
              197,
              148,
              132,
              44,
              141,
              190,
              64,
              101,
              64
            ], <int>[
              32,
              15,
              43,
              48
            ], <int>[
              79,
              39,
              162,
              248,
              64,
              77,
              115,
              251,
              77,
              91,
              224,
              104,
              164,
              82,
              133,
              34
            ])] ??
            '') as String,
        resId: paUwasIhdEab[_obfStr(<int>[
              69,
              115,
              12,
              22,
              81,
              129,
              112,
              200,
              255,
              4,
              17,
              32
            ], <int>[
              228,
              132,
              117,
              44,
              190,
              26
            ], <int>[
              60,
              232,
              51,
              251,
              241,
              73,
              40,
              101,
              125,
              149,
              13,
              4,
              47,
              143,
              55,
              76
            ])] as num? ??
            0,
        resExtObj: paUwasIhdEab[_obfStr(<int>[
                  112,
                  103,
                  170,
                  185,
                  105,
                  198,
                  23,
                  245,
                  252,
                  245,
                  9,
                  75
                ], <int>[
                  157,
                  114,
                  143,
                  142,
                  141,
                  6,
                  206,
                  76,
                  61,
                  105,
                  59
                ], <int>[
                  5,
                  97,
                  30,
                  31,
                  120,
                  97,
                  194,
                  103,
                  138,
                  96,
                  215,
                  124,
                  237,
                  87,
                  171,
                  179
                ])] ==
                null
            ? null
            : tZkUExVhknjb.fromJson(paUwasIhdEab[_obfStr(<int>[
                154,
                248,
                115,
                198,
                49,
                2,
                94,
                224,
                30,
                36,
                68,
                29
              ], <int>[
                30,
                157,
                0,
                192,
                72,
                37,
                86,
                6,
                223,
                66,
                191
              ], <int>[
                100,
                76,
                102,
                14,
                55,
                26,
                53,
                6,
                0,
                160,
                183,
                31,
                212,
                52,
                203,
                128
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
class t27HY9AJ7uK {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const t27HY9AJ7uK({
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

  factory t27HY9AJ7uK.fromJson(Map<String, dynamic> p7R8LEcJ87) => t27HY9AJ7uK(
        uid: p7R8LEcJ87[_obfStr(<int>[
              102,
              86,
              22,
              201,
              155,
              71,
              184,
              7,
              161,
              29,
              162,
              220
            ], <int>[
              98,
              77,
              104
            ], <int>[
              13,
              40,
              52,
              84,
              226,
              233,
              177,
              175,
              93,
              211,
              170,
              81,
              125,
              95,
              253,
              114
            ])] as num? ??
            0,
        levelLabel: (p7R8LEcJ87[_obfStr(<int>[
              221,
              251,
              190,
              134,
              26,
              95,
              161,
              136,
              64,
              70,
              104,
              165
            ], <int>[
              223,
              215,
              197,
              119,
              196,
              215,
              31,
              179,
              164,
              32,
              32
            ], <int>[
              85,
              62,
              59,
              30,
              39,
              106,
              209,
              73,
              184,
              2,
              127,
              70,
              11,
              241,
              216,
              106
            ])] ??
            '') as String,
        levelIcon: (p7R8LEcJ87[_obfStr(<int>[
              158,
              87,
              68,
              78,
              64,
              198,
              131,
              26,
              246,
              155,
              154,
              115
            ], <int>[
              95,
              123,
              107,
              80,
              216,
              50,
              56,
              0,
              105,
              65
            ], <int>[
              66,
              4,
              228,
              58,
              39,
              63,
              170,
              213,
              166,
              9,
              125,
              131,
              12,
              64,
              15,
              175
            ])] ??
            '') as String,
        levelBackground: (p7R8LEcJ87[_obfStr(<int>[
              30,
              117,
              14,
              112,
              182,
              207,
              83,
              173,
              17,
              75,
              190,
              91
            ], <int>[
              14,
              54,
              51,
              121,
              123,
              102,
              132,
              218,
              195,
              108,
              18,
              2,
              251,
              92,
              186,
              165
            ], <int>[
              60,
              16,
              159,
              178,
              34,
              92,
              90,
              208,
              109,
              192,
              132,
              32,
              238,
              222,
              157,
              129
            ])] ??
            '') as String,
        currentValue: p7R8LEcJ87[_obfStr(<int>[
              116,
              101,
              81,
              152,
              82,
              145,
              49,
              36,
              171,
              189,
              129,
              88
            ], <int>[
              15,
              198,
              92,
              184,
              243,
              157,
              234,
              167,
              90,
              72,
              252,
              188,
              67
            ], <int>[
              14,
              92,
              141,
              107,
              148,
              237,
              39,
              180,
              107,
              169,
              244,
              130,
              41,
              215,
              108,
              31
            ])] as num? ??
            0,
        level: p7R8LEcJ87[_obfStr(<int>[
              116,
              220,
              73,
              239,
              187,
              206,
              98,
              185,
              227,
              70,
              226,
              223
            ], <int>[
              250,
              113,
              38,
              190,
              64
            ], <int>[
              246,
              234,
              232,
              127,
              117,
              146,
              137,
              246,
              175,
              113,
              227,
              250,
              43,
              64,
              213,
              76
            ])] as num? ??
            0,
        currentLevelMin: p7R8LEcJ87[_obfStr(<int>[
              220,
              122,
              203,
              93,
              101,
              199,
              27,
              145,
              85,
              139,
              202,
              62
            ], <int>[
              52,
              182,
              223,
              115,
              42,
              181,
              14,
              62,
              15,
              168,
              199,
              108,
              220,
              64,
              9,
              255,
              94
            ], <int>[
              44,
              77,
              93,
              183,
              244,
              148,
              240,
              203,
              163,
              180,
              105,
              162,
              63,
              129,
              161,
              253
            ])] as num? ??
            0,
        currentLevelMax: p7R8LEcJ87[_obfStr(<int>[
              55,
              249,
              66,
              70,
              232,
              227,
              177,
              111,
              71,
              230,
              60,
              170
            ], <int>[
              104,
              56,
              251,
              96,
              246,
              177,
              62,
              71,
              213,
              241,
              87,
              75,
              220,
              219,
              41,
              230,
              248
            ], <int>[
              182,
              6,
              33,
              241,
              155,
              231,
              30,
              58,
              77,
              228,
              121,
              36,
              91,
              168,
              8,
              224
            ])] as num? ??
            0,
        distanceNext: p7R8LEcJ87[_obfStr(<int>[
              32,
              238,
              187,
              35,
              87,
              231,
              198,
              139,
              36,
              194,
              193,
              34
            ], <int>[
              121,
              88,
              72,
              93,
              14,
              38,
              134,
              135,
              190,
              90,
              49,
              203,
              112
            ], <int>[
              83,
              21,
              218,
              211,
              216,
              131,
              30,
              92,
              79,
              32,
              254,
              186,
              161,
              211,
              28,
              199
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
class tgJlySeSg3db {
  final num uid;
  final String levelLabel;
  final String levelIcon;
  final String levelBackground;
  final num currentValue;
  final num level;
  final num currentLevelMin;
  final num currentLevelMax;
  final num distanceNext;

  const tgJlySeSg3db({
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

  factory tgJlySeSg3db.fromJson(Map<String, dynamic> pYZMARqibT0) =>
      tgJlySeSg3db(
        uid: pYZMARqibT0[_obfStr(<int>[
              221,
              35,
              127,
              147,
              191,
              109,
              86,
              189,
              255,
              25,
              116,
              190
            ], <int>[
              235,
              107,
              202
            ], <int>[
              136,
              198,
              194,
              48,
              126,
              101,
              163,
              76,
              202,
              210,
              159,
              49,
              110,
              215,
              123,
              228
            ])] as num? ??
            0,
        levelLabel: (pYZMARqibT0[_obfStr(<int>[
              106,
              164,
              88,
              65,
              191,
              22,
              38,
              96,
              150,
              80,
              255,
              41
            ], <int>[
              118,
              190,
              175,
              243,
              252,
              225,
              118,
              108,
              45,
              245,
              122
            ], <int>[
              189,
              72,
              63,
              76,
              69,
              162,
              146,
              129,
              214,
              185,
              19,
              100,
              13,
              87,
              169,
              68
            ])] ??
            '') as String,
        levelIcon: (pYZMARqibT0[_obfStr(<int>[
              74,
              63,
              100,
              115,
              175,
              237,
              123,
              76,
              58,
              114,
              193,
              170
            ], <int>[
              112,
              213,
              40,
              2,
              28,
              252,
              254,
              170,
              183,
              56
            ], <int>[
              173,
              57,
              41,
              73,
              61,
              131,
              58,
              116,
              44,
              234,
              223,
              186,
              98,
              5,
              243,
              9
            ])] ??
            '') as String,
        levelBackground: (pYZMARqibT0[_obfStr(<int>[
              223,
              1,
              165,
              186,
              178,
              201,
              171,
              67,
              136,
              228,
              145,
              51
            ], <int>[
              61,
              145,
              227,
              70,
              147,
              124,
              60,
              131,
              161,
              227,
              151,
              72,
              120,
              58,
              88,
              31
            ], <int>[
              26,
              221,
              88,
              87,
              107,
              124,
              236,
              138,
              179,
              103,
              240,
              40,
              56,
              21,
              71,
              233
            ])] ??
            '') as String,
        currentValue: pYZMARqibT0[_obfStr(<int>[
              47,
              236,
              240,
              98,
              58,
              148,
              231,
              27,
              13,
              44,
              84,
              0
            ], <int>[
              83,
              9,
              166,
              39,
              57,
              222,
              110,
              22,
              114,
              100,
              149,
              166,
              13
            ], <int>[
              79,
              21,
              9,
              156,
              87,
              114,
              105,
              49,
              163,
              195,
              51,
              207,
              159,
              180,
              152,
              17
            ])] as num? ??
            0,
        level: pYZMARqibT0[_obfStr(<int>[
              17,
              39,
              184,
              85,
              158,
              12,
              208,
              167,
              158,
              234,
              120,
              82
            ], <int>[
              221,
              85,
              208,
              76,
              223
            ], <int>[
              195,
              42,
              173,
              54,
              50,
              220,
              137,
              36,
              101,
              64,
              153,
              159,
              166,
              2,
              75,
              245
            ])] as num? ??
            0,
        currentLevelMin: pYZMARqibT0[_obfStr(<int>[
              192,
              151,
              246,
              229,
              44,
              67,
              6,
              209,
              216,
              88,
              110,
              138
            ], <int>[
              8,
              217,
              231,
              237,
              187,
              64,
              151,
              5,
              56,
              114,
              118,
              135,
              93,
              95,
              118,
              19,
              69
            ], <int>[
              232,
              3,
              167,
              55,
              168,
              197,
              201,
              194,
              251,
              255,
              98,
              114,
              167,
              195,
              148,
              91
            ])] as num? ??
            0,
        currentLevelMax: pYZMARqibT0[_obfStr(<int>[
              200,
              145,
              151,
              66,
              223,
              176,
              146,
              42,
              147,
              109,
              151,
              46
            ], <int>[
              19,
              204,
              250,
              23,
              2,
              37,
              246,
              218,
              98,
              166,
              163,
              72,
              207,
              180,
              239,
              188,
              132
            ], <int>[
              156,
              209,
              47,
              207,
              218,
              155,
              236,
              40,
              127,
              140,
              28,
              107,
              92,
              245,
              84,
              90
            ])] as num? ??
            0,
        distanceNext: pYZMARqibT0[_obfStr(<int>[
              208,
              51,
              171,
              82,
              148,
              65,
              97,
              143,
              29,
              41,
              53,
              102
            ], <int>[
              127,
              75,
              24,
              247,
              4,
              194,
              131,
              216,
              127,
              15,
              33,
              140,
              29
            ], <int>[
              125,
              153,
              58,
              253,
              213,
              14,
              226,
              228,
              48,
              145,
              173,
              132,
              138,
              100,
              17,
              156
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
class tRWYgrc7A6hg {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  const tRWYgrc7A6hg({
    required this.ar,
    required this.en,
    required this.zh,
    required this.zhTw,
  });

  factory tRWYgrc7A6hg.fromJson(Map<String, dynamic> pYvtB5b0IiUfb) =>
      tRWYgrc7A6hg(
        ar: (pYvtB5b0IiUfb[_obfStr(<int>[
              241,
              94,
              53,
              160,
              163,
              231,
              56,
              150,
              150,
              120,
              138,
              41
            ], <int>[
              127,
              249
            ], <int>[
              2,
              69,
              199,
              63,
              89,
              42,
              22,
              41,
              0,
              117,
              172,
              107,
              234,
              22,
              196,
              175
            ])] ??
            '') as String,
        en: (pYvtB5b0IiUfb[_obfStr(<int>[
              155,
              74,
              75,
              14,
              123,
              72,
              234,
              122,
              108,
              190,
              211,
              66
            ], <int>[
              197,
              113
            ], <int>[
              109,
              157,
              101,
              27,
              42,
              76,
              8,
              33,
              90,
              242,
              14,
              122,
              73,
              211,
              40,
              62
            ])] ??
            '') as String,
        zh: (pYvtB5b0IiUfb[_obfStr(<int>[
              149,
              236,
              191,
              93,
              96,
              121,
              202,
              86,
              247,
              168,
              207,
              77
            ], <int>[
              36,
              31
            ], <int>[
              178,
              84,
              22,
              188,
              242,
              214,
              180,
              30,
              192,
              84,
              75,
              195,
              81,
              64,
              8,
              182
            ])] ??
            '') as String,
        zhTw: (pYvtB5b0IiUfb[_obfStr(<int>[
              209,
              196,
              216,
              229,
              119,
              232,
              29,
              76,
              163,
              40,
              195,
              248
            ], <int>[
              172,
              179,
              78,
              117,
              37
            ], <int>[
              27,
              39,
              97,
              158,
              58,
              71,
              187,
              160,
              203,
              48,
              165,
              38,
              239,
              207,
              201,
              166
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
class tCbyXflQ88j {
  final num effectType;
  final String name;
  final String previewUrl;
  final tMEEWzbLAnmL? resExtObj;
  final num resId;
  final num resImgType;

  /// 标签名称（多语言）
  final tRWYgrc7A6hg? resName;
  final String url;

  const tCbyXflQ88j({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tCbyXflQ88j.fromJson(Map<String, dynamic> px37ancWxMDcb) =>
      tCbyXflQ88j(
        effectType: px37ancWxMDcb[_obfStr(<int>[
              7,
              212,
              226,
              65,
              42,
              230,
              112,
              92,
              154,
              248,
              235,
              54
            ], <int>[
              4,
              205,
              136,
              128,
              43,
              182,
              77,
              132,
              118,
              122,
              82
            ], <int>[
              15,
              24,
              185,
              7,
              16,
              93,
              228,
              206,
              67,
              199,
              243,
              196,
              82,
              99,
              170,
              68
            ])] as num? ??
            0,
        name: (px37ancWxMDcb[_obfStr(<int>[
              18,
              113,
              29,
              166,
              48,
              237,
              197,
              27,
              243,
              161,
              97,
              132
            ], <int>[
              19,
              13,
              246,
              106
            ], <int>[
              253,
              189,
              51,
              221,
              148,
              183,
              218,
              47,
              84,
              124,
              4,
              246,
              156,
              255,
              145,
              231
            ])] ??
            '') as String,
        previewUrl: (px37ancWxMDcb[_obfStr(<int>[
              3,
              97,
              24,
              140,
              0,
              56,
              100,
              6,
              76,
              25,
              45,
              112
            ], <int>[
              205,
              60,
              224,
              169,
              167,
              214,
              233,
              173,
              67,
              153,
              85
            ], <int>[
              145,
              2,
              61,
              213,
              112,
              205,
              251,
              183,
              88,
              249,
              145,
              89,
              216,
              92,
              16,
              208
            ])] ??
            '') as String,
        resExtObj: px37ancWxMDcb[_obfStr(<int>[
                  29,
                  19,
                  178,
                  191,
                  244,
                  30,
                  166,
                  19,
                  223,
                  33,
                  248,
                  236
                ], <int>[
                  114,
                  101,
                  220,
                  91,
                  132,
                  232,
                  35,
                  79,
                  136,
                  179,
                  139
                ], <int>[
                  210,
                  33,
                  4,
                  252,
                  233,
                  244,
                  176,
                  145,
                  213,
                  250,
                  118,
                  249,
                  37,
                  196,
                  54,
                  186
                ])] ==
                null
            ? null
            : tMEEWzbLAnmL.fromJson(px37ancWxMDcb[_obfStr(<int>[
                176,
                162,
                208,
                236,
                115,
                243,
                253,
                29,
                8,
                31,
                46,
                165
              ], <int>[
                73,
                72,
                164,
                26,
                173,
                186,
                249,
                209,
                3,
                230,
                82
              ], <int>[
                114,
                93,
                227,
                137,
                20,
                171,
                89,
                48,
                95,
                217,
                16,
                172,
                181,
                221,
                130,
                15
              ])] as Map<String, dynamic>),
        resId: px37ancWxMDcb[_obfStr(<int>[
              126,
              92,
              177,
              107,
              177,
              65,
              201,
              77,
              211,
              87,
              153,
              201
            ], <int>[
              47,
              56,
              248,
              3,
              19,
              115
            ], <int>[
              104,
              191,
              70,
              65,
              44,
              67,
              151,
              210,
              10,
              229,
              173,
              114,
              88,
              18,
              209,
              198
            ])] as num? ??
            0,
        resImgType: px37ancWxMDcb[_obfStr(<int>[
              152,
              111,
              217,
              138,
              25,
              128,
              116,
              210,
              161,
              115,
              125,
              223
            ], <int>[
              182,
              176,
              28,
              98,
              239,
              184,
              102,
              84,
              232,
              167,
              85,
              58
            ], <int>[
              231,
              213,
              99,
              54,
              37,
              92,
              58,
              22,
              192,
              14,
              40,
              80,
              57,
              213,
              226,
              243
            ])] as num? ??
            0,
        resName: px37ancWxMDcb[_obfStr(<int>[
                  187,
                  212,
                  217,
                  92,
                  244,
                  229,
                  118,
                  74,
                  73,
                  136,
                  24,
                  221
                ], <int>[
                  183,
                  84,
                  113,
                  194,
                  179,
                  68,
                  179,
                  22
                ], <int>[
                  17,
                  173,
                  18,
                  226,
                  79,
                  8,
                  84,
                  125,
                  22,
                  157,
                  239,
                  228,
                  88,
                  164,
                  200,
                  140
                ])] ==
                null
            ? null
            : tRWYgrc7A6hg.fromJson(px37ancWxMDcb[_obfStr(<int>[
                249,
                235,
                202,
                101,
                84,
                51,
                19,
                126,
                233,
                7,
                178,
                78
              ], <int>[
                69,
                25,
                185,
                90,
                207,
                42,
                9,
                252
              ], <int>[
                140,
                42,
                22,
                242,
                185,
                111,
                38,
                213,
                192,
                22,
                223,
                243,
                185,
                143,
                93,
                201
              ])] as Map<String, dynamic>),
        url: (px37ancWxMDcb[_obfStr(<int>[
              76,
              92,
              145,
              23,
              224,
              142,
              178,
              152,
              45,
              22,
              189,
              228
            ], <int>[
              137,
              75,
              182
            ], <int>[
              115,
              58,
              124,
              179,
              158,
              94,
              93,
              158,
              251,
              134,
              185,
              206,
              158,
              67,
              242,
              64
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

class tMEEWzbLAnmL {
  final num commentMax;
  final num commentMin;
  final num commentNum;
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  const tMEEWzbLAnmL({
    required this.commentMax,
    required this.commentMin,
    required this.commentNum,
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tMEEWzbLAnmL.fromJson(Map<String, dynamic> pXZO76lFwMD) =>
      tMEEWzbLAnmL(
        commentMax: pXZO76lFwMD[_obfStr(<int>[
              85,
              176,
              75,
              127,
              106,
              164,
              64,
              208,
              197,
              179,
              114,
              59
            ], <int>[
              41,
              56,
              177,
              66,
              209,
              242,
              60,
              161,
              173,
              112,
              48
            ], <int>[
              112,
              104,
              61,
              27,
              181,
              61,
              103,
              9,
              211,
              100,
              242,
              182,
              193,
              226,
              191,
              96
            ])] as num? ??
            0,
        commentMin: pXZO76lFwMD[_obfStr(<int>[
              175,
              111,
              128,
              81,
              136,
              125,
              191,
              106,
              232,
              214,
              178,
              47
            ], <int>[
              133,
              167,
              97,
              140,
              180,
              36,
              111,
              184,
              213,
              189,
              140
            ], <int>[
              78,
              136,
              214,
              208,
              112,
              129,
              25,
              105,
              2,
              126,
              187,
              3,
              194,
              202,
              169,
              149
            ])] as num? ??
            0,
        commentNum: pXZO76lFwMD[_obfStr(<int>[
              19,
              136,
              182,
              250,
              136,
              177,
              54,
              79,
              81,
              4,
              46,
              177
            ], <int>[
              109,
              137,
              154,
              178,
              2,
              105,
              68,
              83,
              16,
              103,
              225
            ], <int>[
              55,
              100,
              177,
              208,
              81,
              149,
              92,
              21,
              81,
              60,
              79,
              7,
              245,
              85,
              158,
              230
            ])] as num? ??
            0,
        floatingScreenBottomPic: (pXZO76lFwMD[_obfStr(<int>[
              141,
              45,
              10,
              117,
              192,
              2,
              208,
              43,
              225,
              189,
              32,
              227
            ], <int>[
              215,
              128,
              166,
              146,
              187,
              162,
              205,
              162,
              9,
              193,
              58,
              220,
              95,
              155,
              231,
              158,
              242,
              122,
              61,
              149,
              248,
              34,
              155,
              110,
              68,
              41
            ], <int>[
              219,
              56,
              31,
              227,
              245,
              99,
              79,
              115,
              245,
              38,
              177,
              253,
              219,
              117,
              178,
              127
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pXZO76lFwMD[_obfStr(<int>[
              118,
              156,
              103,
              30,
              63,
              122,
              235,
              92,
              14,
              178,
              140,
              46
            ], <int>[
              106,
              84,
              149,
              117,
              153,
              165,
              111,
              231,
              208,
              150,
              53,
              176,
              178,
              77,
              219,
              34,
              141,
              132,
              118,
              214,
              123,
              211,
              14,
              13,
              41,
              109,
              101,
              43,
              71,
              58,
              147
            ], <int>[
              31,
              192,
              106,
              131,
              63,
              67,
              253,
              233,
              91,
              159,
              122,
              81,
              42,
              197,
              246,
              168
            ])] ??
            '') as String,
        floatingScreenNickColor: (pXZO76lFwMD[_obfStr(<int>[
              9,
              169,
              51,
              100,
              192,
              107,
              142,
              203,
              189,
              141,
              61,
              35
            ], <int>[
              136,
              231,
              241,
              61,
              55,
              213,
              79,
              4,
              134,
              206,
              158,
              185,
              121,
              123,
              244,
              230,
              206,
              228,
              210,
              39,
              224,
              4,
              39,
              154,
              244,
              120
            ], <int>[
              177,
              222,
              154,
              99,
              234,
              88,
              24,
              11,
              128,
              131,
              46,
              112,
              26,
              150,
              41,
              184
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
class tvgsvvbO9lMhb {
  // 基础字段（继承自搜索返回）
  final num uid;
  final String nick;
  final String portrait;
  final tA61bfcu9T94? premiumNumInfo;

  // 详细资料
  final num age;
  final num beatTime;
  final tpd96RbQ1kUb? backgroundWall;
  final String birth;
  final t27HY9AJ7uK? charmLevel;
  final List<String> colorNickRgbList;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final egBeXGIyE5eb? gender; // 1:女 2:男
  final num goodId;
  final tpd96RbQ1kUb? headFrame;
  final bool isOfficial;
  final bool isSocialAnchor;
  final bool isSuperAdmin;
  final num level;
  final num onlineTs;
  final tpd96RbQ1kUb? roomCard;
  final tpd96RbQ1kUb? roomFrame;
  final tpd96RbQ1kUb? soundPattern;
  final tpd96RbQ1kUb? vehicle;
  final String vipBackground;
  final num vipLevel;
  final tgJlySeSg3db? wealthLevel;
  final List<tCbyXflQ88j> titleUser;

  const tvgsvvbO9lMhb({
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

  factory tvgsvvbO9lMhb.fromJson(Map<String, dynamic> p0JCn2bZQe0eb) =>
      tvgsvvbO9lMhb(
        // 基础字段
        uid: p0JCn2bZQe0eb[_obfStr(<int>[
              213,
              86,
              53,
              185,
              150,
              169,
              86,
              132,
              62,
              233,
              7,
              130
            ], <int>[
              109,
              58,
              121
            ], <int>[
              147,
              32,
              205,
              7,
              208,
              105,
              159,
              246,
              80,
              229,
              51,
              77,
              54,
              242,
              236,
              132
            ])] as num? ??
            0,
        nick: (p0JCn2bZQe0eb[_obfStr(<int>[
              242,
              46,
              230,
              136,
              128,
              254,
              113,
              62,
              216,
              42,
              73,
              139
            ], <int>[
              73,
              185,
              94,
              125
            ], <int>[
              22,
              8,
              157,
              198,
              16,
              23,
              61,
              2,
              174,
              92,
              209,
              98,
              85,
              242,
              191,
              0
            ])] ??
            '') as String,
        portrait: (p0JCn2bZQe0eb[_obfStr(<int>[
              16,
              208,
              11,
              49,
              245,
              141,
              48,
              161,
              35,
              133,
              200,
              230
            ], <int>[
              131,
              200,
              157,
              97,
              123,
              143,
              74,
              19
            ], <int>[
              181,
              61,
              80,
              224,
              59,
              24,
              142,
              14,
              58,
              69,
              186,
              1,
              149,
              95,
              200,
              215
            ])] ??
            '') as String,
        premiumNumInfo: p0JCn2bZQe0eb[_obfStr(<int>[
                  138,
                  168,
                  35,
                  133,
                  49,
                  209,
                  125,
                  239,
                  227,
                  127,
                  248,
                  254
                ], <int>[
                  225,
                  106,
                  100,
                  61,
                  120,
                  21,
                  84,
                  155,
                  153,
                  183,
                  143,
                  54,
                  197,
                  128,
                  210,
                  187
                ], <int>[
                  159,
                  144,
                  20,
                  234,
                  36,
                  113,
                  168,
                  150,
                  3,
                  93,
                  43,
                  137,
                  219,
                  29,
                  19,
                  97
                ])] ==
                null
            ? null
            : tA61bfcu9T94.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                236,
                230,
                192,
                164,
                132,
                182,
                107,
                101,
                246,
                17,
                186,
                32
              ], <int>[
                80,
                72,
                182,
                253,
                229,
                107,
                90,
                11,
                54,
                235,
                210,
                181,
                229,
                115,
                66,
                174
              ], <int>[
                24,
                164,
                43,
                142,
                117,
                245,
                66,
                26,
                114,
                229,
                119,
                112,
                221,
                206,
                49,
                234
              ])] as Map<String, dynamic>),
        // 详细资料
        age: p0JCn2bZQe0eb[_obfStr(<int>[
              40,
              126,
              27,
              100,
              131,
              130,
              37,
              11,
              210,
              26,
              59,
              91
            ], <int>[
              93,
              123,
              152
            ], <int>[
              157,
              252,
              143,
              49,
              158,
              215,
              52,
              119,
              102,
              32,
              217,
              45,
              223,
              4,
              243,
              41
            ])] as num? ??
            0,
        beatTime: p0JCn2bZQe0eb[_obfStr(<int>[
              219,
              2,
              134,
              63,
              143,
              98,
              108,
              193,
              81,
              52,
              141,
              100
            ], <int>[
              41,
              207,
              188,
              39,
              167,
              37,
              71,
              71,
              212
            ], <int>[
              1,
              156,
              224,
              12,
              211,
              224,
              243,
              61,
              101,
              11,
              54,
              18,
              212,
              126,
              166,
              200
            ])] as num? ??
            0,
        backgroundWall: p0JCn2bZQe0eb[_obfStr(<int>[
                  175,
                  234,
                  248,
                  91,
                  8,
                  214,
                  198,
                  176,
                  106,
                  243,
                  188,
                  197
                ], <int>[
                  243,
                  57,
                  41,
                  177,
                  93,
                  106,
                  208,
                  226,
                  253,
                  105,
                  33,
                  63,
                  93,
                  79,
                  191
                ], <int>[
                  137,
                  52,
                  195,
                  143,
                  1,
                  11,
                  123,
                  154,
                  37,
                  157,
                  123,
                  112,
                  193,
                  236,
                  38,
                  158
                ])] ==
                null
            ? null
            : tpd96RbQ1kUb.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                165,
                232,
                82,
                189,
                230,
                84,
                167,
                160,
                24,
                97,
                225,
                150
              ], <int>[
                78,
                149,
                246,
                20,
                224,
                15,
                94,
                58,
                142,
                44,
                186,
                251,
                238,
                24,
                25
              ], <int>[
                127,
                119,
                105,
                64,
                52,
                163,
                238,
                8,
                235,
                210,
                103,
                31,
                104,
                99,
                146,
                220
              ])] as Map<String, dynamic>),
        birth: (p0JCn2bZQe0eb[_obfStr(<int>[
              238,
              226,
              132,
              186,
              123,
              92,
              155,
              50,
              178,
              7,
              44,
              104
            ], <int>[
              23,
              225,
              95,
              139,
              7
            ], <int>[
              196,
              38,
              90,
              53,
              191,
              53,
              250,
              160,
              235,
              25,
              145,
              216,
              179,
              46,
              92,
              64
            ])] ??
            '') as String,
        charmLevel: p0JCn2bZQe0eb[_obfStr(<int>[
                  47,
                  167,
                  111,
                  58,
                  99,
                  222,
                  1,
                  46,
                  44,
                  48,
                  97,
                  134
                ], <int>[
                  110,
                  111,
                  142,
                  166,
                  84,
                  255,
                  68,
                  250,
                  161,
                  138,
                  124
                ], <int>[
                  102,
                  83,
                  101,
                  174,
                  163,
                  130,
                  181,
                  110,
                  121,
                  105,
                  32,
                  205,
                  202,
                  60,
                  65,
                  18
                ])] ==
                null
            ? null
            : t27HY9AJ7uK.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                75,
                154,
                45,
                69,
                62,
                106,
                140,
                221,
                227,
                150,
                231,
                245
              ], <int>[
                105,
                45,
                16,
                144,
                166,
                132,
                130,
                19,
                205,
                154,
                104
              ], <int>[
                85,
                43,
                84,
                85,
                202,
                237,
                86,
                14,
                114,
                29,
                204,
                16,
                75,
                199,
                56,
                100
              ])] as Map<String, dynamic>),
        colorNickRgbList: (p0JCn2bZQe0eb[_obfStr(<int>[
                  241,
                  249,
                  158,
                  87,
                  132,
                  42,
                  12,
                  112,
                  235,
                  155,
                  130,
                  85
                ], <int>[
                  113,
                  206,
                  201,
                  0,
                  13,
                  127,
                  196,
                  204,
                  224,
                  199,
                  104,
                  208,
                  235,
                  66,
                  3,
                  113,
                  183,
                  237,
                  188
                ], <int>[
                  250,
                  139,
                  185,
                  104,
                  116,
                  38,
                  223,
                  215,
                  25,
                  157,
                  224,
                  252,
                  200,
                  91,
                  235,
                  245
                ])] as List<dynamic>? ??
                [])
            .map((pgQ9M8ZaDLcb) => (pgQ9M8ZaDLcb ?? '').toString())
            .toList(),
        countryCode: (p0JCn2bZQe0eb[_obfStr(<int>[
              233,
              151,
              184,
              54,
              48,
              110,
              82,
              232,
              82,
              76,
              204,
              115
            ], <int>[
              132,
              86,
              37,
              155,
              144,
              239,
              11,
              216,
              137,
              155,
              95,
              78
            ], <int>[
              24,
              50,
              133,
              250,
              215,
              228,
              191,
              67,
              66,
              23,
              84,
              97,
              168,
              204,
              191,
              246
            ])] ??
            '') as String,
        countryFlag: (p0JCn2bZQe0eb[_obfStr(<int>[
              255,
              220,
              239,
              63,
              185,
              209,
              117,
              242,
              112,
              215,
              2,
              251
            ], <int>[
              125,
              38,
              246,
              230,
              216,
              229,
              244,
              73,
              236,
              141,
              121,
              214
            ], <int>[
              138,
              31,
              58,
              87,
              178,
              126,
              40,
              197,
              85,
              124,
              220,
              76,
              244,
              87,
              227,
              144
            ])] ??
            '') as String,
        countryName: (p0JCn2bZQe0eb[_obfStr(<int>[
              50,
              138,
              166,
              162,
              4,
              129,
              236,
              115,
              191,
              57,
              137,
              188
            ], <int>[
              84,
              102,
              4,
              63,
              106,
              108,
              79,
              70,
              205,
              56,
              154,
              138
            ], <int>[
              50,
              174,
              164,
              185,
              231,
              220,
              178,
              115,
              31,
              118,
              195,
              214,
              17,
              109,
              8,
              38
            ])] ??
            '') as String,
        cv: (p0JCn2bZQe0eb[_obfStr(<int>[
              110,
              122,
              183,
              235,
              93,
              179,
              175,
              2,
              68,
              218,
              84,
              107
            ], <int>[
              77,
              153
            ], <int>[
              36,
              180,
              83,
              70,
              241,
              254,
              36,
              129,
              13,
              89,
              77,
              120,
              69,
              39,
              81,
              136
            ])] ??
            '') as String,
        description: (p0JCn2bZQe0eb[_obfStr(<int>[
              254,
              5,
              119,
              133,
              23,
              200,
              173,
              196,
              171,
              76,
              185,
              24
            ], <int>[
              27,
              140,
              30,
              136,
              12,
              218,
              199,
              243,
              167,
              204,
              167
            ], <int>[
              52,
              175,
              202,
              219,
              5,
              182,
              104,
              37,
              14,
              80,
              226,
              75,
              110,
              158,
              248,
              121
            ])] ??
            '') as String,
        gender: (p0JCn2bZQe0eb[_obfStr(<int>[
                  198,
                  16,
                  161,
                  71,
                  152,
                  210,
                  234,
                  33,
                  30,
                  149,
                  112,
                  102
                ], <int>[
                  170,
                  234,
                  188,
                  61,
                  106,
                  165
                ], <int>[
                  216,
                  178,
                  194,
                  18,
                  23,
                  7,
                  238,
                  55,
                  20,
                  76,
                  106,
                  63,
                  157,
                  143,
                  150,
                  26
                ])] ==
                null)
            ? null
            : egBeXGIyE5eb.fromCode((p0JCn2bZQe0eb[_obfStr(<int>[
                217,
                199,
                152,
                27,
                194,
                243,
                166,
                69,
                90,
                172,
                137,
                180
              ], <int>[
                8,
                168,
                248,
                250,
                73,
                219
              ], <int>[
                176,
                163,
                52,
                117,
                229,
                245,
                136,
                132,
                228,
                200,
                33,
                100,
                241,
                35,
                210,
                77
              ])] as num)
                .toInt()),
        goodId: p0JCn2bZQe0eb[_obfStr(<int>[
              54,
              124,
              40,
              107,
              109,
              190,
              217,
              231,
              22,
              220,
              89,
              42
            ], <int>[
              156,
              242,
              212,
              177,
              255,
              102,
              58
            ], <int>[
              108,
              153,
              213,
              222,
              226,
              176,
              208,
              79,
              69,
              129,
              189,
              120,
              48,
              16,
              209,
              176
            ])] as num? ??
            0,
        headFrame: p0JCn2bZQe0eb[_obfStr(<int>[
                  124,
                  132,
                  44,
                  249,
                  47,
                  143,
                  246,
                  210,
                  42,
                  229,
                  0,
                  139
                ], <int>[
                  196,
                  24,
                  50,
                  236,
                  108,
                  102,
                  213,
                  178,
                  248,
                  225
                ], <int>[
                  215,
                  18,
                  226,
                  206,
                  13,
                  48,
                  143,
                  128,
                  202,
                  39,
                  65,
                  149,
                  207,
                  124,
                  71,
                  7
                ])] ==
                null
            ? null
            : tpd96RbQ1kUb.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                9,
                42,
                159,
                246,
                92,
                132,
                229,
                238,
                180,
                21,
                244,
                31
              ], <int>[
                178,
                52,
                143,
                237,
                178,
                228,
                119,
                13,
                97,
                91
              ], <int>[
                217,
                244,
                210,
                98,
                142,
                219,
                126,
                90,
                209,
                149,
                29,
                58,
                189,
                118,
                227,
                149
              ])] as Map<String, dynamic>),
        isOfficial: (p0JCn2bZQe0eb[_obfStr(<int>[
              19,
              127,
              170,
              116,
              217,
              58,
              121,
              94,
              142,
              252,
              3,
              193
            ], <int>[
              65,
              138,
              96,
              42,
              240,
              170,
              65,
              48,
              107,
              228,
              157
            ], <int>[
              217,
              44,
              90,
              118,
              153,
              126,
              114,
              39,
              183,
              34,
              189,
              91,
              90,
              101,
              8,
              45
            ])] ??
            false) as bool,
        isSocialAnchor: (p0JCn2bZQe0eb[_obfStr(<int>[
              221,
              34,
              0,
              78,
              28,
              69,
              104,
              170,
              232,
              244,
              193,
              245
            ], <int>[
              131,
              151,
              43,
              111,
              123,
              146,
              29,
              14,
              205,
              51,
              72,
              128,
              88,
              217,
              109,
              209
            ], <int>[
              17,
              23,
              213,
              88,
              232,
              233,
              125,
              85,
              167,
              241,
              65,
              126,
              94,
              193,
              191,
              58
            ])] ??
            false) as bool,
        isSuperAdmin: (p0JCn2bZQe0eb[_obfStr(<int>[
              101,
              131,
              173,
              11,
              244,
              211,
              176,
              251,
              220,
              51,
              136,
              23
            ], <int>[
              132,
              211,
              239,
              1,
              198,
              178,
              110,
              144,
              138,
              29,
              230,
              118,
              113,
              247
            ], <int>[
              152,
              203,
              220,
              136,
              177,
              198,
              247,
              244,
              33,
              234,
              187,
              0,
              215,
              46,
              8,
              12
            ])] ??
            false) as bool,
        level: p0JCn2bZQe0eb[_obfStr(<int>[
              125,
              57,
              160,
              11,
              75,
              9,
              81,
              65,
              225,
              166,
              115,
              225
            ], <int>[
              136,
              28,
              188,
              236,
              218
            ], <int>[
              186,
              95,
              137,
              170,
              39,
              9,
              248,
              32,
              97,
              95,
              92,
              174,
              14,
              120,
              98,
              160
            ])] as num? ??
            0,
        onlineTs: p0JCn2bZQe0eb[_obfStr(<int>[
              216,
              143,
              234,
              241,
              130,
              209,
              55,
              219,
              245,
              231,
              239,
              184
            ], <int>[
              22,
              9,
              6,
              177,
              116,
              197,
              136,
              67,
              71
            ], <int>[
              137,
              226,
              157,
              194,
              111,
              226,
              131,
              46,
              63,
              118,
              33,
              248,
              212,
              35,
              197,
              5
            ])] as num? ??
            0,
        roomCard: p0JCn2bZQe0eb[_obfStr(<int>[
                  98,
                  196,
                  205,
                  217,
                  190,
                  151,
                  162,
                  232,
                  201,
                  201,
                  108,
                  36
                ], <int>[
                  238,
                  105,
                  247,
                  226,
                  88,
                  190,
                  144,
                  76,
                  168
                ], <int>[
                  167,
                  255,
                  66,
                  35,
                  32,
                  110,
                  47,
                  102,
                  194,
                  166,
                  239,
                  245,
                  224,
                  137,
                  22,
                  13
                ])] ==
                null
            ? null
            : tpd96RbQ1kUb.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                254,
                69,
                209,
                120,
                237,
                48,
                81,
                12,
                78,
                199,
                132,
                166
              ], <int>[
                20,
                121,
                97,
                250,
                207,
                10,
                19,
                225,
                29
              ], <int>[
                52,
                50,
                113,
                5,
                130,
                217,
                58,
                244,
                21,
                145,
                5,
                240,
                190,
                19,
                138,
                209
              ])] as Map<String, dynamic>),
        roomFrame: p0JCn2bZQe0eb[_obfStr(<int>[
                  136,
                  198,
                  103,
                  136,
                  170,
                  52,
                  42,
                  187,
                  49,
                  6,
                  113,
                  180
                ], <int>[
                  180,
                  69,
                  224,
                  114,
                  244,
                  18,
                  237,
                  59,
                  184,
                  203
                ], <int>[
                  18,
                  241,
                  114,
                  40,
                  199,
                  165,
                  138,
                  230,
                  232,
                  95,
                  87,
                  99,
                  232,
                  173,
                  167,
                  4
                ])] ==
                null
            ? null
            : tpd96RbQ1kUb.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                58,
                176,
                217,
                157,
                150,
                167,
                203,
                92,
                183,
                215,
                76,
                244
              ], <int>[
                222,
                15,
                56,
                178,
                1,
                92,
                75,
                226,
                255,
                213
              ], <int>[
                0,
                37,
                245,
                156,
                243,
                9,
                164,
                121,
                143,
                214,
                74,
                238,
                38,
                122,
                185,
                16
              ])] as Map<String, dynamic>),
        soundPattern: p0JCn2bZQe0eb[_obfStr(<int>[
                  9,
                  104,
                  245,
                  17,
                  253,
                  134,
                  97,
                  218,
                  46,
                  243,
                  116,
                  87
                ], <int>[
                  102,
                  78,
                  147,
                  197,
                  19,
                  138,
                  6,
                  8,
                  120,
                  74,
                  204,
                  92,
                  156
                ], <int>[
                  166,
                  174,
                  216,
                  134,
                  129,
                  201,
                  225,
                  4,
                  50,
                  7,
                  109,
                  9,
                  80,
                  236,
                  18,
                  171
                ])] ==
                null
            ? null
            : tpd96RbQ1kUb.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                78,
                8,
                222,
                29,
                22,
                135,
                173,
                31,
                147,
                6,
                197,
                144
              ], <int>[
                136,
                208,
                159,
                221,
                245,
                94,
                195,
                211,
                171,
                240,
                86,
                203,
                218
              ], <int>[
                151,
                245,
                85,
                14,
                104,
                198,
                239,
                103,
                239,
                171,
                45,
                217,
                172,
                67,
                41,
                137
              ])] as Map<String, dynamic>),
        vehicle: p0JCn2bZQe0eb[_obfStr(<int>[
                  157,
                  146,
                  78,
                  245,
                  183,
                  246,
                  210,
                  92,
                  67,
                  209,
                  117,
                  68
                ], <int>[
                  253,
                  227,
                  24,
                  56,
                  185,
                  1,
                  178
                ], <int>[
                  17,
                  131,
                  144,
                  232,
                  242,
                  241,
                  46,
                  255,
                  86,
                  180,
                  121,
                  249,
                  137,
                  168,
                  100,
                  95
                ])] ==
                null
            ? null
            : tpd96RbQ1kUb.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                203,
                43,
                22,
                237,
                13,
                253,
                28,
                133,
                20,
                187,
                229,
                186
              ], <int>[
                36,
                189,
                179,
                248,
                194,
                153,
                53
              ], <int>[
                226,
                147,
                154,
                228,
                22,
                221,
                149,
                204,
                35,
                74,
                27,
                8,
                101,
                221,
                233,
                187
              ])] as Map<String, dynamic>),
        vipBackground: (p0JCn2bZQe0eb[_obfStr(<int>[
              43,
              147,
              144,
              158,
              68,
              250,
              43,
              47,
              161,
              76,
              243,
              150
            ], <int>[
              229,
              144,
              82,
              78,
              154,
              235,
              103,
              42,
              19,
              37,
              168,
              145,
              181,
              132
            ], <int>[
              122,
              108,
              37,
              186,
              90,
              54,
              119,
              94,
              7,
              0,
              30,
              14,
              245,
              244,
              192,
              159
            ])] ??
            '') as String,
        vipLevel: p0JCn2bZQe0eb[_obfStr(<int>[
              95,
              95,
              182,
              60,
              181,
              240,
              126,
              68,
              47,
              83,
              126,
              108
            ], <int>[
              231,
              138,
              251,
              199,
              69,
              86,
              119,
              136,
              109
            ], <int>[
              172,
              154,
              38,
              87,
              4,
              92,
              14,
              56,
              124,
              44,
              176,
              173,
              125,
              239,
              246,
              128
            ])] as num? ??
            0,
        wealthLevel: p0JCn2bZQe0eb[_obfStr(<int>[
                  220,
                  219,
                  39,
                  19,
                  68,
                  126,
                  169,
                  177,
                  252,
                  34,
                  165,
                  2
                ], <int>[
                  60,
                  86,
                  194,
                  91,
                  168,
                  164,
                  219,
                  212,
                  235,
                  158,
                  43,
                  94
                ], <int>[
                  223,
                  76,
                  140,
                  133,
                  231,
                  227,
                  23,
                  105,
                  229,
                  72,
                  97,
                  117,
                  155,
                  102,
                  209,
                  220
                ])] ==
                null
            ? null
            : tgJlySeSg3db.fromJson(p0JCn2bZQe0eb[_obfStr(<int>[
                183,
                3,
                199,
                15,
                207,
                7,
                131,
                178,
                59,
                18,
                249,
                184
              ], <int>[
                230,
                221,
                110,
                216,
                17,
                231,
                206,
                61,
                153,
                208,
                210,
                220
              ], <int>[
                70,
                211,
                51,
                122,
                150,
                67,
                106,
                18,
                117,
                107,
                134,
                137,
                124,
                32,
                48,
                20
              ])] as Map<String, dynamic>),
        titleUser: (p0JCn2bZQe0eb[_obfStr(<int>[
                  48,
                  99,
                  208,
                  38,
                  64,
                  1,
                  26,
                  162,
                  162,
                  100,
                  230,
                  217
                ], <int>[
                  176,
                  21,
                  183,
                  98,
                  21,
                  45,
                  197,
                  155,
                  254,
                  139
                ], <int>[
                  19,
                  212,
                  134,
                  233,
                  225,
                  150,
                  173,
                  34,
                  116,
                  15,
                  151,
                  151,
                  75,
                  141,
                  215,
                  182
                ])] as List<dynamic>? ??
                [])
            .map((p3Xzfab6vaEQ) =>
                tCbyXflQ88j.fromJson(p3Xzfab6vaEQ as Map<String, dynamic>))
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
            titleUser.map((p3AT8Fbhcnyz) => p3AT8Fbhcnyz.toJson()).toList(),
      };
}

/// 查询相册返回数据
class t5Kp5ebGoVBS {
  final List<tQWmffbIaiJ> albums;

  const t5Kp5ebGoVBS({required this.albums});

  factory t5Kp5ebGoVBS.fromJson(Map<String, dynamic> pXukW0btxzFfb) =>
      t5Kp5ebGoVBS(
        albums: (pXukW0btxzFfb[_obfStr(<int>[
                  196,
                  55,
                  229,
                  74,
                  133,
                  189,
                  161,
                  109,
                  87,
                  245,
                  74,
                  154
                ], <int>[
                  8,
                  42,
                  105,
                  83,
                  123,
                  222
                ], <int>[
                  148,
                  170,
                  110,
                  164,
                  165,
                  104,
                  128,
                  75,
                  235,
                  120,
                  173,
                  72,
                  63,
                  64,
                  17,
                  235
                ])] as List<dynamic>? ??
                [])
            .map((pBy95F6BqKS) =>
                tQWmffbIaiJ.fromJson(pBy95F6BqKS as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'albums': albums.map((p57mfrbUpJIW) => p57mfrbUpJIW.toJson()).toList(),
      };
}

/// 相册
class tQWmffbIaiJ {
  final String pic;

  /// 0：审核中，1-审核通过，2-审核不通过
  final num state;
  final String key;

  const tQWmffbIaiJ(
      {required this.pic, required this.state, required this.key});

  factory tQWmffbIaiJ.fromJson(Map<String, dynamic> paHJMPbZHjCD) =>
      tQWmffbIaiJ(
        pic: (paHJMPbZHjCD[_obfStr(<int>[
              172,
              63,
              200,
              50,
              193,
              250,
              246,
              38,
              215,
              32,
              117,
              194
            ], <int>[
              16,
              29,
              148
            ], <int>[
              177,
              114,
              208,
              83,
              100,
              179,
              99,
              209,
              218,
              198,
              28,
              35,
              41,
              62,
              132,
              244
            ])] ??
            '') as String,
        state: paHJMPbZHjCD[_obfStr(<int>[
              177,
              81,
              198,
              205,
              163,
              102,
              28,
              97,
              227,
              191,
              48,
              54
            ], <int>[
              32,
              6,
              28,
              248,
              251
            ], <int>[
              164,
              152,
              39,
              64,
              78,
              93,
              210,
              80,
              167,
              107,
              38,
              235,
              134,
              116,
              242,
              157
            ])] as num? ??
            0,
        key: (paHJMPbZHjCD[_obfStr(<int>[
              183,
              252,
              167,
              198,
              204,
              31,
              63,
              131,
              209,
              78,
              130,
              252
            ], <int>[
              120,
              214,
              201
            ], <int>[
              26,
              195,
              187,
              78,
              208,
              18,
              149,
              47,
              111,
              234,
              114,
              164,
              211,
              23,
              208,
              221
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
class tiSUpmbDNemab {
  final num coinerGold;
  final num gold;
  final num point;
  final num silver;
  final num yellowGold;

  const tiSUpmbDNemab({
    required this.coinerGold,
    required this.gold,
    required this.point,
    required this.silver,
    required this.yellowGold,
  });

  factory tiSUpmbDNemab.fromJson(Map<String, dynamic> pHvOPmcMsDOeb) =>
      tiSUpmbDNemab(
        coinerGold: pHvOPmcMsDOeb[_obfStr(<int>[
              241,
              191,
              169,
              78,
              16,
              206,
              45,
              99,
              178,
              10,
              78,
              172
            ], <int>[
              74,
              12,
              94,
              99,
              230,
              56,
              129,
              192,
              253,
              168,
              220
            ], <int>[
              14,
              86,
              58,
              53,
              235,
              131,
              38,
              210,
              219,
              139,
              219,
              215,
              32,
              7,
              217,
              190
            ])] as num? ??
            0,
        gold: pHvOPmcMsDOeb[_obfStr(<int>[
              183,
              216,
              28,
              111,
              161,
              74,
              13,
              113,
              87,
              220,
              229,
              46
            ], <int>[
              116,
              112,
              60,
              61
            ], <int>[
              190,
              21,
              164,
              98,
              231,
              83,
              162,
              111,
              17,
              138,
              180,
              10,
              85,
              106,
              227,
              216
            ])] as num? ??
            0,
        point: pHvOPmcMsDOeb[_obfStr(<int>[
              167,
              242,
              250,
              52,
              90,
              81,
              60,
              253,
              12,
              157,
              20,
              121
            ], <int>[
              211,
              131,
              60,
              108,
              3
            ], <int>[
              78,
              42,
              90,
              175,
              207,
              11,
              156,
              233,
              215,
              117,
              206,
              43,
              80,
              97,
              207,
              234
            ])] as num? ??
            0,
        silver: pHvOPmcMsDOeb[_obfStr(<int>[
              218,
              88,
              185,
              21,
              0,
              78,
              218,
              209,
              118,
              187,
              110,
              52
            ], <int>[
              227,
              38,
              191,
              71,
              248,
              232
            ], <int>[
              32,
              101,
              27,
              185,
              254,
              66,
              110,
              10,
              132,
              140,
              131,
              98,
              59,
              193,
              151,
              196
            ])] as num? ??
            0,
        yellowGold: pHvOPmcMsDOeb[_obfStr(<int>[
              4,
              251,
              187,
              83,
              236,
              27,
              67,
              12,
              35,
              142,
              144,
              155
            ], <int>[
              107,
              126,
              18,
              219,
              201,
              24,
              132,
              93,
              115,
              187,
              33
            ], <int>[
              17,
              150,
              245,
              150,
              210,
              119,
              237,
              127,
              90,
              103,
              121,
              181,
              47,
              153,
              165,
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
class t2Cjdxb2enRn {
  final num uid;
  final tiSUpmbDNemab? coinMap;
  final tiSUpmbDNemab? aggCoinMap;
  final num pointUsdMoney;
  final String pointUsdMoneyDesc;

  const t2Cjdxb2enRn({
    required this.uid,
    required this.coinMap,
    required this.aggCoinMap,
    required this.pointUsdMoney,
    required this.pointUsdMoneyDesc,
  });

  factory t2Cjdxb2enRn.fromJson(Map<String, dynamic> pY4RCFbEwMAS) =>
      t2Cjdxb2enRn(
        uid: pY4RCFbEwMAS[_obfStr(<int>[
              156,
              255,
              13,
              165,
              247,
              24,
              187,
              80,
              127,
              204,
              215,
              158
            ], <int>[
              205,
              57,
              92
            ], <int>[
              34,
              95,
              234,
              3,
              98,
              141,
              76,
              109,
              48,
              25,
              42,
              186,
              181,
              98,
              231,
              152
            ])] as num? ??
            0,
        coinMap: pY4RCFbEwMAS[_obfStr(<int>[
                  65,
                  228,
                  22,
                  191,
                  131,
                  68,
                  169,
                  67,
                  144,
                  223,
                  246,
                  200
                ], <int>[
                  214,
                  116,
                  179,
                  152,
                  106,
                  165,
                  164,
                  78
                ], <int>[
                  177,
                  160,
                  203,
                  216,
                  45,
                  209,
                  64,
                  57,
                  90,
                  111,
                  222,
                  114,
                  114,
                  51,
                  12,
                  7
                ])] ==
                null
            ? null
            : tiSUpmbDNemab.fromJson(pY4RCFbEwMAS[_obfStr(<int>[
                14,
                173,
                210,
                163,
                255,
                54,
                185,
                42,
                63,
                159,
                153,
                45
              ], <int>[
                246,
                175,
                108,
                248,
                231,
                77,
                156,
                109
              ], <int>[
                181,
                177,
                239,
                245,
                232,
                166,
                234,
                50,
                132,
                178,
                121,
                7,
                166,
                155,
                41,
                26
              ])] as Map<String, dynamic>),
        aggCoinMap: pY4RCFbEwMAS[_obfStr(<int>[
                  113,
                  106,
                  24,
                  76,
                  69,
                  2,
                  66,
                  0,
                  30,
                  167,
                  221,
                  238
                ], <int>[
                  253,
                  174,
                  103,
                  190,
                  189,
                  174,
                  11,
                  195,
                  143,
                  142,
                  211,
                  105
                ], <int>[
                  148,
                  0,
                  136,
                  67,
                  91,
                  37,
                  152,
                  163,
                  221,
                  184,
                  172,
                  58,
                  255,
                  95,
                  136,
                  31
                ])] ==
                null
            ? null
            : tiSUpmbDNemab.fromJson(pY4RCFbEwMAS[_obfStr(<int>[
                69,
                167,
                38,
                76,
                153,
                185,
                89,
                9,
                36,
                124,
                236,
                188
              ], <int>[
                164,
                16,
                48,
                185,
                148,
                99,
                157,
                154,
                96,
                139,
                220,
                239
              ], <int>[
                184,
                203,
                90,
                159,
                94,
                8,
                216,
                135,
                65,
                227,
                62,
                84,
                91,
                137,
                96,
                220
              ])] as Map<String, dynamic>),
        pointUsdMoney: pY4RCFbEwMAS[_obfStr(<int>[
              166,
              207,
              131,
              136,
              227,
              6,
              62,
              73,
              237,
              183,
              187,
              217
            ], <int>[
              187,
              168,
              212,
              233,
              114,
              38,
              241,
              146,
              132,
              207,
              129,
              112,
              27,
              177,
              55
            ], <int>[
              208,
              197,
              93,
              197,
              28,
              25,
              110,
              123,
              243,
              96,
              136,
              131,
              147,
              150,
              19,
              212
            ])] as num? ??
            0,
        pointUsdMoneyDesc: (pY4RCFbEwMAS[_obfStr(<int>[
              243,
              135,
              80,
              81,
              145,
              76,
              165,
              91,
              82,
              3,
              54,
              36
            ], <int>[
              245,
              26,
              144,
              43,
              116,
              31,
              193,
              76,
              35,
              208,
              204,
              218,
              88,
              232,
              17,
              111,
              214,
              164,
              75,
              123
            ], <int>[
              62,
              131,
              218,
              15,
              96,
              62,
              4,
              203,
              143,
              56,
              208,
              71,
              92,
              12,
              22,
              53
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
