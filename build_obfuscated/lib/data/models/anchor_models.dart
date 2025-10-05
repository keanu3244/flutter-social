// Models converted from provided TypeScript types for Anchor APIs
import 'status_models.dart';
export 'status_models.dart';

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

// Enums
// 拉黑操作类型（增强枚举）
enum e5uyFWblL2v9 {
  ev7yjCVbDueA5(1),
  evh8fF4PEyvc(2);

  final int code;
  const e5uyFWblL2v9(this.code);

  static e5uyFWblL2v9 fromCode(int p3MlGW0b232) {
    switch (p3MlGW0b232) {
      case 1:
        return e5uyFWblL2v9.ev7yjCVbDueA5;
      case 2:
      default:
        return e5uyFWblL2v9.evh8fF4PEyvc;
    }
  }
}

enum eWIOASbRCsQcb {
  evn3RaNkCdIr(1),
  ev7pox6bEiZRA(2),
  evcG8nhcqpoTH(3),
  evID7FMbJrTvT(4),
  eviHBgubzcjkhb(5),
  evQHmrzeZriF(6),
  ev3HfEGz7nKd(7),
  evW6Yxzj0Aov(8),
  ev9pKmfbSYmDT(9),
  // 11: 视频页顶部轮播图（对齐前端 type: 11）
  evyyON1bJqlh8(11);

  final int code;
  const eWIOASbRCsQcb(this.code);

  static eWIOASbRCsQcb fromCode(int pWdVS04V8aab) {
    if (pWdVS04V8aab <= 1) return eWIOASbRCsQcb.evn3RaNkCdIr;
    switch (pWdVS04V8aab) {
      case 2:
        return eWIOASbRCsQcb.ev7pox6bEiZRA;
      case 3:
        return eWIOASbRCsQcb.evcG8nhcqpoTH;
      case 4:
        return eWIOASbRCsQcb.evID7FMbJrTvT;
      case 5:
        return eWIOASbRCsQcb.eviHBgubzcjkhb;
      case 6:
        return eWIOASbRCsQcb.evQHmrzeZriF;
      case 7:
        return eWIOASbRCsQcb.ev3HfEGz7nKd;
      case 8:
        return eWIOASbRCsQcb.evW6Yxzj0Aov;
      case 9:
        return eWIOASbRCsQcb.ev9pKmfbSYmDT;
      case 11:
        return eWIOASbRCsQcb.evyyON1bJqlh8;
      default:
        // 未知类型：尽量回退为首页 Banner，以避免崩溃
        return eWIOASbRCsQcb.evn3RaNkCdIr;
    }
  }
}

enum ed2VOT9Nfi7 {
  evB9AIqcC2Dyf(0),
  evr7I4MbIogoF(1),
  evtGozzpcSOP(2);

  final int code; // 0=默认,1=英语,2=阿语
  const ed2VOT9Nfi7(this.code);

  static ed2VOT9Nfi7 fromCode(int pQUlDn35FOB) {
    if (pQUlDn35FOB <= 0) return ed2VOT9Nfi7.evB9AIqcC2Dyf;
    if (pQUlDn35FOB == 1) return ed2VOT9Nfi7.evr7I4MbIogoF;
    return ed2VOT9Nfi7.evtGozzpcSOP; // >=2 归为阿语
  }
}

// Activity config
enum eGN0suc3Xvyjb {
  evL9hxZbO37uD(1),
  evDQ9dXbDh51i(2),
  evEyXDqqur9t(3),
  evlBbZebeiMC0(4);

  final int code; // 1..4
  const eGN0suc3Xvyjb(this.code);

  static eGN0suc3Xvyjb fromCode(int pRHdbI0QbwY) {
    if (pRHdbI0QbwY <= 1) return eGN0suc3Xvyjb.evL9hxZbO37uD;
    switch (pRHdbI0QbwY) {
      case 2:
        return eGN0suc3Xvyjb.evDQ9dXbDh51i;
      case 3:
        return eGN0suc3Xvyjb.evEyXDqqur9t;
      default:
        return eGN0suc3Xvyjb.evlBbZebeiMC0; // >=4 归为 game
    }
  }
}

// ClientShowStatus 已抽离至 status_models.dart

class tjhcIFxycf7 {
  final num id;
  final String entranceName;
  final String entrancePic;
  final eGN0suc3Xvyjb jmpType;
  final String jmpUrl;
  final num priority;
  final num startTime;
  final num endTime;
  final num type;

  tjhcIFxycf7({
    required this.id,
    required this.entranceName,
    required this.entrancePic,
    required this.jmpType,
    required this.jmpUrl,
    required this.priority,
    required this.startTime,
    required this.endTime,
    required this.type,
  });

  factory tjhcIFxycf7.fromJson(Map<String, dynamic> pt8DqQbFpGcS) =>
      tjhcIFxycf7(
        id: pt8DqQbFpGcS[_obfStr(<int>[
              248,
              1,
              78,
              213,
              51,
              126,
              64,
              68,
              213,
              85,
              19,
              235
            ], <int>[
              153,
              82
            ], <int>[
              73,
              113,
              253,
              79,
              158,
              160,
              55,
              71,
              21,
              193,
              227,
              45,
              187,
              13,
              75,
              15
            ])] as num? ??
            0,
        entranceName: (pt8DqQbFpGcS[_obfStr(<int>[
              180,
              214,
              51,
              12,
              10,
              140,
              170,
              241,
              186,
              155,
              33,
              128
            ], <int>[
              81,
              230,
              117,
              11,
              26,
              175,
              180,
              250,
              48,
              99,
              200,
              79,
              247
            ], <int>[
              125,
              58,
              205,
              186,
              19,
              137,
              198,
              7,
              61,
              43,
              164,
              172,
              92,
              151,
              123,
              42
            ])] ??
            '') as String,
        entrancePic: (pt8DqQbFpGcS[_obfStr(<int>[
              69,
              171,
              4,
              19,
              182,
              99,
              205,
              234,
              111,
              130,
              240,
              139
            ], <int>[
              174,
              193,
              79,
              30,
              194,
              168,
              9,
              181,
              162,
              223,
              155,
              79
            ], <int>[
              73,
              246,
              79,
              34,
              203,
              27,
              8,
              133,
              250,
              35,
              40,
              52,
              11,
              59,
              207,
              215
            ])] ??
            '') as String,
        jmpType: eGN0suc3Xvyjb.fromCode((pt8DqQbFpGcS[_obfStr(<int>[
                  112,
                  7,
                  128,
                  236,
                  35,
                  241,
                  154,
                  225,
                  228,
                  12,
                  46,
                  48
                ], <int>[
                  31,
                  121,
                  4,
                  114,
                  44,
                  241,
                  96,
                  138
                ], <int>[
                  31,
                  57,
                  109,
                  111,
                  180,
                  189,
                  118,
                  132,
                  145,
                  38,
                  122,
                  192,
                  166,
                  239,
                  14,
                  171
                ])] as num? ??
                1)
            .toInt()),
        jmpUrl: (pt8DqQbFpGcS[_obfStr(<int>[
              113,
              186,
              205,
              35,
              18,
              7,
              215,
              144,
              218,
              86,
              61,
              83
            ], <int>[
              166,
              147,
              194,
              56,
              98,
              38,
              233
            ], <int>[
              84,
              132,
              218,
              182,
              26,
              77,
              42,
              162,
              155,
              232,
              30,
              17,
              223,
              240,
              250,
              240
            ])] ??
            '') as String,
        priority: pt8DqQbFpGcS[_obfStr(<int>[
              34,
              218,
              75,
              103,
              25,
              162,
              25,
              53,
              192,
              181,
              140,
              142
            ], <int>[
              65,
              239,
              238,
              109,
              250,
              21,
              1,
              250
            ], <int>[
              241,
              162,
              109,
              244,
              67,
              173,
              185,
              186,
              174,
              2,
              13,
              56,
              119,
              25,
              61,
              99
            ])] as num? ??
            0,
        startTime: pt8DqQbFpGcS[_obfStr(<int>[
              127,
              184,
              114,
              39,
              240,
              254,
              34,
              239,
              160,
              98,
              146,
              225
            ], <int>[
              52,
              243,
              56,
              204,
              84,
              122,
              13,
              74,
              161,
              87
            ], <int>[
              121,
              90,
              86,
              191,
              129,
              173,
              0,
              212,
              74,
              216,
              117,
              214,
              31,
              3,
              75,
              19
            ])] as num? ??
            0,
        endTime: pt8DqQbFpGcS[_obfStr(<int>[
              159,
              125,
              46,
              59,
              98,
              41,
              88,
              41,
              76,
              172,
              33,
              149
            ], <int>[
              202,
              93,
              72,
              241,
              46,
              233,
              223,
              143
            ], <int>[
              189,
              110,
              14,
              189,
              204,
              83,
              44,
              26,
              28,
              156,
              73,
              196,
              68,
              142,
              11,
              4
            ])] as num? ??
            0,
        type: pt8DqQbFpGcS[_obfStr(<int>[
              190,
              165,
              63,
              222,
              71,
              11,
              12,
              239,
              205,
              225,
              40,
              135
            ], <int>[
              11,
              55,
              184,
              8
            ], <int>[
              158,
              129,
              142,
              67,
              62,
              103,
              98,
              80,
              60,
              51,
              244,
              111,
              209,
              123,
              77,
              26
            ])] as num? ??
            0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'entrance_name': entranceName,
        'entrance_pic': entrancePic,
        'jmp_type': jmpType.code,
        'jmp_url': jmpUrl,
        'priority': priority,
        'start_time': startTime,
        'end_time': endTime,
        'type': type,
      };
}

class t8QIu4bQe83gb {
  final List<tjhcIFxycf7> list;

  t8QIu4bQe83gb({required this.list});

  factory t8QIu4bQe83gb.fromJson(Map<String, dynamic> pz71uqbm1J4Q) {
    final l7253gDyCqt = (pz71uqbm1J4Q[_obfStr(<int>[
              64,
              249,
              24,
              221,
              161,
              175,
              142,
              50,
              254,
              238,
              144,
              237
            ], <int>[
              20,
              153,
              124,
              123
            ], <int>[
              187,
              111,
              111,
              20,
              229,
              55,
              14,
              185,
              213,
              247,
              31,
              146,
              176,
              192,
              40,
              150
            ])] as List<dynamic>? ??
            [])
        .map((ph7gkmUGUhfb) =>
            tjhcIFxycf7.fromJson(ph7gkmUGUhfb as Map<String, dynamic>))
        .toList();
    return t8QIu4bQe83gb(list: l7253gDyCqt);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((pndwoQbBWfYy) => pndwoQbBWfYy.toJson()).toList()};
}

// Greet list models
class tgfZ8bbfJBFw {
  final List<twup3xbmd9RK> replies;

  tgfZ8bbfJBFw({required this.replies});

  factory tgfZ8bbfJBFw.fromJson(Map<String, dynamic> psSeCJQeMWS) {
    final lGhAXpbPLKis = (psSeCJQeMWS[_obfStr(<int>[
              120,
              13,
              40,
              99,
              140,
              126,
              19,
              115,
              30,
              95,
              139,
              219
            ], <int>[
              132,
              171,
              110,
              255,
              171,
              5,
              63
            ], <int>[
              238,
              169,
              92,
              253,
              150,
              239,
              3,
              154,
              51,
              58,
              127,
              90,
              15,
              52,
              209,
              114
            ])] as List<dynamic>? ??
            [])
        .map((pKC2LZbs8fM4) =>
            twup3xbmd9RK.fromJson(pKC2LZbs8fM4 as Map<String, dynamic>))
        .toList();
    return tgfZ8bbfJBFw(replies: lGhAXpbPLKis);
  }

  Map<String, dynamic> toJson() =>
      {'replies': replies.map((p3CbGYMflHZ) => p3CbGYMflHZ.toJson()).toList()};
}

class twup3xbmd9RK {
  final String audioUrl;
  final String coverImageUrl;
  final num duration;
  final num greet;
  final num id;
  final String mediaUrl;
  final num status;
  final String text;

  twup3xbmd9RK({
    required this.audioUrl,
    required this.coverImageUrl,
    required this.duration,
    required this.greet,
    required this.id,
    required this.mediaUrl,
    required this.status,
    required this.text,
  });

