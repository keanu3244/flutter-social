// Models converted from provided TypeScript types for Anchor APIs
import 'status_models.dart';
export 'status_models.dart';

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

// Enums
// 拉黑操作类型（增强枚举）
enum eEOPSHbDjvn2 {
  evEmIVQbyUh0T(1),
  ev0KySl7yWuJ(2);

  final int code;
  const eEOPSHbDjvn2(this.code);

  static eEOPSHbDjvn2 fromCode(int ppmLOzNpI8g) {
    switch (ppmLOzNpI8g) {
      case 1:
        return eEOPSHbDjvn2.evEmIVQbyUh0T;
      case 2:
      default:
        return eEOPSHbDjvn2.ev0KySl7yWuJ;
    }
  }
}

enum eDILX5bFZ3Vt {
  ev4nVHebJK6mfb(1),
  evCPtUecYCkxG(2),
  ev5jJt9b7mQTz(3),
  evmduU3bwk6jB(4),
  evAnhTmbC7qMV(5),
  evkuY23ycKWb(6),
  evRxqCcbhRI24(7),
  evwc1Qhbf3Whk(8),
  ev9YhMgZ9jcs(9),
  // 11: 视频页顶部轮播图（对齐前端 type: 11）
  ev8lysIbycak3(11);

  final int code;
  const eDILX5bFZ3Vt(this.code);

  static eDILX5bFZ3Vt fromCode(int prvuruIouVA) {
    if (prvuruIouVA <= 1) return eDILX5bFZ3Vt.ev4nVHebJK6mfb;
    switch (prvuruIouVA) {
      case 2:
        return eDILX5bFZ3Vt.evCPtUecYCkxG;
      case 3:
        return eDILX5bFZ3Vt.ev5jJt9b7mQTz;
      case 4:
        return eDILX5bFZ3Vt.evmduU3bwk6jB;
      case 5:
        return eDILX5bFZ3Vt.evAnhTmbC7qMV;
      case 6:
        return eDILX5bFZ3Vt.evkuY23ycKWb;
      case 7:
        return eDILX5bFZ3Vt.evRxqCcbhRI24;
      case 8:
        return eDILX5bFZ3Vt.evwc1Qhbf3Whk;
      case 9:
        return eDILX5bFZ3Vt.ev9YhMgZ9jcs;
      case 11:
        return eDILX5bFZ3Vt.ev8lysIbycak3;
      default:
        // 未知类型：尽量回退为首页 Banner，以避免崩溃
        return eDILX5bFZ3Vt.ev4nVHebJK6mfb;
    }
  }
}

enum eYBPGYao6Pib {
  evHx71WbO5xJ(0),
  evR7jI6bn3okt(1),
  evpWNBeCXRoB(2);

  final int code; // 0=默认,1=英语,2=阿语
  const eYBPGYao6Pib(this.code);

  static eYBPGYao6Pib fromCode(int po4MT8nU14F) {
    if (po4MT8nU14F <= 0) return eYBPGYao6Pib.evHx71WbO5xJ;
    if (po4MT8nU14F == 1) return eYBPGYao6Pib.evR7jI6bn3okt;
    return eYBPGYao6Pib.evpWNBeCXRoB; // >=2 归为阿语
  }
}

// Activity config
enum e7mNsGbXgIRQ {
  eve1IMCbE6kEn(1),
  ev2KavSb4uDXz(2),
  evVpMQeEunceb(3),
  ev3lRZzp4gSab(4);

  final int code; // 1..4
  const e7mNsGbXgIRQ(this.code);

  static e7mNsGbXgIRQ fromCode(int pQntjSoWasu) {
    if (pQntjSoWasu <= 1) return e7mNsGbXgIRQ.eve1IMCbE6kEn;
    switch (pQntjSoWasu) {
      case 2:
        return e7mNsGbXgIRQ.ev2KavSb4uDXz;
      case 3:
        return e7mNsGbXgIRQ.evVpMQeEunceb;
      default:
        return e7mNsGbXgIRQ.ev3lRZzp4gSab; // >=4 归为 game
    }
  }
}

// ClientShowStatus 已抽离至 status_models.dart

class tOPEykbJ1Cvhb {
  final num id;
  final String entranceName;
  final String entrancePic;
  final e7mNsGbXgIRQ jmpType;
  final String jmpUrl;
  final num priority;
  final num startTime;
  final num endTime;
  final num type;