  factory twup3xbmd9RK.fromJson(Map<String, dynamic> pMBoUYx7Vat) =>
      twup3xbmd9RK(
        audioUrl: (pMBoUYx7Vat[_obfStr(<int>[
              122,
              178,
              159,
              200,
              243,
              235,
              155,
              76,
              84,
              76,
              52,
              123
            ], <int>[
              207,
              228,
              72,
              243,
              228,
              201,
              46,
              181,
              199
            ], <int>[
              156,
              25,
              229,
              34,
              255,
              254,
              152,
              52,
              193,
              225,
              128,
              192,
              51,
              36,
              27,
              246
            ])] ??
            '') as String,
        coverImageUrl: (pMBoUYx7Vat[_obfStr(<int>[
              96,
              82,
              0,
              188,
              114,
              202,
              218,
              159,
              64,
              98,
              235,
              178
            ], <int>[
              61,
              215,
              61,
              185,
              18,
              167,
              236,
              214,
              59,
              4,
              225,
              214,
              122,
              168,
              204
            ], <int>[
              122,
              252,
              140,
              171,
              80,
              8,
              196,
              141,
              87,
              199,
              206,
              139,
              231,
              254,
              91,
              240
            ])] ??
            '') as String,
        duration: pMBoUYx7Vat[_obfStr(<int>[
              247,
              206,
              154,
              115,
              105,
              16,
              128,
              211,
              192,
              21,
              246,
              246
            ], <int>[
              142,
              19,
              8,
              104,
              102,
              200,
              88,
              244
            ], <int>[
              83,
              211,
              238,
              143,
              200,
              86,
              245,
              82,
              57,
              184,
              1,
              2,
              128,
              63,
              60,
              252
            ])] as num? ??
            0,
        greet: pMBoUYx7Vat[_obfStr(<int>[
              148,
              160,
              190,
              44,
              207,
              11,
              210,
              191,
              211,
              86,
              184,
              200
            ], <int>[
              141,
              167,
              110,
              208,
              162
            ], <int>[
              32,
              166,
              20,
              211,
              57,
              215,
              12,
              156,
              54,
              119,
              240,
              36,
              145,
              98,
              12,
              246
            ])] as num? ??
            0,
        id: pMBoUYx7Vat[_obfStr(<int>[
              9,
              123,
              34,
              235,
              60,
              190,
              125,
              117,
              36,
              227,
              236,
              61
            ], <int>[
              114,
              139
            ], <int>[
              199,
              49,
              15,
              21,
              115,
              169,
              180,
              39,
              188,
              232,
              167,
              154,
              227,
              192,
              197,
              11
            ])] as num? ??
            0,
        mediaUrl: (pMBoUYx7Vat[_obfStr(<int>[
              7,
              159,
              224,
              221,
              246,
              179,
              31,
              19,
              81,
              6,
              211,
              22
            ], <int>[
              245,
              29,
              229,
              205,
              208,
              30,
              25,
              118,
              179
            ], <int>[
              127,
              23,
              44,
              77,
              71,
              202,
              175,
              41,
              10,
              73,
              196,
              1,
              195,
              42,
              205,
              219
            ])] ??
            '') as String,
        status: pMBoUYx7Vat[_obfStr(<int>[
              196,
              22,
              187,
              222,
              73,
              63,
              176,
              197,
              234,
              183,
              94,
              29
            ], <int>[
              81,
              8,
              81,
              255,
              59,
              90
            ], <int>[
              3,
              65,
              77,
              39,
              25,
              21,
              170,
              83,
              40,
              212,
              63,
              159,
              112,
              127,
              150,
              68
            ])] as num? ??
            0,
        text: (pMBoUYx7Vat[_obfStr(<int>[
              44,
              251,
              223,
              80,
              220,
              210,
              56,
              60,
              11,
              3,
              75,
              191
            ], <int>[
              133,
              209,
              23,
              113
            ], <int>[
              123,
              164,
              68,
              52,
              187,
              45,
              104,
              150,
              228,
              111,
              135,
              120,
              222,
              23,
              204,
              51
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'audio_url': audioUrl,
        'cover_image_url': coverImageUrl,
        'duration': duration,
        'greet': greet,
        'id': id,
        'media_url': mediaUrl,
        'status': status,
        'text': text,
      };
}

// Check block
class tQ4eEmc8AuRm {
  final bool isBlack;

  tQ4eEmc8AuRm({required this.isBlack});

  factory tQ4eEmc8AuRm.fromJson(Map<String, dynamic> pL9WoHqtPUv) =>
      tQ4eEmc8AuRm(
          isBlack: (pL9WoHqtPUv[_obfStr(<int>[
                225,
                191,
                153,
                110,
                39,
                246,
                10,
                37,
                106,
                26,
                193,
                35
              ], <int>[
                130,
                28,
                61,
                30,
                221,
                129,
                178,
                143
              ], <int>[
                192,
                247,
                180,
                134,
                234,
                91,
                233,
                126,
                84,
                44,
                75,
                96,
                33,
                102,
                252,
                196
              ])] ??
              false) as bool);

  Map<String, dynamic> toJson() => {'is_black': isBlack};
}

// Recommend list models
class tLrVa3LPDE5 {
  final List<tNUvzSoYewV> list;

  tLrVa3LPDE5({required this.list});

  factory tLrVa3LPDE5.fromJson(Map<String, dynamic> puJnZOb893to) {
    final l0b1hVblgwLG = (puJnZOb893to[_obfStr(<int>[
              88,
              149,
              172,
              78,
              44,
              237,
              255,
              178,
              11,
              221,
              185,
              38
            ], <int>[
              39,
              172,
              108,
              217
            ], <int>[
              30,
              165,
              54,
              70,
              18,
              159,
              188,
              133,
              145,
              7,
              172,
              14,
              93,
              7,
              172,
              194
            ])] as List<dynamic>? ??
            [])
        .map((pBpKumbk7yap) =>
            tNUvzSoYewV.fromJson(pBpKumbk7yap as Map<String, dynamic>))
        .toList();
    return tLrVa3LPDE5(list: l0b1hVblgwLG);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((pk8jIhbOacY6) => pk8jIhbOacY6.toJson()).toList()};
}

class tNUvzSoYewV {
  final num age;
  final tMyCwtBSyUT? backgroundWall;
  final String birth;
  final bool? call;
  final tN5feUb1Zo7A? charmLevel;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final num gender;
  final num goodId;
  final tXVYYPCOcyX? headFrame;
  final bool isOfficial;
  final bool isSendGreet;
  final bool isSocialAnchor;
  final num level;
  final String nick;
  final num onlineTs;
  final String portrait;
  final tS4E1gezfRV? roomCard;
  final t7vcGipJ8BG? roomFrame;
  final t0N7plbN9wpU? soundPattern;
  final List<tDxC6MbPPiEk> titlePlaque;
  final num uid;
  final tXNEZ5CYjNl? vehicle;
  final tdKbGDb970Tbb? wealthLevel;
  final tSrXPsciX6q? clientShow; // 客户端展示状态

  tNUvzSoYewV({
    required this.age,
    required this.backgroundWall,
    required this.birth,
    required this.call,
    required this.charmLevel,
    required this.countryCode,
    required this.countryFlag,
    required this.countryName,
    required this.cv,
    required this.description,
    required this.gender,
    required this.goodId,
    required this.headFrame,
    required this.isOfficial,
    required this.isSendGreet,
    required this.isSocialAnchor,
    required this.level,
    required this.nick,
    required this.onlineTs,
    required this.portrait,
    required this.roomCard,
    required this.roomFrame,
    required this.soundPattern,
    required this.titlePlaque,
    required this.uid,
    required this.vehicle,
    required this.wealthLevel,
    required this.clientShow,
  });

  factory tNUvzSoYewV.fromJson(Map<String, dynamic> pE9F8Eblr7keb) =>
      tNUvzSoYewV(
        age: pE9F8Eblr7keb[_obfStr(<int>[
              205,
              45,
              124,
              105,
              28,
              46,
              133,
              90,
              150,
              110,
              38,
              16
            ], <int>[
              169,
              122,
              24
            ], <int>[
              242,
              230,
              67,
              61,
              149,
              209,
              9,
              181,
              196,
              253,
              187,
              228,
              109,
              160,
              10,
              74
            ])] as num? ??
            0,
        backgroundWall: pE9F8Eblr7keb[_obfStr(<int>[
                  139,
                  158,
                  141,
                  69,
                  99,
                  104,
                  119,
                  57,
                  220,
                  135,
                  185,
                  149
                ], <int>[
                  115,
                  219,
                  123,
                  167,
                  172,
                  62,
                  111,
                  33,
                  251,
                  119,
                  87,
                  181,
                  171,
                  228,
                  126
                ], <int>[
                  178,
                  61,
                  177,
                  252,
                  82,
                  66,
                  213,
                  31,
                  125,
                  237,
                  196,
                  235,
                  238,
                  110,
                  206,
                  84
                ])] ==
                null
            ? null
            : tMyCwtBSyUT.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                126,
                68,
                42,
                39,
                215,
                243,
                183,
                218,
                76,
                250,
                122,
                132
              ], <int>[
                103,
                209,
                140,
                133,
                21,
                69,
                28,
                116,
                66,
                13,
                47,
                51,
                223,
                209,
                76
              ], <int>[
                182,
                73,
                4,
                61,
                233,
                189,
                45,
                52,
                184,
                205,
                159,
                185,
                21,
                217,
                120,
                40
              ])] as Map<String, dynamic>),
        birth: (pE9F8Eblr7keb[_obfStr(<int>[
              126,
              210,
              27,
              58,
              232,
              162,
              49,
              121,
              175,
              124,
              109,
              131
            ], <int>[
              242,
              135,
              38,
              10,
              21
            ], <int>[
              204,
              116,
              84,
              21,
              154,
              159,
              30,
              86,
              22,
              79,
              26,
              1,
              98,
              68,
              226,
              30
            ])] ??
            '') as String,
        call: pE9F8Eblr7keb[_obfStr(<int>[
          61,
          195,
          8,
          59,
          225,
          28,
          79,
          149,
          161,
          27,
          27,
          184
        ], <int>[
          27,
          164,
          232,
          190
        ], <int>[
          63,
          186,
          60,
          181,
          162,
          189,
          224,
          52,
          180,
          3,
          71,
          187,
          99,
          187,
          134,
          198
        ])] as bool?,
        charmLevel: pE9F8Eblr7keb[_obfStr(<int>[
                  20,
                  52,
                  53,
                  211,
                  145,
                  94,
                  190,
                  160,
                  95,
                  210,
                  225,
                  180
                ], <int>[
                  95,
                  140,
                  219,
                  228,
                  115,
                  49,
                  230,
                  136,
                  213,
                  217,
                  158
                ], <int>[
                  244,
                  216,
                  157,
                  175,
                  91,
                  85,
                  27,
                  13,
                  149,
                  178,
                  63,
                  43,
                  46,
                  25,
                  255,
                  71
                ])] ==
                null
            ? null
            : tN5feUb1Zo7A.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                16,
                109,
                142,
                253,
                222,
                215,
                227,
                169,
                54,
                97,
                106,
                207
              ], <int>[
                199,
                174,
                101,
                118,
                1,
                191,
                23,
                183,
                8,
                81,
                162
              ], <int>[
                191,
                80,
                216,
                3,
                84,
                28,
                62,
                116,
                29,
                29,
                88,
                118,
                232,
                164,
                85,
                147
              ])] as Map<String, dynamic>),
        countryCode: (pE9F8Eblr7keb[_obfStr(<int>[
              75,
              6,
              254,
              132,
              80,
              62,
              24,
              32,
              178,
              33,
              223,
              52
            ], <int>[
              145,
              35,
              156,
              170,
              221,
              107,
              36,
              127,
              164,
              37,
              38,
              89
            ], <int>[
              119,
              62,
              247,
              44,
              138,
              64,
              3,
              136,
              55,
              44,
              116,
              255,
              58,
              152,
              29,
              154
            ])] ??
            '') as String,
        countryFlag: (pE9F8Eblr7keb[_obfStr(<int>[
              233,
              195,
              42,
              50,
              212,
              43,
              69,
              120,
              230,
              108,
              62,
              182
            ], <int>[
              109,
              21,
              50,
              228,
              150,
              210,
              194,
              101,
              207,
              253,
              227,
              37
            ], <int>[
              51,
              134,
              85,
              150,
              166,
              125,
              197,
              199,
              42,
              138,
              206,
              87,
              122,
              167,
              223,
              32
            ])] ??
            '') as String,
        countryName: (pE9F8Eblr7keb[_obfStr(<int>[
              240,
              115,
              157,
              146,
              90,
              132,
              91,
              195,
              19,
              249,
              187,
              73
            ], <int>[
              141,
              249,
              14,
              98,
              146,
              155,
              8,
              86,
              238,
              34,
              39,
              107
            ], <int>[
              254,
              186,
              165,
              191,
              188,
              54,
              240,
              95,
              167,
              14,
              137,
              184,
              45,
              242,
              52,
              241
            ])] ??
            '') as String,
        cv: (pE9F8Eblr7keb[_obfStr(<int>[
              152,
              106,
              160,
              158,
              148,
              139,
              87,
              232,
              129,
              230,
              169,
              213
            ], <int>[
              236,
              144
            ], <int>[
              56,
              14,
              7,
              61,
              129,
              37,
              175,
              108,
              238,
              251,
              1,
              242,
              34,
              34,
              196,
              191
            ])] ??
            '') as String,
        description: (pE9F8Eblr7keb[_obfStr(<int>[
              93,
              50,
              199,
              29,
              134,
              166,
              228,
              134,
              214,
              192,
              23,
              107
            ], <int>[
              17,
              214,
              170,
              62,
              228,
              218,
              241,
              82,
              105,
              174,
              168
            ], <int>[
              28,
              18,
              150,
              155,
              97,
              219,
              164,
              217,
              207,
              235,
              28,
              24,
              145,
              80,
              20,
              247
            ])] ??
            '') as String,
        gender: pE9F8Eblr7keb[_obfStr(<int>[
              88,
              159,
              17,
              59,
              175,
              90,
              164,
              174,
              79,
              231,
              165,
              0
            ], <int>[
              216,
              174,
              12,
              41,
              123,
              58
            ], <int>[
              190,
              172,
              63,
              8,
              89,
              1,
              214,
              247,
              156,
              140,
              126,
              4,
              222,
              236,
              30,
              114
            ])] as num? ??
            0,
        goodId: pE9F8Eblr7keb[_obfStr(<int>[
              35,
              144,
              254,
              68,
              2,
              232,
              200,
              196,
              173,
              221,
              11,
              73
            ], <int>[
              152,
              145,
              236,
              254,
              176,
              80,
              93
            ], <int>[
              234,
              148,
              197,
              132,
              185,
              34,
              4,
              247,
              150,
              51,
              159,
              78,
              237,
              135,
              46,
              195
            ])] as num? ??
            0,
        headFrame: pE9F8Eblr7keb[_obfStr(<int>[
                  133,
                  95,
                  83,
                  159,
                  239,
                  239,
                  67,
                  252,
                  158,
                  210,
                  250,
                  172
                ], <int>[
                  223,
                  176,
                  73,
                  46,
                  38,
                  235,
                  56,
                  4,
                  172,
                  240
                ], <int>[
                  211,
                  214,
                  197,
                  93,
                  229,
                  102,
                  200,
                  241,
                  18,
                  235,
                  17,
                  106,
                  202,
                  200,
                  44,
                  200
                ])] ==
                null
            ? null
            : tXVYYPCOcyX.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                83,
                48,
                241,
                228,
                238,
                146,
                22,
                184,
                72,
                30,
                36,
                187
              ], <int>[
                225,
                181,
                73,
                187,
                134,
                213,
                164,
                232,
                153,
                46
              ], <int>[
                243,
                95,
                203,
                230,
                245,
                180,
                28,
                122,
                214,
                141,
                188,
                152,
                61,
                162,
                218,
                112
              ])] as Map<String, dynamic>),
        isOfficial: (pE9F8Eblr7keb[_obfStr(<int>[
              138,
              135,
              207,
              242,
              234,
              117,
              137,
              200,
              149,
              95,
              159,
              184
            ], <int>[
              200,
              241,
              30,
              233,
              116,
              110,
              156,
              160,
              96,
              170,
              196
            ], <int>[
              56,
              145,
              51,
              55,
              132,
              187,
              17,
              80,
              254,
              160,
              148,
              14,
              224,
              46,
              46,
              219
            ])] ??
            false) as bool,
        isSendGreet: (pE9F8Eblr7keb[_obfStr(<int>[
              179,
              185,
              209,
              186,
              218,
              148,
              76,
              64,
              52,
              212,
              69,
              172
            ], <int>[
              109,
              27,
              8,
              193,
              151,
              32,
              78,
              122,
              198,
              89,
              44,
              64,
              178
            ], <int>[
              219,
              133,
              7,
              116,
              29,
              78,
              182,
              123,
              76,
              54,
              193,
              81,
              62,
              160,
              125,
              118
            ])] ??
            false) as bool,
        isSocialAnchor: (pE9F8Eblr7keb[_obfStr(<int>[
              114,
              157,
              37,
              53,
              41,
              64,
              97,
              20,
              40,
              205,
              181,
              6
            ], <int>[
              58,
              121,
              101,
              23,
              196,
              174,
              51,
              76,
              149,
              93,
              197,
              51,
              152,
              161,
              129,
              42
            ], <int>[
              29,
              165,
              155,
              95,
              22,
              233,
              140,
              36,
              146,
              40,
              186,
              116,
              134,
              175,
              73,
              94
            ])] ??
            false) as bool,
        level: pE9F8Eblr7keb[_obfStr(<int>[
              230,
              141,
              189,
              124,
              126,
              62,
              119,
              73,
              13,
              187,
              99,
              77
            ], <int>[
              125,
              223,
              38,
              223,
              105
            ], <int>[
              36,
              245,
              184,
              198,
              254,
              33,
              188,
              24,
              45,
              126,
              2,
              29,
              20,
              92,
              185,
              147
            ])] as num? ??
            0,
        nick: (pE9F8Eblr7keb[_obfStr(<int>[
              136,
              108,
              232,
              184,
              153,
              9,
              83,
              112,
              130,
              157,
              199,
              239
            ], <int>[
              114,
              17,
              45,
              217
            ], <int>[
              71,
              71,
              216,
              74,
              91,
              253,
              188,
              31,
              3,
              29,
              70,
              80,
              45,
              199,
              65,
              194
            ])] ??
            '') as String,
        onlineTs: pE9F8Eblr7keb[_obfStr(<int>[
              10,
              244,
              138,
              159,
              129,
              12,
              128,
              119,
              55,
              108,
              25,
              121
            ], <int>[
              92,
              50,
              206,
              118,
              81,
              6,
              11,
              28,
              59
            ], <int>[
              133,
              223,
              193,
              96,
              65,
              179,
              131,
              70,
              117,
              34,
              211,
              56,
              198,
              185,
              113,
              93
            ])] as num? ??
            0,
        portrait: (pE9F8Eblr7keb[_obfStr(<int>[
              232,
              95,
              232,
              225,
              13,
              126,
              242,
              176,
              27,
              88,
              45,
              128
            ], <int>[
              213,
              38,
              177,
              103,
              211,
              122,
              148,
              54
            ], <int>[
              42,
              176,
              35,
              172,
              69,
              108,
              209,
              78,
              91,
              2,
              53,
              193,
              240,
              5,
              33,
              37
            ])] ??
            '') as String,
        roomCard: pE9F8Eblr7keb[_obfStr(<int>[
                  178,
                  179,
                  36,
                  97,
                  151,
                  223,
                  153,
                  60,
                  114,
                  1,
                  65,
                  141
                ], <int>[
                  73,
                  137,
                  40,
                  36,
                  161,
                  179,
                  151,
                  140,
                  2
                ], <int>[
                  136,
                  15,
                  154,
                  197,
                  131,
                  86,
                  93,
                  244,
                  135,
                  194,
                  238,
                  15,
                  28,
                  137,
                  209,
                  196
                ])] ==
                null
            ? null
            : tS4E1gezfRV.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                26,
                199,
                15,
                126,
                218,
                154,
                209,
                207,
                17,
                237,
                207,
                230
              ], <int>[
                230,
                247,
                185,
                216,
                250,
                109,
                33,
                164,
                29
              ], <int>[
                13,
                187,
                146,
                61,
                28,
                106,
                247,
                107,
                55,
                20,
                155,
                10,
                3,
                109,
                50,
                247
              ])] as Map<String, dynamic>),
        roomFrame: pE9F8Eblr7keb[_obfStr(<int>[
                  187,
                  191,
                  225,
                  90,
                  207,
                  156,
                  180,
                  12,
                  154,
                  76,
                  20,
                  100
                ], <int>[
                  129,
                  1,
                  147,
                  65,
                  85,
                  47,
                  168,
                  105,
                  94,
                  177
                ], <int>[
                  15,
                  151,
                  248,
                  176,
                  108,
                  73,
                  203,
                  130,
                  93,
                  178,
                  134,
                  132,
                  115,
                  184,
                  61,
                  130
                ])] ==
                null
            ? null
            : t7vcGipJ8BG.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                26,
                2,
                111,
                237,
                5,
                7,
                150,
                121,
                82,
                215,
                252,
                24
              ], <int>[
                28,
                57,
                205,
                46,
                238,
                35,
                227,
                221,
                72,
                78
              ], <int>[
                68,
                221,
                254,
                99,
                197,
                175,
                203,
                94,
                251,
                75,
                155,
                130,
                46,
                206,
                234,
                138
              ])] as Map<String, dynamic>),
        soundPattern: pE9F8Eblr7keb[_obfStr(<int>[
                  195,
                  71,
                  151,
                  217,
                  156,
                  157,
                  15,
                  70,
                  171,
                  181,
                  76,
                  185
                ], <int>[
                  83,
                  145,
                  231,
                  207,
                  165,
                  48,
                  83,
                  92,
                  33,
                  89,
                  97,
                  248,
                  140
                ], <int>[
                  253,
                  27,
                  189,
                  150,
                  195,
                  159,
                  153,
                  27,
                  65,
                  27,
                  132,
                  205,
                  117,
                  206,
                  186,
                  21
                ])] ==
                null
            ? null
            : t0N7plbN9wpU.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                110,
                62,
                107,
                46,
                140,
                201,
                90,
                240,
                19,
                2,
                182,
                28
              ], <int>[
                237,
                27,
                137,
                48,
                244,
                127,
                127,
                52,
                31,
                138,
                236,
                104,
                222
              ], <int>[
                95,
                126,
                145,
                92,
                136,
                97,
                103,
                20,
                182,
                103,
                74,
                120,
                166,
                3,
                18,
                217
              ])] as Map<String, dynamic>),
        titlePlaque: (pE9F8Eblr7keb[_obfStr(<int>[
                  65,
                  127,
                  104,
                  235,
                  234,
                  146,
                  134,
                  141,
                  73,
                  235,
                  69,
                  145
                ], <int>[
                  102,
                  142,
                  69,
                  59,
                  89,
                  233,
                  246,
                  30,
                  134,
                  177,
                  7,
                  59
                ], <int>[
                  25,
                  17,
                  104,
                  91,
                  86,
                  128,
                  42,
                  124,
                  204,
                  25,
                  0,
                  79,
                  188,
                  77,
                  5,
                  44
                ])] as List<dynamic>? ??
                [])
            .map((p4oO6yWzup7) =>
                tDxC6MbPPiEk.fromJson(p4oO6yWzup7 as Map<String, dynamic>))
            .toList(),
        uid: pE9F8Eblr7keb[_obfStr(<int>[
              209,
              147,
              117,
              5,
              234,
              132,
              14,
              25,
              49,
              140,
              74,
              3
            ], <int>[
              250,
              145,
              61
            ], <int>[
              220,
              116,
              190,
              128,
              199,
              91,
              209,
              12,
              75,
              50,
              109,
              188,
              204,
              8,
              9,
              77
            ])] as num? ??
            0,
        vehicle: pE9F8Eblr7keb[_obfStr(<int>[
                  46,
                  214,
                  6,
                  46,
                  156,
                  188,
                  228,
                  124,
                  165,
                  147,
                  211,
                  178
                ], <int>[
                  140,
                  110,
                  144,
                  24,
                  17,
                  153,
                  63
                ], <int>[
                  113,
                  202,
                  100,
                  208,
                  34,
                  29,
                  235,
                  55,
                  162,
                  169,
                  203,
                  208,
                  180,
                  13,
                  91,
                  116
                ])] ==
                null
            ? null
            : tXNEZ5CYjNl.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                55,
                120,
                27,
                173,
                183,
                242,
                69,
                172,
                38,
                146,
                49,
                28
              ], <int>[
                41,
                251,
                238,
                113,
                48,
                123,
                200
              ], <int>[
                190,
                46,
                13,
                208,
                189,
                0,
                100,
                136,
                54,
                17,
                190,
                50,
                142,
                29,
                30,
                42
              ])] as Map<String, dynamic>),
        wealthLevel: pE9F8Eblr7keb[_obfStr(<int>[
                  252,
                  162,
                  230,
                  130,
                  23,
                  193,
                  101,
                  147,
                  76,
                  75,
                  120,
                  145
                ], <int>[
                  39,
                  100,
                  103,
                  3,
                  78,
                  165,
                  218,
                  153,
                  165,
                  104,
                  193,
                  103
                ], <int>[
                  215,
                  172,
                  19,
                  1,
                  78,
                  226,
                  99,
                  2,
                  107,
                  153,
                  231,
                  86,
                  42,
                  89,
                  76,
                  199
                ])] ==
                null
            ? null
            : tdKbGDb970Tbb.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                210,
                235,
                242,
                108,
                44,
                179,
                171,
                205,
                202,
                5,
                91,
                200
              ], <int>[
                74,
                7,
                44,
                208,
                106,
                134,
                223,
                39,
                202,
                66,
                60,
                13
              ], <int>[
                215,
                181,
                155,
                138,
                11,
                219,
                64,
                130,
                90,
                85,
                55,
                128,
                230,
                59,
                247,
                237
              ])] as Map<String, dynamic>),
        clientShow: pE9F8Eblr7keb[_obfStr(<int>[
                  218,
                  185,
                  150,
                  223,
                  40,
                  235,
                  17,
                  53,
                  32,
                  247,
                  13,
                  225
                ], <int>[
                  45,
                  225,
                  130,
                  207,
                  170,
                  117,
                  21,
                  241,
                  179,
                  189,
                  49
                ], <int>[
                  192,
                  67,
                  29,
                  210,
                  206,
                  88,
                  22,
                  112,
                  11,
                  38,
                  174,
                  203,
                  139,
                  41,
                  232,
                  53
                ])] ==
                null
            ? null
            : tSrXPsciX6q.fromJson(pE9F8Eblr7keb[_obfStr(<int>[
                58,
                137,
                210,
                51,
                35,
                251,
                253,
                37,
                95,
                167,
                136,
                80
              ], <int>[
                251,
                155,
                224,
                37,
                246,
                141,
                85,
                180,
                188,
                161,
                0
              ], <int>[
                189,
                120,
                207,
                167,
                185,
                169,
                137,
                88,
                33,
                175,
                85,
                111,
                129,
                13,
                140,
                190
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'age': age,
        'background_wall': backgroundWall?.toJson(),
        'birth': birth,
        'call': call,
        'charm_level': charmLevel?.toJson(),
        'country_code': countryCode,
        'country_flag': countryFlag,
        'country_name': countryName,
        'cv': cv,
        'description': description,
        'gender': gender,
        'good_id': goodId,
        'head_frame': headFrame?.toJson(),
        'is_official': isOfficial,
        'is_send_greet': isSendGreet,
        'is_social_anchor': isSocialAnchor,
        'level': level,
        'nick': nick,
        'online_ts': onlineTs,
        'portrait': portrait,
        'room_card': roomCard?.toJson(),
        'room_frame': roomFrame?.toJson(),
        'sound_pattern': soundPattern?.toJson(),
        'title_plaque':
            titlePlaque.map((p7XvXmcjb1I9) => p7XvXmcjb1I9.toJson()).toList(),
        'uid': uid,
        'vehicle': vehicle?.toJson(),
        'wealth_level': wealthLevel?.toJson(),
        'client_show': clientShow?.toJson(),
      };
}

// StatusClientShow 已抽离至 status_models.dart

class tMyCwtBSyUT {
  final num effectType;
  final String name;
  final String previewUrl;
  final tcLkCjbboV4cb? resExtObj;
  final num resId;
  final num resImgType;
  final tlLZx3bFkv8eb? resName;
  final String url;

  tMyCwtBSyUT({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tMyCwtBSyUT.fromJson(Map<String, dynamic> phTs80bI5nGd) =>
      tMyCwtBSyUT(
        effectType: phTs80bI5nGd[_obfStr(<int>[
              164,
              76,
              140,
              89,
              232,
              7,
              222,
              132,
              255,
              157,
              240,
              54
            ], <int>[
              185,
              49,
              34,
              152,
              110,
              12,
              239,
              24,
              239,
              194,
              102
            ], <int>[
              78,
              159,
              173,
              56,
              45,
              75,
              74,
              174,
              210,
              207,
              68,
              172,
              218,
              194,
              87,
              46
            ])] as num? ??
            0,
        name: (phTs80bI5nGd[_obfStr(<int>[
              118,
              183,
              41,
              55,
              216,
              95,
              67,
              227,
              4,
              176,
              158,
              122
            ], <int>[
              99,
              87,
              64,
              130
            ], <int>[
              87,
              128,
              33,
              241,
              246,
              51,
              26,
              67,
              196,
              112,
              206,
              35,
              43,
              246,
              246,
              14
            ])] ??
            '') as String,
        previewUrl: (phTs80bI5nGd[_obfStr(<int>[
              64,
              70,
              121,
              42,
              236,
              90,
              123,
              251,
              181,
              62,
              85,
              182
            ], <int>[
              114,
              217,
              136,
              206,
              49,
              220,
              48,
              92,
              220,
              55,
              147
            ], <int>[
              179,
              20,
              63,
              235,
              40,
              78,
              250,
              187,
              184,
              168,
              190,
              148,
              246,
              118,
              160,
              151
            ])] ??
            '') as String,
        resExtObj: phTs80bI5nGd[_obfStr(<int>[
                  84,
                  91,
                  234,
                  110,
                  71,
                  170,
                  226,
                  138,
                  231,
                  250,
                  55,
                  199
                ], <int>[
                  152,
                  139,
                  180,
                  77,
                  106,
                  212,
                  30,
                  45,
                  248,
                  2,
                  60
                ], <int>[
                  216,
                  29,
                  173,
                  12,
                  228,
                  15,
                  251,
                  145,
                  186,
                  253,
                  99,
                  150,
                  150,
                  140,
                  48,
                  50
                ])] ==
                null
            ? null
            : tcLkCjbboV4cb.fromJson(phTs80bI5nGd[_obfStr(<int>[
                47,
                34,
                81,
                55,
                196,
                224,
                32,
                128,
                66,
                118,
                249,
                245
              ], <int>[
                204,
                195,
                220,
                3,
                109,
                171,
                254,
                53,
                5,
                194,
                125
              ], <int>[
                6,
                8,
                7,
                254,
                191,
                134,
                99,
                226,
                7,
                156,
                74,
                179,
                34,
                255,
                224,
                168
              ])] as Map<String, dynamic>),
        resId: phTs80bI5nGd[_obfStr(<int>[
              238,
              230,
              177,
              63,
              22,
              165,
              88,
              48,
              135,
              242,
              157,
              103
            ], <int>[
              122,
              178,
              101,
              60,
              129,
              225
            ], <int>[
              130,
              203,
              255,
              168,
              112,
              15,
              126,
              142,
              102,
              179,
              198,
              14,
              194,
              249,
              130,
              171
            ])] as num? ??
            0,
        resImgType: phTs80bI5nGd[_obfStr(<int>[
              207,
              194,
              84,
              157,
              216,
              201,
              218,
              62,
              198,
              211,
              141,
              60
            ], <int>[
              97,
              118,
              149,
              20,
              244,
              35,
              112,
              81,
              34,
              90,
              26,
              48
            ], <int>[
              30,
              163,
              56,
              95,
              148,
              66,
              168,
              114,
              14,
              173,
              76,
              52,
              151,
              96,
              45,
              196
            ])] as num? ??
            0,
        resName: phTs80bI5nGd[_obfStr(<int>[
                  16,
                  216,
                  147,
                  147,
                  165,
                  167,
                  180,
                  44,
                  64,
                  204,
                  50,
                  30
                ], <int>[
                  245,
                  56,
                  237,
                  45,
                  60,
                  38,
                  85,
                  138
                ], <int>[
                  19,
                  118,
                  239,
                  72,
                  165,
                  61,
                  158,
                  107,
                  140,
                  244,
                  141,
                  63,
                  9,
                  251,
                  71,
                  187
                ])] ==
                null
            ? null
            : tlLZx3bFkv8eb.fromJson(phTs80bI5nGd[_obfStr(<int>[
                103,
                27,
                17,
                101,
                54,
                154,
                63,
                116,
                81,
                206,
                109,
                77
              ], <int>[
                187,
                236,
                87,
                221,
                179,
                0,
                231,
                207
              ], <int>[
                110,
                48,
                165,
                154,
                208,
                127,
                132,
                151,
                144,
                118,
                215,
                83,
                66,
                76,
                136,
                103
              ])] as Map<String, dynamic>),
        url: (phTs80bI5nGd[_obfStr(<int>[
              31,
              93,
              33,
              158,
              14,
              235,
              248,
              183,
              25,
              181,
              102,
              11
            ], <int>[
              7,
              149,
              57
            ], <int>[
              221,
              23,
              255,
              99,
              144,
              175,
              30,
              197,
              85,
              20,
              113,
              37,
              9,
              189,
              130,
              10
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

class tcLkCjbboV4cb {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tcLkCjbboV4cb({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tcLkCjbboV4cb.fromJson(Map<String, dynamic> pIXuIrmkK3L) =>
      tcLkCjbboV4cb(
        floatingScreenBottomPic: (pIXuIrmkK3L[_obfStr(<int>[
              140,
              183,
              86,
              253,
              14,
              98,
              167,
              48,
              101,
              19,
              74,
              156
            ], <int>[
              186,
              188,
              204,
              182,
              21,
              31,
              90,
              86,
              79,
              93,
              249,
              103,
              21,
              194,
              218,
              37,
              64,
              96,
              64,
              188,
              116,
              36,
              255,
              92,
              90,
              206
            ], <int>[
              41,
              143,
              193,
              111,
              215,
              127,
              51,
              146,
              1,
              84,
              131,
              205,
              143,
              207,
              142,
              190
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pIXuIrmkK3L[_obfStr(<int>[
              31,
              68,
              191,
              190,
              36,
              42,
              120,
              11,
              129,
              5,
              23,
              68
            ], <int>[
              210,
              45,
              154,
              63,
              184,
              255,
              13,
              133,
              149,
              239,
              73,
              42,
              43,
              177,
              143,
              7,
              165,
              97,
              79,
              186,
              163,
              13,
              88,
              246,
              73,
              167,
              255,
              221,
              74,
              93,
              53
            ], <int>[
              133,
              253,
              78,
              185,
              123,
              156,
              161,
              15,
              137,
              37,
              86,
              31,
              147,
              150,
              223,
              203
            ])] ??
            '') as String,
        floatingScreenNickColor: (pIXuIrmkK3L[_obfStr(<int>[
              112,
              251,
              108,
              200,
              44,
              90,
              46,
              191,
              66,
              131,
              43,
              120
            ], <int>[
              197,
              224,
              59,
              98,
              211,
              80,
              41,
              42,
              21,
              57,
              118,
              82,
              217,
              161,
              248,
              131,
              198,
              210,
              120,
              98,
              89,
              81,
              116,
              248,
              217,
              251
            ], <int>[
              63,
              80,
              177,
              171,
              30,
              247,
              40,
              29,
              198,
              15,
              201,
              67,
              84,
              135,
              180,
              209
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tlLZx3bFkv8eb {
  final String ar;
  final String en;
  final String zh;

  tlLZx3bFkv8eb({required this.ar, required this.en, required this.zh});

  factory tlLZx3bFkv8eb.fromJson(Map<String, dynamic> pnwbHRy3G6A) =>
      tlLZx3bFkv8eb(
        ar: (pnwbHRy3G6A[_obfStr(<int>[
              237,
              69,
              248,
              73,
              135,
              190,
              213,
              1,
              129,
              145,
              15,
              128
            ], <int>[
              230,
              28
            ], <int>[
              80,
              15,
              129,
              170,
              217,
              209,
              40,
              96,
              205,
              189,
              178,
              177,
              246,
              86,
              222,
              28
            ])] ??
            '') as String,
        en: (pnwbHRy3G6A[_obfStr(<int>[
              47,
              233,
              81,
              45,
              84,
              30,
              146,
              125,
              111,
              252,
              19,
              98
            ], <int>[
              92,
              191
            ], <int>[
              56,
              176,
              27,
              7,
              76,
              97,
              115,
              137,
              224,
              32,
              178,
              150,
              60,
              82,
              103,
              40
            ])] ??
            '') as String,
        zh: (pnwbHRy3G6A[_obfStr(<int>[
              112,
              220,
              227,
              79,
              200,
              222,
              115,
              142,
              167,
              157,
              177,
              216
            ], <int>[
              218,
              8
            ], <int>[
              234,
              124,
              93,
              157,
              57,
              174,
              102,
              120,
              108,
              73,
              229,
              225,
              249,
              93,
              132,
              206
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tN5feUb1Zo7A {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  tN5feUb1Zo7A({
    required this.currentLevelMax,
    required this.currentLevelMin,
    required this.currentValue,
    required this.distanceNext,
    required this.level,
    required this.levelBackground,
    required this.levelIcon,
    required this.levelLabel,
    required this.uid,
  });

  factory tN5feUb1Zo7A.fromJson(Map<String, dynamic> pY7oq4bOrGY9) =>
      tN5feUb1Zo7A(
        currentLevelMax: pY7oq4bOrGY9[_obfStr(<int>[
              78,
              217,
              5,
              189,
              58,
              234,
              60,
              221,
              165,
              255,
              47,
              189
            ], <int>[
              100,
              102,
              43,
              207,
              163,
              166,
              248,
              229,
              238,
              103,
              249,
              249,
              169,
              228,
              8,
              19,
              212
            ], <int>[
              195,
              238,
              166,
              124,
              251,
              199,
              162,
              210,
              217,
              152,
              146,
              238,
              5,
              248,
              74,
              245
            ])] as num? ??
            0,
        currentLevelMin: pY7oq4bOrGY9[_obfStr(<int>[
              237,
              33,
              11,
              50,
              27,
              246,
              248,
              85,
              1,
              242,
              17,
              151
            ], <int>[
              235,
              17,
              218,
              199,
              173,
              192,
              60,
              27,
              198,
              65,
              213,
              113,
              146,
              104,
              50,
              135,
              13
            ], <int>[
              43,
              226,
              141,
              194,
              247,
              222,
              253,
              107,
              102,
              170,
              107,
              51,
              215,
              32,
              49,
              174
            ])] as num? ??
            0,
        currentValue: pY7oq4bOrGY9[_obfStr(<int>[
              88,
              125,
              182,
              234,
              35,
              52,
              208,
              61,
              212,
              148,
              24,
              186
            ], <int>[
              172,
              194,
              187,
              103,
              67,
              244,
              161,
              181,
              91,
              46,
              96,
              243,
              132
            ], <int>[
              120,
              48,
              205,
              8,
              124,
              198,
              203,
              218,
              153,
              45,
              137,
              201,
              83,
              165,
              178,
              40
            ])] as num? ??
            0,
        distanceNext: pY7oq4bOrGY9[_obfStr(<int>[
              199,
              234,
              89,
              252,
              210,
              167,
              81,
              124,
              43,
              68,
              137,
              175
            ], <int>[
              216,
              65,
              189,
              10,
              163,
              62,
              55,
              14,
              221,
              68,
              104,
              130,
              234
            ], <int>[
              3,
              137,
              1,
              41,
              153,
              22,
              131,
              137,
              201,
              108,
              221,
              162,
              117,
              158,
              224,
              161
            ])] as num? ??
            0,
        level: pY7oq4bOrGY9[_obfStr(<int>[
              250,
              232,
              237,
              185,
              221,
              101,
              215,
              102,
              52,
              59,
              56,
              239
            ], <int>[
              94,
              165,
              127,
              176,
              127
            ], <int>[
              147,
              10,
              151,
              14,
              139,
              26,
              154,
              3,
              20,
              214,
              87,
              190,
              79,
              35,
              76,
              19
            ])] as num? ??
            0,
        levelBackground: (pY7oq4bOrGY9[_obfStr(<int>[
              119,
              238,
              27,
              184,
              34,
              82,
              99,
              27,
              137,
              61,
              164,
              86
            ], <int>[
              215,
              228,
              57,
              66,
              254,
              45,
              170,
              104,
              164,
              26,
              209,
              187,
              81,
              4,
              233,
              145
            ], <int>[
              44,
              42,
              179,
              44,
              75,
              150,
              187,
              47,
              187,
              7,
              220,
              80,
              4,
              229,
              191,
              57
            ])] ??
            '') as String,
        levelIcon: (pY7oq4bOrGY9[_obfStr(<int>[
              158,
              13,
              203,
              255,
              253,
              162,
              105,
              168,
              126,
              209,
              78,
              103
            ], <int>[
              121,
              107,
              58,
              177,
              236,
              141,
              1,
              68,
              35,
              51
            ], <int>[
              175,
              83,
              30,
              61,
              161,
              63,
              225,
              45,
              241,
              148,
              58,
              76,
              163,
              136,
              74,
              33
            ])] ??
            '') as String,
        levelLabel: (pY7oq4bOrGY9[_obfStr(<int>[
              174,
              143,
              12,
              158,
              171,
              159,
              222,
              218,
              89,
              152,
              0,
              201
            ], <int>[
              82,
              223,
              17,
              100,
              70,
              150,
              49,
              236,
              52,
              105,
              148
            ], <int>[
              27,
              97,
              236,
              248,
              218,
              242,
              53,
              71,
              73,
              89,
              225,
              4,
              153,
              178,
              58,
              243
            ])] ??
            '') as String,
        uid: pY7oq4bOrGY9[_obfStr(<int>[
              127,
              62,
              224,
              232,
              250,
              214,
              20,
              101,
              34,
              190,
              244,
              69
            ], <int>[
              132,
              184,
              68
            ], <int>[
              45,
              227,
              216,
              26,
              25,
              211,
              165,
              147,
              165,
              168,
              139,
              196,
              234,
              87,
              233,
              136
            ])] as num? ??
            0,
      );

  Map<String, dynamic> toJson() => {
        'current_level_max': currentLevelMax,
        'current_level_min': currentLevelMin,
        'current_value': currentValue,
        'distance_next': distanceNext,
        'level': level,
        'level_background': levelBackground,
        'level_icon': levelIcon,
        'level_label': levelLabel,
        'uid': uid,
      };
}

class tXVYYPCOcyX {
  final num effectType;
  final String name;
  final String previewUrl;
  final t7WaYIbfCQqab? resExtObj;
  final num resId;
  final num resImgType;
  final td2Ugqrl6A0? resName;
  final String url;

  tXVYYPCOcyX({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tXVYYPCOcyX.fromJson(Map<String, dynamic> p05Btdce1y1W) =>
      tXVYYPCOcyX(
        effectType: p05Btdce1y1W[_obfStr(<int>[
              115,
              143,
              103,
              53,
              60,
              32,
              135,
              251,
              88,
              48,
              123,
              171
            ], <int>[
              153,
              189,
              70,
              192,
              31,
              185,
              185,
              238,
              139,
              164,
              134
            ], <int>[
              65,
              144,
              88,
              147,
              39,
              18,
              28,
              243,
              131,
              6,
              7,
              84,
              99,
              5,
              15,
              61
            ])] as num? ??
            0,
        name: (p05Btdce1y1W[_obfStr(<int>[
              162,
              78,
              111,
              61,
              195,
              137,
              116,
              2,
              233,
              60,
              16,
              71
            ], <int>[
              204,
              162,
              48,
              90
            ], <int>[
              66,
              56,
              121,
              113,
              2,
              33,
              117,
              56,
              3,
              216,
              59,
              84,
              227,
              179,
              187,
              166
            ])] ??
            '') as String,
        previewUrl: (p05Btdce1y1W[_obfStr(<int>[
              91,
              141,
              183,
              103,
              11,
              182,
              37,
              135,
              104,
              42,
              177,
              41
            ], <int>[
              10,
              248,
              155,
              8,
              54,
              1,
              63,
              234,
              207,
              21,
              224
            ], <int>[
              13,
              173,
              244,
              153,
              81,
              116,
              3,
              134,
              210,
              243,
              158,
              112,
              78,
              32,
              254,
              41
            ])] ??
            '') as String,
        resExtObj: p05Btdce1y1W[_obfStr(<int>[
                  99,
                  149,
                  97,
                  55,
                  253,
                  211,
                  226,
                  226,
                  203,
                  112,
                  208,
                  142
                ], <int>[
                  154,
                  52,
                  123,
                  47,
                  68,
                  174,
                  107,
                  22,
                  182,
                  221,
                  29
                ], <int>[
                  228,
                  169,
                  244,
                  142,
                  241,
                  191,
                  125,
                  27,
                  209,
                  239,
                  15,
                  2,
                  46,
                  102,
                  155,
                  56
                ])] ==
                null
            ? null
            : t7WaYIbfCQqab.fromJson(p05Btdce1y1W[_obfStr(<int>[
                88,
                7,
                9,
                26,
                92,
                1,
                42,
                198,
                54,
                41,
                24,
                205
              ], <int>[
                214,
                203,
                145,
                90,
                249,
                173,
                251,
                254,
                64,
                202,
                59
              ], <int>[
                32,
                95,
                221,
                1,
                4,
                190,
                21,
                201,
                125,
                175,
                253,
                48,
                102,
                21,
                37,
                121
              ])] as Map<String, dynamic>),
        resId: p05Btdce1y1W[_obfStr(<int>[
              81,
              237,
              155,
              99,
              182,
              84,
              131,
              95,
              209,
              1,
              69,
              207
            ], <int>[
              113,
              188,
              224,
              227,
              192,
              175
            ], <int>[
              244,
              0,
              126,
              128,
              113,
              167,
              56,
              193,
              248,
              154,
              140,
              147,
              107,
              170,
              141,
              219
            ])] as num? ??
            0,
        resImgType: p05Btdce1y1W[_obfStr(<int>[
              146,
              127,
              39,
              41,
              91,
              64,
              212,
              36,
              132,
              201,
              110,
              50
            ], <int>[
              165,
              93,
              175,
              106,
              201,
              128,
              223,
              107,
              208,
              30,
              187,
              5
            ], <int>[
              255,
              95,
              245,
              62,
              41,
              135,
              202,
              212,
              126,
              90,
              159,
              69,
              229,
              234,
              218,
              101
            ])] as num? ??
            0,
        resName: p05Btdce1y1W[_obfStr(<int>[
                  42,
                  73,
                  221,
                  97,
                  131,
                  176,
                  56,
                  109,
                  186,
                  140,
                  156,
                  76
                ], <int>[
                  173,
                  64,
                  152,
                  78,
                  149,
                  101,
                  100,
                  222
                ], <int>[
                  76,
                  90,
                  224,
                  156,
                  2,
                  128,
                  65,
                  9,
                  160,
                  174,
                  174,
                  220,
                  129,
                  57,
                  196,
                  57
                ])] ==
                null
            ? null
            : td2Ugqrl6A0.fromJson(p05Btdce1y1W[_obfStr(<int>[
                180,
                248,
                141,
                126,
                246,
                235,
                194,
                145,
                251,
                222,
                150,
                112
              ], <int>[
                64,
                109,
                45,
                116,
                127,
                109,
                89,
                145
              ], <int>[
                211,
                148,
                103,
                217,
                180,
                225,
                117,
                242,
                87,
                208,
                103,
                112,
                8,
                190,
                64,
                217
              ])] as Map<String, dynamic>),
        url: (p05Btdce1y1W[_obfStr(<int>[
              91,
              96,
              184,
              69,
              55,
              100,
              52,
              71,
              3,
              29,
              93,
              123
            ], <int>[
              233,
              93,
              101
            ], <int>[
              130,
              104,
              188,
              254,
              250,
              1,
              163,
              76,
              147,
              58,
              235,
              207,
              240,
              120,
              149,
              107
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

class t7WaYIbfCQqab {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  t7WaYIbfCQqab({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t7WaYIbfCQqab.fromJson(Map<String, dynamic> p2KQYbbiRj6O) =>
      t7WaYIbfCQqab(
        floatingScreenBottomPic: (p2KQYbbiRj6O[_obfStr(<int>[
              216,
              198,
              59,
              180,
              48,
              231,
              117,
              176,
              76,
              239,
              80,
              201
            ], <int>[
              222,
              160,
              127,
              100,
              211,
              249,
              1,
              136,
              251,
              163,
              247,
              221,
              207,
              165,
              199,
              234,
              110,
              237,
              67,
              108,
              182,
              231,
              28,
              215,
              174,
              7
            ], <int>[
              6,
              69,
              189,
              54,
              150,
              110,
              165,
              169,
              149,
              192,
              237,
              246,
              21,
              135,
              139,
              149
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p2KQYbbiRj6O[_obfStr(<int>[
              184,
              53,
              224,
              224,
              49,
              179,
              152,
              59,
              85,
              189,
              88,
              32
            ], <int>[
              62,
              95,
              136,
              71,
              14,
              234,
              4,
              104,
              5,
              213,
              52,
              61,
              58,
              39,
              138,
              248,
              249,
              10,
              150,
              159,
              139,
              22,
              3,
              6,
              97,
              73,
              189,
              213,
              131,
              197,
              202
            ], <int>[
              28,
              108,
              39,
              154,
              196,
              251,
              39,
              153,
              224,
              32,
              95,
              86,
              26,
              16,
              128,
              98
            ])] ??
            '') as String,
        floatingScreenNickColor: (p2KQYbbiRj6O[_obfStr(<int>[
              219,
              82,
              141,
              210,
              96,
              180,
              1,
              238,
              27,
              91,
              98,
              167
            ], <int>[
              154,
              147,
              124,
              179,
              13,
              233,
              110,
              2,
              105,
              240,
              248,
              2,
              61,
              190,
              95,
              216,
              41,
              195,
              54,
              106,
              82,
              103,
              252,
              130,
              76,
              154
            ], <int>[
              242,
              157,
              23,
              80,
              15,
              185,
              165,
              153,
              20,
              123,
              65,
              210,
              35,
              135,
              138,
              215
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class td2Ugqrl6A0 {
  final String ar;
  final String en;
  final String zh;

  td2Ugqrl6A0({required this.ar, required this.en, required this.zh});

  factory td2Ugqrl6A0.fromJson(Map<String, dynamic> pJUwqwbZr8YB) =>
      td2Ugqrl6A0(
        ar: (pJUwqwbZr8YB[_obfStr(<int>[
              56,
              232,
              69,
              62,
              172,
              1,
              119,
              240,
              41,
              233,
              68,
              36
            ], <int>[
              118,
              193
            ], <int>[
              243,
              111,
              190,
              175,
              204,
              30,
              97,
              103,
              237,
              19,
              43,
              187,
              180,
              58,
              43,
              119
            ])] ??
            '') as String,
        en: (pJUwqwbZr8YB[_obfStr(<int>[
              73,
              186,
              245,
              140,
              4,
              202,
              30,
              166,
              36,
              35,
              236,
              212
            ], <int>[
              111,
              76
            ], <int>[
              70,
              130,
              173,
              171,
              134,
              79,
              255,
              96,
              1,
              195,
              221,
              219,
              71,
              34,
              186,
              85
            ])] ??
            '') as String,
        zh: (pJUwqwbZr8YB[_obfStr(<int>[
              139,
              16,
              252,
              10,
              80,
              63,
              154,
              30,
              128,
              255,
              237,
              68
            ], <int>[
              139,
              192
            ], <int>[
              152,
              140,
              24,
              143,
              131,
              89,
              121,
              44,
              45,
              53,
              219,
              233,
              66,
              163,
              2,
              235
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tS4E1gezfRV {
  final num effectType;
  final String name;
  final String previewUrl;
  final thjhyAbSw3MZ? resExtObj;
  final num resId;
  final num resImgType;
  final tYknCfZvZ4H? resName;
  final String url;

  tS4E1gezfRV({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tS4E1gezfRV.fromJson(Map<String, dynamic> pXiKSMbLbx1d) =>
      tS4E1gezfRV(
        effectType: pXiKSMbLbx1d[_obfStr(<int>[
              108,
              195,
              4,
              124,
              8,
              14,
              99,
              224,
              11,
              96,
              38,
              55
            ], <int>[
              254,
              125,
              21,
              116,
              215,
              101,
              69,
              159,
              81,
              60,
              150
            ], <int>[
              67,
              220,
              225,
              134,
              18,
              110,
              80,
              36,
              86,
              97,
              5,
              237,
              23,
              196,
              23,
              66
            ])] as num? ??
            0,
        name: (pXiKSMbLbx1d[_obfStr(<int>[
              197,
              208,
              153,
              21,
              88,
              96,
              81,
              22,
              246,
              72,
              254,
              50
            ], <int>[
              217,
              26,
              182,
              183
            ], <int>[
              247,
              177,
              76,
              198,
              8,
              163,
              59,
              190,
              191,
              244,
              213,
              199,
              70,
              150,
              243,
              85
            ])] ??
            '') as String,
        previewUrl: (pXiKSMbLbx1d[_obfStr(<int>[
              208,
              186,
              117,
              212,
              97,
              83,
              243,
              120,
              170,
              44,
              78,
              168
            ], <int>[
              155,
              34,
              131,
              238,
              19,
              154,
              162,
              233,
              25,
              142,
              186
            ], <int>[
              192,
              98,
              191,
              68,
              165,
              243,
              28,
              234,
              185,
              154,
              77,
              142,
              29,
              69,
              180,
              235
            ])] ??
            '') as String,
        resExtObj: pXiKSMbLbx1d[_obfStr(<int>[
                  185,
                  209,
                  191,
                  110,
                  125,
                  92,
                  195,
                  56,
                  86,
                  197,
                  159,
                  129
                ], <int>[
                  113,
                  166,
                  196,
                  229,
                  33,
                  106,
                  167,
                  207,
                  171,
                  96,
                  124
                ], <int>[
                  221,
                  126,
                  65,
                  160,
                  215,
                  29,
                  139,
                  201,
                  221,
                  55,
                  100,
                  110,
                  185,
                  219,
                  112,
                  198
                ])] ==
                null
            ? null
            : thjhyAbSw3MZ.fromJson(pXiKSMbLbx1d[_obfStr(<int>[
                205,
                233,
                166,
                246,
                116,
                5,
                250,
                180,
                205,
                62,
                227,
                144
              ], <int>[
                58,
                193,
                48,
                106,
                96,
                250,
                110,
                46,
                125,
                239,
                85
              ], <int>[
                213,
                137,
                200,
                192,
                255,
                237,
                201,
                62,
                128,
                131,
                220,
                190,
                199,
                39,
                247,
                94
              ])] as Map<String, dynamic>),
        resId: pXiKSMbLbx1d[_obfStr(<int>[
              168,
              53,
              243,
              26,
              190,
              77,
              106,
              215,
              205,
              91,
              191,
              92
            ], <int>[
              93,
              95,
              118,
              87,
              122,
              151
            ], <int>[
              237,
              54,
              137,
              134,
              118,
              84,
              121,
              194,
              231,
              242,
              60,
              5,
              130,
              25,
              130,
              146
            ])] as num? ??
            0,
        resImgType: pXiKSMbLbx1d[_obfStr(<int>[
              128,
              0,
              194,
              54,
              242,
              26,
              162,
              52,
              1,
              108,
              0,
              39
            ], <int>[
              149,
              52,
              55,
              204,
              235,
              108,
              144,
              0,
              111,
              67,
              210,
              25
            ], <int>[
              72,
              212,
              32,
              90,
              25,
              59,
              209,
              182,
              69,
              64,
              115,
              193,
              86,
              169,
              207,
              135
            ])] as num? ??
            0,
        resName: pXiKSMbLbx1d[_obfStr(<int>[
                  48,
                  67,
                  56,
                  237,
                  224,
                  243,
                  111,
                  35,
                  215,
                  227,
                  43,
                  232
                ], <int>[
                  110,
                  62,
                  248,
                  42,
                  202,
                  193,
                  239,
                  89
                ], <int>[
                  33,
                  207,
                  245,
                  187,
                  166,
                  131,
                  56,
                  186,
                  246,
                  231,
                  1,
                  47,
                  15,
                  210,
                  143,
                  151
                ])] ==
                null
            ? null
            : tYknCfZvZ4H.fromJson(pXiKSMbLbx1d[_obfStr(<int>[
                71,
                54,
                5,
                221,
                155,
                192,
                163,
                229,
                159,
                68,
                196,
                76
              ], <int>[
                241,
                239,
                124,
                222,
                83,
                213,
                79,
                181
              ], <int>[
                51,
                246,
                116,
                251,
                49,
                72,
                206,
                79,
                165,
                191,
                46,
                98,
                125,
                94,
                246,
                2
              ])] as Map<String, dynamic>),
        url: (pXiKSMbLbx1d[_obfStr(<int>[
              149,
              6,
              62,
              129,
              18,
              71,
              239,
              143,
              81,
              75,
              88,
              213
            ], <int>[
              80,
              246,
              93
            ], <int>[
              95,
              100,
              118,
              214,
              48,
              208,
              138,
              128,
              78,
              24,
              70,
              164,
              142,
              37,
              169,
              145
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

class thjhyAbSw3MZ {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  thjhyAbSw3MZ({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory thjhyAbSw3MZ.fromJson(Map<String, dynamic> p1mZUnXcqWcb) =>
      thjhyAbSw3MZ(
        floatingScreenBottomPic: (p1mZUnXcqWcb[_obfStr(<int>[
              179,
              56,
              97,
              35,
              237,
              47,
              59,
              14,
              109,
              18,
              216,
              133
            ], <int>[
              173,
              213,
              80,
              37,
              42,
              86,
              86,
              242,
              109,
              92,
              33,
              211,
              72,
              168,
              252,
              100,
              236,
              73,
              240,
              103,
              9,
              34,
              3,
              82,
              120,
              140
            ], <int>[
              14,
              189,
              255,
              198,
              145,
              19,
              229,
              54,
              203,
              201,
              217,
              139,
              31,
              141,
              214,
              221
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p1mZUnXcqWcb[_obfStr(<int>[
              243,
              245,
              225,
              93,
              22,
              158,
              153,
              239,
              218,
              165,
              119,
              21
            ], <int>[
              248,
              68,
              24,
              197,
              107,
              81,
              12,
              131,
              220,
              241,
              199,
              168,
              225,
              49,
              57,
              255,
              116,
              4,
              24,
              53,
              89,
              158,
              94,
              200,
              235,
              57,
              162,
              174,
              252,
              11,
              210
            ], <int>[
              106,
              37,
              214,
              25,
              154,
              115,
              21,
              242,
              219,
              34,
              191,
              19,
              16,
              156,
              192,
              234
            ])] ??
            '') as String,
        floatingScreenNickColor: (p1mZUnXcqWcb[_obfStr(<int>[
              69,
              61,
              209,
              242,
              240,
              193,
              61,
              201,
              203,
              157,
              84,
              172
            ], <int>[
              155,
              15,
              183,
              27,
              105,
              26,
              178,
              165,
              153,
              4,
              217,
              34,
              124,
              118,
              130,
              28,
              78,
              31,
              222,
              59,
              41,
              165,
              196,
              71,
              10,
              220
            ], <int>[
              81,
              222,
              147,
              193,
              43,
              104,
              99,
              105,
              16,
              203,
              59,
              230,
              170,
              23,
              247,
              228
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tYknCfZvZ4H {
  final String ar;
  final String en;
  final String zh;

  tYknCfZvZ4H({required this.ar, required this.en, required this.zh});

  factory tYknCfZvZ4H.fromJson(Map<String, dynamic> ppes65bTwlEh) =>
      tYknCfZvZ4H(
        ar: (ppes65bTwlEh[_obfStr(<int>[
              74,
              150,
              121,
              60,
              74,
              51,
              139,
              156,
              167,
              142,
              148,
              92
            ], <int>[
              250,
              32
            ], <int>[
              84,
              155,
              84,
              125,
              154,
              99,
              122,
              46,
              203,
              35,
              173,
              170,
              173,
              72,
              27,
              175
            ])] ??
            '') as String,
        en: (ppes65bTwlEh[_obfStr(<int>[
              141,
              192,
              248,
              166,
              147,
              57,
              224,
              186,
              37,
              36,
              190,
              52
            ], <int>[
              33,
              73
            ], <int>[
              225,
              118,
              79,
              254,
              217,
              72,
              111,
              214,
              72,
              184,
              231,
              157,
              65,
              52,
              193,
              13
            ])] ??
            '') as String,
        zh: (ppes65bTwlEh[_obfStr(<int>[
              236,
              108,
              220,
              10,
              133,
              122,
              214,
              95,
              94,
              244,
              171,
              205
            ], <int>[
              25,
              53
            ], <int>[
              94,
              104,
              8,
              31,
              91,
              254,
              154,
              94,
              125,
              101,
              171,
              243,
              179,
              231,
              57,
              40
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t7vcGipJ8BG {
  final num effectType;
  final String name;
  final String previewUrl;
  final t4iq9vnfcDo? resExtObj;
  final num resId;
  final num resImgType;
  final tk80WkbzgeP3? resName;
  final String url;

  t7vcGipJ8BG({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory t7vcGipJ8BG.fromJson(Map<String, dynamic> pujfN1bwRT2N) =>
      t7vcGipJ8BG(
        effectType: pujfN1bwRT2N[_obfStr(<int>[
              189,
              144,
              197,
              41,
              98,
              184,
              69,
              93,
              223,
              105,
              221,
              40
            ], <int>[
              251,
              13,
              114,
              66,
              253,
              65,
              125,
              250,
              134,
              242,
              188
            ], <int>[
              210,
              34,
              46,
              254,
              29,
              250,
              241,
              204,
              117,
              99,
              123,
              205,
              111,
              96,
              209,
              149
            ])] as num? ??
            0,
        name: (pujfN1bwRT2N[_obfStr(<int>[
              130,
              173,
              53,
              71,
              130,
              135,
              15,
              253,
              28,
              207,
              88,
              172
            ], <int>[
              143,
              80,
              29,
              244
            ], <int>[
              48,
              233,
              13,
              38,
              169,
              189,
              124,
              212,
              94,
              80,
              103,
              86,
              103,
              202,
              179,
              179
            ])] ??
            '') as String,
        previewUrl: (pujfN1bwRT2N[_obfStr(<int>[
              98,
              168,
              200,
              6,
              71,
              224,
              253,
              168,
              179,
              115,
              23,
              111
            ], <int>[
              243,
              231,
              79,
              132,
              127,
              92,
              12,
              105,
              124,
              33,
              44
            ], <int>[
              148,
              50,
              30,
              86,
              137,
              35,
              211,
              214,
              214,
              223,
              39,
              232,
              12,
              34,
              175,
              99
            ])] ??
            '') as String,
        resExtObj: pujfN1bwRT2N[_obfStr(<int>[
                  119,
                  91,
                  250,
                  123,
                  169,
                  240,
                  170,
                  15,
                  233,
                  50,
                  243,
                  173
                ], <int>[
                  166,
                  157,
                  167,
                  144,
                  166,
                  160,
                  29,
                  248,
                  192,
                  20,
                  119
                ], <int>[
                  113,
                  169,
                  131,
                  69,
                  36,
                  80,
                  162,
                  235,
                  199,
                  29,
                  178,
                  64,
                  165,
                  34,
                  94,
                  233
                ])] ==
                null
            ? null
            : t4iq9vnfcDo.fromJson(pujfN1bwRT2N[_obfStr(<int>[
                126,
                62,
                243,
                246,
                108,
                109,
                218,
                178,
                255,
                134,
                173,
                182
              ], <int>[
                185,
                71,
                62,
                166,
                24,
                238,
                113,
                95,
                180,
                37,
                148
              ], <int>[
                235,
                57,
                85,
                222,
                228,
                21,
                76,
                113,
                141,
                5,
                79,
                252,
                241,
                119,
                224,
                92
              ])] as Map<String, dynamic>),
        resId: pujfN1bwRT2N[_obfStr(<int>[
              45,
              222,
              233,
              7,
              72,
              122,
              212,
              243,
              2,
              7,
              188,
              226
            ], <int>[
              16,
              205,
              169,
              84,
              49,
              37
            ], <int>[
              144,
              24,
              63,
              146,
              101,
              191,
              89,
              95,
              131,
              53,
              130,
              211,
              198,
              122,
              11,
              88
            ])] as num? ??
            0,
        resImgType: pujfN1bwRT2N[_obfStr(<int>[
              154,
              87,
              137,
              179,
              252,
              36,
              60,
              141,
              155,
              104,
              146,
              89
            ], <int>[
              138,
              194,
              92,
              246,
              172,
              195,
              189,
              40,
              76,
              246,
              40,
              236
            ], <int>[
              6,
              25,
              19,
              19,
              139,
              93,
              141,
              85,
              99,
              230,
              179,
              51,
              72,
              134,
              5,
              167
            ])] as num? ??
            0,
        resName: pujfN1bwRT2N[_obfStr(<int>[
                  147,
                  98,
                  4,
                  100,
                  149,
                  225,
                  158,
                  3,
                  8,
                  158,
                  80,
                  90
                ], <int>[
                  181,
                  168,
                  169,
                  48,
                  242,
                  254,
                  94,
                  15
                ], <int>[
                  137,
                  224,
                  172,
                  181,
                  151,
                  68,
                  107,
                  29,
                  64,
                  183,
                  70,
                  224,
                  102,
                  24,
                  201,
                  125
                ])] ==
                null
            ? null
            : tk80WkbzgeP3.fromJson(pujfN1bwRT2N[_obfStr(<int>[
                91,
                27,
                227,
                6,
                242,
                109,
                198,
                105,
                197,
                142,
                123,
                87
              ], <int>[
                20,
                153,
                194,
                77,
                146,
                109,
                4,
                99
              ], <int>[
                254,
                82,
                168,
                252,
                178,
                220,
                106,
                111,
                219,
                199,
                152,
                181,
                66,
                219,
                13,
                236
              ])] as Map<String, dynamic>),
        url: (pujfN1bwRT2N[_obfStr(<int>[
              131,
              109,
              221,
              94,
              116,
              241,
              98,
              205,
              49,
              18,
              189,
              202
            ], <int>[
              141,
              190,
              244
            ], <int>[
              209,
              73,
              198,
              232,
              170,
              176,
              108,
              223,
              189,
              174,
              247,
              93,
              232,
              224,
              181,
              30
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

class t4iq9vnfcDo {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  t4iq9vnfcDo({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t4iq9vnfcDo.fromJson(Map<String, dynamic> pEavLErao0o) => t4iq9vnfcDo(
        floatingScreenBottomPic: (pEavLErao0o[_obfStr(<int>[
              82,
              28,
              189,
              71,
              205,
              229,
              161,
              45,
              201,
              218,
              163,
              246
            ], <int>[
              107,
              152,
              153,
              229,
              135,
              107,
              30,
              56,
              242,
              133,
              176,
              203,
              17,
              69,
              82,
              191,
              84,
              222,
              143,
              42,
              174,
              63,
              164,
              154,
              188,
              54
            ], <int>[
              198,
              217,
              92,
              251,
              126,
              8,
              211,
              134,
              93,
              20,
              88,
              87,
              239,
              180,
              124,
              136
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pEavLErao0o[_obfStr(<int>[
              81,
              169,
              227,
              108,
              164,
              31,
              144,
              11,
              225,
              241,
              193,
              103
            ], <int>[
              96,
              44,
              40,
              170,
              48,
              113,
              30,
              6,
              11,
              98,
              150,
              199,
              154,
              89,
              71,
              219,
              238,
              41,
              113,
              166,
              40,
              17,
              178,
              111,
              78,
              173,
              214,
              112,
              57,
              42,
              115
            ], <int>[
              129,
              251,
              53,
              115,
              184,
              134,
              245,
              124,
              7,
              130,
              62,
              81,
              238,
              136,
              122,
              84
            ])] ??
            '') as String,
        floatingScreenNickColor: (pEavLErao0o[_obfStr(<int>[
              25,
              226,
              112,
              81,
              197,
              46,
              128,
              223,
              104,
              83,
              187,
              213
            ], <int>[
              47,
              121,
              219,
              90,
              20,
              189,
              195,
              1,
              192,
              5,
              251,
              156,
              179,
              119,
              86,
              25,
              10,
              145,
              89,
              36,
              51,
              232,
              130,
              229,
              167,
              199
            ], <int>[
              11,
              156,
              39,
              82,
              46,
              114,
              198,
              73,
              122,
              123,
              41,
              84,
              182,
              81,
              106,
              183
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tk80WkbzgeP3 {
  final String ar;
  final String en;
  final String zh;

  tk80WkbzgeP3({required this.ar, required this.en, required this.zh});

  factory tk80WkbzgeP3.fromJson(Map<String, dynamic> pQiV3nbO3sd) =>
      tk80WkbzgeP3(
        ar: (pQiV3nbO3sd[_obfStr(<int>[
              189,
              172,
              87,
              130,
              82,
              196,
              65,
              215,
              154,
              170,
              12,
              6
            ], <int>[
              168,
              142
            ], <int>[
              129,
              47,
              146,
              70,
              242,
              149,
              22,
              179,
              29,
              155,
              241,
              159,
              1,
              48,
              115,
              197
            ])] ??
            '') as String,
        en: (pQiV3nbO3sd[_obfStr(<int>[
              181,
              99,
              255,
              14,
              253,
              97,
              238,
              52,
              199,
              128,
              138,
              73
            ], <int>[
              34,
              88
            ], <int>[
              186,
              195,
              99,
              58,
              100,
              169,
              37,
              74,
              84,
              181,
              79,
              252,
              104,
              48,
              73,
              8
            ])] ??
            '') as String,
        zh: (pQiV3nbO3sd[_obfStr(<int>[
              61,
              199,
              197,
              186,
              254,
              184,
              250,
              105,
              162,
              97,
              214,
              118
            ], <int>[
              147,
              162
            ], <int>[
              109,
              38,
              115,
              6,
              225,
              19,
              165,
              202,
              37,
              213,
              3,
              252,
              228,
              83,
              50,
              0
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t0N7plbN9wpU {
  final num effectType;
  final String name;
  final String previewUrl;
  final tugroHaiZmJ? resExtObj;
  final num resId;
  final num resImgType;
  final tMqs5jbJa29o? resName;
  final String url;

  t0N7plbN9wpU({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory t0N7plbN9wpU.fromJson(Map<String, dynamic> p9AhiAbaqri4) =>
      t0N7plbN9wpU(
        effectType: p9AhiAbaqri4[_obfStr(<int>[
              188,
              52,
              56,
              240,
              88,
              69,
              188,
              180,
              103,
              47,
              55,
              89
            ], <int>[
              189,
              233,
              252,
              247,
              7,
              152,
              200,
              23,
              227,
              194,
              176
            ], <int>[
              20,
              149,
              35,
              91,
              140,
              163,
              122,
              216,
              201,
              244,
              196,
              125,
              57,
              182,
              187,
              56
            ])] as num? ??
            0,
        name: (p9AhiAbaqri4[_obfStr(<int>[
              83,
              241,
              173,
              84,
              36,
              150,
              183,
              131,
              225,
              77,
              236,
              211
            ], <int>[
              129,
              79,
              182,
              154
            ], <int>[
              55,
              207,
              1,
              86,
              138,
              231,
              134,
              1,
              223,
              243,
              161,
              151,
              149,
              90,
              23,
              188
            ])] ??
            '') as String,
        previewUrl: (p9AhiAbaqri4[_obfStr(<int>[
              194,
              154,
              113,
              178,
              56,
              190,
              47,
              60,
              167,
              163,
              249,
              211
            ], <int>[
              199,
              150,
              104,
              219,
              118,
              174,
              9,
              188,
              169,
              166,
              207
            ], <int>[
              178,
              124,
              186,
              93,
              143,
              81,
              250,
              81,
              79,
              148,
              103,
              45,
              81,
              44,
              173,
              194
            ])] ??
            '') as String,
        resExtObj: p9AhiAbaqri4[_obfStr(<int>[
                  79,
                  145,
                  38,
                  9,
                  191,
                  189,
                  195,
                  212,
                  64,
                  120,
                  54,
                  101
                ], <int>[
                  102,
                  202,
                  28,
                  73,
                  140,
                  7,
                  52,
                  86,
                  34,
                  222,
                  233
                ], <int>[
                  134,
                  195,
                  65,
                  192,
                  129,
                  159,
                  68,
                  83,
                  150,
                  116,
                  183,
                  190,
                  199,
                  99,
                  50,
                  17
                ])] ==
                null
            ? null
            : tugroHaiZmJ.fromJson(p9AhiAbaqri4[_obfStr(<int>[
                228,
                2,
                28,
                92,
                170,
                190,
                160,
                18,
                32,
                133,
                203,
                191
              ], <int>[
                22,
                172,
                101,
                164,
                236,
                45,
                170,
                145,
                60,
                127,
                18
              ], <int>[
                98,
                41,
                47,
                8,
                82,
                58,
                28,
                78,
                149,
                70,
                238,
                195,
                39,
                95,
                180,
                213
              ])] as Map<String, dynamic>),
        resId: p9AhiAbaqri4[_obfStr(<int>[
              246,
              89,
              121,
              255,
              33,
              186,
              179,
              144,
              186,
              181,
              71,
              185
            ], <int>[
              33,
              233,
              166,
              177,
              225,
              149
            ], <int>[
              218,
              237,
              124,
              112,
              177,
              239,
              205,
              34,
              115,
              50,
              87,
              221,
              13,
              141,
              213,
              125
            ])] as num? ??
            0,
        resImgType: p9AhiAbaqri4[_obfStr(<int>[
              125,
              78,
              198,
              144,
              150,
              51,
              81,
              134,
              216,
              162,
              110,
              72
            ], <int>[
              248,
              37,
              111,
              188,
              12,
              247,
              159,
              117,
              65,
              159,
              100,
              47
            ], <int>[
              145,
              134,
              99,
              234,
              151,
              164,
              102,
              108,
              155,
              35,
              164,
              249,
              181,
              24,
              104,
              28
            ])] as num? ??
            0,
        resName: p9AhiAbaqri4[_obfStr(<int>[
                  164,
                  31,
                  111,
                  65,
                  105,
                  2,
                  163,
                  102,
                  229,
                  202,
                  15,
                  131
                ], <int>[
                  145,
                  182,
                  87,
                  245,
                  138,
                  158,
                  250,
                  110
                ], <int>[
                  23,
                  143,
                  23,
                  219,
                  175,
                  141,
                  93,
                  225,
                  97,
                  253,
                  96,
                  70,
                  241,
                  152,
                  123,
                  204
                ])] ==
                null
            ? null
            : tMqs5jbJa29o.fromJson(p9AhiAbaqri4[_obfStr(<int>[
                205,
                21,
                120,
                189,
                238,
                101,
                53,
                31,
                68,
                113,
                124,
                30
              ], <int>[
                156,
                166,
                153,
                151,
                114,
                202,
                70,
                203
              ], <int>[
                220,
                82,
                131,
                186,
                30,
                0,
                2,
                214,
                46,
                205,
                19,
                64,
                76,
                250,
                53,
                59
              ])] as Map<String, dynamic>),
        url: (p9AhiAbaqri4[_obfStr(<int>[
              234,
              101,
              155,
              195,
              191,
              61,
              25,
              20,
              99,
              72,
              2,
              0
            ], <int>[
              198,
              23,
              151
            ], <int>[
              106,
              157,
              129,
              170,
              58,
              194,
              198,
              99,
              169,
              48,
              180,
              131,
              195,
              128,
              136,
              147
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

class tugroHaiZmJ {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tugroHaiZmJ({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tugroHaiZmJ.fromJson(Map<String, dynamic> p9JDy56Lfd) => tugroHaiZmJ(
        floatingScreenBottomPic: (p9JDy56Lfd[_obfStr(<int>[
              161,
              12,
              36,
              105,
              48,
              173,
              16,
              201,
              233,
              41,
              86,
              35
            ], <int>[
              67,
              89,
              3,
              186,
              32,
              35,
              105,
              95,
              69,
              240,
              100,
              196,
              194,
              39,
              151,
              156,
              41,
              19,
              192,
              63,
              148,
              10,
              158,
              247,
              123,
              135
            ], <int>[
              126,
              24,
              127,
              129,
              97,
              228,
              15,
              112,
              198,
              199,
              45,
              49,
              112,
              84,
              228,
              79
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p9JDy56Lfd[_obfStr(<int>[
              66,
              161,
              49,
              64,
              23,
              212,
              203,
              239,
              230,
              6,
              67,
              160
            ], <int>[
              65,
              35,
              143,
              120,
              169,
              100,
              204,
              42,
              189,
              8,
              155,
              33,
              216,
              81,
              216,
              209,
              209,
              172,
              193,
              88,
              89,
              91,
              189,
              237,
              232,
              41,
              212,
              199,
              5,
              41,
              87
            ], <int>[
              165,
              148,
              186,
              154,
              30,
              1,
              130,
              108,
              29,
              115,
              195,
              157,
              42,
              12,
              197,
              215
            ])] ??
            '') as String,
        floatingScreenNickColor: (p9JDy56Lfd[_obfStr(<int>[
              15,
              124,
              75,
              55,
              199,
              110,
              149,
              51,
              219,
              9,
              58,
              107
            ], <int>[
              8,
              36,
              197,
              124,
              161,
              159,
              140,
              213,
              45,
              191,
              186,
              128,
              22,
              37,
              48,
              139,
              126,
              254,
              214,
              1,
              86,
              8,
              145,
              109,
              116,
              210
            ], <int>[
              189,
              34,
              65,
              186,
              156,
              106,
              227,
              245,
              176,
              152,
              250,
              23,
              74,
              111,
              138,
              207
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tMqs5jbJa29o {
  final String ar;
  final String en;
  final String zh;

  tMqs5jbJa29o({required this.ar, required this.en, required this.zh});

  factory tMqs5jbJa29o.fromJson(Map<String, dynamic> pZxrixOe8Rd) =>
      tMqs5jbJa29o(
        ar: (pZxrixOe8Rd[_obfStr(<int>[
              152,
              85,
              71,
              54,
              160,
              197,
              184,
              148,
              192,
              19,
              195,
              83
            ], <int>[
              143,
              73
            ], <int>[
              188,
              84,
              18,
              153,
              81,
              122,
              137,
              183,
              224,
              123,
              114,
              72,
              227,
              190,
              34,
              144
            ])] ??
            '') as String,
        en: (pZxrixOe8Rd[_obfStr(<int>[
              49,
              255,
              172,
              32,
              203,
              180,
              252,
              6,
              57,
              149,
              37,
              194
            ], <int>[
              82,
              121
            ], <int>[
              184,
              14,
              14,
              64,
              143,
              107,
              104,
              158,
              116,
              82,
              33,
              161,
              253,
              130,
              8,
              210
            ])] ??
            '') as String,
        zh: (pZxrixOe8Rd[_obfStr(<int>[
              76,
              72,
              247,
              140,
              141,
              134,
              239,
              19,
              69,
              81,
              194,
              97
            ], <int>[
              179,
              113
            ], <int>[
              9,
              171,
              165,
              221,
              202,
              148,
              100,
              47,
              151,
              184,
              94,
              176,
              142,
              188,
              174,
              177
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tDxC6MbPPiEk {
  final num effectType;
  final num height;
  final String name;
  final String previewUrl;
  final tbNc36b435v6? resExtObj;
  final num resId;
  final num resImgType;
  final tws6wRQSkiA? resName;
  final String url;
  final num width;

  tDxC6MbPPiEk({
    required this.effectType,
    required this.height,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
    required this.width,
  });

  factory tDxC6MbPPiEk.fromJson(Map<String, dynamic> pKo2twbndTfq) =>
      tDxC6MbPPiEk(
        effectType: pKo2twbndTfq[_obfStr(<int>[
              107,
              116,
              237,
              203,
              189,
              132,
              240,
              242,
              121,
              63,
              192,
              63
            ], <int>[
              141,
              116,
              182,
              59,
              84,
              183,
              153,
              141,
              109,
              178,
              63
            ], <int>[
              51,
              211,
              38,
              6,
              13,
              14,
              240,
              89,
              170,
              243,
              112,
              76,
              228,
              148,
              65,
              35
            ])] as num? ??
            0,
        height: pKo2twbndTfq[_obfStr(<int>[
              30,
              97,
              222,
              32,
              37,
              49,
              189,
              164,
              96,
              113,
              62,
              144
            ], <int>[
              164,
              112,
              69,
              191,
              80,
              243
            ], <int>[
              118,
              18,
              142,
              164,
              166,
              139,
              247,
              246,
              75,
              46,
              111,
              234,
              73,
              49,
              39,
              254
            ])] as num? ??
            0,
        name: (pKo2twbndTfq[_obfStr(<int>[
              186,
              142,
              81,
              146,
              50,
              97,
              40,
              48,
              99,
              143,
              119,
              149
            ], <int>[
              189,
              171,
              248,
              44
            ], <int>[
              176,
              139,
              48,
              133,
              251,
              244,
              66,
              251,
              21,
              55,
              251,
              157,
              68,
              241,
              179,
              206
            ])] ??
            '') as String,
        previewUrl: (pKo2twbndTfq[_obfStr(<int>[
              153,
              227,
              165,
              105,
              184,
              237,
              247,
              143,
              97,
              87,
              39,
              134
            ], <int>[
              217,
              140,
              194,
              41,
              25,
              157,
              251,
              20,
              140,
              39,
              154
            ], <int>[
              129,
              217,
              205,
              161,
              72,
              204,
              125,
              68,
              84,
              101,
              49,
              31,
              55,
              110,
              163,
              211
            ])] ??
            '') as String,
        resExtObj: pKo2twbndTfq[_obfStr(<int>[
                  252,
                  111,
                  96,
                  166,
                  202,
                  12,
                  68,
                  99,
                  245,
                  121,
                  190,
                  8
                ], <int>[
                  115,
                  48,
                  250,
                  129,
                  6,
                  85,
                  207,
                  108,
                  189,
                  215,
                  254
                ], <int>[
                  25,
                  34,
                  33,
                  139,
                  52,
                  194,
                  216,
                  208,
                  192,
                  206,
                  247,
                  29,
                  94,
                  49,
                  211,
                  27
                ])] ==
                null
            ? null
            : tbNc36b435v6.fromJson(pKo2twbndTfq[_obfStr(<int>[
                156,
                105,
                45,
                50,
                6,
                43,
                98,
                243,
                245,
                66,
                151,
                34
              ], <int>[
                195,
                48,
                160,
                238,
                235,
                149,
                213,
                155,
                60,
                26,
                64
              ], <int>[
                106,
                252,
                71,
                53,
                191,
                138,
                30,
                232,
                92,
                75,
                98,
                88,
                41,
                61,
                201,
                44
              ])] as Map<String, dynamic>),
        resId: pKo2twbndTfq[_obfStr(<int>[
              133,
              107,
              29,
              131,
              20,
              165,
              44,
              107,
              71,
              225,
              240,
              186
            ], <int>[
              22,
              32,
              99,
              246,
              67,
              5
            ], <int>[
              68,
              163,
              16,
              50,
              173,
              206,
              98,
              151,
              8,
              154,
              94,
              141,
              109,
              141,
              52,
              52
            ])] as num? ??
            0,
        resImgType: pKo2twbndTfq[_obfStr(<int>[
              218,
              5,
              56,
              232,
              177,
              62,
              83,
              51,
              179,
              224,
              126,
              120
            ], <int>[
              15,
              4,
              182,
              105,
              166,
              78,
              254,
              185,
              136,
              220,
              68,
              4
            ], <int>[
              187,
              156,
              132,
              54,
              144,
              47,
              159,
              175,
              32,
              85,
              20,
              42,
              95,
              250,
              40,
              155
            ])] as num? ??
            0,
        resName: pKo2twbndTfq[_obfStr(<int>[
                  150,
                  104,
                  176,
                  182,
                  231,
                  45,
                  221,
                  106,
                  195,
                  142,
                  204,
                  148
                ], <int>[
                  200,
                  38,
                  128,
                  168,
                  20,
                  237,
                  162,
                  203
                ], <int>[
                  0,
                  113,
                  124,
                  247,
                  10,
                  153,
                  164,
                  76,
                  95,
                  154,
                  222,
                  88,
                  214,
                  138,
                  232,
                  18
                ])] ==
                null
            ? null
            : tws6wRQSkiA.fromJson(pKo2twbndTfq[_obfStr(<int>[
                15,
                27,
                112,
                124,
                181,
                106,
                103,
                230,
                210,
                14,
                254,
                137
              ], <int>[
                134,
                89,
                213,
                20,
                174,
                12,
                35,
                43
              ], <int>[
                111,
                219,
                239,
                222,
                223,
                53,
                16,
                85,
                180,
                167,
                139,
                238,
                149,
                117,
                145,
                123
              ])] as Map<String, dynamic>),
        url: (pKo2twbndTfq[_obfStr(<int>[
              233,
              129,
              136,
              232,
              219,
              70,
              168,
              171,
              93,
              23,
              13,
              127
            ], <int>[
              133,
              10,
              67
            ], <int>[
              163,
              98,
              209,
              35,
              209,
              167,
              46,
              232,
              56,
              57,
              77,
              17,
              243,
              63,
              59,
              200
            ])] ??
            '') as String,
        width: pKo2twbndTfq[_obfStr(<int>[
              73,
              131,
              235,
              29,
              217,
              135,
              201,
              151,
              111,
              125,
              209,
              44
            ], <int>[
              9,
              38,
              16,
              0,
              234
            ], <int>[
              129,
              136,
              218,
              234,
              219,
              51,
              232,
              223,
              178,
              156,
              14,
              104,
              218,
              141,
              83,
              75
            ])] as num? ??
            0,
      );

  Map<String, dynamic> toJson() => {
        'effect_type': effectType,
        'height': height,
        'name': name,
        'preview_url': previewUrl,
        'res_ext_obj': resExtObj?.toJson(),
        'res_id': resId,
        'res_img_type': resImgType,
        'res_name': resName?.toJson(),
        'url': url,
        'width': width,
      };
}

class tbNc36b435v6 {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tbNc36b435v6({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tbNc36b435v6.fromJson(Map<String, dynamic> pQzCpAbVyXEP) =>
      tbNc36b435v6(
        floatingScreenBottomPic: (pQzCpAbVyXEP[_obfStr(<int>[
              194,
              9,
              124,
              196,
              62,
              235,
              209,
              77,
              34,
              139,
              43,
              36
            ], <int>[
              173,
              117,
              10,
              222,
              242,
              0,
              188,
              2,
              49,
              235,
              101,
              183,
              90,
              11,
              89,
              183,
              192,
              175,
              187,
              206,
              223,
              1,
              147,
              203,
              3,
              225
            ], <int>[
              102,
              66,
              26,
              48,
              249,
              197,
              152,
              29,
              179,
              244,
              14,
              53,
              173,
              133,
              103,
              154
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pQzCpAbVyXEP[_obfStr(<int>[
              83,
              105,
              230,
              172,
              128,
              188,
              59,
              97,
              187,
              22,
              43,
              169
            ], <int>[
              130,
              250,
              209,
              65,
              24,
              208,
              43,
              67,
              118,
              205,
              221,
              179,
              41,
              218,
              125,
              199,
              116,
              112,
              102,
              101,
              219,
              234,
              43,
              238,
              3,
              144,
              75,
              217,
              188,
              102,
              241
            ], <int>[
              134,
              222,
              247,
              133,
              73,
              228,
              65,
              167,
              147,
              173,
              11,
              77,
              114,
              29,
              68,
              209
            ])] ??
            '') as String,
        floatingScreenNickColor: (pQzCpAbVyXEP[_obfStr(<int>[
              232,
              208,
              140,
              43,
              195,
              199,
              165,
              203,
              27,
              51,
              109,
              119
            ], <int>[
              58,
              67,
              136,
              116,
              158,
              72,
              82,
              29,
              57,
              65,
              55,
              30,
              143,
              181,
              145,
              116,
              6,
              242,
              168,
              224,
              94,
              45,
              130,
              159,
              178,
              146
            ], <int>[
              122,
              233,
              75,
              173,
              211,
              81,
              234,
              69,
              39,
              97,
              121,
              142,
              136,
              250,
              172,
              118
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tws6wRQSkiA {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  tws6wRQSkiA(
      {required this.ar,
      required this.en,
      required this.zh,
      required this.zhTw});

  factory tws6wRQSkiA.fromJson(Map<String, dynamic> pGSKpTDavr1) => tws6wRQSkiA(
        ar: (pGSKpTDavr1[_obfStr(<int>[
              153,
              36,
              142,
              184,
              238,
              102,
              51,
              13,
              132,
              159,
              181,
              58
            ], <int>[
              77,
              187
            ], <int>[
              2,
              244,
              128,
              242,
              33,
              240,
              49,
              241,
              96,
              216,
              248,
              34,
              60,
              252,
              235,
              85
            ])] ??
            '') as String,
        en: (pGSKpTDavr1[_obfStr(<int>[
              29,
              49,
              33,
              105,
              44,
              25,
              64,
              156,
              165,
              47,
              230,
              72
            ], <int>[
              115,
              17
            ], <int>[
              42,
              181,
              115,
              11,
              202,
              189,
              226,
              56,
              53,
              76,
              145,
              246,
              243,
              8,
              229,
              22
            ])] ??
            '') as String,
        zh: (pGSKpTDavr1[_obfStr(<int>[
              254,
              6,
              30,
              192,
              209,
              179,
              127,
              107,
              22,
              193,
              246,
              115
            ], <int>[
              139,
              19
            ], <int>[
              164,
              66,
              203,
              255,
              39,
              88,
              67,
              148,
              21,
              96,
              102,
              218,
              120,
              121,
              74,
              143
            ])] ??
            '') as String,
        zhTw: (pGSKpTDavr1[_obfStr(<int>[
              152,
              126,
              106,
              35,
              166,
              39,
              58,
              148,
              198,
              239,
              85,
              39
            ], <int>[
              173,
              188,
              200,
              39,
              159
            ], <int>[
              213,
              149,
              255,
              53,
              116,
              252,
              102,
              143,
              146,
              3,
              59,
              9,
              56,
              5,
              230,
              254
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() =>
      {'ar': ar, 'en': en, 'zh': zh, 'zh_tw': zhTw};
}

class tXNEZ5CYjNl {
  final num effectType;
  final String name;
  final String previewUrl;
  final t8eBHekYuqs? resExtObj;
  final num resId;
  final num resImgType;
  final tw55APb5jhIj? resName;
  final String url;

  tXNEZ5CYjNl({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tXNEZ5CYjNl.fromJson(Map<String, dynamic> pFcv7Wke9CV) => tXNEZ5CYjNl(
        effectType: pFcv7Wke9CV[_obfStr(<int>[
              128,
              36,
              19,
              99,
              28,
              57,
              253,
              43,
              179,
              112,
              22,
              255
            ], <int>[
              51,
              126,
              128,
              5,
              160,
              135,
              36,
              115,
              212,
              35,
              240
            ], <int>[
              251,
              221,
              170,
              109,
              180,
              30,
              91,
              170,
              100,
              94,
              164,
              160,
              174,
              3,
              10,
              18
            ])] as num? ??
            0,
        name: (pFcv7Wke9CV[_obfStr(<int>[
              99,
              247,
              254,
              117,
              252,
              88,
              205,
              234,
              33,
              134,
              138,
              176
            ], <int>[
              206,
              141,
              1,
              120
            ], <int>[
              114,
              228,
              171,
              99,
              191,
              181,
              16,
              165,
              182,
              30,
              56,
              68,
              77,
              51,
              31,
              70
            ])] ??
            '') as String,
        previewUrl: (pFcv7Wke9CV[_obfStr(<int>[
              246,
              10,
              66,
              48,
              84,
              198,
              71,
              127,
              197,
              171,
              129,
              14
            ], <int>[
              158,
              193,
              200,
              33,
              25,
              119,
              98,
              210,
              211,
              156,
              172
            ], <int>[
              72,
              121,
              34,
              207,
              114,
              229,
              112,
              195,
              79,
              44,
              197,
              177,
              131,
              248,
              218,
              171
            ])] ??
            '') as String,
        resExtObj: pFcv7Wke9CV[_obfStr(<int>[
                  163,
                  181,
                  142,
                  176,
                  56,
                  170,
                  64,
                  25,
                  209,
                  101,
                  157,
                  75
                ], <int>[
                  169,
                  128,
                  56,
                  66,
                  20,
                  150,
                  81,
                  53,
                  244,
                  152,
                  198
                ], <int>[
                  85,
                  137,
                  41,
                  66,
                  129,
                  211,
                  211,
                  177,
                  200,
                  62,
                  48,
                  244,
                  63,
                  212,
                  189,
                  225
                ])] ==
                null
            ? null
            : t8eBHekYuqs.fromJson(pFcv7Wke9CV[_obfStr(<int>[
                17,
                126,
                2,
                230,
                180,
                142,
                252,
                192,
                40,
                180,
                44,
                235
              ], <int>[
                222,
                188,
                110,
                31,
                237,
                172,
                206,
                194,
                129,
                170,
                11
              ], <int>[
                124,
                76,
                139,
                160,
                147,
                100,
                40,
                202,
                97,
                73,
                118,
                43,
                40,
                157,
                121,
                228
              ])] as Map<String, dynamic>),
        resId: pFcv7Wke9CV[_obfStr(<int>[
              124,
              120,
              110,
              255,
              35,
              194,
              95,
              191,
              149,
              11,
              205,
              73
            ], <int>[
              202,
              130,
              205,
              75,
              80,
              169
            ], <int>[
              36,
              154,
              93,
              153,
              205,
              128,
              199,
              106,
              224,
              224,
              183,
              205,
              26,
              41,
              93,
              6
            ])] as num? ??
            0,
        resImgType: pFcv7Wke9CV[_obfStr(<int>[
              231,
              22,
              7,
              147,
              93,
              246,
              113,
              139,
              112,
              56,
              20,
              150
            ], <int>[
              167,
              236,
              99,
              175,
              84,
              174,
              156,
              86,
              7,
              26,
              232,
              250
            ], <int>[
              7,
              78,
              97,
              79,
              45,
              183,
              145,
              51,
              35,
              150,
              170,
              166,
              91,
              118,
              237,
              132
            ])] as num? ??
            0,
        resName: pFcv7Wke9CV[_obfStr(<int>[
                  52,
                  119,
                  219,
                  94,
                  250,
                  3,
                  133,
                  8,
                  81,
                  22,
                  199,
                  139
                ], <int>[
                  36,
                  163,
                  47,
                  252,
                  172,
                  107,
                  217,
                  218
                ], <int>[
                  110,
                  159,
                  34,
                  132,
                  132,
                  203,
                  220,
                  239,
                  81,
                  237,
                  130,
                  184,
                  51,
                  46,
                  8,
                  237
                ])] ==
                null
            ? null
            : tw55APb5jhIj.fromJson(pFcv7Wke9CV[_obfStr(<int>[
                124,
                134,
                116,
                236,
                247,
                251,
                140,
                1,
                134,
                193,
                19,
                8
              ], <int>[
                219,
                77,
                53,
                235,
                76,
                199,
                84,
                254
              ], <int>[
                141,
                216,
                66,
                54,
                180,
                86,
                68,
                255,
                199,
                98,
                166,
                42,
                206,
                182,
                9,
                73
              ])] as Map<String, dynamic>),
        url: (pFcv7Wke9CV[_obfStr(<int>[
              142,
              173,
              192,
              241,
              155,
              180,
              98,
              185,
              16,
              241,
              171,
              147
            ], <int>[
              132,
              131,
              194
            ], <int>[
              182,
              142,
              72,
              227,
              253,
              127,
              111,
              203,
              45,
              188,
              34,
              50,
              160,
              39,
              136,
              27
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

class t8eBHekYuqs {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  t8eBHekYuqs({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t8eBHekYuqs.fromJson(Map<String, dynamic> pLGrzxbxf5Gi) =>
      t8eBHekYuqs(
        floatingScreenBottomPic: (pLGrzxbxf5Gi[_obfStr(<int>[
              58,
              222,
              61,
              237,
              16,
              220,
              58,
              249,
              247,
              48,
              158,
              214
            ], <int>[
              146,
              166,
              59,
              142,
              245,
              221,
              134,
              32,
              146,
              228,
              202,
              122,
              9,
              7,
              195,
              9,
              107,
              79,
              75,
              14,
              230,
              21,
              96,
              88,
              239,
              151
            ], <int>[
              228,
              124,
              70,
              229,
              39,
              228,
              72,
              108,
              47,
              227,
              63,
              189,
              105,
              6,
              72,
              43
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pLGrzxbxf5Gi[_obfStr(<int>[
              38,
              239,
              53,
              176,
              228,
              214,
              85,
              118,
              43,
              244,
              177,
              177
            ], <int>[
              114,
              87,
              251,
              222,
              91,
              46,
              234,
              113,
              62,
              196,
              223,
              77,
              232,
              123,
              67,
              61,
              72,
              40,
              223,
              68,
              156,
              60,
              51,
              205,
              219,
              132,
              92,
              87,
              84,
              44,
              53
            ], <int>[
              31,
              117,
              170,
              137,
              77,
              95,
              118,
              134,
              145,
              158,
              169,
              131,
              155,
              178,
              115,
              1
            ])] ??
            '') as String,
        floatingScreenNickColor: (pLGrzxbxf5Gi[_obfStr(<int>[
              129,
              23,
              47,
              9,
              99,
              219,
              78,
              133,
              233,
              24,
              27,
              183
            ], <int>[
              218,
              59,
              88,
              72,
              118,
              249,
              90,
              2,
              232,
              251,
              253,
              220,
              71,
              34,
              133,
              87,
              104,
              148,
              132,
              120,
              232,
              66,
              177,
              138,
              177,
              159
            ], <int>[
              21,
              124,
              152,
              65,
              103,
              110,
              63,
              124,
              100,
              184,
              17,
              237,
              125,
              5,
              148,
              43
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tw55APb5jhIj {
  final String ar;
  final String en;
  final String zh;

  tw55APb5jhIj({required this.ar, required this.en, required this.zh});

  factory tw55APb5jhIj.fromJson(Map<String, dynamic> pNpsT8boylAW) =>
      tw55APb5jhIj(
        ar: (pNpsT8boylAW[_obfStr(<int>[
              206,
              158,
              106,
              58,
              150,
              223,
              149,
              137,
              207,
              200,
              210,
              192
            ], <int>[
              236,
              37
            ], <int>[
              112,
              11,
              148,
              151,
              176,
              171,
              133,
              50,
              109,
              138,
              145,
              38,
              244,
              253,
              113,
              77
            ])] ??
            '') as String,
        en: (pNpsT8boylAW[_obfStr(<int>[
              79,
              190,
              6,
              76,
              191,
              203,
              82,
              111,
              248,
              56,
              54,
              185
            ], <int>[
              94,
              107
            ], <int>[
              138,
              50,
              26,
              102,
              107,
              166,
              215,
              59,
              138,
              60,
              85,
              147,
              157,
              225,
              21,
              152
            ])] ??
            '') as String,
        zh: (pNpsT8boylAW[_obfStr(<int>[
              89,
              178,
              195,
              70,
              133,
              242,
              54,
              205,
              88,
              61,
              194,
              201
            ], <int>[
              140,
              178
            ], <int>[
              53,
              183,
              3,
              122,
              33,
              57,
              186,
              239,
              213,
              195,
              254,
              54,
              28,
              96,
              117,
              86
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tdKbGDb970Tbb {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  tdKbGDb970Tbb({
    required this.currentLevelMax,
    required this.currentLevelMin,
    required this.currentValue,
    required this.distanceNext,
    required this.level,
    required this.levelBackground,
    required this.levelIcon,
    required this.levelLabel,
    required this.uid,
  });

  factory tdKbGDb970Tbb.fromJson(Map<String, dynamic> p7n53USKA5g) =>
      tdKbGDb970Tbb(
        currentLevelMax: p7n53USKA5g[_obfStr(<int>[
              92,
              142,
              52,
              118,
              252,
              249,
              226,
              210,
              128,
              29,
              209,
              84
            ], <int>[
              203,
              198,
              208,
              75,
              79,
              2,
              208,
              147,
              184,
              205,
              137,
              182,
              223,
              136,
              58,
              146,
              77
            ], <int>[
              109,
              191,
              48,
              157,
              222,
              137,
              66,
              170,
              46,
              165,
              110,
              134,
              135,
              184,
              42,
              64
            ])] as num? ??
            0,
        currentLevelMin: p7n53USKA5g[_obfStr(<int>[
              144,
              61,
              221,
              30,
              135,
              93,
              168,
              15,
              246,
              213,
              36,
              79
            ], <int>[
              119,
              167,
              37,
              168,
              197,
              50,
              204,
              200,
              118,
              8,
              161,
              188,
              27,
              102,
              83,
              48,
              79
            ], <int>[
              240,
              140,
              160,
              44,
              90,
              60,
              159,
              226,
              116,
              161,
              220,
              146,
              95,
              36,
              64,
              184
            ])] as num? ??
            0,
        currentValue: p7n53USKA5g[_obfStr(<int>[
              153,
              254,
              74,
              253,
              160,
              31,
              69,
              176,
              108,
              96,
              185,
              98
            ], <int>[
              206,
              62,
              86,
              31,
              42,
              146,
              93,
              195,
              131,
              58,
              96,
              13,
              10
            ], <int>[
              117,
              99,
              228,
              111,
              24,
              68,
              119,
              240,
              175,
              182,
              134,
              128,
              10,
              75,
              184,
              192
            ])] as num? ??
            0,
        distanceNext: p7n53USKA5g[_obfStr(<int>[
              239,
              115,
              228,
              208,
              173,
              234,
              71,
              48,
              11,
              251,
              147,
              58
            ], <int>[
              68,
              109,
              56,
              129,
              98,
              231,
              155,
              73,
              221,
              29,
              220,
              130,
              132
            ], <int>[
              66,
              14,
              84,
              226,
              217,
              29,
              146,
              191,
              91,
              175,
              171,
              93,
              120,
              38,
              191,
              28
            ])] as num? ??
            0,
        level: p7n53USKA5g[_obfStr(<int>[
              243,
              215,
              4,
              173,
              223,
              44,
              56,
              177,
              232,
              215,
              124,
              255
            ], <int>[
              15,
              9,
              190,
              133,
              55
            ], <int>[
              218,
              189,
              116,
              151,
              191,
              132,
              241,
              15,
              183,
              98,
              184,
              135,
              1,
              248,
              81,
              130
            ])] as num? ??
            0,
        levelBackground: (p7n53USKA5g[_obfStr(<int>[
              113,
              18,
              79,
              212,
              67,
              101,
              42,
              235,
              36,
              124,
              78,
              204
            ], <int>[
              221,
              31,
              158,
              64,
              39,
              84,
              115,
              167,
              79,
              86,
              55,
              49,
              146,
              254,
              47,
              70
            ], <int>[
              135,
              110,
              213,
              145,
              249,
              179,
              101,
              89,
              129,
              132,
              119,
              14,
              169,
              188,
              13,
              143
            ])] ??
            '') as String,
        levelIcon: (p7n53USKA5g[_obfStr(<int>[
              172,
              137,
              238,
              136,
              133,
              161,
              126,
              228,
              4,
              219,
              14,
              253
            ], <int>[
              255,
              251,
              26,
              56,
              14,
              169,
              53,
              88,
              85,
              155
            ], <int>[
              231,
              165,
              223,
              4,
              107,
              137,
              44,
              244,
              145,
              16,
              237,
              173,
              249,
              231,
              138,
              1
            ])] ??
            '') as String,
        levelLabel: (p7n53USKA5g[_obfStr(<int>[
              193,
              224,
              37,
              211,
              54,
              236,
              28,
              229,
              173,
              225,
              112,
              129
            ], <int>[
              44,
              137,
              45,
              2,
              18,
              65,
              221,
              210,
              215,
              61,
              29
            ], <int>[
              28,
              78,
              102,
              156,
              137,
              87,
              158,
              157,
              242,
              101,
              27,
              181,
              27,
              100,
              211,
              233
            ])] ??
            '') as String,
        uid: p7n53USKA5g[_obfStr(<int>[
              71,
              116,
              216,
              7,
              74,
              99,
              178,
              209,
              184,
              179,
              14,
              16
            ], <int>[
              156,
              103,
              97
            ], <int>[
              99,
              147,
              239,
              190,
              168,
              214,
              54,
              91,
              14,
              41,
              87,
              100,
              232,
              240,
              225,
              18
            ])] as num? ??
            0,
      );

  Map<String, dynamic> toJson() => {
        'current_level_max': currentLevelMax,
        'current_level_min': currentLevelMin,
        'current_value': currentValue,
        'distance_next': distanceNext,
        'level': level,
        'level_background': levelBackground,
        'level_icon': levelIcon,
        'level_label': levelLabel,
        'uid': uid,
      };
}