  tOPEykbJ1Cvhb({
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

  factory tOPEykbJ1Cvhb.fromJson(Map<String, dynamic> pFuZmTbhKtUF) =>
      tOPEykbJ1Cvhb(
        id: pFuZmTbhKtUF[_obfStr(<int>[
              186,
              202,
              114,
              202,
              166,
              70,
              169,
              190,
              122,
              93,
              116,
              129
            ], <int>[
              130,
              231
            ], <int>[
              37,
              121,
              166,
              147,
              43,
              101,
              99,
              205,
              219,
              236,
              175,
              3,
              174,
              243,
              138,
              161
            ])] as num? ??
            0,
        entranceName: (pFuZmTbhKtUF[_obfStr(<int>[
              22,
              179,
              40,
              187,
              242,
              249,
              160,
              189,
              27,
              15,
              176,
              242
            ], <int>[
              107,
              237,
              38,
              245,
              85,
              43,
              206,
              36,
              214,
              109,
              107,
              125,
              41
            ], <int>[
              51,
              135,
              60,
              148,
              132,
              243,
              158,
              153,
              87,
              118,
              200,
              88,
              6,
              191,
              115,
              151
            ])] ??
            '') as String,
        entrancePic: (pFuZmTbhKtUF[_obfStr(<int>[
              200,
              27,
              255,
              237,
              100,
              185,
              147,
              201,
              198,
              39,
              73,
              81
            ], <int>[
              18,
              178,
              207,
              227,
              250,
              12,
              12,
              144,
              115,
              143,
              75,
              248
            ], <int>[
              33,
              62,
              15,
              150,
              80,
              182,
              163,
              222,
              73,
              0,
              141,
              53,
              219,
              99,
              6,
              234
            ])] ??
            '') as String,
        jmpType: e7mNsGbXgIRQ.fromCode((pFuZmTbhKtUF[_obfStr(<int>[
                  67,
                  78,
                  233,
                  55,
                  91,
                  85,
                  78,
                  77,
                  35,
                  164,
                  170,
                  244
                ], <int>[
                  109,
                  252,
                  93,
                  88,
                  203,
                  46,
                  85,
                  92
                ], <int>[
                  99,
                  127,
                  65,
                  228,
                  201,
                  35,
                  57,
                  212,
                  215,
                  31,
                  197,
                  192,
                  167,
                  229,
                  99,
                  206
                ])] as num? ??
                1)
            .toInt()),
        jmpUrl: (pFuZmTbhKtUF[_obfStr(<int>[
              135,
              115,
              45,
              128,
              68,
              93,
              189,
              182,
              89,
              194,
              102,
              69
            ], <int>[
              168,
              243,
              5,
              137,
              38,
              104,
              187
            ], <int>[
              162,
              238,
              170,
              76,
              209,
              49,
              172,
              54,
              130,
              7,
              18,
              14,
              167,
              134,
              187,
              66
            ])] ??
            '') as String,
        priority: pFuZmTbhKtUF[_obfStr(<int>[
              124,
              227,
              24,
              26,
              233,
              248,
              123,
              170,
              163,
              194,
              125,
              184
            ], <int>[
              148,
              162,
              147,
              121,
              228,
              93,
              113,
              201
            ], <int>[
              247,
              70,
              184,
              60,
              146,
              89,
              50,
              188,
              67,
              166,
              5,
              114,
              194,
              99,
              80,
              28
            ])] as num? ??
            0,
        startTime: pFuZmTbhKtUF[_obfStr(<int>[
              120,
              12,
              245,
              155,
              85,
              153,
              229,
              163,
              119,
              106,
              112,
              80
            ], <int>[
              140,
              33,
              130,
              97,
              164,
              146,
              127,
              89,
              4,
              57
            ], <int>[
              8,
              40,
              240,
              30,
              183,
              112,
              246,
              244,
              213,
              220,
              74,
              149,
              98,
              73,
              43,
              44
            ])] as num? ??
            0,
        endTime: pFuZmTbhKtUF[_obfStr(<int>[
              10,
              19,
              216,
              199,
              198,
              70,
              245,
              182,
              240,
              52,
              101,
              17
            ], <int>[
              98,
              248,
              69,
              125,
              165,
              48,
              216,
              128
            ], <int>[
              20,
              242,
              60,
              71,
              230,
              173,
              255,
              215,
              28,
              163,
              90,
              187,
              213,
              50,
              165,
              57
            ])] as num? ??
            0,
        type: pFuZmTbhKtUF[_obfStr(<int>[
              56,
              164,
              192,
              106,
              188,
              220,
              19,
              73,
              114,
              70,
              233,
              84
            ], <int>[
              108,
              168,
              209,
              119
            ], <int>[
              127,
              56,
              143,
              73,
              142,
              59,
              60,
              32,
              174,
              190,
              178,
              52,
              195,
              42,
              245,
              110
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

class taW4epcNTgRjb {
  final List<tOPEykbJ1Cvhb> list;

  taW4epcNTgRjb({required this.list});

  factory taW4epcNTgRjb.fromJson(Map<String, dynamic> phLgwObxYEtz) {
    final lsqE8XfoPLr = (phLgwObxYEtz[_obfStr(<int>[
              5,
              199,
              163,
              178,
              88,
              205,
              126,
              115,
              196,
              21,
              45,
              14
            ], <int>[
              181,
              118,
              127,
              83
            ], <int>[
              190,
              92,
              104,
              41,
              73,
              220,
              125,
              56,
              2,
              217,
              191,
              62,
              92,
              149,
              167,
              11
            ])] as List<dynamic>? ??
            [])
        .map((p05jrgbYWriK) =>
            tOPEykbJ1Cvhb.fromJson(p05jrgbYWriK as Map<String, dynamic>))
        .toList();
    return taW4epcNTgRjb(list: lsqE8XfoPLr);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((pfr9y8bPbVo) => pfr9y8bPbVo.toJson()).toList()};
}

// Greet list models
class thtjXYgtk9w {
  final List<tAoC7tcCSPGW> replies;

  thtjXYgtk9w({required this.replies});

  factory thtjXYgtk9w.fromJson(Map<String, dynamic> pv8sGsEw7ZS) {
    final lZLd5pb8npVP = (pv8sGsEw7ZS[_obfStr(<int>[
              176,
              170,
              201,
              83,
              238,
              34,
              121,
              178,
              104,
              136,
              50,
              60
            ], <int>[
              3,
              116,
              24,
              60,
              156,
              246,
              195
            ], <int>[
              161,
              84,
              229,
              26,
              57,
              171,
              198,
              198,
              247,
              135,
              150,
              35,
              55,
              215,
              251,
              28
            ])] as List<dynamic>? ??
            [])
        .map((pW8R9ZbtcoZA) =>
            tAoC7tcCSPGW.fromJson(pW8R9ZbtcoZA as Map<String, dynamic>))
        .toList();
    return thtjXYgtk9w(replies: lZLd5pb8npVP);
  }

  Map<String, dynamic> toJson() =>
      {'replies': replies.map((pjcQpUOBxlH) => pjcQpUOBxlH.toJson()).toList()};
}

class tAoC7tcCSPGW {
  final String audioUrl;
  final String coverImageUrl;
  final num duration;
  final num greet;
  final num id;
  final String mediaUrl;
  final num status;
  final String text;

  tAoC7tcCSPGW({
    required this.audioUrl,
    required this.coverImageUrl,
    required this.duration,
    required this.greet,
    required this.id,
    required this.mediaUrl,
    required this.status,
    required this.text,
  });

  factory tAoC7tcCSPGW.fromJson(Map<String, dynamic> p3FGgVOqFuu) =>
      tAoC7tcCSPGW(
        audioUrl: (p3FGgVOqFuu[_obfStr(<int>[
              45,
              44,
              228,
              79,
              168,
              175,
              100,
              59,
              216,
              64,
              231,
              17
            ], <int>[
              202,
              21,
              2,
              24,
              145,
              114,
              83,
              12,
              193
            ], <int>[
              141,
              96,
              131,
              216,
              191,
              57,
              35,
              105,
              161,
              223,
              43,
              228,
              4,
              131,
              54,
              181
            ])] ??
            '') as String,
        coverImageUrl: (p3FGgVOqFuu[_obfStr(<int>[
              172,
              9,
              84,
              2,
              143,
              111,
              152,
              44,
              89,
              95,
              122,
              193
            ], <int>[
              71,
              184,
              222,
              23,
              14,
              108,
              81,
              119,
              101,
              132,
              225,
              110,
              201,
              252,
              203
            ], <int>[
              158,
              210,
              75,
              54,
              255,
              159,
              132,
              144,
              178,
              160,
              154,
              233,
              126,
              229,
              215,
              71
            ])] ??
            '') as String,
        duration: p3FGgVOqFuu[_obfStr(<int>[
              212,
              19,
              64,
              227,
              170,
              217,
              122,
              132,
              217,
              103,
              27,
              72
            ], <int>[
              226,
              225,
              226,
              206,
              114,
              1,
              10,
              156
            ], <int>[
              232,
              23,
              25,
              203,
              151,
              44,
              212,
              155,
              146,
              176,
              164,
              56,
              11,
              220,
              209,
              175
            ])] as num? ??
            0,
        greet: p3FGgVOqFuu[_obfStr(<int>[
              116,
              203,
              158,
              206,
              200,
              51,
              252,
              218,
              240,
              204,
              123,
              117
            ], <int>[
              40,
              12,
              207,
              218,
              129
            ], <int>[
              87,
              22,
              163,
              234,
              255,
              146,
              157,
              248,
              95,
              249,
              91,
              16,
              67,
              196,
              25,
              99
            ])] as num? ??
            0,
        id: p3FGgVOqFuu[_obfStr(<int>[
              218,
              26,
              112,
              245,
              84,
              202,
              242,
              46,
              133,
              141,
              20,
              249
            ], <int>[
              161,
              77
            ], <int>[
              129,
              54,
              69,
              158,
              77,
              98,
              166,
              101,
              15,
              196,
              50,
              243,
              192,
              69,
              77,
              105
            ])] as num? ??
            0,
        mediaUrl: (p3FGgVOqFuu[_obfStr(<int>[
              202,
              27,
              246,
              228,
              16,
              49,
              66,
              120,
              23,
              58,
              39,
              197
            ], <int>[
              129,
              174,
              103,
              31,
              39,
              187,
              214,
              81,
              167
            ], <int>[
              43,
              59,
              40,
              22,
              1,
              125,
              112,
              0,
              223,
              206,
              153,
              186,
              151,
              204,
              242,
              221
            ])] ??
            '') as String,
        status: p3FGgVOqFuu[_obfStr(<int>[
              248,
              152,
              223,
              147,
              175,
              181,
              8,
              175,
              22,
              75,
              70,
              184
            ], <int>[
              98,
              51,
              205,
              66,
              168,
              247
            ], <int>[
              217,
              141,
              193,
              95,
              53,
              165,
              153,
              47,
              126,
              26,
              40,
              82,
              105,
              77,
              237,
              179
            ])] as num? ??
            0,
        text: (p3FGgVOqFuu[_obfStr(<int>[
              182,
              84,
              216,
              73,
              148,
              134,
              15,
              82,
              113,
              201,
              76,
              200
            ], <int>[
              202,
              5,
              6,
              248
            ], <int>[
              9,
              111,
              216,
              3,
              96,
              224,
              23,
              216,
              157,
              31,
              27,
              183,
              212,
              105,
              20,
              112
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
class tMgsVfcwcZhw {
  final bool isBlack;

  tMgsVfcwcZhw({required this.isBlack});

  factory tMgsVfcwcZhw.fromJson(Map<String, dynamic> pGj3K80Kewn) =>
      tMgsVfcwcZhw(
          isBlack: (pGj3K80Kewn[_obfStr(<int>[
                112,
                1,
                168,
                126,
                121,
                102,
                42,
                0,
                128,
                21,
                177,
                24
              ], <int>[
                170,
                179,
                190,
                90,
                78,
                233,
                120,
                178
              ], <int>[
                90,
                142,
                58,
                176,
                19,
                129,
                83,
                130,
                219,
                117,
                178,
                42,
                226,
                188,
                237,
                118
              ])] ??
              false) as bool);

  Map<String, dynamic> toJson() => {'is_black': isBlack};
}

// Recommend list models
class tGBy7rrXQZq {
  final List<tOc2WonT5a1> list;

  tGBy7rrXQZq({required this.list});

  factory tGBy7rrXQZq.fromJson(Map<String, dynamic> pLjhkgccWhbF) {
    final lkVxd4bBrYufb = (pLjhkgccWhbF[_obfStr(<int>[
              148,
              137,
              7,
              3,
              125,
              238,
              170,
              166,
              221,
              156,
              140,
              2
            ], <int>[
              146,
              202,
              146,
              42
            ], <int>[
              135,
              19,
              186,
              117,
              32,
              180,
              243,
              79,
              191,
              145,
              206,
              97,
              71,
              139,
              240,
              111
            ])] as List<dynamic>? ??
            [])
        .map((pFynPZbd7Iou) =>
            tOc2WonT5a1.fromJson(pFynPZbd7Iou as Map<String, dynamic>))
        .toList();
    return tGBy7rrXQZq(list: lkVxd4bBrYufb);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((plaUTxD5gel) => plaUTxD5gel.toJson()).toList()};
}

class tOc2WonT5a1 {
  final num age;
  final tJmQ6CDbFnL? backgroundWall;
  final String birth;
  final bool? call;
  final tA2flQbfkL16? charmLevel;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final num gender;
  final num goodId;
  final t6SiyKWTix8? headFrame;
  final bool isOfficial;
  final bool isSendGreet;
  final bool isSocialAnchor;
  final num level;
  final String nick;
  final num onlineTs;
  final String portrait;
  final t5g9dYfuQOG? roomCard;
  final tuzLKOoL2KE? roomFrame;
  final tY6qSLbfPjLhb? soundPattern;
  final List<t8bJbpcoi9wA> titlePlaque;
  final num uid;
  final tvudveFb1W4? vehicle;
  final t9ik1sb19obF? wealthLevel;
  final t7OO7ibCaNMQ? clientShow; // 客户端展示状态

  tOc2WonT5a1({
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

  factory tOc2WonT5a1.fromJson(Map<String, dynamic> prgBsBbWFihP) =>
      tOc2WonT5a1(
        age: prgBsBbWFihP[_obfStr(<int>[
              89,
              174,
              102,
              39,
              249,
              223,
              181,
              60,
              213,
              129,
              168,
              254
            ], <int>[
              2,
              111,
              9
            ], <int>[
              32,
              138,
              205,
              67,
              146,
              52,
              62,
              216,
              89,
              205,
              30,
              177,
              179,
              143,
              51,
              160
            ])] as num? ??
            0,
        backgroundWall: prgBsBbWFihP[_obfStr(<int>[
                  105,
                  208,
                  22,
                  67,
                  112,
                  144,
                  196,
                  67,
                  197,
                  10,
                  15,
                  190
                ], <int>[
                  66,
                  154,
                  8,
                  78,
                  123,
                  110,
                  181,
                  111,
                  253,
                  99,
                  61,
                  182,
                  245,
                  112,
                  71
                ], <int>[
                  24,
                  73,
                  101,
                  31,
                  40,
                  12,
                  133,
                  183,
                  179,
                  74,
                  103,
                  29,
                  9,
                  102,
                  179,
                  59
                ])] ==
                null
            ? null
            : tJmQ6CDbFnL.fromJson(prgBsBbWFihP[_obfStr(<int>[
                7,
                39,
                44,
                198,
                216,
                142,
                168,
                132,
                78,
                59,
                42,
                88
              ], <int>[
                62,
                25,
                72,
                4,
                28,
                199,
                163,
                94,
                95,
                52,
                12,
                72,
                180,
                117,
                202
              ], <int>[
                249,
                143,
                186,
                231,
                189,
                170,
                227,
                137,
                203,
                190,
                46,
                129,
                5,
                38,
                49,
                254
              ])] as Map<String, dynamic>),
        birth: (prgBsBbWFihP[_obfStr(<int>[
              8,
              228,
              23,
              146,
              69,
              61,
              22,
              114,
              84,
              97,
              169,
              217
            ], <int>[
              248,
              66,
              117,
              133,
              41
            ], <int>[
              41,
              7,
              177,
              229,
              215,
              13,
              215,
              220,
              96,
              61,
              159,
              139,
              44,
              28,
              173,
              181
            ])] ??
            '') as String,
        call: prgBsBbWFihP[_obfStr(<int>[
          142,
          95,
          171,
          234,
          220,
          81,
          211,
          193,
          217,
          61,
          17,
          165
        ], <int>[
          102,
          100,
          103,
          220
        ], <int>[
          157,
          133,
          111,
          25,
          241,
          76,
          101,
          233,
          102,
          199,
          249,
          221,
          122,
          25,
          175,
          91
        ])] as bool?,
        charmLevel: prgBsBbWFihP[_obfStr(<int>[
                  170,
                  56,
                  194,
                  157,
                  138,
                  52,
                  189,
                  116,
                  45,
                  142,
                  8,
                  3
                ], <int>[
                  116,
                  139,
                  113,
                  251,
                  249,
                  221,
                  156,
                  138,
                  150,
                  172,
                  83
                ], <int>[
                  180,
                  98,
                  222,
                  158,
                  136,
                  77,
                  179,
                  193,
                  0,
                  74,
                  171,
                  198,
                  128,
                  159,
                  231,
                  169
                ])] ==
                null
            ? null
            : tA2flQbfkL16.fromJson(prgBsBbWFihP[_obfStr(<int>[
                230,
                245,
                212,
                9,
                152,
                63,
                39,
                154,
                190,
                203,
                218,
                1
              ], <int>[
                205,
                183,
                18,
                45,
                63,
                222,
                13,
                186,
                235,
                233,
                164
              ], <int>[
                43,
                151,
                198,
                184,
                131,
                205,
                203,
                7,
                67,
                94,
                199,
                101,
                51,
                249,
                50,
                211
              ])] as Map<String, dynamic>),
        countryCode: (prgBsBbWFihP[_obfStr(<int>[
              229,
              126,
              156,
              226,
              118,
              60,
              14,
              51,
              49,
              123,
              63,
              255
            ], <int>[
              5,
              16,
              225,
              55,
              29,
              96,
              129,
              141,
              203,
              245,
              83,
              185
            ], <int>[
              56,
              85,
              189,
              222,
              185,
              89,
              30,
              177,
              232,
              46,
              173,
              7,
              253,
              173,
              64,
              194
            ])] ??
            '') as String,
        countryFlag: (prgBsBbWFihP[_obfStr(<int>[
              103,
              217,
              239,
              190,
              24,
              40,
              7,
              28,
              197,
              159,
              150,
              24
            ], <int>[
              202,
              204,
              122,
              147,
              26,
              120,
              228,
              46,
              193,
              225,
              230,
              112
            ], <int>[
              39,
              51,
              113,
              165,
              76,
              7,
              144,
              3,
              209,
              216,
              140,
              139,
              16,
              166,
              71,
              252
            ])] ??
            '') as String,
        countryName: (prgBsBbWFihP[_obfStr(<int>[
              123,
              15,
              70,
              98,
              155,
              20,
              146,
              103,
              204,
              196,
              243,
              25
            ], <int>[
              101,
              17,
              169,
              17,
              50,
              156,
              80,
              246,
              47,
              153,
              216,
              144
            ], <int>[
              65,
              26,
              200,
              30,
              44,
              17,
              239,
              143,
              54,
              18,
              45,
              63,
              221,
              162,
              179,
              1
            ])] ??
            '') as String,
        cv: (prgBsBbWFihP[_obfStr(<int>[
              211,
              179,
              142,
              191,
              232,
              102,
              58,
              50,
              50,
              177,
              142,
              54
            ], <int>[
              99,
              210
            ], <int>[
              117,
              92,
              58,
              87,
              36,
              75,
              221,
              76,
              158,
              93,
              123,
              179,
              16,
              155,
              199,
              244
            ])] ??
            '') as String,
        description: (prgBsBbWFihP[_obfStr(<int>[
              183,
              229,
              183,
              147,
              81,
              32,
              143,
              26,
              217,
              175,
              220,
              104
            ], <int>[
              124,
              150,
              129,
              37,
              188,
              252,
              104,
              73,
              69,
              85,
              233
            ], <int>[
              206,
              189,
              71,
              167,
              140,
              237,
              153,
              173,
              100,
              84,
              147,
              178,
              167,
              240,
              76,
              84
            ])] ??
            '') as String,
        gender: prgBsBbWFihP[_obfStr(<int>[
              237,
              120,
              27,
              240,
              133,
              187,
              21,
              67,
              12,
              146,
              33,
              80
            ], <int>[
              16,
              71,
              148,
              11,
              186,
              14
            ], <int>[
              72,
              160,
              247,
              209,
              210,
              50,
              244,
              211,
              253,
              160,
              245,
              87,
              202,
              20,
              82,
              91
            ])] as num? ??
            0,
        goodId: prgBsBbWFihP[_obfStr(<int>[
              46,
              160,
              108,
              92,
              20,
              104,
              137,
              111,
              147,
              216,
              131,
              139
            ], <int>[
              9,
              102,
              239,
              62,
              241,
              57,
              199
            ], <int>[
              35,
              8,
              22,
              243,
              77,
              53,
              99,
              38,
              193,
              145,
              212,
              205,
              183,
              26,
              83,
              61
            ])] as num? ??
            0,
        headFrame: prgBsBbWFihP[_obfStr(<int>[
                  152,
                  245,
                  10,
                  130,
                  53,
                  186,
                  126,
                  30,
                  179,
                  144,
                  212,
                  77
                ], <int>[
                  210,
                  117,
                  243,
                  88,
                  228,
                  97,
                  51,
                  53,
                  94,
                  170
                ], <int>[
                  47,
                  35,
                  87,
                  238,
                  137,
                  64,
                  3,
                  159,
                  209,
                  208,
                  229,
                  83,
                  233,
                  215,
                  188,
                  89
                ])] ==
                null
            ? null
            : t6SiyKWTix8.fromJson(prgBsBbWFihP[_obfStr(<int>[
                103,
                255,
                95,
                235,
                55,
                14,
                29,
                225,
                68,
                67,
                253,
                204
              ], <int>[
                43,
                80,
                63,
                102,
                8,
                31,
                37,
                95,
                248,
                165
              ], <int>[
                13,
                81,
                175,
                62,
                72,
                126,
                207,
                191,
                50,
                136,
                116,
                180,
                47,
                152,
                85,
                121
              ])] as Map<String, dynamic>),
        isOfficial: (prgBsBbWFihP[_obfStr(<int>[
              107,
              172,
              125,
              182,
              203,
              228,
              84,
              11,
              18,
              3,
              143,
              238
            ], <int>[
              150,
              239,
              19,
              185,
              92,
              49,
              221,
              249,
              79,
              212,
              250
            ], <int>[
              95,
              49,
              249,
              96,
              216,
              121,
              111,
              67,
              41,
              11,
              102,
              92,
              146,
              69,
              39,
              207
            ])] ??
            false) as bool,
        isSendGreet: (prgBsBbWFihP[_obfStr(<int>[
              74,
              75,
              173,
              56,
              244,
              25,
              140,
              249,
              226,
              207,
              120,
              105
            ], <int>[
              168,
              78,
              26,
              78,
              255,
              51,
              40,
              69,
              243,
              22,
              243,
              188,
              74
            ], <int>[
              115,
              247,
              180,
              178,
              208,
              91,
              121,
              88,
              103,
              32,
              195,
              127,
              105,
              212,
              47,
              156
            ])] ??
            false) as bool,
        isSocialAnchor: (prgBsBbWFihP[_obfStr(<int>[
              154,
              84,
              231,
              238,
              39,
              170,
              106,
              78,
              36,
              60,
              200,
              177
            ], <int>[
              247,
              175,
              243,
              94,
              113,
              169,
              52,
              250,
              184,
              56,
              149,
              8,
              30,
              253,
              100,
              218
            ], <int>[
              67,
              122,
              53,
              90,
              10,
              170,
              250,
              98,
              218,
              130,
              11,
              36,
              240,
              161,
              119,
              214
            ])] ??
            false) as bool,
        level: prgBsBbWFihP[_obfStr(<int>[
              160,
              73,
              181,
              204,
              223,
              129,
              134,
              186,
              35,
              49,
              168,
              80
            ], <int>[
              174,
              157,
              186,
              116,
              5
            ], <int>[
              71,
              184,
              72,
              217,
              57,
              164,
              88,
              5,
              174,
              20,
              139,
              114,
              113,
              196,
              143,
              200
            ])] as num? ??
            0,
        nick: (prgBsBbWFihP[_obfStr(<int>[
              153,
              81,
              232,
              200,
              56,
              248,
              94,
              115,
              79,
              123,
              32,
              30
            ], <int>[
              146,
              65,
              50,
              117
            ], <int>[
              25,
              130,
              91,
              237,
              95,
              41,
              14,
              52,
              57,
              2,
              35,
              136,
              139,
              214,
              153,
              38
            ])] ??
            '') as String,
        onlineTs: prgBsBbWFihP[_obfStr(<int>[
              46,
              219,
              31,
              112,
              9,
              140,
              252,
              39,
              9,
              109,
              210,
              254
            ], <int>[
              9,
              166,
              144,
              188,
              118,
              194,
              88,
              100,
              98
            ], <int>[
              198,
              224,
              234,
              249,
              93,
              67,
              255,
              150,
              228,
              107,
              115,
              33,
              47,
              88,
              250,
              151
            ])] as num? ??
            0,
        portrait: (prgBsBbWFihP[_obfStr(<int>[
              106,
              18,
              51,
              58,
              113,
              67,
              203,
              153,
              15,
              144,
              86,
              254
            ], <int>[
              18,
              226,
              217,
              252,
              21,
              173,
              120,
              165
            ], <int>[
              197,
              84,
              161,
              94,
              241,
              34,
              133,
              251,
              37,
              146,
              162,
              192,
              85,
              240,
              72,
              79
            ])] ??
            '') as String,
        roomCard: prgBsBbWFihP[_obfStr(<int>[
                  38,
                  53,
                  48,
                  186,
                  159,
                  25,
                  118,
                  120,
                  108,
                  27,
                  145,
                  84
                ], <int>[
                  224,
                  108,
                  216,
                  177,
                  45,
                  232,
                  18,
                  188,
                  129
                ], <int>[
                  28,
                  223,
                  61,
                  242,
                  107,
                  124,
                  116,
                  213,
                  34,
                  50,
                  210,
                  64,
                  28,
                  141,
                  64,
                  234
                ])] ==
                null
            ? null
            : t5g9dYfuQOG.fromJson(prgBsBbWFihP[_obfStr(<int>[
                6,
                207,
                253,
                171,
                233,
                65,
                146,
                177,
                14,
                236,
                142,
                237
              ], <int>[
                28,
                114,
                223,
                139,
                105,
                156,
                82,
                109,
                128
              ], <int>[
                11,
                246,
                173,
                248,
                179,
                170,
                128,
                166,
                252,
                239,
                225,
                31,
                235,
                143,
                55,
                94
              ])] as Map<String, dynamic>),
        roomFrame: prgBsBbWFihP[_obfStr(<int>[
                  51,
                  165,
                  144,
                  172,
                  124,
                  75,
                  201,
                  20,
                  217,
                  152,
                  70,
                  211
                ], <int>[
                  67,
                  10,
                  16,
                  115,
                  180,
                  67,
                  175,
                  94,
                  104,
                  30
                ], <int>[
                  65,
                  32,
                  118,
                  116,
                  98,
                  205,
                  240,
                  143,
                  163,
                  123,
                  121,
                  59,
                  100,
                  163,
                  237,
                  152
                ])] ==
                null
            ? null
            : tuzLKOoL2KE.fromJson(prgBsBbWFihP[_obfStr(<int>[
                70,
                147,
                147,
                76,
                149,
                68,
                185,
                124,
                2,
                78,
                243,
                199
              ], <int>[
                113,
                7,
                24,
                15,
                210,
                13,
                225,
                178,
                243,
                81
              ], <int>[
                239,
                102,
                179,
                164,
                79,
                206,
                91,
                68,
                102,
                157,
                179,
                132,
                176,
                2,
                131,
                205
              ])] as Map<String, dynamic>),
        soundPattern: prgBsBbWFihP[_obfStr(<int>[
                  233,
                  153,
                  1,
                  254,
                  211,
                  195,
                  251,
                  150,
                  172,
                  88,
                  23,
                  14
                ], <int>[
                  31,
                  5,
                  2,
                  130,
                  155,
                  48,
                  209,
                  249,
                  118,
                  133,
                  246,
                  107,
                  87
                ], <int>[
                  209,
                  114,
                  159,
                  172,
                  48,
                  187,
                  69,
                  3,
                  170,
                  248,
                  109,
                  232,
                  240,
                  137,
                  198,
                  138
                ])] ==
                null
            ? null
            : tY6qSLbfPjLhb.fromJson(prgBsBbWFihP[_obfStr(<int>[
                57,
                241,
                73,
                14,
                193,
                73,
                34,
                200,
                63,
                162,
                120,
                43
              ], <int>[
                149,
                110,
                195,
                50,
                44,
                16,
                46,
                98,
                240,
                141,
                76,
                216,
                211
              ], <int>[
                82,
                138,
                42,
                56,
                3,
                8,
                222,
                52,
                182,
                197,
                218,
                242,
                182,
                152,
                12,
                62
              ])] as Map<String, dynamic>),
        titlePlaque: (prgBsBbWFihP[_obfStr(<int>[
                  156,
                  54,
                  133,
                  62,
                  73,
                  114,
                  1,
                  116,
                  44,
                  16,
                  1,
                  238
                ], <int>[
                  191,
                  74,
                  152,
                  60,
                  13,
                  199,
                  0,
                  110,
                  198,
                  177,
                  197,
                  127
                ], <int>[
                  158,
                  175,
                  225,
                  157,
                  42,
                  245,
                  121,
                  145,
                  120,
                  94,
                  65,
                  43,
                  229,
                  144,
                  133,
                  77
                ])] as List<dynamic>? ??
                [])
            .map((pO2o8qruTgb) =>
                t8bJbpcoi9wA.fromJson(pO2o8qruTgb as Map<String, dynamic>))
            .toList(),
        uid: prgBsBbWFihP[_obfStr(<int>[
              153,
              62,
              160,
              242,
              2,
              142,
              36,
              43,
              29,
              13,
              104,
              174
            ], <int>[
              82,
              220,
              114
            ], <int>[
              105,
              13,
              217,
              237,
              176,
              133,
              93,
              116,
              23,
              67,
              118,
              96,
              175,
              190,
              20,
              225
            ])] as num? ??
            0,
        vehicle: prgBsBbWFihP[_obfStr(<int>[
                  239,
                  78,
                  224,
                  1,
                  74,
                  72,
                  238,
                  198,
                  57,
                  60,
                  165,
                  174
                ], <int>[
                  51,
                  219,
                  102,
                  146,
                  227,
                  14,
                  35
                ], <int>[
                  73,
                  247,
                  41,
                  122,
                  50,
                  117,
                  156,
                  188,
                  198,
                  189,
                  228,
                  154,
                  133,
                  35,
                  89,
                  31
                ])] ==
                null
            ? null
            : tvudveFb1W4.fromJson(prgBsBbWFihP[_obfStr(<int>[
                239,
                164,
                248,
                46,
                133,
                119,
                39,
                249,
                18,
                83,
                209,
                49
              ], <int>[
                25,
                43,
                210,
                255,
                166,
                50,
                133
              ], <int>[
                241,
                101,
                208,
                7,
                190,
                119,
                143,
                234,
                144,
                38,
                122,
                67,
                31,
                31,
                140,
                79
              ])] as Map<String, dynamic>),
        wealthLevel: prgBsBbWFihP[_obfStr(<int>[
                  111,
                  129,
                  193,
                  229,
                  82,
                  38,
                  239,
                  169,
                  46,
                  168,
                  180,
                  105
                ], <int>[
                  28,
                  103,
                  46,
                  187,
                  26,
                  238,
                  134,
                  144,
                  145,
                  116,
                  71,
                  25
                ], <int>[
                  0,
                  249,
                  235,
                  191,
                  176,
                  19,
                  153,
                  118,
                  7,
                  15,
                  62,
                  85,
                  247,
                  33,
                  159,
                  131
                ])] ==
                null
            ? null
            : t9ik1sb19obF.fromJson(prgBsBbWFihP[_obfStr(<int>[
                102,
                189,
                220,
                72,
                44,
                9,
                41,
                16,
                82,
                205,
                221,
                44
              ], <int>[
                54,
                15,
                119,
                222,
                59,
                32,
                139,
                150,
                66,
                46,
                6,
                138
              ], <int>[
                109,
                242,
                96,
                16,
                238,
                7,
                2,
                3,
                142,
                93,
                214,
                169,
                236,
                2,
                175,
                103
              ])] as Map<String, dynamic>),
        clientShow: prgBsBbWFihP[_obfStr(<int>[
                  208,
                  120,
                  146,
                  128,
                  171,
                  73,
                  13,
                  92,
                  208,
                  211,
                  55,
                  74
                ], <int>[
                  0,
                  214,
                  195,
                  141,
                  161,
                  199,
                  47,
                  154,
                  246,
                  108,
                  109
                ], <int>[
                  190,
                  238,
                  144,
                  65,
                  104,
                  17,
                  236,
                  186,
                  252,
                  128,
                  222,
                  68,
                  245,
                  222,
                  154,
                  142
                ])] ==
                null
            ? null
            : t7OO7ibCaNMQ.fromJson(prgBsBbWFihP[_obfStr(<int>[
                14,
                254,
                188,
                73,
                30,
                166,
                111,
                178,
                138,
                204,
                252,
                159
              ], <int>[
                170,
                149,
                80,
                112,
                47,
                39,
                243,
                170,
                43,
                96,
                100
              ], <int>[
                73,
                218,
                91,
                119,
                254,
                92,
                87,
                151,
                234,
                181,
                162,
                13,
                157,
                29,
                121,
                92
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
            titlePlaque.map((pnkFLpcjVhEW) => pnkFLpcjVhEW.toJson()).toList(),
        'uid': uid,
        'vehicle': vehicle?.toJson(),
        'wealth_level': wealthLevel?.toJson(),
        'client_show': clientShow?.toJson(),
      };
}

// StatusClientShow 已抽离至 status_models.dart

class tJmQ6CDbFnL {
  final num effectType;
  final String name;
  final String previewUrl;
  final tRdKQ9FNFOu? resExtObj;
  final num resId;
  final num resImgType;
  final tir8nLbFBBpp? resName;
  final String url;

  tJmQ6CDbFnL({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tJmQ6CDbFnL.fromJson(Map<String, dynamic> pym5Lqb7ULtX) =>
      tJmQ6CDbFnL(
        effectType: pym5Lqb7ULtX[_obfStr(<int>[
              47,
              9,
              140,
              17,
              123,
              11,
              182,
              61,
              138,
              227,
              71,
              177
            ], <int>[
              68,
              134,
              208,
              32,
              111,
              134,
              182,
              101,
              94,
              150,
              61
            ], <int>[
              221,
              150,
              202,
              115,
              14,
              189,
              50,
              208,
              96,
              183,
              61,
              43,
              238,
              197,
              167,
              153
            ])] as num? ??
            0,
        name: (pym5Lqb7ULtX[_obfStr(<int>[
              208,
              214,
              200,
              70,
              145,
              201,
              127,
              137,
              234,
              26,
              108,
              179
            ], <int>[
              67,
              224,
              180,
              176
            ], <int>[
              72,
              217,
              68,
              161,
              252,
              176,
              73,
              252,
              76,
              8,
              82,
              134,
              113,
              109,
              146,
              180
            ])] ??
            '') as String,
        previewUrl: (pym5Lqb7ULtX[_obfStr(<int>[
              30,
              190,
              64,
              242,
              26,
              93,
              37,
              222,
              151,
              223,
              25,
              9
            ], <int>[
              219,
              219,
              150,
              3,
              249,
              162,
              179,
              17,
              241,
              128,
              23
            ], <int>[
              215,
              0,
              58,
              215,
              240,
              110,
              107,
              130,
              246,
              219,
              61,
              31,
              126,
              21,
              133,
              16
            ])] ??
            '') as String,
        resExtObj: pym5Lqb7ULtX[_obfStr(<int>[
                  112,
                  247,
                  82,
                  73,
                  0,
                  85,
                  13,
                  61,
                  79,
                  208,
                  233,
                  4
                ], <int>[
                  80,
                  73,
                  20,
                  165,
                  254,
                  8,
                  203,
                  88,
                  20,
                  163,
                  85
                ], <int>[
                  221,
                  173,
                  26,
                  156,
                  122,
                  184,
                  131,
                  13,
                  164,
                  241,
                  2,
                  120,
                  116,
                  43,
                  246,
                  9
                ])] ==
                null
            ? null
            : tRdKQ9FNFOu.fromJson(pym5Lqb7ULtX[_obfStr(<int>[
                5,
                25,
                161,
                123,
                55,
                122,
                23,
                33,
                209,
                136,
                41,
                2
              ], <int>[
                209,
                9,
                52,
                152,
                78,
                107,
                24,
                0,
                195,
                217,
                171
              ], <int>[
                111,
                143,
                134,
                51,
                29,
                10,
                2,
                230,
                224,
                5,
                211,
                183,
                210,
                183,
                173,
                85
              ])] as Map<String, dynamic>),
        resId: pym5Lqb7ULtX[_obfStr(<int>[
              105,
              75,
              171,
              232,
              67,
              98,
              172,
              64,
              168,
              157,
              203,
              144
            ], <int>[
              47,
              220,
              1,
              108,
              197,
              139
            ], <int>[
              135,
              131,
              13,
              123,
              193,
              132,
              51,
              73,
              143,
              164,
              207,
              136,
              51,
              72,
              55,
              83
            ])] as num? ??
            0,
        resImgType: pym5Lqb7ULtX[_obfStr(<int>[
              109,
              137,
              174,
              69,
              190,
              126,
              33,
              51,
              133,
              191,
              137,
              155
            ], <int>[
              3,
              25,
              127,
              36,
              150,
              47,
              240,
              169,
              103,
              212,
              175,
              198
            ], <int>[
              204,
              209,
              10,
              210,
              74,
              121,
              142,
              245,
              178,
              253,
              193,
              127,
              5,
              145,
              126,
              143
            ])] as num? ??
            0,
        resName: pym5Lqb7ULtX[_obfStr(<int>[
                  36,
                  193,
                  10,
                  35,
                  230,
                  64,
                  222,
                  136,
                  15,
                  2,
                  98,
                  137
                ], <int>[
                  202,
                  221,
                  230,
                  38,
                  120,
                  229,
                  87,
                  51
                ], <int>[
                  115,
                  85,
                  99,
                  195,
                  135,
                  241,
                  252,
                  161,
                  227,
                  218,
                  135,
                  252,
                  222,
                  199,
                  81,
                  140
                ])] ==
                null
            ? null
            : tir8nLbFBBpp.fromJson(pym5Lqb7ULtX[_obfStr(<int>[
                4,
                90,
                47,
                59,
                241,
                2,
                242,
                117,
                39,
                124,
                126,
                198
              ], <int>[
                159,
                37,
                189,
                151,
                206,
                36,
                187,
                236
              ], <int>[
                93,
                78,
                236,
                242,
                179,
                254,
                244,
                33,
                223,
                239,
                47,
                175,
                129,
                11,
                36,
                24
              ])] as Map<String, dynamic>),
        url: (pym5Lqb7ULtX[_obfStr(<int>[
              242,
              134,
              247,
              162,
              29,
              213,
              0,
              186,
              218,
              174,
              247,
              247
            ], <int>[
              61,
              166,
              212
            ], <int>[
              119,
              10,
              139,
              251,
              239,
              113,
              180,
              173,
              189,
              151,
              98,
              89,
              31,
              149,
              97,
              202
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

class tRdKQ9FNFOu {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tRdKQ9FNFOu({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tRdKQ9FNFOu.fromJson(Map<String, dynamic> pjMoPibFPpp3) =>
      tRdKQ9FNFOu(
        floatingScreenBottomPic: (pjMoPibFPpp3[_obfStr(<int>[
              2,
              156,
              175,
              1,
              104,
              142,
              64,
              8,
              180,
              211,
              235,
              123
            ], <int>[
              155,
              173,
              243,
              48,
              159,
              181,
              217,
              191,
              1,
              140,
              28,
              12,
              141,
              65,
              155,
              82,
              206,
              72,
              128,
              199,
              181,
              222,
              86,
              65,
              206,
              20
            ], <int>[
              115,
              35,
              40,
              90,
              189,
              150,
              37,
              162,
              8,
              189,
              95,
              80,
              203,
              113,
              72,
              96
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pjMoPibFPpp3[_obfStr(<int>[
              23,
              217,
              174,
              99,
              217,
              26,
              126,
              20,
              131,
              45,
              184,
              209
            ], <int>[
              207,
              194,
              159,
              52,
              136,
              191,
              180,
              13,
              106,
              193,
              252,
              128,
              125,
              248,
              226,
              114,
              207,
              18,
              158,
              50,
              192,
              32,
              100,
              88,
              97,
              58,
              113,
              18,
              47,
              86,
              79
            ], <int>[
              200,
              6,
              85,
              188,
              202,
              61,
              45,
              222,
              246,
              84,
              190,
              31,
              58,
              242,
              170,
              66
            ])] ??
            '') as String,
        floatingScreenNickColor: (pjMoPibFPpp3[_obfStr(<int>[
              8,
              31,
              246,
              123,
              95,
              241,
              128,
              97,
              224,
              221,
              3,
              37
            ], <int>[
              136,
              57,
              228,
              71,
              253,
              211,
              86,
              96,
              45,
              29,
              244,
              214,
              223,
              52,
              97,
              200,
              25,
              23,
              165,
              168,
              210,
              176,
              109,
              188,
              175,
              86
            ], <int>[
              140,
              243,
              7,
              96,
              201,
              108,
              159,
              161,
              121,
              143,
              144,
              54,
              96,
              94,
              32,
              127
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tir8nLbFBBpp {
  final String ar;
  final String en;
  final String zh;

  tir8nLbFBBpp({required this.ar, required this.en, required this.zh});

  factory tir8nLbFBBpp.fromJson(Map<String, dynamic> psdxc1R8Npy) =>
      tir8nLbFBBpp(
        ar: (psdxc1R8Npy[_obfStr(<int>[
              18,
              113,
              34,
              120,
              60,
              181,
              83,
              189,
              211,
              4,
              195,
              10
            ], <int>[
              191,
              130
            ], <int>[
              155,
              108,
              51,
              9,
              63,
              214,
              68,
              113,
              193,
              7,
              89,
              130,
              216,
              248,
              101,
              191
            ])] ??
            '') as String,
        en: (psdxc1R8Npy[_obfStr(<int>[
              146,
              150,
              94,
              29,
              212,
              0,
              195,
              108,
              69,
              212,
              247,
              13
            ], <int>[
              197,
              232
            ], <int>[
              244,
              235,
              102,
              205,
              187,
              132,
              209,
              179,
              23,
              69,
              235,
              254,
              91,
              245,
              149,
              124
            ])] ??
            '') as String,
        zh: (psdxc1R8Npy[_obfStr(<int>[
              146,
              215,
              69,
              160,
              209,
              107,
              137,
              37,
              100,
              210,
              126,
              44
            ], <int>[
              1,
              212
            ], <int>[
              217,
              211,
              205,
              205,
              118,
              231,
              205,
              103,
              27,
              250,
              43,
              0,
              157,
              246,
              20,
              84
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tA2flQbfkL16 {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  tA2flQbfkL16({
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

  factory tA2flQbfkL16.fromJson(Map<String, dynamic> p6NMnjcaXte8) =>
      tA2flQbfkL16(
        currentLevelMax: p6NMnjcaXte8[_obfStr(<int>[
              75,
              112,
              22,
              25,
              86,
              225,
              132,
              115,
              149,
              1,
              67,
              75
            ], <int>[
              47,
              139,
              53,
              174,
              103,
              39,
              166,
              90,
              254,
              1,
              14,
              59,
              60,
              14,
              151,
              227,
              156
            ], <int>[
              171,
              184,
              190,
              8,
              150,
              34,
              30,
              107,
              224,
              14,
              158,
              159,
              30,
              27,
              183,
              114
            ])] as num? ??
            0,
        currentLevelMin: p6NMnjcaXte8[_obfStr(<int>[
              216,
              244,
              88,
              1,
              11,
              217,
              234,
              130,
              20,
              111,
              100,
              160
            ], <int>[
              82,
              225,
              34,
              95,
              29,
              241,
              60,
              128,
              191,
              68,
              143,
              60,
              126,
              37,
              172,
              247,
              14
            ], <int>[
              35,
              181,
              157,
              183,
              230,
              4,
              127,
              87,
              24,
              50,
              196,
              39,
              174,
              34,
              156,
              217
            ])] as num? ??
            0,
        currentValue: p6NMnjcaXte8[_obfStr(<int>[
              150,
              182,
              69,
              117,
              198,
              130,
              224,
              203,
              28,
              37,
              124,
              91
            ], <int>[
              77,
              123,
              120,
              105,
              20,
              145,
              175,
              30,
              194,
              166,
              74,
              125,
              74
            ], <int>[
              107,
              83,
              181,
              54,
              26,
              181,
              168,
              161,
              116,
              191,
              168,
              251,
              176,
              20,
              39,
              148
            ])] as num? ??
            0,
        distanceNext: p6NMnjcaXte8[_obfStr(<int>[
              10,
              119,
              132,
              112,
              206,
              48,
              30,
              203,
              129,
              104,
              209,
              202
            ], <int>[
              64,
              31,
              198,
              226,
              206,
              125,
              27,
              182,
              169,
              184,
              143,
              78,
              241
            ], <int>[
              182,
              47,
              123,
              85,
              203,
              10,
              179,
              128,
              39,
              148,
              195,
              173,
              2,
              240,
              187,
              20
            ])] as num? ??
            0,
        level: p6NMnjcaXte8[_obfStr(<int>[
              4,
              133,
              6,
              81,
              131,
              64,
              107,
              232,
              117,
              12,
              202,
              111
            ], <int>[
              110,
              86,
              28,
              31,
              44
            ], <int>[
              147,
              251,
              124,
              26,
              148,
              244,
              138,
              252,
              15,
              2,
              86,
              9,
              138,
              243,
              6,
              89
            ])] as num? ??
            0,
        levelBackground: (p6NMnjcaXte8[_obfStr(<int>[
              154,
              224,
              60,
              184,
              159,
              123,
              22,
              103,
              34,
              114,
              217,
              20
            ], <int>[
              62,
              203,
              135,
              115,
              201,
              63,
              227,
              207,
              34,
              49,
              158,
              145,
              128,
              40,
              196,
              187
            ], <int>[
              197,
              182,
              114,
              52,
              65,
              232,
              178,
              187,
              53,
              244,
              210,
              31,
              90,
              111,
              28,
              112
            ])] ??
            '') as String,
        levelIcon: (p6NMnjcaXte8[_obfStr(<int>[
              181,
              75,
              22,
              237,
              225,
              12,
              124,
              136,
              90,
              169,
              60,
              113
            ], <int>[
              215,
              194,
              231,
              183,
              98,
              72,
              102,
              209,
              72,
              72
            ], <int>[
              161,
              87,
              87,
              104,
              45,
              2,
              9,
              24,
              192,
              185,
              218,
              84,
              102,
              237,
              84,
              55
            ])] ??
            '') as String,
        levelLabel: (p6NMnjcaXte8[_obfStr(<int>[
              243,
              23,
              126,
              90,
              185,
              201,
              140,
              188,
              58,
              89,
              73,
              150
            ], <int>[
              85,
              150,
              103,
              197,
              11,
              123,
              130,
              113,
              148,
              175,
              239
            ], <int>[
              53,
              104,
              58,
              134,
              2,
              124,
              99,
              0,
              189,
              201,
              152,
              46,
              84,
              73,
              189,
              34
            ])] ??
            '') as String,
        uid: p6NMnjcaXte8[_obfStr(<int>[
              63,
              234,
              128,
              157,
              158,
              212,
              226,
              109,
              77,
              108,
              96,
              238
            ], <int>[
              9,
              144,
              30
            ], <int>[
              211,
              248,
              189,
              236,
              223,
              38,
              73,
              241,
              254,
              79,
              217,
              21,
              167,
              236,
              79,
              137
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

class t6SiyKWTix8 {
  final num effectType;
  final String name;
  final String previewUrl;
  final tYa996bAzYJT? resExtObj;
  final num resId;
  final num resImgType;
  final tVqPEbque8eb? resName;
  final String url;

  t6SiyKWTix8({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory t6SiyKWTix8.fromJson(Map<String, dynamic> ppWiwicYdPby) =>
      t6SiyKWTix8(
        effectType: ppWiwicYdPby[_obfStr(<int>[
              190,
              145,
              142,
              213,
              32,
              88,
              26,
              244,
              71,
              238,
              229,
              90
            ], <int>[
              34,
              152,
              79,
              1,
              178,
              56,
              174,
              126,
              192,
              252,
              240
            ], <int>[
              20,
              199,
              135,
              229,
              142,
              231,
              98,
              96,
              47,
              89,
              52,
              142,
              6,
              66,
              218,
              4
            ])] as num? ??
            0,
        name: (ppWiwicYdPby[_obfStr(<int>[
              46,
              230,
              105,
              142,
              206,
              112,
              106,
              251,
              25,
              56,
              156,
              87
            ], <int>[
              164,
              44,
              182,
              165
            ], <int>[
              36,
              158,
              34,
              21,
              99,
              73,
              152,
              252,
              233,
              15,
              216,
              228,
              200,
              15,
              198,
              171
            ])] ??
            '') as String,
        previewUrl: (ppWiwicYdPby[_obfStr(<int>[
              46,
              187,
              81,
              143,
              105,
              232,
              11,
              181,
              43,
              189,
              37,
              60
            ], <int>[
              163,
              101,
              5,
              55,
              123,
              13,
              178,
              151,
              136,
              77,
              219
            ], <int>[
              156,
              138,
              26,
              214,
              235,
              194,
              219,
              135,
              24,
              79,
              138,
              66,
              23,
              0,
              190,
              203
            ])] ??
            '') as String,
        resExtObj: ppWiwicYdPby[_obfStr(<int>[
                  118,
                  210,
                  33,
                  186,
                  148,
                  17,
                  47,
                  10,
                  0,
                  147,
                  131,
                  61
                ], <int>[
                  252,
                  254,
                  109,
                  2,
                  124,
                  56,
                  150,
                  53,
                  38,
                  91,
                  195
                ], <int>[
                  70,
                  147,
                  141,
                  244,
                  10,
                  1,
                  173,
                  135,
                  200,
                  136,
                  135,
                  252,
                  95,
                  203,
                  80,
                  126
                ])] ==
                null
            ? null
            : tYa996bAzYJT.fromJson(ppWiwicYdPby[_obfStr(<int>[
                107,
                245,
                222,
                89,
                55,
                32,
                136,
                154,
                22,
                115,
                92,
                122
              ], <int>[
                99,
                10,
                175,
                44,
                145,
                212,
                44,
                178,
                209,
                238,
                192
              ], <int>[
                248,
                192,
                201,
                192,
                184,
                160,
                78,
                229,
                147,
                214,
                213,
                78,
                139,
                5,
                186,
                143
              ])] as Map<String, dynamic>),
        resId: ppWiwicYdPby[_obfStr(<int>[
              73,
              109,
              53,
              62,
              74,
              31,
              31,
              194,
              111,
              196,
              104,
              247
            ], <int>[
              33,
              218,
              167,
              155,
              112,
              76
            ], <int>[
              189,
              106,
              1,
              20,
              230,
              133,
              237,
              153,
              62,
              230,
              211,
              178,
              66,
              49,
              33,
              161
            ])] as num? ??
            0,
        resImgType: ppWiwicYdPby[_obfStr(<int>[
              108,
              171,
              155,
              30,
              83,
              252,
              183,
              195,
              45,
              2,
              217,
              50
            ], <int>[
              30,
              67,
              200,
              157,
              63,
              90,
              154,
              134,
              205,
              190,
              176,
              182
            ], <int>[
              37,
              94,
              42,
              7,
              198,
              121,
              146,
              243,
              72,
              206,
              221,
              189,
              124,
              104,
              189,
              86
            ])] as num? ??
            0,
        resName: ppWiwicYdPby[_obfStr(<int>[
                  228,
                  118,
                  81,
                  243,
                  102,
                  164,
                  59,
                  239,
                  36,
                  212,
                  21,
                  226
                ], <int>[
                  33,
                  181,
                  137,
                  2,
                  35,
                  95,
                  207,
                  49
                ], <int>[
                  25,
                  250,
                  5,
                  190,
                  174,
                  149,
                  101,
                  240,
                  115,
                  25,
                  29,
                  211,
                  100,
                  169,
                  159,
                  79
                ])] ==
                null
            ? null
            : tVqPEbque8eb.fromJson(ppWiwicYdPby[_obfStr(<int>[
                56,
                74,
                123,
                160,
                44,
                227,
                22,
                35,
                164,
                36,
                212,
                231
              ], <int>[
                94,
                7,
                164,
                145,
                243,
                211,
                241,
                56
              ], <int>[
                29,
                82,
                42,
                139,
                223,
                171,
                222,
                129,
                97,
                164,
                74,
                64,
                110,
                235,
                164,
                165
              ])] as Map<String, dynamic>),
        url: (ppWiwicYdPby[_obfStr(<int>[
              78,
              47,
              208,
              42,
              210,
              242,
              56,
              172,
              56,
              207,
              227,
              228
            ], <int>[
              121,
              64,
              11
            ], <int>[
              199,
              163,
              183,
              40,
              121,
              57,
              142,
              136,
              26,
              98,
              17,
              116,
              71,
              114,
              220,
              32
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

class tYa996bAzYJT {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tYa996bAzYJT({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tYa996bAzYJT.fromJson(Map<String, dynamic> podUd7FfJKb) =>
      tYa996bAzYJT(
        floatingScreenBottomPic: (podUd7FfJKb[_obfStr(<int>[
              203,
              72,
              119,
              34,
              245,
              128,
              27,
              118,
              79,
              208,
              142,
              253
            ], <int>[
              31,
              68,
              75,
              67,
              249,
              28,
              46,
              92,
              132,
              94,
              154,
              49,
              80,
              178,
              239,
              14,
              254,
              241,
              236,
              40,
              183,
              254,
              49,
              94,
              29,
              170
            ], <int>[
              220,
              54,
              60,
              232,
              169,
              188,
              248,
              102,
              38,
              243,
              239,
              166,
              232,
              58,
              144,
              133
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (podUd7FfJKb[_obfStr(<int>[
              210,
              8,
              220,
              128,
              144,
              248,
              236,
              194,
              209,
              207,
              17,
              81
            ], <int>[
              226,
              91,
              128,
              16,
              42,
              217,
              211,
              51,
              237,
              68,
              160,
              201,
              172,
              142,
              130,
              87,
              231,
              48,
              250,
              5,
              203,
              196,
              161,
              45,
              227,
              55,
              254,
              200,
              170,
              197,
              69
            ], <int>[
              196,
              193,
              38,
              221,
              4,
              216,
              94,
              92,
              242,
              10,
              97,
              96,
              84,
              225,
              24,
              214
            ])] ??
            '') as String,
        floatingScreenNickColor: (podUd7FfJKb[_obfStr(<int>[
              47,
              182,
              137,
              170,
              205,
              40,
              30,
              80,
              10,
              19,
              47,
              135
            ], <int>[
              97,
              90,
              61,
              212,
              235,
              136,
              245,
              15,
              203,
              40,
              95,
              50,
              165,
              245,
              60,
              223,
              244,
              138,
              179,
              112,
              156,
              46,
              163,
              128,
              122,
              243
            ], <int>[
              228,
              8,
              245,
              206,
              126,
              57,
              71,
              46,
              99,
              180,
              60,
              123,
              118,
              53,
              211,
              8
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tVqPEbque8eb {
  final String ar;
  final String en;
  final String zh;

  tVqPEbque8eb({required this.ar, required this.en, required this.zh});

  factory tVqPEbque8eb.fromJson(Map<String, dynamic> peibObcnsLeL) =>
      tVqPEbque8eb(
        ar: (peibObcnsLeL[_obfStr(<int>[
              3,
              27,
              21,
              252,
              42,
              161,
              27,
              55,
              190,
              39,
              182,
              138
            ], <int>[
              91,
              111
            ], <int>[
              66,
              117,
              46,
              230,
              202,
              64,
              111,
              82,
              115,
              117,
              174,
              172,
              44,
              238,
              139,
              47
            ])] ??
            '') as String,
        en: (peibObcnsLeL[_obfStr(<int>[
              0,
              91,
              160,
              211,
              193,
              31,
              53,
              9,
              124,
              59,
              149,
              149
            ], <int>[
              141,
              25
            ], <int>[
              252,
              72,
              107,
              244,
              76,
              252,
              139,
              32,
              39,
              224,
              57,
              132,
              24,
              236,
              92,
              55
            ])] ??
            '') as String,
        zh: (peibObcnsLeL[_obfStr(<int>[
              53,
              63,
              127,
              251,
              231,
              250,
              2,
              156,
              248,
              80,
              69,
              39
            ], <int>[
              208,
              245
            ], <int>[
              18,
              102,
              209,
              47,
              142,
              126,
              217,
              152,
              170,
              110,
              235,
              38,
              181,
              215,
              245,
              241
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t5g9dYfuQOG {
  final num effectType;
  final String name;
  final String previewUrl;
  final ti2aTQbjz63X? resExtObj;
  final num resId;
  final num resImgType;
  final tInSjPSWwWc? resName;
  final String url;

  t5g9dYfuQOG({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory t5g9dYfuQOG.fromJson(Map<String, dynamic> pLKvkqccrKoj) =>
      t5g9dYfuQOG(
        effectType: pLKvkqccrKoj[_obfStr(<int>[
              106,
              45,
              162,
              83,
              14,
              253,
              201,
              201,
              236,
              9,
              72,
              216
            ], <int>[
              155,
              217,
              126,
              33,
              2,
              102,
              147,
              113,
              117,
              152,
              251
            ], <int>[
              189,
              69,
              91,
              33,
              67,
              153,
              7,
              130,
              84,
              152,
              255,
              250,
              170,
              168,
              68,
              61
            ])] as num? ??
            0,
        name: (pLKvkqccrKoj[_obfStr(<int>[
              216,
              1,
              203,
              188,
              53,
              174,
              239,
              34,
              78,
              66,
              236,
              75
            ], <int>[
              204,
              210,
              216,
              128
            ], <int>[
              126,
              124,
              15,
              1,
              108,
              136,
              26,
              238,
              247,
              237,
              165,
              119,
              196,
              67,
              236,
              133
            ])] ??
            '') as String,
        previewUrl: (pLKvkqccrKoj[_obfStr(<int>[
              210,
              140,
              144,
              248,
              9,
              126,
              191,
              30,
              248,
              228,
              139,
              63
            ], <int>[
              118,
              231,
              226,
              23,
              169,
              153,
              107,
              142,
              210,
              38,
              117
            ], <int>[
              64,
              38,
              222,
              194,
              167,
              25,
              100,
              238,
              40,
              40,
              52,
              184,
              93,
              3,
              28,
              105
            ])] ??
            '') as String,
        resExtObj: pLKvkqccrKoj[_obfStr(<int>[
                  212,
                  43,
                  176,
                  250,
                  205,
                  24,
                  8,
                  223,
                  255,
                  105,
                  41,
                  63
                ], <int>[
                  199,
                  114,
                  59,
                  82,
                  120,
                  81,
                  224,
                  142,
                  30,
                  234,
                  244
                ], <int>[
                  63,
                  205,
                  157,
                  252,
                  237,
                  113,
                  211,
                  1,
                  50,
                  59,
                  166,
                  154,
                  15,
                  55,
                  224,
                  146
                ])] ==
                null
            ? null
            : ti2aTQbjz63X.fromJson(pLKvkqccrKoj[_obfStr(<int>[
                172,
                69,
                62,
                7,
                233,
                63,
                201,
                215,
                94,
                132,
                113,
                134
              ], <int>[
                101,
                108,
                55,
                125,
                245,
                207,
                104,
                150,
                221,
                67,
                103
              ], <int>[
                224,
                75,
                59,
                73,
                18,
                142,
                33,
                169,
                149,
                48,
                29,
                138,
                138,
                233,
                66,
                237
              ])] as Map<String, dynamic>),
        resId: pLKvkqccrKoj[_obfStr(<int>[
              55,
              10,
              131,
              156,
              132,
              50,
              201,
              25,
              99,
              161,
              49,
              129
            ], <int>[
              133,
              116,
              60,
              178,
              152,
              255
            ], <int>[
              175,
              227,
              177,
              10,
              198,
              58,
              185,
              198,
              21,
              243,
              48,
              193,
              60,
              117,
              148,
              252
            ])] as num? ??
            0,
        resImgType: pLKvkqccrKoj[_obfStr(<int>[
              204,
              3,
              132,
              20,
              68,
              16,
              133,
              88,
              201,
              142,
              201,
              193
            ], <int>[
              244,
              239,
              61,
              247,
              94,
              41,
              242,
              18,
              24,
              29,
              194,
              132
            ], <int>[
              24,
              64,
              196,
              166,
              19,
              126,
              231,
              253,
              236,
              46,
              167,
              46,
              53,
              23,
              21,
              65
            ])] as num? ??
            0,
        resName: pLKvkqccrKoj[_obfStr(<int>[
                  139,
                  239,
                  148,
                  143,
                  197,
                  104,
                  105,
                  20,
                  129,
                  127,
                  144,
                  206
                ], <int>[
                  122,
                  65,
                  203,
                  156,
                  54,
                  39,
                  106,
                  16
                ], <int>[
                  145,
                  169,
                  19,
                  12,
                  29,
                  82,
                  159,
                  200,
                  218,
                  39,
                  109,
                  48,
                  40,
                  92,
                  156,
                  97
                ])] ==
                null
            ? null
            : tInSjPSWwWc.fromJson(pLKvkqccrKoj[_obfStr(<int>[
                102,
                104,
                244,
                175,
                204,
                107,
                241,
                159,
                10,
                187,
                14,
                32
              ], <int>[
                177,
                154,
                206,
                37,
                172,
                24,
                167,
                192
              ], <int>[
                180,
                80,
                228,
                121,
                46,
                202,
                58,
                90,
                188,
                198,
                247,
                125,
                228,
                25,
                240,
                243
              ])] as Map<String, dynamic>),
        url: (pLKvkqccrKoj[_obfStr(<int>[
              235,
              196,
              59,
              81,
              77,
              76,
              205,
              151,
              179,
              189,
              240,
              154
            ], <int>[
              168,
              130,
              62
            ], <int>[
              188,
              143,
              173,
              157,
              213,
              50,
              102,
              241,
              181,
              27,
              104,
              203,
              43,
              80,
              104,
              207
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

class ti2aTQbjz63X {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  ti2aTQbjz63X({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory ti2aTQbjz63X.fromJson(Map<String, dynamic> p3lWn62OTm5) =>
      ti2aTQbjz63X(
        floatingScreenBottomPic: (p3lWn62OTm5[_obfStr(<int>[
              199,
              234,
              78,
              76,
              26,
              85,
              66,
              55,
              160,
              153,
              4,
              72
            ], <int>[
              217,
              200,
              154,
              142,
              53,
              233,
              7,
              118,
              23,
              137,
              44,
              192,
              144,
              57,
              176,
              80,
              184,
              110,
              172,
              83,
              140,
              90,
              139,
              27,
              140,
              73
            ], <int>[
              29,
              189,
              165,
              82,
              250,
              97,
              110,
              209,
              87,
              19,
              153,
              85,
              172,
              236,
              114,
              243
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p3lWn62OTm5[_obfStr(<int>[
              72,
              130,
              182,
              142,
              183,
              29,
              80,
              215,
              83,
              39,
              77,
              239
            ], <int>[
              241,
              213,
              58,
              195,
              121,
              7,
              121,
              250,
              41,
              163,
              2,
              171,
              129,
              80,
              222,
              57,
              53,
              81,
              65,
              233,
              96,
              88,
              229,
              46,
              198,
              104,
              89,
              35,
              186,
              20,
              164
            ], <int>[
              79,
              22,
              25,
              72,
              113,
              75,
              98,
              137,
              15,
              192,
              57,
              62,
              27,
              166,
              1,
              205
            ])] ??
            '') as String,
        floatingScreenNickColor: (p3lWn62OTm5[_obfStr(<int>[
              202,
              252,
              252,
              187,
              205,
              19,
              205,
              222,
              26,
              176,
              232,
              41
            ], <int>[
              239,
              79,
              162,
              210,
              162,
              228,
              250,
              173,
              246,
              236,
              20,
              65,
              175,
              59,
              218,
              224,
              220,
              34,
              78,
              113,
              35,
              228,
              108,
              113,
              139,
              238
            ], <int>[
              153,
              101,
              252,
              71,
              50,
              117,
              68,
              69,
              35,
              118,
              141,
              220,
              27,
              227,
              59,
              14
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tInSjPSWwWc {
  final String ar;
  final String en;
  final String zh;

  tInSjPSWwWc({required this.ar, required this.en, required this.zh});

  factory tInSjPSWwWc.fromJson(Map<String, dynamic> pVvhJMb87X8w) =>
      tInSjPSWwWc(
        ar: (pVvhJMb87X8w[_obfStr(<int>[
              166,
              55,
              77,
              118,
              135,
              96,
              220,
              226,
              216,
              164,
              117,
              211
            ], <int>[
              213,
              141
            ], <int>[
              87,
              113,
              216,
              116,
              231,
              142,
              185,
              188,
              25,
              179,
              91,
              22,
              207,
              71,
              27,
              5
            ])] ??
            '') as String,
        en: (pVvhJMb87X8w[_obfStr(<int>[
              211,
              168,
              246,
              53,
              16,
              148,
              86,
              75,
              176,
              162,
              44,
              58
            ], <int>[
              11,
              172
            ], <int>[
              13,
              99,
              102,
              134,
              92,
              67,
              152,
              188,
              45,
              103,
              206,
              91,
              194,
              183,
              61,
              160
            ])] ??
            '') as String,
        zh: (pVvhJMb87X8w[_obfStr(<int>[
              55,
              89,
              38,
              124,
              66,
              87,
              85,
              17,
              31,
              138,
              115,
              110
            ], <int>[
              17,
              59
            ], <int>[
              107,
              135,
              142,
              39,
              234,
              145,
              48,
              25,
              157,
              45,
              141,
              63,
              155,
              62,
              83,
              240
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tuzLKOoL2KE {
  final num effectType;
  final String name;
  final String previewUrl;
  final t0mg9bbSPbUh? resExtObj;
  final num resId;
  final num resImgType;
  final tXHffoc5Ky6h? resName;
  final String url;

  tuzLKOoL2KE({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tuzLKOoL2KE.fromJson(Map<String, dynamic> pI14EobWZ5Ld) =>
      tuzLKOoL2KE(
        effectType: pI14EobWZ5Ld[_obfStr(<int>[
              237,
              61,
              153,
              141,
              179,
              152,
              102,
              56,
              190,
              255,
              195,
              73
            ], <int>[
              62,
              18,
              90,
              83,
              63,
              26,
              2,
              176,
              134,
              154,
              11
            ], <int>[
              127,
              230,
              2,
              210,
              74,
              98,
              65,
              140,
              39,
              26,
              89,
              23,
              239,
              253,
              20,
              205
            ])] as num? ??
            0,
        name: (pI14EobWZ5Ld[_obfStr(<int>[
              204,
              100,
              162,
              225,
              207,
              146,
              147,
              5,
              15,
              180,
              152,
              11
            ], <int>[
              249,
              225,
              62,
              209
            ], <int>[
              230,
              19,
              33,
              110,
              26,
              204,
              254,
              151,
              146,
              238,
              248,
              131,
              146,
              137,
              190,
              180
            ])] ??
            '') as String,
        previewUrl: (pI14EobWZ5Ld[_obfStr(<int>[
              69,
              230,
              27,
              217,
              56,
              12,
              154,
              189,
              153,
              157,
              116,
              211
            ], <int>[
              245,
              116,
              217,
              139,
              241,
              54,
              154,
              88,
              243,
              108,
              210
            ], <int>[
              193,
              207,
              44,
              59,
              155,
              119,
              217,
              207,
              90,
              231,
              181,
              24,
              249,
              65,
              179,
              108
            ])] ??
            '') as String,
        resExtObj: pI14EobWZ5Ld[_obfStr(<int>[
                  132,
                  213,
                  165,
                  8,
                  104,
                  56,
                  143,
                  203,
                  217,
                  88,
                  150,
                  61
                ], <int>[
                  151,
                  223,
                  124,
                  45,
                  1,
                  61,
                  88,
                  225,
                  93,
                  100,
                  208
                ], <int>[
                  135,
                  247,
                  41,
                  35,
                  67,
                  252,
                  192,
                  85,
                  3,
                  194,
                  114,
                  66,
                  145,
                  188,
                  173,
                  126
                ])] ==
                null
            ? null
            : t0mg9bbSPbUh.fromJson(pI14EobWZ5Ld[_obfStr(<int>[
                208,
                245,
                144,
                67,
                23,
                179,
                249,
                158,
                113,
                146,
                142,
                54
              ], <int>[
                24,
                28,
                239,
                12,
                166,
                1,
                249,
                137,
                77,
                197,
                109
              ], <int>[
                114,
                6,
                234,
                177,
                10,
                54,
                1,
                92,
                165,
                197,
                94,
                213,
                138,
                88,
                59,
                229
              ])] as Map<String, dynamic>),
        resId: pI14EobWZ5Ld[_obfStr(<int>[
              2,
              147,
              209,
              123,
              200,
              11,
              184,
              42,
              162,
              207,
              99,
              147
            ], <int>[
              165,
              166,
              179,
              70,
              22,
              57
            ], <int>[
              49,
              177,
              181,
              50,
              83,
              216,
              203,
              189,
              9,
              30,
              126,
              91,
              189,
              194,
              198,
              184
            ])] as num? ??
            0,
        resImgType: pI14EobWZ5Ld[_obfStr(<int>[
              165,
              35,
              109,
              195,
              128,
              219,
              100,
              167,
              36,
              186,
              5,
              235
            ], <int>[
              171,
              90,
              82,
              129,
              168,
              106,
              209,
              141,
              114,
              195,
              53,
              148
            ], <int>[
              185,
              28,
              180,
              135,
              223,
              34,
              83,
              88,
              207,
              17,
              141,
              109,
              171,
              144,
              109,
              10
            ])] as num? ??
            0,
        resName: pI14EobWZ5Ld[_obfStr(<int>[
                  136,
                  64,
                  9,
                  212,
                  142,
                  90,
                  187,
                  236,
                  117,
                  118,
                  192,
                  176
                ], <int>[
                  108,
                  154,
                  227,
                  170,
                  125,
                  139,
                  209,
                  239
                ], <int>[
                  133,
                  0,
                  144,
                  71,
                  83,
                  164,
                  237,
                  23,
                  114,
                  6,
                  163,
                  111,
                  236,
                  78,
                  195,
                  99
                ])] ==
                null
            ? null
            : tXHffoc5Ky6h.fromJson(pI14EobWZ5Ld[_obfStr(<int>[
                86,
                76,
                50,
                161,
                168,
                94,
                80,
                56,
                211,
                105,
                38,
                190
              ], <int>[
                160,
                100,
                252,
                182,
                168,
                219,
                67,
                130
              ], <int>[
                113,
                82,
                58,
                220,
                134,
                0,
                213,
                246,
                19,
                28,
                90,
                36,
                54,
                243,
                224,
                182
              ])] as Map<String, dynamic>),
        url: (pI14EobWZ5Ld[_obfStr(<int>[
              186,
              210,
              113,
              29,
              244,
              106,
              177,
              239,
              215,
              83,
              148,
              179
            ], <int>[
              83,
              142,
              88
            ], <int>[
              235,
              118,
              238,
              23,
              95,
              115,
              198,
              23,
              166,
              120,
              173,
              234,
              177,
              222,
              160,
              222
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

class t0mg9bbSPbUh {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  t0mg9bbSPbUh({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t0mg9bbSPbUh.fromJson(Map<String, dynamic> p6QxEKWmH6jb) =>
      t0mg9bbSPbUh(
        floatingScreenBottomPic: (p6QxEKWmH6jb[_obfStr(<int>[
              70,
              113,
              49,
              56,
              41,
              154,
              199,
              65,
              202,
              98,
              94,
              88
            ], <int>[
              147,
              92,
              125,
              56,
              248,
              25,
              105,
              177,
              255,
              93,
              192,
              14,
              29,
              26,
              57,
              202,
              55,
              87,
              192,
              226,
              113,
              61,
              157,
              237,
              158,
              42
            ], <int>[
              160,
              68,
              172,
              20,
              159,
              113,
              82,
              56,
              186,
              49,
              224,
              221,
              20,
              52,
              203,
              78
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p6QxEKWmH6jb[_obfStr(<int>[
              255,
              185,
              194,
              214,
              55,
              161,
              115,
              80,
              253,
              43,
              209,
              235
            ], <int>[
              203,
              0,
              119,
              54,
              125,
              119,
              59,
              226,
              240,
              157,
              114,
              201,
              75,
              88,
              181,
              189,
              34,
              45,
              180,
              79,
              161,
              43,
              111,
              64,
              14,
              62,
              18,
              113,
              122,
              214,
              93
            ], <int>[
              88,
              236,
              152,
              227,
              44,
              17,
              157,
              149,
              228,
              178,
              16,
              103,
              189,
              114,
              196,
              158
            ])] ??
            '') as String,
        floatingScreenNickColor: (p6QxEKWmH6jb[_obfStr(<int>[
              215,
              213,
              117,
              93,
              226,
              203,
              150,
              212,
              0,
              23,
              119,
              148
            ], <int>[
              203,
              67,
              26,
              148,
              64,
              35,
              206,
              150,
              77,
              198,
              229,
              203,
              98,
              53,
              202,
              66,
              81,
              211,
              21,
              223,
              109,
              61,
              220,
              90,
              118,
              242
            ], <int>[
              4,
              146,
              190,
              28,
              167,
              141,
              189,
              223,
              245,
              204,
              191,
              236,
              148,
              242,
              135,
              60
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tXHffoc5Ky6h {
  final String ar;
  final String en;
  final String zh;

  tXHffoc5Ky6h({required this.ar, required this.en, required this.zh});

  factory tXHffoc5Ky6h.fromJson(Map<String, dynamic> p9yKo9zyyax) =>
      tXHffoc5Ky6h(
        ar: (p9yKo9zyyax[_obfStr(<int>[
              59,
              170,
              131,
              162,
              53,
              2,
              193,
              121,
              255,
              226,
              222,
              223
            ], <int>[
              249,
              109
            ], <int>[
              217,
              92,
              156,
              175,
              1,
              116,
              203,
              75,
              93,
              216,
              189,
              30,
              17,
              243,
              216,
              152
            ])] ??
            '') as String,
        en: (p9yKo9zyyax[_obfStr(<int>[
              156,
              113,
              159,
              11,
              214,
              118,
              148,
              211,
              141,
              220,
              4,
              154
            ], <int>[
              38,
              85
            ], <int>[
              60,
              203,
              169,
              28,
              234,
              71,
              204,
              19,
              29,
              53,
              108,
              239,
              225,
              198,
              198,
              254
            ])] ??
            '') as String,
        zh: (p9yKo9zyyax[_obfStr(<int>[
              68,
              104,
              144,
              48,
              70,
              255,
              117,
              112,
              54,
              23,
              87,
              149
            ], <int>[
              194,
              192
            ], <int>[
              202,
              10,
              197,
              187,
              70,
              4,
              226,
              178,
              180,
              141,
              107,
              168,
              50,
              25,
              65,
              204
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tY6qSLbfPjLhb {
  final num effectType;
  final String name;
  final String previewUrl;
  final tGzSeDCLyx7? resExtObj;
  final num resId;
  final num resImgType;
  final tTbw4K8BGtC? resName;
  final String url;

  tY6qSLbfPjLhb({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tY6qSLbfPjLhb.fromJson(Map<String, dynamic> pNMmXEbw6kKab) =>
      tY6qSLbfPjLhb(
        effectType: pNMmXEbw6kKab[_obfStr(<int>[
              172,
              240,
              252,
              153,
              169,
              76,
              130,
              237,
              11,
              36,
              64,
              132
            ], <int>[
              78,
              25,
              87,
              14,
              193,
              212,
              185,
              175,
              222,
              102,
              103
            ], <int>[
              223,
              128,
              253,
              202,
              204,
              143,
              58,
              230,
              183,
              7,
              217,
              144,
              23,
              87,
              202,
              247
            ])] as num? ??
            0,
        name: (pNMmXEbw6kKab[_obfStr(<int>[
              89,
              244,
              99,
              82,
              38,
              151,
              116,
              150,
              129,
              94,
              92,
              75
            ], <int>[
              152,
              208,
              30,
              78
            ], <int>[
              183,
              15,
              173,
              164,
              4,
              6,
              12,
              20,
              129,
              20,
              83,
              17,
              219,
              214,
              223,
              99
            ])] ??
            '') as String,
        previewUrl: (pNMmXEbw6kKab[_obfStr(<int>[
              82,
              33,
              111,
              149,
              35,
              137,
              139,
              247,
              231,
              140,
              207,
              150
            ], <int>[
              64,
              121,
              120,
              5,
              92,
              21,
              180,
              185,
              69,
              105,
              250
            ], <int>[
              155,
              215,
              251,
              171,
              213,
              231,
              212,
              98,
              87,
              213,
              42,
              73,
              93,
              127,
              99,
              213
            ])] ??
            '') as String,
        resExtObj: pNMmXEbw6kKab[_obfStr(<int>[
                  42,
                  175,
                  81,
                  15,
                  205,
                  53,
                  39,
                  109,
                  148,
                  102,
                  75,
                  63
                ], <int>[
                  10,
                  104,
                  223,
                  160,
                  87,
                  36,
                  214,
                  21,
                  16,
                  106,
                  203
                ], <int>[
                  159,
                  178,
                  91,
                  139,
                  128,
                  54,
                  132,
                  83,
                  220,
                  222,
                  225,
                  61,
                  157,
                  193,
                  239,
                  42
                ])] ==
                null
            ? null
            : tGzSeDCLyx7.fromJson(pNMmXEbw6kKab[_obfStr(<int>[
                205,
                230,
                156,
                51,
                159,
                18,
                46,
                113,
                145,
                81,
                94,
                31
              ], <int>[
                99,
                189,
                75,
                68,
                186,
                86,
                225,
                94,
                99,
                207,
                212
              ], <int>[
                101,
                215,
                16,
                75,
                166,
                199,
                110,
                204,
                67,
                82,
                95,
                110,
                66,
                81,
                149,
                120
              ])] as Map<String, dynamic>),
        resId: pNMmXEbw6kKab[_obfStr(<int>[
              245,
              100,
              231,
              248,
              150,
              218,
              17,
              14,
              236,
              117,
              213,
              36
            ], <int>[
              210,
              75,
              248,
              141,
              216,
              216
            ], <int>[
              147,
              188,
              217,
              79,
              96,
              194,
              113,
              84,
              83,
              18,
              195,
              49,
              144,
              164,
              243,
              72
            ])] as num? ??
            0,
        resImgType: pNMmXEbw6kKab[_obfStr(<int>[
              41,
              124,
              249,
              211,
              53,
              207,
              223,
              32,
              135,
              31,
              72,
              26
            ], <int>[
              226,
              120,
              183,
              205,
              47,
              151,
              214,
              7,
              234,
              191,
              230,
              174
            ], <int>[
              219,
              202,
              80,
              146,
              46,
              71,
              132,
              3,
              2,
              73,
              76,
              56,
              26,
              61,
              251,
              155
            ])] as num? ??
            0,
        resName: pNMmXEbw6kKab[_obfStr(<int>[
                  82,
                  36,
                  175,
                  157,
                  6,
                  122,
                  183,
                  19,
                  103,
                  215,
                  52,
                  136
                ], <int>[
                  163,
                  253,
                  240,
                  73,
                  18,
                  165,
                  52,
                  8
                ], <int>[
                  236,
                  92,
                  193,
                  112,
                  220,
                  62,
                  190,
                  39,
                  168,
                  176,
                  111,
                  239,
                  149,
                  34,
                  61,
                  20
                ])] ==
                null
            ? null
            : tTbw4K8BGtC.fromJson(pNMmXEbw6kKab[_obfStr(<int>[
                173,
                195,
                177,
                109,
                5,
                32,
                93,
                146,
                111,
                64,
                114,
                78
              ], <int>[
                170,
                207,
                87,
                92,
                243,
                214,
                222,
                64
              ], <int>[
                105,
                224,
                247,
                165,
                47,
                29,
                101,
                99,
                36,
                202,
                71,
                218,
                37,
                204,
                255,
                78
              ])] as Map<String, dynamic>),
        url: (pNMmXEbw6kKab[_obfStr(<int>[
              138,
              163,
              250,
              31,
              45,
              78,
              42,
              230,
              71,
              72,
              140,
              40
            ], <int>[
              172,
              8,
              64
            ], <int>[
              51,
              124,
              177,
              175,
              163,
              62,
              17,
              212,
              75,
              139,
              94,
              252,
              110,
              206,
              155,
              144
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

class tGzSeDCLyx7 {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tGzSeDCLyx7({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tGzSeDCLyx7.fromJson(Map<String, dynamic> plcZtQskaBfb) =>
      tGzSeDCLyx7(
        floatingScreenBottomPic: (plcZtQskaBfb[_obfStr(<int>[
              122,
              138,
              160,
              146,
              233,
              220,
              219,
              128,
              31,
              176,
              231,
              104
            ], <int>[
              1,
              180,
              242,
              224,
              124,
              193,
              142,
              132,
              147,
              116,
              20,
              161,
              48,
              111,
              235,
              151,
              148,
              101,
              3,
              204,
              204,
              58,
              8,
              150,
              37,
              107
            ], <int>[
              55,
              198,
              190,
              77,
              185,
              30,
              32,
              59,
              185,
              21,
              117,
              8,
              194,
              105,
              86,
              124
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (plcZtQskaBfb[_obfStr(<int>[
              84,
              244,
              165,
              94,
              33,
              227,
              58,
              224,
              222,
              51,
              159,
              227
            ], <int>[
              181,
              125,
              30,
              52,
              212,
              36,
              137,
              201,
              6,
              74,
              139,
              123,
              207,
              97,
              249,
              193,
              220,
              155,
              137,
              46,
              135,
              43,
              211,
              92,
              156,
              26,
              157,
              183,
              249,
              69,
              141
            ], <int>[
              113,
              97,
              240,
              192,
              31,
              162,
              77,
              89,
              213,
              185,
              218,
              131,
              129,
              108,
              184,
              238
            ])] ??
            '') as String,
        floatingScreenNickColor: (plcZtQskaBfb[_obfStr(<int>[
              236,
              96,
              113,
              89,
              93,
              241,
              115,
              146,
              193,
              148,
              111,
              114
            ], <int>[
              76,
              174,
              235,
              229,
              234,
              192,
              55,
              96,
              28,
              225,
              202,
              43,
              156,
              131,
              52,
              207,
              7,
              86,
              131,
              169,
              217,
              192,
              106,
              75,
              231,
              37
            ], <int>[
              140,
              101,
              185,
              44,
              210,
              85,
              92,
              131,
              109,
              225,
              0,
              111,
              54,
              98,
              112,
              133
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tTbw4K8BGtC {
  final String ar;
  final String en;
  final String zh;

  tTbw4K8BGtC({required this.ar, required this.en, required this.zh});

  factory tTbw4K8BGtC.fromJson(Map<String, dynamic> pw5xIsDangbb) =>
      tTbw4K8BGtC(
        ar: (pw5xIsDangbb[_obfStr(<int>[
              27,
              29,
              129,
              12,
              82,
              204,
              205,
              142,
              230,
              8,
              131,
              248
            ], <int>[
              190,
              92
            ], <int>[
              218,
              141,
              95,
              24,
              28,
              30,
              142,
              41,
              122,
              132,
              214,
              69,
              143,
              44,
              68,
              189
            ])] ??
            '') as String,
        en: (pw5xIsDangbb[_obfStr(<int>[
              77,
              22,
              223,
              240,
              120,
              5,
              141,
              80,
              96,
              228,
              231,
              220
            ], <int>[
              171,
              23
            ], <int>[
              253,
              229,
              91,
              126,
              55,
              153,
              115,
              88,
              146,
              64,
              130,
              185,
              131,
              150,
              223,
              53
            ])] ??
            '') as String,
        zh: (pw5xIsDangbb[_obfStr(<int>[
              238,
              108,
              212,
              201,
              100,
              120,
              71,
              119,
              12,
              255,
              116,
              186
            ], <int>[
              157,
              63
            ], <int>[
              20,
              88,
              190,
              165,
              135,
              178,
              211,
              56,
              180,
              184,
              111,
              77,
              31,
              6,
              56,
              46
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t8bJbpcoi9wA {
  final num effectType;
  final num height;
  final String name;
  final String previewUrl;
  final tMBPGWbXWLIb? resExtObj;
  final num resId;
  final num resImgType;
  final tmhoeUd9Cgfb? resName;
  final String url;
  final num width;

  t8bJbpcoi9wA({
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

  factory t8bJbpcoi9wA.fromJson(Map<String, dynamic> psHuLPbcISE3) =>
      t8bJbpcoi9wA(
        effectType: psHuLPbcISE3[_obfStr(<int>[
              61,
              177,
              154,
              75,
              225,
              240,
              114,
              218,
              2,
              2,
              60,
              168
            ], <int>[
              13,
              51,
              196,
              150,
              94,
              7,
              60,
              154,
              230,
              9,
              103
            ], <int>[
              82,
              174,
              220,
              215,
              205,
              97,
              103,
              243,
              152,
              235,
              1,
              208,
              118,
              254,
              221,
              176
            ])] as num? ??
            0,
        height: psHuLPbcISE3[_obfStr(<int>[
              125,
              134,
              146,
              132,
              63,
              91,
              71,
              190,
              154,
              10,
              50,
              16
            ], <int>[
              48,
              50,
              161,
              135,
              216,
              119
            ], <int>[
              0,
              114,
              253,
              146,
              152,
              113,
              205,
              135,
              68,
              129,
              7,
              151,
              74,
              82,
              155,
              250
            ])] as num? ??
            0,
        name: (psHuLPbcISE3[_obfStr(<int>[
              98,
              236,
              249,
              8,
              128,
              126,
              207,
              203,
              13,
              126,
              212,
              102
            ], <int>[
              212,
              143,
              170,
              66
            ], <int>[
              97,
              186,
              144,
              160,
              65,
              85,
              139,
              204,
              251,
              93,
              145,
              58,
              196,
              67,
              174,
              192
            ])] ??
            '') as String,
        previewUrl: (psHuLPbcISE3[_obfStr(<int>[
              180,
              42,
              227,
              80,
              186,
              105,
              35,
              62,
              58,
              184,
              38,
              249
            ], <int>[
              130,
              94,
              21,
              141,
              218,
              212,
              225,
              18,
              51,
              83,
              37
            ], <int>[
              159,
              141,
              72,
              81,
              209,
              108,
              210,
              107,
              88,
              81,
              71,
              1,
              238,
              129,
              145,
              121
            ])] ??
            '') as String,
        resExtObj: psHuLPbcISE3[_obfStr(<int>[
                  196,
                  43,
                  170,
                  71,
                  150,
                  88,
                  222,
                  153,
                  189,
                  202,
                  20,
                  172
                ], <int>[
                  2,
                  87,
                  118,
                  238,
                  251,
                  210,
                  158,
                  126,
                  198,
                  76,
                  92
                ], <int>[
                  69,
                  85,
                  197,
                  232,
                  155,
                  189,
                  67,
                  58,
                  105,
                  119,
                  177,
                  52,
                  90,
                  35,
                  132,
                  20
                ])] ==
                null
            ? null
            : tMBPGWbXWLIb.fromJson(psHuLPbcISE3[_obfStr(<int>[
                172,
                23,
                160,
                144,
                231,
                174,
                79,
                112,
                156,
                27,
                92,
                208
              ], <int>[
                180,
                251,
                55,
                90,
                97,
                175,
                27,
                124,
                4,
                1,
                117
              ], <int>[
                160,
                227,
                162,
                205,
                79,
                128,
                62,
                189,
                80,
                241,
                6,
                171,
                83,
                133,
                128,
                220
              ])] as Map<String, dynamic>),
        resId: psHuLPbcISE3[_obfStr(<int>[
              221,
              141,
              152,
              61,
              144,
              16,
              131,
              58,
              218,
              29,
              9,
              2
            ], <int>[
              122,
              48,
              158,
              215,
              56,
              163
            ], <int>[
              138,
              236,
              237,
              159,
              196,
              130,
              170,
              180,
              160,
              82,
              248,
              88,
              93,
              109,
              155,
              139
            ])] as num? ??
            0,
        resImgType: psHuLPbcISE3[_obfStr(<int>[
              182,
              1,
              15,
              174,
              101,
              253,
              71,
              70,
              22,
              156,
              108,
              123
            ], <int>[
              218,
              29,
              145,
              55,
              58,
              173,
              240,
              239,
              65,
              236,
              92,
              165
            ], <int>[
              148,
              221,
              42,
              226,
              139,
              93,
              7,
              60,
              231,
              195,
              108,
              21,
              92,
              118,
              174,
              72
            ])] as num? ??
            0,
        resName: psHuLPbcISE3[_obfStr(<int>[
                  212,
                  23,
                  235,
                  18,
                  223,
                  173,
                  165,
                  77,
                  42,
                  49,
                  87,
                  164
                ], <int>[
                  3,
                  154,
                  133,
                  90,
                  190,
                  236,
                  33,
                  152
                ], <int>[
                  154,
                  171,
                  57,
                  99,
                  207,
                  249,
                  156,
                  37,
                  98,
                  31,
                  243,
                  250,
                  142,
                  84,
                  22,
                  217
                ])] ==
                null
            ? null
            : tmhoeUd9Cgfb.fromJson(psHuLPbcISE3[_obfStr(<int>[
                8,
                243,
                175,
                190,
                145,
                100,
                143,
                137,
                228,
                184,
                78,
                230
              ], <int>[
                69,
                89,
                237,
                144,
                7,
                201,
                200,
                92
              ], <int>[
                210,
                71,
                132,
                44,
                19,
                122,
                143,
                174,
                106,
                89,
                137,
                232,
                92,
                65,
                114,
                253
              ])] as Map<String, dynamic>),
        url: (psHuLPbcISE3[_obfStr(<int>[
              100,
              153,
              239,
              225,
              3,
              195,
              182,
              111,
              127,
              177,
              128,
              5
            ], <int>[
              177,
              46,
              91
            ], <int>[
              204,
              64,
              198,
              212,
              67,
              151,
              9,
              223,
              156,
              179,
              198,
              229,
              101,
              67,
              166,
              125
            ])] ??
            '') as String,
        width: psHuLPbcISE3[_obfStr(<int>[
              83,
              73,
              226,
              158,
              60,
              85,
              114,
              142,
              246,
              16,
              235,
              85
            ], <int>[
              197,
              215,
              64,
              162,
              224
            ], <int>[
              172,
              78,
              216,
              28,
              156,
              186,
              94,
              144,
              72,
              167,
              18,
              144,
              4,
              201,
              52,
              72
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

class tMBPGWbXWLIb {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tMBPGWbXWLIb({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tMBPGWbXWLIb.fromJson(Map<String, dynamic> p1GJKXboYdKfb) =>
      tMBPGWbXWLIb(
        floatingScreenBottomPic: (p1GJKXboYdKfb[_obfStr(<int>[
              251,
              253,
              149,
              237,
              157,
              9,
              188,
              168,
              16,
              139,
              42,
              123
            ], <int>[
              119,
              219,
              184,
              151,
              72,
              68,
              174,
              46,
              22,
              252,
              42,
              94,
              90,
              162,
              102,
              43,
              22,
              101,
              8,
              145,
              35,
              145,
              80,
              151,
              136,
              171
            ], <int>[
              62,
              83,
              62,
              205,
              102,
              8,
              121,
              251,
              146,
              35,
              41,
              113,
              142,
              151,
              206,
              172
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p1GJKXboYdKfb[_obfStr(<int>[
              75,
              174,
              113,
              58,
              94,
              62,
              9,
              254,
              7,
              178,
              197,
              85
            ], <int>[
              227,
              65,
              158,
              142,
              70,
              216,
              90,
              161,
              186,
              6,
              8,
              114,
              38,
              28,
              3,
              173,
              170,
              90,
              124,
              113,
              202,
              244,
              47,
              81,
              136,
              125,
              32,
              36,
              58,
              62,
              168
            ], <int>[
              211,
              251,
              125,
              54,
              41,
              17,
              194,
              123,
              201,
              223,
              255,
              238,
              190,
              170,
              72,
              181
            ])] ??
            '') as String,
        floatingScreenNickColor: (p1GJKXboYdKfb[_obfStr(<int>[
              215,
              90,
              219,
              235,
              79,
              42,
              76,
              42,
              0,
              20,
              209,
              3
            ], <int>[
              136,
              15,
              243,
              125,
              166,
              234,
              171,
              80,
              203,
              101,
              29,
              154,
              251,
              105,
              177,
              186,
              86,
              243,
              240,
              73,
              56,
              226,
              148,
              241,
              19,
              0
            ], <int>[
              45,
              226,
              245,
              85,
              153,
              76,
              155,
              119,
              45,
              254,
              174,
              130,
              10,
              87,
              195,
              157
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tmhoeUd9Cgfb {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  tmhoeUd9Cgfb(
      {required this.ar,
      required this.en,
      required this.zh,
      required this.zhTw});

  factory tmhoeUd9Cgfb.fromJson(Map<String, dynamic> pmAdLgGnsix) =>
      tmhoeUd9Cgfb(
        ar: (pmAdLgGnsix[_obfStr(<int>[
              69,
              152,
              122,
              84,
              239,
              60,
              60,
              210,
              10,
              155,
              198,
              29
            ], <int>[
              85,
              158
            ], <int>[
              198,
              199,
              100,
              135,
              149,
              152,
              175,
              99,
              224,
              221,
              104,
              84,
              114,
              49,
              28,
              3
            ])] ??
            '') as String,
        en: (pmAdLgGnsix[_obfStr(<int>[
              152,
              118,
              192,
              104,
              58,
              42,
              199,
              66,
              48,
              163,
              33,
              149
            ], <int>[
              112,
              37
            ], <int>[
              179,
              99,
              31,
              77,
              124,
              164,
              24,
              140,
              29,
              138,
              202,
              18,
              58,
              88,
              222,
              173
            ])] ??
            '') as String,
        zh: (pmAdLgGnsix[_obfStr(<int>[
              231,
              202,
              244,
              62,
              248,
              90,
              22,
              71,
              186,
              54,
              143,
              146
            ], <int>[
              21,
              28
            ], <int>[
              148,
              0,
              54,
              80,
              47,
              211,
              47,
              111,
              100,
              138,
              219,
              253,
              93,
              218,
              245,
              251
            ])] ??
            '') as String,
        zhTw: (pmAdLgGnsix[_obfStr(<int>[
              230,
              223,
              7,
              185,
              188,
              194,
              232,
              196,
              111,
              126,
              172,
              224
            ], <int>[
              192,
              52,
              34,
              107,
              241
            ], <int>[
              131,
              180,
              97,
              84,
              178,
              57,
              175,
              245,
              236,
              153,
              9,
              212,
              172,
              119,
              57,
              146
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() =>
      {'ar': ar, 'en': en, 'zh': zh, 'zh_tw': zhTw};
}

class tvudveFb1W4 {
  final num effectType;
  final String name;
  final String previewUrl;
  final tf07hKoEEEd? resExtObj;
  final num resId;
  final num resImgType;
  final tNFfafcmkoiv? resName;
  final String url;

  tvudveFb1W4({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tvudveFb1W4.fromJson(Map<String, dynamic> p7qaqkbiTa3k) =>
      tvudveFb1W4(
        effectType: p7qaqkbiTa3k[_obfStr(<int>[
              181,
              34,
              59,
              31,
              94,
              56,
              156,
              102,
              96,
              226,
              0,
              79
            ], <int>[
              198,
              33,
              114,
              183,
              76,
              35,
              97,
              235,
              181,
              189,
              185
            ], <int>[
              21,
              59,
              184,
              253,
              200,
              74,
              16,
              27,
              11,
              171,
              94,
              38,
              187,
              224,
              241,
              216
            ])] as num? ??
            0,
        name: (p7qaqkbiTa3k[_obfStr(<int>[
              84,
              17,
              73,
              207,
              184,
              230,
              149,
              35,
              254,
              116,
              85,
              137
            ], <int>[
              117,
              248,
              124,
              252
            ], <int>[
              204,
              136,
              98,
              82,
              71,
              236,
              24,
              248,
              96,
              92,
              42,
              104,
              173,
              195,
              99,
              208
            ])] ??
            '') as String,
        previewUrl: (p7qaqkbiTa3k[_obfStr(<int>[
              21,
              119,
              173,
              146,
              150,
              23,
              132,
              5,
              143,
              184,
              150,
              136
            ], <int>[
              137,
              234,
              43,
              89,
              25,
              142,
              111,
              40,
              24,
              148,
              171
            ], <int>[
              200,
              128,
              177,
              152,
              63,
              217,
              183,
              196,
              145,
              240,
              77,
              146,
              25,
              190,
              122,
              15
            ])] ??
            '') as String,
        resExtObj: p7qaqkbiTa3k[_obfStr(<int>[
                  63,
                  200,
                  179,
                  205,
                  172,
                  33,
                  75,
                  16,
                  117,
                  223,
                  192,
                  84
                ], <int>[
                  190,
                  75,
                  253,
                  154,
                  80,
                  73,
                  40,
                  211,
                  65,
                  127,
                  239
                ], <int>[
                  47,
                  147,
                  68,
                  148,
                  126,
                  23,
                  93,
                  113,
                  207,
                  196,
                  220,
                  248,
                  202,
                  74,
                  100,
                  159
                ])] ==
                null
            ? null
            : tf07hKoEEEd.fromJson(p7qaqkbiTa3k[_obfStr(<int>[
                121,
                236,
                137,
                237,
                35,
                219,
                220,
                77,
                200,
                188,
                97,
                125
              ], <int>[
                76,
                66,
                83,
                113,
                237,
                142,
                123,
                5,
                232,
                105,
                231
              ], <int>[
                68,
                26,
                11,
                238,
                240,
                226,
                0,
                83,
                203,
                204,
                44,
                5,
                75,
                172,
                46,
                221
              ])] as Map<String, dynamic>),
        resId: p7qaqkbiTa3k[_obfStr(<int>[
              198,
              151,
              119,
              60,
              97,
              29,
              239,
              97,
              30,
              139,
              78,
              228
            ], <int>[
              169,
              182,
              60,
              6,
              154,
              241
            ], <int>[
              158,
              77,
              0,
              16,
              230,
              195,
              94,
              223,
              58,
              79,
              165,
              239,
              101,
              45,
              6,
              203
            ])] as num? ??
            0,
        resImgType: p7qaqkbiTa3k[_obfStr(<int>[
              241,
              48,
              249,
              158,
              64,
              92,
              194,
              245,
              195,
              129,
              247,
              178
            ], <int>[
              110,
              89,
              43,
              66,
              82,
              230,
              130,
              27,
              79,
              6,
              52,
              239
            ], <int>[
              163,
              138,
              13,
              92,
              63,
              100,
              134,
              98,
              214,
              38,
              33,
              251,
              127,
              199,
              193,
              85
            ])] as num? ??
            0,
        resName: p7qaqkbiTa3k[_obfStr(<int>[
                  254,
                  129,
                  88,
                  172,
                  23,
                  105,
                  92,
                  111,
                  35,
                  1,
                  63,
                  108
                ], <int>[
                  42,
                  204,
                  215,
                  64,
                  95,
                  206,
                  227,
                  51
                ], <int>[
                  129,
                  193,
                  212,
                  51,
                  80,
                  14,
                  150,
                  21,
                  210,
                  223,
                  189,
                  130,
                  246,
                  240,
                  245,
                  232
                ])] ==
                null
            ? null
            : tNFfafcmkoiv.fromJson(p7qaqkbiTa3k[_obfStr(<int>[
                199,
                170,
                205,
                171,
                155,
                228,
                216,
                238,
                193,
                254,
                11,
                146
              ], <int>[
                211,
                187,
                24,
                29,
                129,
                114,
                44,
                81
              ], <int>[
                122,
                232,
                106,
                64,
                36,
                42,
                39,
                213,
                255,
                109,
                171,
                77,
                218,
                180,
                228,
                222
              ])] as Map<String, dynamic>),
        url: (p7qaqkbiTa3k[_obfStr(<int>[
              231,
              216,
              215,
              230,
              198,
              1,
              144,
              17,
              212,
              54,
              10,
              88
            ], <int>[
              52,
              82,
              1
            ], <int>[
              63,
              75,
              156,
              16,
              187,
              154,
              21,
              22,
              17,
              224,
              131,
              243,
              229,
              10,
              213,
              91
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

class tf07hKoEEEd {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tf07hKoEEEd({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tf07hKoEEEd.fromJson(Map<String, dynamic> pwMlOdc6oKc8) =>
      tf07hKoEEEd(
        floatingScreenBottomPic: (pwMlOdc6oKc8[_obfStr(<int>[
              143,
              173,
              77,
              39,
              177,
              237,
              204,
              175,
              65,
              142,
              188,
              243
            ], <int>[
              149,
              131,
              98,
              222,
              164,
              168,
              117,
              78,
              192,
              59,
              163,
              17,
              250,
              48,
              123,
              159,
              176,
              184,
              98,
              128,
              134,
              232,
              130,
              212,
              185,
              152
            ], <int>[
              149,
              192,
              254,
              34,
              38,
              64,
              238,
              9,
              183,
              228,
              218,
              72,
              150,
              126,
              170,
              81
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pwMlOdc6oKc8[_obfStr(<int>[
              162,
              82,
              105,
              245,
              14,
              12,
              70,
              54,
              172,
              23,
              131,
              71
            ], <int>[
              163,
              29,
              78,
              239,
              25,
              143,
              152,
              141,
              48,
              192,
              182,
              230,
              13,
              69,
              57,
              49,
              9,
              110,
              253,
              128,
              178,
              24,
              250,
              26,
              186,
              2,
              60,
              169,
              94,
              191,
              162
            ], <int>[
              167,
              24,
              205,
              244,
              176,
              233,
              14,
              97,
              142,
              69,
              114,
              211,
              68,
              6,
              15,
              207
            ])] ??
            '') as String,
        floatingScreenNickColor: (pwMlOdc6oKc8[_obfStr(<int>[
              155,
              113,
              65,
              28,
              103,
              196,
              10,
              111,
              143,
              230,
              184,
              125
            ], <int>[
              185,
              151,
              169,
              215,
              12,
              195,
              249,
              136,
              178,
              89,
              113,
              242,
              127,
              75,
              22,
              103,
              127,
              101,
              181,
              140,
              132,
              242,
              149,
              117,
              160,
              20
            ], <int>[
              89,
              90,
              194,
              151,
              220,
              115,
              158,
              49,
              64,
              178,
              225,
              37,
              221,
              124,
              78,
              199
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tNFfafcmkoiv {
  final String ar;
  final String en;
  final String zh;

  tNFfafcmkoiv({required this.ar, required this.en, required this.zh});

  factory tNFfafcmkoiv.fromJson(Map<String, dynamic> piqAzTbAUAqJ) =>
      tNFfafcmkoiv(
        ar: (piqAzTbAUAqJ[_obfStr(<int>[
              95,
              107,
              5,
              106,
              61,
              70,
              208,
              191,
              225,
              249,
              210,
              121
            ], <int>[
              61,
              219
            ], <int>[
              186,
              62,
              16,
              33,
              89,
              157,
              89,
              114,
              75,
              86,
              222,
              229,
              50,
              149,
              251,
              44
            ])] ??
            '') as String,
        en: (piqAzTbAUAqJ[_obfStr(<int>[
              85,
              222,
              31,
              229,
              63,
              105,
              229,
              132,
              103,
              137,
              21,
              182
            ], <int>[
              134,
              41
            ], <int>[
              200,
              31,
              0,
              92,
              19,
              216,
              231,
              139,
              44,
              137,
              184,
              107,
              100,
              159,
              213,
              107
            ])] ??
            '') as String,
        zh: (piqAzTbAUAqJ[_obfStr(<int>[
              73,
              74,
              17,
              24,
              131,
              19,
              70,
              27,
              9,
              132,
              145,
              254
            ], <int>[
              1,
              98
            ], <int>[
              80,
              120,
              225,
              221,
              168,
              102,
              121,
              208,
              100,
              28,
              112,
              109,
              241,
              102,
              241,
              61
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t9ik1sb19obF {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  t9ik1sb19obF({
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

  factory t9ik1sb19obF.fromJson(Map<String, dynamic> pSaA051dfQk) =>
      t9ik1sb19obF(
        currentLevelMax: pSaA051dfQk[_obfStr(<int>[
              164,
              158,
              194,
              238,
              78,
              22,
              248,
              54,
              0,
              232,
              205,
              8
            ], <int>[
              175,
              184,
              168,
              174,
              109,
              135,
              182,
              246,
              46,
              43,
              95,
              150,
              243,
              99,
              50,
              115,
              135
            ], <int>[
              127,
              182,
              173,
              69,
              167,
              215,
              175,
              56,
              165,
              15,
              78,
              197,
              215,
              192,
              34,
              246
            ])] as num? ??
            0,
        currentLevelMin: pSaA051dfQk[_obfStr(<int>[
              101,
              193,
              26,
              106,
              128,
              5,
              227,
              249,
              45,
              52,
              72,
              118
            ], <int>[
              92,
              176,
              68,
              1,
              48,
              21,
              249,
              32,
              26,
              155,
              200,
              56,
              27,
              67,
              209,
              9,
              45
            ], <int>[
              21,
              242,
              211,
              52,
              124,
              46,
              49,
              133,
              120,
              169,
              116,
              2,
              251,
              91,
              84,
              225
            ])] as num? ??
            0,
        currentValue: pSaA051dfQk[_obfStr(<int>[
              254,
              41,
              73,
              56,
              99,
              253,
              41,
              0,
              189,
              238,
              1,
              43
            ], <int>[
              107,
              209,
              52,
              202,
              229,
              198,
              202,
              65,
              254,
              195,
              74,
              168,
              97
            ], <int>[
              186,
              78,
              220,
              166,
              216,
              27,
              137,
              67,
              149,
              38,
              140,
              125,
              15,
              93,
              201,
              102
            ])] as num? ??
            0,
        distanceNext: pSaA051dfQk[_obfStr(<int>[
              132,
              200,
              81,
              74,
              39,
              218,
              187,
              158,
              127,
              151,
              79,
              106
            ], <int>[
              229,
              242,
              89,
              221,
              226,
              187,
              206,
              159,
              80,
              179,
              249,
              237,
              170
            ], <int>[
              2,
              237,
              150,
              100,
              2,
              135,
              163,
              199,
              102,
              85,
              198,
              33,
              32,
              108,
              242,
              109
            ])] as num? ??
            0,
        level: pSaA051dfQk[_obfStr(<int>[
              28,
              246,
              73,
              119,
              150,
              82,
              19,
              18,
              79,
              133,
              112,
              97
            ], <int>[
              78,
              100,
              150,
              137,
              93
            ], <int>[
              79,
              129,
              36,
              109,
              220,
              116,
              200,
              181,
              212,
              79,
              66,
              234,
              151,
              20,
              184,
              90
            ])] as num? ??
            0,
        levelBackground: (pSaA051dfQk[_obfStr(<int>[
              182,
              150,
              182,
              134,
              171,
              42,
              40,
              118,
              193,
              96,
              125,
              50
            ], <int>[
              149,
              175,
              230,
              61,
              22,
              154,
              117,
              107,
              208,
              235,
              252,
              103,
              18,
              223,
              150,
              158
            ], <int>[
              57,
              240,
              137,
              177,
              161,
              75,
              165,
              221,
              109,
              226,
              201,
              233,
              148,
              86,
              207,
              171
            ])] ??
            '') as String,
        levelIcon: (pSaA051dfQk[_obfStr(<int>[
              214,
              66,
              240,
              69,
              114,
              89,
              193,
              50,
              202,
              216,
              171,
              4
            ], <int>[
              191,
              153,
              34,
              147,
              246,
              192,
              129,
              126,
              93,
              132
            ], <int>[
              122,
              133,
              1,
              205,
              139,
              13,
              4,
              239,
              142,
              230,
              99,
              85,
              85,
              64,
              33,
              211
            ])] ??
            '') as String,
        levelLabel: (pSaA051dfQk[_obfStr(<int>[
              115,
              153,
              101,
              66,
              74,
              75,
              192,
              58,
              67,
              156,
              126,
              136
            ], <int>[
              175,
              255,
              92,
              222,
              4,
              100,
              220,
              194,
              143,
              39,
              21
            ], <int>[
              65,
              221,
              202,
              252,
              59,
              151,
              208,
              175,
              127,
              207,
              216,
              255,
              101,
              245,
              143,
              158
            ])] ??
            '') as String,
        uid: pSaA051dfQk[_obfStr(<int>[
              89,
              105,
              255,
              224,
              104,
              183,
              193,
              77,
              38,
              156,
              183,
              42
            ], <int>[
              4,
              62,
              190
            ], <int>[
              206,
              123,
              207,
              156,
              186,
              135,
              156,
              191,
              192,
              48,
              252,
              206,
              14,
              112,
              141,
              133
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
