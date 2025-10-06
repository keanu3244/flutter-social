// Models converted from provided TypeScript types for Anchor APIs
import 'status_models.dart';
export 'status_models.dart';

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

// Enums
// 拉黑操作类型（增强枚举）
enum e2PAincvrV8 {
  evnuSVEb9mg66(1),
  evsaYH4fECBA(2);

  final int code;
  const e2PAincvrV8(this.code);

  static e2PAincvrV8 fromCode(int pb4RyEVfCST) {
    switch (pb4RyEVfCST) {
      case 1:
        return e2PAincvrV8.evnuSVEb9mg66;
      case 2:
      default:
        return e2PAincvrV8.evsaYH4fECBA;
    }
  }
}

enum eawaadcNO6Bv {
  evjRNsibrx41r(1),
  evJsviBbZ1npab(2),
  evKXDSybIcllE(3),
  eveK9iicXRmjX(4),
  evtZuUqcG9dZo(5),
  evbi8wworKqi(6),
  evSM3GL3izkS(7),
  eviey7QDNi3R(8),
  ev7TnPbFnOyg(9),
  // 11: 视频页顶部轮播图（对齐前端 type: 11）
  evvvVlMbQg8Ov(11);

  final int code;
  const eawaadcNO6Bv(this.code);

  static eawaadcNO6Bv fromCode(int pKJka9gxOID) {
    if (pKJka9gxOID <= 1) return eawaadcNO6Bv.evjRNsibrx41r;
    switch (pKJka9gxOID) {
      case 2:
        return eawaadcNO6Bv.evJsviBbZ1npab;
      case 3:
        return eawaadcNO6Bv.evKXDSybIcllE;
      case 4:
        return eawaadcNO6Bv.eveK9iicXRmjX;
      case 5:
        return eawaadcNO6Bv.evtZuUqcG9dZo;
      case 6:
        return eawaadcNO6Bv.evbi8wworKqi;
      case 7:
        return eawaadcNO6Bv.evSM3GL3izkS;
      case 8:
        return eawaadcNO6Bv.eviey7QDNi3R;
      case 9:
        return eawaadcNO6Bv.ev7TnPbFnOyg;
      case 11:
        return eawaadcNO6Bv.evvvVlMbQg8Ov;
      default:
        // 未知类型：尽量回退为首页 Banner，以避免崩溃
        return eawaadcNO6Bv.evjRNsibrx41r;
    }
  }
}

enum eE8DsR08oGI {
  evgNayocO5i0d(0),
  ev2w5LTbtmZHl(1),
  evceXufuNaUm(2);

  final int code; // 0=默认,1=英语,2=阿语
  const eE8DsR08oGI(this.code);

  static eE8DsR08oGI fromCode(int pN7Oq0gKGWS) {
    if (pN7Oq0gKGWS <= 0) return eE8DsR08oGI.evgNayocO5i0d;
    if (pN7Oq0gKGWS == 1) return eE8DsR08oGI.ev2w5LTbtmZHl;
    return eE8DsR08oGI.evceXufuNaUm; // >=2 归为阿语
  }
}

// Activity config
enum ej4pOnbqMDbr {
  evskrl8bu8S2fb(1),
  evVBTENblzgLO(2),
  evlfwVrtEob4(3),
  ev9WAXR1GShJ(4);

  final int code; // 1..4
  const ej4pOnbqMDbr(this.code);

  static ej4pOnbqMDbr fromCode(int pnA5rXUuQd) {
    if (pnA5rXUuQd <= 1) return ej4pOnbqMDbr.evskrl8bu8S2fb;
    switch (pnA5rXUuQd) {
      case 2:
        return ej4pOnbqMDbr.evVBTENblzgLO;
      case 3:
        return ej4pOnbqMDbr.evlfwVrtEob4;
      default:
        return ej4pOnbqMDbr.ev9WAXR1GShJ; // >=4 归为 game
    }
  }
}

// ClientShowStatus 已抽离至 status_models.dart

class tfjpoyM4GnX {
  final num id;
  final String entranceName;
  final String entrancePic;
  final ej4pOnbqMDbr jmpType;
  final String jmpUrl;
  final num priority;
  final num startTime;
  final num endTime;
  final num type;

  tfjpoyM4GnX({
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

  factory tfjpoyM4GnX.fromJson(Map<String, dynamic> pITZF3baActab) =>
      tfjpoyM4GnX(
        id: pITZF3baActab[_obfStr(<int>[
              209,
              142,
              36,
              94,
              250,
              207,
              42,
              127,
              137,
              89,
              188,
              173
            ], <int>[
              78,
              17
            ], <int>[
              92,
              148,
              185,
              245,
              187,
              157,
              135,
              82,
              0,
              46,
              221,
              171,
              99,
              106,
              204,
              61
            ])] as num? ??
            0,
        entranceName: (pITZF3baActab[_obfStr(<int>[
              218,
              14,
              108,
              63,
              176,
              25,
              237,
              139,
              74,
              214,
              150,
              61
            ], <int>[
              211,
              214,
              0,
              210,
              31,
              68,
              254,
              225,
              244,
              116,
              28,
              210,
              149
            ], <int>[
              248,
              219,
              54,
              91,
              245,
              152,
              11,
              66,
              193,
              43,
              193,
              199,
              91,
              34,
              29,
              129
            ])] ??
            '') as String,
        entrancePic: (pITZF3baActab[_obfStr(<int>[
              207,
              243,
              192,
              222,
              217,
              158,
              186,
              11,
              105,
              114,
              251,
              25
            ], <int>[
              164,
              173,
              76,
              78,
              230,
              177,
              186,
              63,
              1,
              12,
              244,
              83
            ], <int>[
              56,
              191,
              30,
              31,
              68,
              47,
              203,
              171,
              189,
              227,
              170,
              238,
              71,
              166,
              11,
              42
            ])] ??
            '') as String,
        jmpType: ej4pOnbqMDbr.fromCode((pITZF3baActab[_obfStr(<int>[
                  58,
                  21,
                  180,
                  96,
                  184,
                  254,
                  130,
                  119,
                  70,
                  197,
                  108,
                  8
                ], <int>[
                  93,
                  188,
                  96,
                  53,
                  44,
                  253,
                  173,
                  135
                ], <int>[
                  189,
                  203,
                  59,
                  34,
                  42,
                  50,
                  206,
                  14,
                  186,
                  14,
                  165,
                  149,
                  166,
                  124,
                  31,
                  107
                ])] as num? ??
                1)
            .toInt()),
        jmpUrl: (pITZF3baActab[_obfStr(<int>[
              233,
              210,
              134,
              196,
              85,
              239,
              149,
              52,
              116,
              50,
              88,
              142
            ], <int>[
              92,
              189,
              81,
              100,
              173,
              73,
              100
            ], <int>[
              190,
              0,
              34,
              188,
              133,
              182,
              47,
              99,
              251,
              1,
              44,
              74,
              139,
              101,
              134,
              145
            ])] ??
            '') as String,
        priority: pITZF3baActab[_obfStr(<int>[
              229,
              218,
              36,
              249,
              178,
              48,
              169,
              35,
              189,
              34,
              243,
              114
            ], <int>[
              255,
              57,
              238,
              148,
              206,
              73,
              82,
              97
            ], <int>[
              177,
              254,
              84,
              158,
              79,
              121,
              119,
              124,
              13,
              225,
              76,
              101,
              61,
              81,
              159,
              124
            ])] as num? ??
            0,
        startTime: pITZF3baActab[_obfStr(<int>[
              103,
              211,
              155,
              253,
              118,
              25,
              86,
              241,
              247,
              82,
              85,
              106
            ], <int>[
              122,
              175,
              144,
              138,
              144,
              227,
              49,
              243,
              194,
              95
            ], <int>[
              62,
              183,
              138,
              222,
              105,
              199,
              113,
              181,
              44,
              156,
              247,
              16,
              70,
              58,
              31,
              122
            ])] as num? ??
            0,
        endTime: pITZF3baActab[_obfStr(<int>[
              153,
              186,
              136,
              60,
              255,
              112,
              130,
              250,
              134,
              209,
              93,
              83
            ], <int>[
              149,
              84,
              54,
              122,
              134,
              1,
              135,
              172
            ], <int>[
              170,
              145,
              247,
              186,
              58,
              254,
              127,
              36,
              177,
              24,
              184,
              113,
              254,
              4,
              201,
              193
            ])] as num? ??
            0,
        type: pITZF3baActab[_obfStr(<int>[
              46,
              234,
              6,
              110,
              240,
              228,
              185,
              232,
              3,
              111,
              16,
              243
            ], <int>[
              13,
              49,
              224,
              184
            ], <int>[
              60,
              154,
              38,
              41,
              49,
              128,
              142,
              42,
              125,
              38,
              185,
              47,
              181,
              98,
              226,
              58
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

class tkvxjqbnhP0T {
  final List<tfjpoyM4GnX> list;

  tkvxjqbnhP0T({required this.list});

  factory tkvxjqbnhP0T.fromJson(Map<String, dynamic> pIOh5xbooKMP) {
    final leFyEx7wM0db = (pIOh5xbooKMP[_obfStr(<int>[
              64,
              143,
              132,
              188,
              143,
              94,
              229,
              176,
              99,
              12,
              181,
              77
            ], <int>[
              132,
              68,
              76,
              231
            ], <int>[
              56,
              8,
              38,
              46,
              232,
              37,
              86,
              100,
              240,
              70,
              246,
              11,
              181,
              142,
              33,
              170
            ])] as List<dynamic>? ??
            [])
        .map((pcU7Ww66U2jb) =>
            tfjpoyM4GnX.fromJson(pcU7Ww66U2jb as Map<String, dynamic>))
        .toList();
    return tkvxjqbnhP0T(list: leFyEx7wM0db);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((pnFDPKbaRS4k) => pnFDPKbaRS4k.toJson()).toList()};
}

// Greet list models
class tTAULGpDP1jb {
  final List<txQtbObBlfXR> replies;

  tTAULGpDP1jb({required this.replies});

  factory tTAULGpDP1jb.fromJson(Map<String, dynamic> pDGSx8VmP16) {
    final lvWox6bxqbyhb = (pDGSx8VmP16[_obfStr(<int>[
              159,
              46,
              197,
              106,
              246,
              1,
              180,
              28,
              69,
              234,
              47,
              16
            ], <int>[
              216,
              26,
              21,
              132,
              8,
              148,
              64
            ], <int>[
              187,
              159,
              194,
              104,
              18,
              242,
              243,
              117,
              108,
              85,
              112,
              253,
              76,
              152,
              68,
              181
            ])] as List<dynamic>? ??
            [])
        .map((phgyJacrPOn7) =>
            txQtbObBlfXR.fromJson(phgyJacrPOn7 as Map<String, dynamic>))
        .toList();
    return tTAULGpDP1jb(replies: lvWox6bxqbyhb);
  }

  Map<String, dynamic> toJson() =>
      {'replies': replies.map((prsjWoHw9hQ) => prsjWoHw9hQ.toJson()).toList()};
}

class txQtbObBlfXR {
  final String audioUrl;
  final String coverImageUrl;
  final num duration;
  final num greet;
  final num id;
  final String mediaUrl;
  final num status;
  final String text;

  txQtbObBlfXR({
    required this.audioUrl,
    required this.coverImageUrl,
    required this.duration,
    required this.greet,
    required this.id,
    required this.mediaUrl,
    required this.status,
    required this.text,
  });

  factory txQtbObBlfXR.fromJson(Map<String, dynamic> pa1QLUwuVYz) =>
      txQtbObBlfXR(
        audioUrl: (pa1QLUwuVYz[_obfStr(<int>[
              156,
              128,
              49,
              208,
              201,
              244,
              26,
              63,
              9,
              82,
              161,
              198
            ], <int>[
              59,
              217,
              27,
              199,
              55,
              123,
              148,
              253,
              10
            ], <int>[
              7,
              123,
              240,
              19,
              175,
              160,
              62,
              88,
              172,
              194,
              34,
              169,
              112,
              87,
              12,
              195
            ])] ??
            '') as String,
        coverImageUrl: (pa1QLUwuVYz[_obfStr(<int>[
              72,
              80,
              15,
              84,
              96,
              68,
              109,
              209,
              156,
              215,
              57,
              242
            ], <int>[
              72,
              195,
              129,
              91,
              239,
              122,
              5,
              192,
              173,
              163,
              208,
              212,
              195,
              203,
              233
            ], <int>[
              130,
              156,
              189,
              90,
              174,
              132,
              237,
              170,
              118,
              105,
              36,
              92,
              154,
              88,
              146,
              247
            ])] ??
            '') as String,
        duration: pa1QLUwuVYz[_obfStr(<int>[
              117,
              121,
              46,
              92,
              43,
              149,
              88,
              11,
              226,
              56,
              63,
              69
            ], <int>[
              88,
              171,
              154,
              56,
              49,
              12,
              112,
              219
            ], <int>[
              233,
              161,
              115,
              189,
              101,
              231,
              71,
              65,
              175,
              69,
              0,
              168,
              92,
              46,
              9,
              147
            ])] as num? ??
            0,
        greet: pa1QLUwuVYz[_obfStr(<int>[
              89,
              88,
              129,
              25,
              109,
              134,
              254,
              109,
              199,
              133,
              245,
              116
            ], <int>[
              10,
              199,
              189,
              139,
              199
            ], <int>[
              216,
              184,
              122,
              201,
              206,
              88,
              53,
              74,
              255,
              97,
              128,
              36,
              163,
              175,
              171,
              71
            ])] as num? ??
            0,
        id: pa1QLUwuVYz[_obfStr(<int>[
              160,
              8,
              215,
              39,
              184,
              15,
              169,
              150,
              59,
              212,
              179,
              208
            ], <int>[
              17,
              62
            ], <int>[
              106,
              72,
              156,
              234,
              37,
              156,
              178,
              190,
              13,
              213,
              17,
              141,
              126,
              85,
              26,
              184
            ])] as num? ??
            0,
        mediaUrl: (pa1QLUwuVYz[_obfStr(<int>[
              137,
              124,
              235,
              199,
              155,
              162,
              220,
              19,
              15,
              12,
              142,
              244
            ], <int>[
              11,
              135,
              189,
              5,
              12,
              78,
              204,
              227,
              199
            ], <int>[
              85,
              137,
              161,
              25,
              125,
              255,
              54,
              47,
              35,
              102,
              176,
              10,
              45,
              231,
              60,
              164
            ])] ??
            '') as String,
        status: pa1QLUwuVYz[_obfStr(<int>[
              106,
              59,
              230,
              0,
              233,
              232,
              105,
              103,
              205,
              71,
              36,
              184
            ], <int>[
              204,
              162,
              48,
              83,
              220,
              187
            ], <int>[
              192,
              133,
              65,
              14,
              78,
              254,
              10,
              50,
              56,
              168,
              203,
              181,
              28,
              160,
              151,
              131
            ])] as num? ??
            0,
        text: (pa1QLUwuVYz[_obfStr(<int>[
              59,
              59,
              170,
              250,
              19,
              21,
              11,
              144,
              57,
              215,
              146,
              58
            ], <int>[
              243,
              61,
              90,
              102
            ], <int>[
              33,
              80,
              23,
              200,
              31,
              26,
              180,
              138,
              125,
              151,
              26,
              198,
              126,
              36,
              132,
              30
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
class tpdeuYb1mncq {
  final bool isBlack;

  tpdeuYb1mncq({required this.isBlack});

  factory tpdeuYb1mncq.fromJson(Map<String, dynamic> pufsKFfyL8S) =>
      tpdeuYb1mncq(
          isBlack: (pufsKFfyL8S[_obfStr(<int>[
                160,
                202,
                93,
                178,
                75,
                43,
                12,
                68,
                165,
                154,
                3,
                146
              ], <int>[
                152,
                108,
                178,
                103,
                248,
                171,
                74,
                11
              ], <int>[
                233,
                88,
                157,
                239,
                1,
                170,
                139,
                45,
                186,
                130,
                108,
                254,
                106,
                91,
                213,
                148
              ])] ??
              false) as bool);

  Map<String, dynamic> toJson() => {'is_black': isBlack};
}

// Recommend list models
class tl3Xsiu4aOf {
  final List<tW7PAkwH6UD> list;

  tl3Xsiu4aOf({required this.list});

  factory tl3Xsiu4aOf.fromJson(Map<String, dynamic> piWiZBbRVk3V) {
    final lMzZJDbrUtxE = (piWiZBbRVk3V[_obfStr(<int>[
              244,
              211,
              21,
              95,
              227,
              95,
              214,
              130,
              108,
              220,
              130,
              100
            ], <int>[
              4,
              71,
              180,
              46
            ], <int>[
              198,
              72,
              89,
              126,
              236,
              65,
              184,
              191,
              191,
              230,
              150,
              150,
              53,
              120,
              186,
              214
            ])] as List<dynamic>? ??
            [])
        .map((p8iuxicSFmFL) =>
            tW7PAkwH6UD.fromJson(p8iuxicSFmFL as Map<String, dynamic>))
        .toList();
    return tl3Xsiu4aOf(list: lMzZJDbrUtxE);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((ptdeBibGRipJ) => ptdeBibGRipJ.toJson()).toList()};
}

class tW7PAkwH6UD {
  final num age;
  final tt7GPPmSJxy? backgroundWall;
  final String birth;
  final bool? call;
  final t2jB11b1LWL3? charmLevel;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final num gender;
  final num goodId;
  final t1lS7PVY7xf? headFrame;
  final bool isOfficial;
  final bool isSendGreet;
  final bool isSocialAnchor;
  final num level;
  final String nick;
  final num onlineTs;
  final String portrait;
  final tekjKe6EvIeb? roomCard;
  final tcJXVabQ4EYhb? roomFrame;
  final ttLjdNbBI43S? soundPattern;
  final List<tFXPTGb7Clrib> titlePlaque;
  final num uid;
  final tzK8B8ovXC? vehicle;
  final txYCWdcrm1TM? wealthLevel;
  final tP6OoRapTt4? clientShow; // 客户端展示状态

  tW7PAkwH6UD({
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

  factory tW7PAkwH6UD.fromJson(Map<String, dynamic> pZ9aVjcBq53s) =>
      tW7PAkwH6UD(
        age: pZ9aVjcBq53s[_obfStr(<int>[
              46,
              244,
              195,
              199,
              233,
              216,
              117,
              104,
              219,
              25,
              99,
              64
            ], <int>[
              93,
              114,
              121
            ], <int>[
              24,
              84,
              255,
              118,
              154,
              215,
              117,
              123,
              191,
              231,
              1,
              181,
              253,
              149,
              40,
              70
            ])] as num? ??
            0,
        backgroundWall: pZ9aVjcBq53s[_obfStr(<int>[
                  229,
                  115,
                  178,
                  23,
                  194,
                  56,
                  1,
                  101,
                  4,
                  87,
                  172,
                  103
                ], <int>[
                  187,
                  109,
                  18,
                  9,
                  226,
                  93,
                  155,
                  114,
                  29,
                  217,
                  134,
                  171,
                  77,
                  79,
                  180
                ], <int>[
                  154,
                  29,
                  39,
                  244,
                  88,
                  244,
                  22,
                  112,
                  101,
                  22,
                  130,
                  132,
                  166,
                  103,
                  218,
                  230
                ])] ==
                null
            ? null
            : tt7GPPmSJxy.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                111,
                92,
                169,
                201,
                124,
                71,
                38,
                121,
                184,
                237,
                102,
                7
              ], <int>[
                187,
                120,
                190,
                76,
                52,
                221,
                136,
                60,
                224,
                237,
                121,
                109,
                28,
                82,
                103
              ], <int>[
                154,
                232,
                5,
                29,
                22,
                176,
                240,
                58,
                224,
                88,
                222,
                51,
                120,
                209,
                219,
                39
              ])] as Map<String, dynamic>),
        birth: (pZ9aVjcBq53s[_obfStr(<int>[
              174,
              150,
              51,
              207,
              74,
              47,
              39,
              6,
              226,
              175,
              147,
              3
            ], <int>[
              252,
              236,
              44,
              129,
              50
            ], <int>[
              244,
              52,
              51,
              168,
              223,
              51,
              225,
              70,
              59,
              48,
              144,
              69,
              221,
              167,
              43,
              203
            ])] ??
            '') as String,
        call: pZ9aVjcBq53s[_obfStr(<int>[
          72,
          159,
          56,
          74,
          173,
          215,
          252,
          118,
          16,
          188,
          70,
          184
        ], <int>[
          104,
          51,
          185,
          35
        ], <int>[
          63,
          65,
          196,
          86,
          211,
          114,
          21,
          70,
          146,
          39,
          157,
          169,
          19,
          125,
          117,
          159
        ])] as bool?,
        charmLevel: pZ9aVjcBq53s[_obfStr(<int>[
                  211,
                  151,
                  137,
                  28,
                  215,
                  242,
                  79,
                  62,
                  24,
                  154,
                  58,
                  53
                ], <int>[
                  99,
                  92,
                  82,
                  40,
                  116,
                  70,
                  184,
                  233,
                  160,
                  134,
                  69
                ], <int>[
                  187,
                  227,
                  138,
                  188,
                  248,
                  141,
                  148,
                  206,
                  21,
                  79,
                  52,
                  140,
                  142,
                  185,
                  177,
                  143
                ])] ==
                null
            ? null
            : t2jB11b1LWL3.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                109,
                11,
                207,
                22,
                181,
                217,
                165,
                40,
                104,
                82,
                54,
                190
              ], <int>[
                127,
                124,
                237,
                43,
                78,
                124,
                141,
                243,
                225,
                3,
                136
              ], <int>[
                127,
                77,
                60,
                112,
                229,
                108,
                186,
                33,
                241,
                1,
                6,
                140,
                24,
                182,
                13,
                18
              ])] as Map<String, dynamic>),
        countryCode: (pZ9aVjcBq53s[_obfStr(<int>[
              93,
              234,
              151,
              28,
              187,
              62,
              113,
              85,
              54,
              16,
              2,
              89
            ], <int>[
              176,
              223,
              131,
              67,
              163,
              76,
              159,
              244,
              61,
              46,
              240,
              218
            ], <int>[
              230,
              197,
              160,
              206,
              131,
              239,
              246,
              122,
              171,
              156,
              57,
              34,
              187,
              254,
              1,
              78
            ])] ??
            '') as String,
        countryFlag: (pZ9aVjcBq53s[_obfStr(<int>[
              27,
              127,
              128,
              200,
              168,
              106,
              236,
              18,
              190,
              91,
              226,
              78
            ], <int>[
              14,
              92,
              71,
              240,
              28,
              101,
              43,
              189,
              179,
              165,
              97,
              123
            ], <int>[
              140,
              181,
              233,
              247,
              113,
              56,
              10,
              202,
              54,
              233,
              40,
              44,
              17,
              189,
              91,
              134
            ])] ??
            '') as String,
        countryName: (pZ9aVjcBq53s[_obfStr(<int>[
              221,
              72,
              113,
              119,
              8,
              219,
              45,
              10,
              196,
              88,
              210,
              157
            ], <int>[
              38,
              69,
              218,
              243,
              194,
              232,
              144,
              88,
              220,
              82,
              255,
              186
            ], <int>[
              61,
              117,
              32,
              33,
              209,
              126,
              80,
              191,
              173,
              11,
              46,
              53,
              132,
              201,
              255,
              239
            ])] ??
            '') as String,
        cv: (pZ9aVjcBq53s[_obfStr(<int>[
              74,
              40,
              215,
              138,
              158,
              203,
              86,
              248,
              118,
              156,
              193,
              69
            ], <int>[
              242,
              58
            ], <int>[
              53,
              165,
              72,
              146,
              35,
              160,
              112,
              49,
              30,
              139,
              245,
              0,
              48,
              127,
              73,
              43
            ])] ??
            '') as String,
        description: (pZ9aVjcBq53s[_obfStr(<int>[
              173,
              181,
              80,
              203,
              95,
              73,
              41,
              104,
              15,
              204,
              250,
              22
            ], <int>[
              4,
              244,
              43,
              82,
              80,
              25,
              233,
              167,
              20,
              153,
              237
            ], <int>[
              23,
              69,
              169,
              77,
              103,
              237,
              220,
              244,
              118,
              145,
              29,
              22,
              160,
              165,
              67,
              9
            ])] ??
            '') as String,
        gender: pZ9aVjcBq53s[_obfStr(<int>[
              70,
              146,
              197,
              75,
              193,
              233,
              75,
              252,
              43,
              41,
              15,
              50
            ], <int>[
              147,
              159,
              117,
              176,
              164,
              210
            ], <int>[
              228,
              132,
              141,
              0,
              191,
              155,
              133,
              45,
              28,
              74,
              100,
              250,
              64,
              64,
              131,
              247
            ])] as num? ??
            0,
        goodId: pZ9aVjcBq53s[_obfStr(<int>[
              33,
              213,
              108,
              199,
              156,
              116,
              15,
              230,
              105,
              107,
              35,
              109
            ], <int>[
              136,
              84,
              123,
              119,
              219,
              94,
              122
            ], <int>[
              60,
              2,
              153,
              95,
              9,
              59,
              174,
              182,
              190,
              170,
              45,
              227,
              57,
              251,
              141,
              3
            ])] as num? ??
            0,
        headFrame: pZ9aVjcBq53s[_obfStr(<int>[
                  226,
                  227,
                  11,
                  112,
                  2,
                  151,
                  219,
                  150,
                  7,
                  166,
                  194,
                  52
                ], <int>[
                  240,
                  78,
                  204,
                  227,
                  217,
                  236,
                  2,
                  183,
                  222,
                  240
                ], <int>[
                  183,
                  97,
                  62,
                  191,
                  241,
                  19,
                  6,
                  39,
                  133,
                  188,
                  211,
                  251,
                  184,
                  252,
                  198,
                  48
                ])] ==
                null
            ? null
            : t1lS7PVY7xf.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                50,
                32,
                236,
                123,
                222,
                251,
                203,
                88,
                189,
                78,
                72,
                49
              ], <int>[
                104,
                105,
                182,
                13,
                219,
                78,
                160,
                45,
                118,
                101
              ], <int>[
                69,
                156,
                180,
                26,
                17,
                27,
                155,
                100,
                194,
                34,
                223,
                196,
                231,
                217,
                5,
                206
              ])] as Map<String, dynamic>),
        isOfficial: (pZ9aVjcBq53s[_obfStr(<int>[
              3,
              26,
              190,
              49,
              60,
              79,
              172,
              125,
              173,
              130,
              204,
              218
            ], <int>[
              236,
              167,
              255,
              11,
              68,
              178,
              71,
              248,
              247,
              155,
              152
            ], <int>[
              81,
              218,
              234,
              115,
              48,
              206,
              208,
              129,
              28,
              101,
              240,
              207,
              184,
              58,
              237,
              69
            ])] ??
            false) as bool,
        isSendGreet: (pZ9aVjcBq53s[_obfStr(<int>[
              121,
              108,
              228,
              89,
              102,
              199,
              167,
              118,
              230,
              40,
              203,
              200
            ], <int>[
              82,
              151,
              217,
              142,
              238,
              126,
              72,
              217,
              6,
              222,
              31,
              177,
              47
            ], <int>[
              226,
              80,
              104,
              72,
              191,
              171,
              86,
              233,
              255,
              105,
              56,
              250,
              52,
              153,
              53,
              1
            ])] ??
            false) as bool,
        isSocialAnchor: (pZ9aVjcBq53s[_obfStr(<int>[
              225,
              63,
              173,
              119,
              150,
              103,
              255,
              146,
              61,
              235,
              38,
              52
            ], <int>[
              122,
              188,
              253,
              133,
              72,
              148,
              7,
              0,
              6,
              190,
              78,
              84,
              251,
              170,
              178,
              186
            ], <int>[
              70,
              15,
              212,
              129,
              6,
              193,
              51,
              7,
              16,
              195,
              163,
              203,
              46,
              169,
              109,
              5
            ])] ??
            false) as bool,
        level: pZ9aVjcBq53s[_obfStr(<int>[
              165,
              226,
              51,
              213,
              28,
              6,
              120,
              179,
              170,
              211,
              19,
              165
            ], <int>[
              226,
              56,
              109,
              101,
              157
            ], <int>[
              134,
              117,
              197,
              22,
              249,
              73,
              18,
              165,
              80,
              89,
              148,
              148,
              175,
              17,
              32,
              134
            ])] as num? ??
            0,
        nick: (pZ9aVjcBq53s[_obfStr(<int>[
              163,
              11,
              133,
              196,
              206,
              47,
              244,
              239,
              107,
              213,
              170,
              163
            ], <int>[
              63,
              42,
              21,
              75
            ], <int>[
              66,
              14,
              27,
              76,
              20,
              91,
              195,
              69,
              251,
              151,
              37,
              155,
              202,
              31,
              1,
              21
            ])] ??
            '') as String,
        onlineTs: pZ9aVjcBq53s[_obfStr(<int>[
              47,
              9,
              238,
              32,
              148,
              129,
              210,
              7,
              161,
              212,
              152,
              120
            ], <int>[
              169,
              122,
              234,
              126,
              87,
              124,
              132,
              248,
              127
            ], <int>[
              23,
              160,
              84,
              174,
              14,
              235,
              233,
              255,
              70,
              31,
              220,
              174,
              143,
              203,
              205,
              82
            ])] as num? ??
            0,
        portrait: (pZ9aVjcBq53s[_obfStr(<int>[
              91,
              25,
              157,
              140,
              214,
              180,
              158,
              22,
              255,
              4,
              56,
              8
            ], <int>[
              156,
              92,
              165,
              163,
              55,
              0,
              186,
              227
            ], <int>[
              27,
              178,
              36,
              119,
              124,
              93,
              133,
              29,
              44,
              42,
              34,
              75,
              9,
              245,
              179,
              38
            ])] ??
            '') as String,
        roomCard: pZ9aVjcBq53s[_obfStr(<int>[
                  92,
                  131,
                  165,
                  50,
                  129,
                  224,
                  25,
                  210,
                  253,
                  84,
                  45,
                  149
                ], <int>[
                  29,
                  2,
                  69,
                  135,
                  158,
                  214,
                  14,
                  248,
                  210
                ], <int>[
                  144,
                  183,
                  191,
                  41,
                  205,
                  92,
                  135,
                  232,
                  70,
                  246,
                  171,
                  224,
                  17,
                  125,
                  59,
                  199
                ])] ==
                null
            ? null
            : tekjKe6EvIeb.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                189,
                73,
                182,
                158,
                225,
                209,
                107,
                60,
                233,
                20,
                60,
                68
              ], <int>[
                202,
                83,
                240,
                212,
                38,
                128,
                174,
                126,
                79
              ], <int>[
                152,
                227,
                147,
                101,
                30,
                66,
                166,
                242,
                46,
                100,
                115,
                148,
                155,
                54,
                159,
                127
              ])] as Map<String, dynamic>),
        roomFrame: pZ9aVjcBq53s[_obfStr(<int>[
                  97,
                  138,
                  111,
                  56,
                  247,
                  222,
                  243,
                  200,
                  179,
                  133,
                  7,
                  85
                ], <int>[
                  70,
                  221,
                  99,
                  33,
                  45,
                  196,
                  232,
                  96,
                  15,
                  195
                ], <int>[
                  31,
                  222,
                  244,
                  160,
                  158,
                  130,
                  23,
                  56,
                  13,
                  130,
                  252,
                  248,
                  44,
                  169,
                  88,
                  205
                ])] ==
                null
            ? null
            : tcJXVabQ4EYhb.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                12,
                56,
                133,
                68,
                81,
                213,
                182,
                184,
                182,
                5,
                210,
                155
              ], <int>[
                249,
                196,
                220,
                89,
                43,
                51,
                183,
                9,
                198,
                191
              ], <int>[
                45,
                100,
                126,
                241,
                80,
                29,
                137,
                17,
                89,
                103,
                215,
                118,
                176,
                26,
                130,
                222
              ])] as Map<String, dynamic>),
        soundPattern: pZ9aVjcBq53s[_obfStr(<int>[
                  150,
                  143,
                  160,
                  171,
                  82,
                  89,
                  45,
                  216,
                  22,
                  202,
                  91,
                  211
                ], <int>[
                  72,
                  144,
                  220,
                  139,
                  41,
                  248,
                  145,
                  161,
                  163,
                  221,
                  158,
                  58,
                  145
                ], <int>[
                  32,
                  143,
                  250,
                  49,
                  184,
                  149,
                  226,
                  19,
                  142,
                  177,
                  24,
                  125,
                  124,
                  47,
                  186,
                  229
                ])] ==
                null
            ? null
            : ttLjdNbBI43S.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                78,
                167,
                158,
                28,
                48,
                107,
                30,
                203,
                19,
                253,
                101,
                41
              ], <int>[
                3,
                114,
                116,
                56,
                145,
                78,
                252,
                222,
                108,
                108,
                145,
                66,
                55
              ], <int>[
                166,
                149,
                2,
                29,
                188,
                198,
                49,
                6,
                230,
                57,
                58,
                232,
                121,
                200,
                204,
                185
              ])] as Map<String, dynamic>),
        titlePlaque: (pZ9aVjcBq53s[_obfStr(<int>[
                  226,
                  13,
                  252,
                  132,
                  10,
                  87,
                  50,
                  189,
                  100,
                  63,
                  45,
                  242
                ], <int>[
                  186,
                  201,
                  187,
                  128,
                  78,
                  138,
                  49,
                  3,
                  169,
                  7,
                  125,
                  105
                ], <int>[
                  64,
                  131,
                  230,
                  166,
                  27,
                  43,
                  5,
                  221,
                  43,
                  154,
                  22,
                  135,
                  42,
                  32,
                  157,
                  34
                ])] as List<dynamic>? ??
                [])
            .map((p0LgDL40Bmg) =>
                tFXPTGb7Clrib.fromJson(p0LgDL40Bmg as Map<String, dynamic>))
            .toList(),
        uid: pZ9aVjcBq53s[_obfStr(<int>[
              36,
              130,
              76,
              234,
              98,
              110,
              208,
              186,
              144,
              42,
              73,
              185
            ], <int>[
              204,
              250,
              97
            ], <int>[
              46,
              191,
              156,
              241,
              22,
              110,
              209,
              37,
              187,
              244,
              12,
              10,
              113,
              246,
              223,
              170
            ])] as num? ??
            0,
        vehicle: pZ9aVjcBq53s[_obfStr(<int>[
                  153,
                  101,
                  93,
                  176,
                  222,
                  83,
                  68,
                  75,
                  117,
                  144,
                  143,
                  97
                ], <int>[
                  75,
                  52,
                  63,
                  35,
                  20,
                  153,
                  160
                ], <int>[
                  56,
                  36,
                  77,
                  208,
                  147,
                  200,
                  107,
                  47,
                  60,
                  101,
                  248,
                  158,
                  179,
                  83,
                  41,
                  245
                ])] ==
                null
            ? null
            : tzK8B8ovXC.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                209,
                229,
                9,
                13,
                164,
                160,
                60,
                42,
                43,
                140,
                185,
                32
              ], <int>[
                176,
                116,
                131,
                146,
                49,
                167,
                176
              ], <int>[
                125,
                86,
                130,
                32,
                86,
                131,
                243,
                199,
                107,
                207,
                106,
                163,
                126,
                166,
                224,
                232
              ])] as Map<String, dynamic>),
        wealthLevel: pZ9aVjcBq53s[_obfStr(<int>[
                  222,
                  47,
                  78,
                  158,
                  29,
                  189,
                  227,
                  99,
                  18,
                  134,
                  66,
                  77
                ], <int>[
                  123,
                  149,
                  151,
                  100,
                  128,
                  91,
                  80,
                  144,
                  7,
                  7,
                  146,
                  109
                ], <int>[
                  153,
                  34,
                  228,
                  203,
                  148,
                  162,
                  172,
                  120,
                  92,
                  203,
                  18,
                  73,
                  242,
                  26,
                  214,
                  163
                ])] ==
                null
            ? null
            : txYCWdcrm1TM.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                71,
                122,
                144,
                66,
                234,
                98,
                104,
                65,
                76,
                234,
                194,
                7
              ], <int>[
                147,
                225,
                156,
                235,
                112,
                128,
                74,
                204,
                225,
                227,
                190,
                228
              ], <int>[
                183,
                81,
                177,
                62,
                123,
                186,
                98,
                217,
                199,
                216,
                8,
                33,
                226,
                236,
                129,
                243
              ])] as Map<String, dynamic>),
        clientShow: pZ9aVjcBq53s[_obfStr(<int>[
                  160,
                  96,
                  178,
                  119,
                  163,
                  252,
                  146,
                  160,
                  220,
                  176,
                  19,
                  74
                ], <int>[
                  8,
                  122,
                  16,
                  117,
                  39,
                  85,
                  76,
                  16,
                  67,
                  70,
                  204
                ], <int>[
                  83,
                  149,
                  63,
                  183,
                  122,
                  167,
                  126,
                  97,
                  113,
                  10,
                  54,
                  170,
                  106,
                  17,
                  107,
                  128
                ])] ==
                null
            ? null
            : tP6OoRapTt4.fromJson(pZ9aVjcBq53s[_obfStr(<int>[
                195,
                155,
                38,
                190,
                216,
                117,
                31,
                83,
                69,
                42,
                33,
                170
              ], <int>[
                176,
                116,
                20,
                68,
                209,
                0,
                111,
                21,
                204,
                9,
                200
              ], <int>[
                7,
                47,
                64,
                199,
                86,
                62,
                99,
                139,
                22,
                101,
                60,
                69,
                145,
                34,
                158,
                138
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
            titlePlaque.map((psSAlXbub1ZQ) => psSAlXbub1ZQ.toJson()).toList(),
        'uid': uid,
        'vehicle': vehicle?.toJson(),
        'wealth_level': wealthLevel?.toJson(),
        'client_show': clientShow?.toJson(),
      };
}

// StatusClientShow 已抽离至 status_models.dart

class tt7GPPmSJxy {
  final num effectType;
  final String name;
  final String previewUrl;
  final tXBHbKkhCRH? resExtObj;
  final num resId;
  final num resImgType;
  final tus9kQbFWFKs? resName;
  final String url;

  tt7GPPmSJxy({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tt7GPPmSJxy.fromJson(Map<String, dynamic> pYEYXtcpoPjV) =>
      tt7GPPmSJxy(
        effectType: pYEYXtcpoPjV[_obfStr(<int>[
              184,
              157,
              139,
              46,
              253,
              134,
              220,
              48,
              106,
              112,
              188,
              47
            ], <int>[
              81,
              60,
              188,
              94,
              247,
              225,
              26,
              34,
              8,
              191,
              58
            ], <int>[
              28,
              45,
              123,
              126,
              7,
              135,
              208,
              110,
              187,
              205,
              238,
              224,
              68,
              172,
              221,
              254
            ])] as num? ??
            0,
        name: (pYEYXtcpoPjV[_obfStr(<int>[
              91,
              47,
              218,
              155,
              58,
              201,
              126,
              19,
              15,
              141,
              253,
              160
            ], <int>[
              252,
              209,
              21,
              241
            ], <int>[
              102,
              149,
              149,
              181,
              255,
              10,
              205,
              101,
              123,
              178,
              130,
              157,
              176,
              88,
              108,
              227
            ])] ??
            '') as String,
        previewUrl: (pYEYXtcpoPjV[_obfStr(<int>[
              10,
              45,
              171,
              14,
              86,
              97,
              18,
              188,
              154,
              123,
              118,
              227
            ], <int>[
              115,
              139,
              55,
              239,
              42,
              2,
              149,
              61,
              37,
              110,
              221
            ], <int>[
              127,
              82,
              20,
              201,
              107,
              71,
              247,
              228,
              110,
              90,
              18,
              188,
              132,
              54,
              30,
              144
            ])] ??
            '') as String,
        resExtObj: pYEYXtcpoPjV[_obfStr(<int>[
                  149,
                  191,
                  134,
                  255,
                  185,
                  21,
                  19,
                  137,
                  162,
                  48,
                  77,
                  197
                ], <int>[
                  77,
                  250,
                  135,
                  244,
                  174,
                  188,
                  249,
                  23,
                  78,
                  63,
                  30
                ], <int>[
                  190,
                  135,
                  253,
                  77,
                  33,
                  114,
                  251,
                  119,
                  31,
                  78,
                  133,
                  153,
                  193,
                  56,
                  187,
                  135
                ])] ==
                null
            ? null
            : tXBHbKkhCRH.fromJson(pYEYXtcpoPjV[_obfStr(<int>[
                142,
                203,
                111,
                184,
                77,
                174,
                187,
                216,
                136,
                189,
                32,
                82
              ], <int>[
                89,
                103,
                173,
                215,
                21,
                249,
                46,
                30,
                122,
                20,
                82
              ], <int>[
                119,
                144,
                246,
                20,
                130,
                246,
                119,
                221,
                155,
                95,
                12,
                59,
                216,
                142,
                230,
                123
              ])] as Map<String, dynamic>),
        resId: pYEYXtcpoPjV[_obfStr(<int>[
              200,
              81,
              180,
              84,
              61,
              9,
              115,
              147,
              86,
              28,
              38,
              82
            ], <int>[
              14,
              14,
              96,
              154,
              154,
              74
            ], <int>[
              229,
              134,
              24,
              217,
              47,
              172,
              105,
              12,
              77,
              44,
              200,
              42,
              132,
              162,
              186,
              206
            ])] as num? ??
            0,
        resImgType: pYEYXtcpoPjV[_obfStr(<int>[
              39,
              1,
              224,
              102,
              233,
              59,
              26,
              181,
              181,
              171,
              218,
              46
            ], <int>[
              221,
              60,
              137,
              222,
              82,
              231,
              169,
              214,
              181,
              195,
              158,
              177
            ], <int>[
              251,
              85,
              221,
              31,
              14,
              66,
              215,
              179,
              150,
              146,
              41,
              1,
              70,
              130,
              174,
              13
            ])] as num? ??
            0,
        resName: pYEYXtcpoPjV[_obfStr(<int>[
                  207,
                  42,
                  117,
                  11,
                  59,
                  124,
                  229,
                  23,
                  117,
                  209,
                  12,
                  240
                ], <int>[
                  34,
                  220,
                  31,
                  22,
                  52,
                  21,
                  128,
                  137
                ], <int>[
                  182,
                  96,
                  221,
                  143,
                  42,
                  57,
                  134,
                  237,
                  173,
                  152,
                  230,
                  2,
                  244,
                  216,
                  42,
                  131
                ])] ==
                null
            ? null
            : tus9kQbFWFKs.fromJson(pYEYXtcpoPjV[_obfStr(<int>[
                194,
                103,
                187,
                73,
                32,
                187,
                62,
                253,
                61,
                234,
                14,
                242
              ], <int>[
                156,
                61,
                117,
                233,
                23,
                207,
                33,
                55
              ], <int>[
                213,
                15,
                88,
                169,
                194,
                26,
                219,
                106,
                100,
                216,
                190,
                239,
                187,
                53,
                227,
                116
              ])] as Map<String, dynamic>),
        url: (pYEYXtcpoPjV[_obfStr(<int>[
              221,
              253,
              250,
              240,
              0,
              159,
              61,
              150,
              55,
              85,
              170,
              217
            ], <int>[
              13,
              10,
              109
            ], <int>[
              80,
              105,
              134,
              232,
              183,
              118,
              18,
              43,
              123,
              224,
              129,
              39,
              79,
              81,
              155,
              55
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

class tXBHbKkhCRH {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tXBHbKkhCRH({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tXBHbKkhCRH.fromJson(Map<String, dynamic> pUONHV1T5RF) => tXBHbKkhCRH(
        floatingScreenBottomPic: (pUONHV1T5RF[_obfStr(<int>[
              21,
              202,
              201,
              49,
              120,
              77,
              230,
              124,
              58,
              186,
              15,
              62
            ], <int>[
              226,
              145,
              232,
              184,
              117,
              31,
              160,
              190,
              34,
              124,
              121,
              4,
              168,
              189,
              24,
              104,
              141,
              38,
              44,
              57,
              215,
              80,
              248,
              200,
              146,
              158
            ], <int>[
              168,
              102,
              85,
              73,
              57,
              49,
              34,
              40,
              159,
              50,
              231,
              31,
              19,
              251,
              140,
              53
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pUONHV1T5RF[_obfStr(<int>[
              135,
              244,
              127,
              254,
              51,
              129,
              247,
              99,
              161,
              116,
              48,
              122
            ], <int>[
              68,
              1,
              172,
              140,
              207,
              117,
              32,
              36,
              98,
              111,
              42,
              147,
              7,
              171,
              91,
              254,
              38,
              111,
              137,
              119,
              125,
              32,
              64,
              26,
              46,
              14,
              196,
              250,
              12,
              158,
              66
            ], <int>[
              204,
              149,
              0,
              98,
              172,
              230,
              34,
              134,
              244,
              32,
              99,
              91,
              77,
              65,
              183,
              51
            ])] ??
            '') as String,
        floatingScreenNickColor: (pUONHV1T5RF[_obfStr(<int>[
              184,
              105,
              89,
              10,
              222,
              104,
              236,
              4,
              145,
              156,
              161,
              26
            ], <int>[
              241,
              60,
              107,
              167,
              202,
              199,
              166,
              128,
              124,
              145,
              90,
              140,
              43,
              113,
              199,
              113,
              28,
              80,
              76,
              82,
              30,
              73,
              254,
              93,
              102,
              34
            ], <int>[
              143,
              154,
              222,
              224,
              70,
              54,
              37,
              131,
              39,
              82,
              166,
              164,
              144,
              234,
              199,
              105
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tus9kQbFWFKs {
  final String ar;
  final String en;
  final String zh;

  tus9kQbFWFKs({required this.ar, required this.en, required this.zh});

  factory tus9kQbFWFKs.fromJson(Map<String, dynamic> pPpSKwZSWmN) =>
      tus9kQbFWFKs(
        ar: (pPpSKwZSWmN[_obfStr(<int>[
              14,
              140,
              45,
              12,
              239,
              216,
              123,
              209,
              252,
              217,
              44,
              102
            ], <int>[
              16,
              49
            ], <int>[
              217,
              49,
              67,
              196,
              179,
              201,
              208,
              243,
              129,
              10,
              115,
              200,
              123,
              102,
              80,
              54
            ])] ??
            '') as String,
        en: (pPpSKwZSWmN[_obfStr(<int>[
              124,
              43,
              137,
              73,
              17,
              64,
              90,
              131,
              201,
              88,
              46,
              229
            ], <int>[
              188,
              101
            ], <int>[
              63,
              228,
              232,
              245,
              160,
              221,
              5,
              162,
              179,
              237,
              13,
              250,
              161,
              171,
              65,
              142
            ])] ??
            '') as String,
        zh: (pPpSKwZSWmN[_obfStr(<int>[
              234,
              161,
              125,
              219,
              102,
              65,
              213,
              53,
              14,
              71,
              141,
              117
            ], <int>[
              44,
              216
            ], <int>[
              182,
              190,
              213,
              100,
              170,
              81,
              183,
              192,
              141,
              58,
              146,
              233,
              198,
              41,
              227,
              237
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t2jB11b1LWL3 {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  t2jB11b1LWL3({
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

  factory t2jB11b1LWL3.fromJson(Map<String, dynamic> pBzmHzbn3Q2db) =>
      t2jB11b1LWL3(
        currentLevelMax: pBzmHzbn3Q2db[_obfStr(<int>[
              130,
              218,
              6,
              212,
              183,
              4,
              248,
              23,
              19,
              202,
              0,
              10
            ], <int>[
              105,
              154,
              65,
              136,
              135,
              123,
              105,
              224,
              204,
              86,
              151,
              117,
              113,
              177,
              175,
              78,
              195
            ], <int>[
              28,
              1,
              6,
              154,
              17,
              216,
              189,
              152,
              117,
              90,
              102,
              134,
              5,
              160,
              233,
              104
            ])] as num? ??
            0,
        currentLevelMin: pBzmHzbn3Q2db[_obfStr(<int>[
              217,
              225,
              115,
              103,
              95,
              157,
              239,
              112,
              178,
              26,
              14,
              227
            ], <int>[
              2,
              235,
              46,
              155,
              114,
              1,
              224,
              41,
              224,
              77,
              6,
              42,
              155,
              42,
              156,
              169,
              126
            ], <int>[
              49,
              127,
              195,
              164,
              48,
              201,
              16,
              147,
              146,
              220,
              146,
              85,
              250,
              124,
              201,
              236
            ])] as num? ??
            0,
        currentValue: pBzmHzbn3Q2db[_obfStr(<int>[
              193,
              209,
              189,
              207,
              162,
              248,
              93,
              29,
              12,
              254,
              206,
              233
            ], <int>[
              151,
              234,
              96,
              128,
              184,
              19,
              122,
              66,
              157,
              173,
              146,
              54,
              57
            ], <int>[
              120,
              134,
              228,
              103,
              181,
              178,
              90,
              219,
              105,
              179,
              72,
              48,
              153,
              244,
              230,
              104
            ])] as num? ??
            0,
        distanceNext: pBzmHzbn3Q2db[_obfStr(<int>[
              180,
              218,
              133,
              233,
              157,
              42,
              255,
              198,
              183,
              90,
              124,
              32
            ], <int>[
              86,
              147,
              17,
              167,
              196,
              139,
              199,
              159,
              209,
              106,
              96,
              88,
              170
            ], <int>[
              215,
              27,
              185,
              102,
              188,
              121,
              166,
              157,
              53,
              170,
              76,
              140,
              203,
              71,
              32,
              92
            ])] as num? ??
            0,
        level: pBzmHzbn3Q2db[_obfStr(<int>[
              69,
              50,
              88,
              64,
              156,
              188,
              104,
              225,
              17,
              41,
              223,
              57
            ], <int>[
              8,
              126,
              223,
              46,
              100
            ], <int>[
              130,
              44,
              111,
              171,
              216,
              97,
              238,
              138,
              188,
              68,
              17,
              56,
              210,
              185,
              104,
              70
            ])] as num? ??
            0,
        levelBackground: (pBzmHzbn3Q2db[_obfStr(<int>[
              28,
              13,
              24,
              238,
              109,
              175,
              25,
              117,
              202,
              69,
              245,
              194
            ], <int>[
              67,
              162,
              80,
              245,
              92,
              144,
              23,
              251,
              211,
              127,
              156,
              221,
              79,
              228,
              222,
              19
            ], <int>[
              184,
              159,
              78,
              223,
              158,
              102,
              60,
              157,
              191,
              245,
              44,
              32,
              48,
              126,
              144,
              26
            ])] ??
            '') as String,
        levelIcon: (pBzmHzbn3Q2db[_obfStr(<int>[
              192,
              45,
              76,
              198,
              150,
              244,
              128,
              207,
              141,
              91,
              78,
              108
            ], <int>[
              140,
              165,
              43,
              98,
              228,
              146,
              221,
              60,
              43,
              153
            ], <int>[
              200,
              17,
              159,
              81,
              219,
              112,
              18,
              100,
              97,
              225,
              54,
              17,
              27,
              156,
              174,
              47
            ])] ??
            '') as String,
        levelLabel: (pBzmHzbn3Q2db[_obfStr(<int>[
              53,
              141,
              109,
              50,
              57,
              36,
              127,
              158,
              226,
              190,
              111,
              179
            ], <int>[
              99,
              119,
              241,
              116,
              201,
              72,
              229,
              88,
              56,
              143,
              125
            ], <int>[
              225,
              56,
              117,
              80,
              119,
              86,
              25,
              123,
              165,
              113,
              238,
              27,
              35,
              107,
              25,
              36
            ])] ??
            '') as String,
        uid: pBzmHzbn3Q2db[_obfStr(<int>[
              162,
              206,
              253,
              234,
              49,
              39,
              34,
              121,
              34,
              228,
              82,
              132
            ], <int>[
              62,
              102,
              103
            ], <int>[
              130,
              204,
              203,
              185,
              146,
              52,
              245,
              224,
              130,
              161,
              221,
              116,
              112,
              163,
              55,
              23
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

class t1lS7PVY7xf {
  final num effectType;
  final String name;
  final String previewUrl;
  final tLiijWbz1KVl? resExtObj;
  final num resId;
  final num resImgType;
  final tcUsDKiTztf? resName;
  final String url;

  t1lS7PVY7xf({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory t1lS7PVY7xf.fromJson(Map<String, dynamic> pTuPTpbe7j0Q) =>
      t1lS7PVY7xf(
        effectType: pTuPTpbe7j0Q[_obfStr(<int>[
              129,
              197,
              56,
              97,
              83,
              96,
              171,
              39,
              4,
              45,
              22,
              113
            ], <int>[
              161,
              167,
              89,
              253,
              167,
              168,
              98,
              211,
              44,
              48,
              166
            ], <int>[
              116,
              122,
              176,
              36,
              92,
              170,
              246,
              136,
              157,
              217,
              196,
              141,
              197,
              101,
              27,
              149
            ])] as num? ??
            0,
        name: (pTuPTpbe7j0Q[_obfStr(<int>[
              205,
              58,
              80,
              39,
              109,
              30,
              66,
              99,
              8,
              79,
              251,
              8
            ], <int>[
              68,
              124,
              20,
              160
            ], <int>[
              156,
              128,
              89,
              218,
              158,
              201,
              109,
              39,
              73,
              232,
              26,
              131,
              21,
              100,
              251,
              214
            ])] ??
            '') as String,
        previewUrl: (pTuPTpbe7j0Q[_obfStr(<int>[
              85,
              188,
              203,
              130,
              251,
              251,
              244,
              211,
              88,
              248,
              138,
              135
            ], <int>[
              231,
              181,
              183,
              139,
              57,
              177,
              198,
              142,
              128,
              90,
              213
            ], <int>[
              167,
              107,
              197,
              224,
              186,
              17,
              18,
              94,
              45,
              119,
              2,
              143,
              230,
              91,
              56,
              124
            ])] ??
            '') as String,
        resExtObj: pTuPTpbe7j0Q[_obfStr(<int>[
                  179,
                  215,
                  79,
                  148,
                  25,
                  146,
                  147,
                  50,
                  81,
                  56,
                  124,
                  110
                ], <int>[
                  61,
                  244,
                  110,
                  108,
                  99,
                  9,
                  87,
                  238,
                  95,
                  147,
                  203
                ], <int>[
                  28,
                  113,
                  15,
                  186,
                  14,
                  96,
                  165,
                  251,
                  241,
                  35,
                  1,
                  68,
                  177,
                  190,
                  154,
                  11
                ])] ==
                null
            ? null
            : tLiijWbz1KVl.fromJson(pTuPTpbe7j0Q[_obfStr(<int>[
                78,
                240,
                86,
                37,
                221,
                137,
                21,
                94,
                135,
                176,
                213,
                159
              ], <int>[
                59,
                220,
                61,
                13,
                253,
                245,
                184,
                115,
                94,
                62,
                254
              ], <int>[
                114,
                52,
                152,
                157,
                74,
                76,
                167,
                162,
                77,
                76,
                30,
                135,
                66,
                105,
                229,
                150
              ])] as Map<String, dynamic>),
        resId: pTuPTpbe7j0Q[_obfStr(<int>[
              136,
              184,
              77,
              159,
              247,
              235,
              238,
              215,
              35,
              31,
              73,
              87
            ], <int>[
              86,
              62,
              116,
              118,
              42,
              237
            ], <int>[
              138,
              5,
              74,
              176,
              107,
              168,
              72,
              37,
              188,
              167,
              213,
              160,
              212,
              56,
              159,
              166
            ])] as num? ??
            0,
        resImgType: pTuPTpbe7j0Q[_obfStr(<int>[
              76,
              177,
              88,
              36,
              126,
              97,
              197,
              224,
              192,
              211,
              197,
              127
            ], <int>[
              0,
              199,
              163,
              67,
              171,
              55,
              222,
              8,
              175,
              227,
              89,
              195
            ], <int>[
              4,
              123,
              106,
              90,
              62,
              82,
              161,
              168,
              115,
              175,
              149,
              144,
              59,
              119,
              48,
              5
            ])] as num? ??
            0,
        resName: pTuPTpbe7j0Q[_obfStr(<int>[
                  255,
                  70,
                  185,
                  137,
                  114,
                  2,
                  234,
                  130,
                  213,
                  15,
                  144,
                  185
                ], <int>[
                  2,
                  95,
                  107,
                  149,
                  222,
                  124,
                  252,
                  73
                ], <int>[
                  51,
                  123,
                  169,
                  120,
                  212,
                  1,
                  4,
                  83,
                  82,
                  167,
                  231,
                  232,
                  217,
                  78,
                  88,
                  194
                ])] ==
                null
            ? null
            : tcUsDKiTztf.fromJson(pTuPTpbe7j0Q[_obfStr(<int>[
                179,
                110,
                214,
                221,
                49,
                94,
                104,
                64,
                78,
                19,
                32,
                156
              ], <int>[
                238,
                46,
                161,
                161,
                115,
                24,
                51,
                131
              ], <int>[
                116,
                182,
                124,
                54,
                40,
                60,
                67,
                210,
                39,
                43,
                107,
                112,
                118,
                225,
                136,
                163
              ])] as Map<String, dynamic>),
        url: (pTuPTpbe7j0Q[_obfStr(<int>[
              191,
              21,
              34,
              7,
              125,
              72,
              18,
              1,
              194,
              195,
              174,
              141
            ], <int>[
              230,
              20,
              167
            ], <int>[
              163,
              163,
              164,
              8,
              212,
              100,
              69,
              162,
              142,
              117,
              92,
              117,
              204,
              144,
              105,
              242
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

class tLiijWbz1KVl {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tLiijWbz1KVl({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tLiijWbz1KVl.fromJson(Map<String, dynamic> p4cnqdbFglL0) =>
      tLiijWbz1KVl(
        floatingScreenBottomPic: (p4cnqdbFglL0[_obfStr(<int>[
              253,
              92,
              120,
              66,
              181,
              152,
              155,
              92,
              9,
              197,
              224,
              162
            ], <int>[
              120,
              47,
              160,
              105,
              170,
              230,
              151,
              162,
              148,
              136,
              150,
              208,
              19,
              182,
              129,
              220,
              149,
              37,
              151,
              112,
              104,
              19,
              53,
              231,
              199,
              39
            ], <int>[
              118,
              94,
              91,
              52,
              90,
              191,
              181,
              16,
              167,
              126,
              51,
              175,
              16,
              114,
              3,
              228
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p4cnqdbFglL0[_obfStr(<int>[
              234,
              176,
              113,
              10,
              182,
              135,
              61,
              25,
              95,
              228,
              135,
              25
            ], <int>[
              214,
              139,
              245,
              162,
              5,
              78,
              241,
              237,
              250,
              236,
              166,
              186,
              146,
              233,
              172,
              207,
              115,
              157,
              250,
              26,
              12,
              215,
              220,
              118,
              51,
              182,
              223,
              151,
              39,
              233,
              144
            ], <int>[
              219,
              227,
              237,
              114,
              187,
              42,
              94,
              204,
              209,
              72,
              210,
              113,
              143,
              75,
              196,
              60
            ])] ??
            '') as String,
        floatingScreenNickColor: (p4cnqdbFglL0[_obfStr(<int>[
              213,
              87,
              196,
              175,
              196,
              93,
              96,
              185,
              34,
              33,
              111,
              255
            ], <int>[
              36,
              159,
              76,
              115,
              18,
              206,
              76,
              106,
              69,
              227,
              239,
              203,
              40,
              237,
              74,
              201,
              204,
              179,
              184,
              226,
              110,
              18,
              48,
              153,
              165,
              245
            ], <int>[
              52,
              63,
              56,
              211,
              215,
              98,
              31,
              186,
              20,
              187,
              65,
              150,
              136,
              64,
              182,
              115
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tcUsDKiTztf {
  final String ar;
  final String en;
  final String zh;

  tcUsDKiTztf({required this.ar, required this.en, required this.zh});

  factory tcUsDKiTztf.fromJson(Map<String, dynamic> pYaw3PbQBi1l) =>
      tcUsDKiTztf(
        ar: (pYaw3PbQBi1l[_obfStr(<int>[
              235,
              78,
              184,
              230,
              108,
              74,
              166,
              199,
              96,
              53,
              24,
              128
            ], <int>[
              81,
              245
            ], <int>[
              28,
              163,
              133,
              226,
              154,
              7,
              85,
              224,
              192,
              125,
              217,
              174,
              151,
              55,
              232,
              74
            ])] ??
            '') as String,
        en: (pYaw3PbQBi1l[_obfStr(<int>[
              254,
              175,
              195,
              150,
              11,
              38,
              165,
              143,
              85,
              150,
              232,
              200
            ], <int>[
              221,
              83
            ], <int>[
              10,
              35,
              59,
              140,
              66,
              21,
              12,
              196,
              49,
              68,
              245,
              80,
              94,
              138,
              118,
              90
            ])] ??
            '') as String,
        zh: (pYaw3PbQBi1l[_obfStr(<int>[
              17,
              133,
              194,
              20,
              119,
              67,
              150,
              62,
              164,
              21,
              220,
              86
            ], <int>[
              234,
              242
            ], <int>[
              249,
              49,
              208,
              108,
              42,
              144,
              255,
              134,
              3,
              221,
              35,
              52,
              24,
              232,
              160,
              91
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tekjKe6EvIeb {
  final num effectType;
  final String name;
  final String previewUrl;
  final tvl8XzbYjNud? resExtObj;
  final num resId;
  final num resImgType;
  final t6PalbjquDC? resName;
  final String url;

  tekjKe6EvIeb({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tekjKe6EvIeb.fromJson(Map<String, dynamic> pknIbscNHFg8) =>
      tekjKe6EvIeb(
        effectType: pknIbscNHFg8[_obfStr(<int>[
              49,
              102,
              143,
              0,
              235,
              144,
              129,
              249,
              23,
              75,
              213,
              164
            ], <int>[
              196,
              127,
              157,
              181,
              92,
              222,
              106,
              176,
              174,
              139,
              52
            ], <int>[
              192,
              35,
              130,
              139,
              94,
              25,
              135,
              202,
              136,
              132,
              8,
              253,
              206,
              206,
              214,
              154
            ])] as num? ??
            0,
        name: (pknIbscNHFg8[_obfStr(<int>[
              220,
              243,
              160,
              191,
              37,
              122,
              17,
              162,
              225,
              59,
              80,
              56
            ], <int>[
              103,
              169,
              61,
              49
            ], <int>[
              157,
              43,
              181,
              86,
              36,
              171,
              201,
              253,
              174,
              132,
              98,
              196,
              202,
              9,
              30,
              191
            ])] ??
            '') as String,
        previewUrl: (pknIbscNHFg8[_obfStr(<int>[
              159,
              106,
              82,
              60,
              81,
              201,
              203,
              110,
              203,
              103,
              186,
              106
            ], <int>[
              218,
              161,
              188,
              70,
              239,
              123,
              172,
              19,
              88,
              50,
              145
            ], <int>[
              251,
              90,
              39,
              175,
              247,
              128,
              61,
              91,
              159,
              250,
              186,
              184,
              166,
              186,
              65,
              48
            ])] ??
            '') as String,
        resExtObj: pknIbscNHFg8[_obfStr(<int>[
                  216,
                  105,
                  6,
                  148,
                  152,
                  106,
                  246,
                  208,
                  101,
                  124,
                  70,
                  244
                ], <int>[
                  209,
                  75,
                  68,
                  53,
                  17,
                  39,
                  193,
                  124,
                  210,
                  91,
                  76
                ], <int>[
                  172,
                  117,
                  255,
                  82,
                  244,
                  141,
                  28,
                  129,
                  46,
                  20,
                  237,
                  216,
                  159,
                  192,
                  95,
                  42
                ])] ==
                null
            ? null
            : tvl8XzbYjNud.fromJson(pknIbscNHFg8[_obfStr(<int>[
                67,
                173,
                0,
                117,
                25,
                59,
                177,
                219,
                45,
                213,
                244,
                68
              ], <int>[
                52,
                76,
                247,
                230,
                69,
                239,
                100,
                164,
                120,
                252,
                181
              ], <int>[
                180,
                28,
                98,
                235,
                140,
                167,
                163,
                102,
                232,
                50,
                135,
                139,
                1,
                56,
                47,
                134
              ])] as Map<String, dynamic>),
        resId: pknIbscNHFg8[_obfStr(<int>[
              199,
              9,
              215,
              244,
              103,
              245,
              22,
              93,
              157,
              152,
              74,
              158
            ], <int>[
              165,
              126,
              83,
              218,
              15,
              98
            ], <int>[
              183,
              32,
              80,
              165,
              152,
              226,
              5,
              95,
              244,
              138,
              253,
              133,
              0,
              114,
              195,
              169
            ])] as num? ??
            0,
        resImgType: pknIbscNHFg8[_obfStr(<int>[
              19,
              222,
              185,
              125,
              27,
              55,
              78,
              40,
              208,
              24,
              213,
              236
            ], <int>[
              49,
              116,
              91,
              245,
              118,
              145,
              20,
              199,
              120,
              137,
              127,
              151
            ], <int>[
              96,
              244,
              219,
              127,
              10,
              116,
              156,
              222,
              23,
              199,
              35,
              173,
              59,
              169,
              115,
              66
            ])] as num? ??
            0,
        resName: pknIbscNHFg8[_obfStr(<int>[
                  75,
                  161,
                  212,
                  70,
                  128,
                  107,
                  27,
                  95,
                  136,
                  60,
                  108,
                  193
                ], <int>[
                  111,
                  4,
                  72,
                  236,
                  121,
                  183,
                  197,
                  65
                ], <int>[
                  94,
                  61,
                  188,
                  223,
                  92,
                  52,
                  54,
                  106,
                  20,
                  51,
                  103,
                  113,
                  9,
                  21,
                  198,
                  38
                ])] ==
                null
            ? null
            : t6PalbjquDC.fromJson(pknIbscNHFg8[_obfStr(<int>[
                209,
                16,
                230,
                178,
                215,
                205,
                103,
                145,
                214,
                131,
                86,
                235
              ], <int>[
                204,
                20,
                198,
                191,
                184,
                122,
                37,
                161
              ], <int>[
                205,
                13,
                24,
                103,
                127,
                174,
                49,
                200,
                173,
                193,
                1,
                204,
                75,
                108,
                1,
                147
              ])] as Map<String, dynamic>),
        url: (pknIbscNHFg8[_obfStr(<int>[
              0,
              211,
              242,
              40,
              233,
              137,
              113,
              138,
              200,
              180,
              77,
              189
            ], <int>[
              124,
              175,
              181
            ], <int>[
              114,
              156,
              147,
              94,
              69,
              30,
              227,
              52,
              4,
              67,
              66,
              95,
              74,
              235,
              22,
              72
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

class tvl8XzbYjNud {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tvl8XzbYjNud({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tvl8XzbYjNud.fromJson(Map<String, dynamic> pMvvH4WIoHQ) =>
      tvl8XzbYjNud(
        floatingScreenBottomPic: (pMvvH4WIoHQ[_obfStr(<int>[
              186,
              23,
              237,
              106,
              250,
              141,
              65,
              148,
              146,
              174,
              219,
              224
            ], <int>[
              195,
              43,
              79,
              67,
              101,
              210,
              54,
              168,
              243,
              134,
              143,
              133,
              213,
              226,
              25,
              249,
              124,
              200,
              2,
              215,
              110,
              12,
              48,
              54,
              8,
              245
            ], <int>[
              195,
              126,
              204,
              251,
              236,
              106,
              66,
              29,
              160,
              173,
              201,
              122,
              147,
              41,
              144,
              225
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pMvvH4WIoHQ[_obfStr(<int>[
              74,
              3,
              95,
              66,
              90,
              206,
              246,
              27,
              222,
              198,
              27,
              236
            ], <int>[
              241,
              172,
              168,
              118,
              172,
              51,
              195,
              114,
              44,
              175,
              236,
              144,
              194,
              123,
              20,
              207,
              36,
              191,
              129,
              106,
              151,
              64,
              64,
              80,
              92,
              249,
              20,
              239,
              176,
              50,
              43
            ], <int>[
              127,
              126,
              19,
              157,
              225,
              16,
              199,
              126,
              190,
              3,
              247,
              125,
              39,
              56,
              160,
              118
            ])] ??
            '') as String,
        floatingScreenNickColor: (pMvvH4WIoHQ[_obfStr(<int>[
              23,
              231,
              191,
              242,
              247,
              120,
              45,
              46,
              37,
              121,
              15,
              66
            ], <int>[
              122,
              97,
              32,
              39,
              201,
              3,
              123,
              205,
              223,
              39,
              243,
              82,
              43,
              147,
              15,
              2,
              114,
              222,
              120,
              196,
              46,
              205,
              155,
              178,
              62,
              166
            ], <int>[
              235,
              163,
              167,
              23,
              92,
              234,
              149,
              41,
              169,
              243,
              102,
              246,
              235,
              9,
              173,
              13
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class t6PalbjquDC {
  final String ar;
  final String en;
  final String zh;

  t6PalbjquDC({required this.ar, required this.en, required this.zh});

  factory t6PalbjquDC.fromJson(Map<String, dynamic> ptJUAIbsV1OC) =>
      t6PalbjquDC(
        ar: (ptJUAIbsV1OC[_obfStr(<int>[
              60,
              211,
              182,
              234,
              209,
              122,
              174,
              24,
              174,
              12,
              26,
              215
            ], <int>[
              167,
              107
            ], <int>[
              189,
              140,
              220,
              18,
              182,
              37,
              130,
              56,
              89,
              165,
              206,
              157,
              117,
              189,
              28,
              206
            ])] ??
            '') as String,
        en: (ptJUAIbsV1OC[_obfStr(<int>[
              253,
              82,
              167,
              177,
              185,
              107,
              17,
              19,
              134,
              4,
              156,
              222
            ], <int>[
              91,
              50
            ], <int>[
              240,
              124,
              222,
              101,
              22,
              185,
              42,
              130,
              106,
              3,
              110,
              41,
              209,
              232,
              85,
              25
            ])] ??
            '') as String,
        zh: (ptJUAIbsV1OC[_obfStr(<int>[
              185,
              127,
              70,
              159,
              232,
              133,
              229,
              0,
              238,
              49,
              204,
              206
            ], <int>[
              115,
              37
            ], <int>[
              100,
              171,
              103,
              106,
              201,
              85,
              118,
              22,
              29,
              114,
              197,
              212,
              99,
              53,
              67,
              47
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tcJXVabQ4EYhb {
  final num effectType;
  final String name;
  final String previewUrl;
  final t1vEHvAbhuj? resExtObj;
  final num resId;
  final num resImgType;
  final tVvKmqbbDPAn? resName;
  final String url;

  tcJXVabQ4EYhb({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tcJXVabQ4EYhb.fromJson(Map<String, dynamic> pQskvIbs4VZN) =>
      tcJXVabQ4EYhb(
        effectType: pQskvIbs4VZN[_obfStr(<int>[
              162,
              155,
              25,
              241,
              234,
              176,
              27,
              105,
              239,
              143,
              175,
              31
            ], <int>[
              250,
              199,
              133,
              236,
              31,
              34,
              126,
              23,
              72,
              73,
              51
            ], <int>[
              69,
              166,
              153,
              187,
              250,
              251,
              228,
              203,
              160,
              193,
              121,
              141,
              138,
              244,
              222,
              192
            ])] as num? ??
            0,
        name: (pQskvIbs4VZN[_obfStr(<int>[
              233,
              107,
              239,
              115,
              48,
              198,
              73,
              64,
              79,
              11,
              154,
              123
            ], <int>[
              60,
              124,
              216,
              254
            ], <int>[
              233,
              46,
              86,
              58,
              66,
              157,
              144,
              209,
              32,
              177,
              244,
              4,
              167,
              0,
              101,
              134
            ])] ??
            '') as String,
        previewUrl: (pQskvIbs4VZN[_obfStr(<int>[
              26,
              77,
              55,
              190,
              223,
              132,
              141,
              246,
              215,
              252,
              131,
              214
            ], <int>[
              116,
              84,
              5,
              156,
              247,
              206,
              146,
              149,
              114,
              130,
              235
            ], <int>[
              233,
              112,
              25,
              199,
              34,
              117,
              93,
              85,
              119,
              22,
              158,
              11,
              166,
              166,
              33,
              250
            ])] ??
            '') as String,
        resExtObj: pQskvIbs4VZN[_obfStr(<int>[
                  136,
                  67,
                  157,
                  175,
                  152,
                  228,
                  86,
                  155,
                  26,
                  87,
                  220,
                  174
                ], <int>[
                  33,
                  196,
                  140,
                  23,
                  39,
                  9,
                  227,
                  190,
                  244,
                  248,
                  251
                ], <int>[
                  81,
                  35,
                  15,
                  231,
                  220,
                  18,
                  189,
                  203,
                  41,
                  75,
                  100,
                  164,
                  18,
                  103,
                  204,
                  61
                ])] ==
                null
            ? null
            : t1vEHvAbhuj.fromJson(pQskvIbs4VZN[_obfStr(<int>[
                191,
                99,
                211,
                191,
                210,
                249,
                205,
                201,
                236,
                223,
                179,
                95
              ], <int>[
                106,
                233,
                8,
                91,
                81,
                240,
                42,
                86,
                0,
                254,
                231
              ], <int>[
                39,
                17,
                201,
                216,
                200,
                168,
                8,
                66,
                127,
                85,
                22,
                164,
                207,
                216,
                111,
                121
              ])] as Map<String, dynamic>),
        resId: pQskvIbs4VZN[_obfStr(<int>[
              111,
              62,
              223,
              142,
              225,
              82,
              53,
              18,
              30,
              223,
              78,
              79
            ], <int>[
              218,
              191,
              12,
              59,
              179,
              95
            ], <int>[
              143,
              229,
              217,
              70,
              179,
              78,
              178,
              30,
              61,
              138,
              126,
              111,
              217,
              252,
              48,
              46
            ])] as num? ??
            0,
        resImgType: pQskvIbs4VZN[_obfStr(<int>[
              143,
              188,
              182,
              205,
              17,
              40,
              71,
              227,
              113,
              222,
              34,
              177
            ], <int>[
              97,
              159,
              175,
              197,
              201,
              3,
              80,
              77,
              206,
              218,
              68,
              130
            ], <int>[
              93,
              116,
              235,
              44,
              14,
              164,
              129,
              127,
              229,
              26,
              229,
              41,
              172,
              58,
              241,
              181
            ])] as num? ??
            0,
        resName: pQskvIbs4VZN[_obfStr(<int>[
                  52,
                  239,
                  158,
                  166,
                  215,
                  160,
                  234,
                  187,
                  115,
                  175,
                  210,
                  241
                ], <int>[
                  253,
                  211,
                  162,
                  73,
                  185,
                  214,
                  18,
                  47
                ], <int>[
                  212,
                  137,
                  55,
                  4,
                  14,
                  116,
                  208,
                  13,
                  59,
                  69,
                  240,
                  197,
                  143,
                  5,
                  56,
                  123
                ])] ==
                null
            ? null
            : tVvKmqbbDPAn.fromJson(pQskvIbs4VZN[_obfStr(<int>[
                99,
                94,
                217,
                142,
                135,
                79,
                163,
                55,
                184,
                126,
                27,
                65
              ], <int>[
                250,
                2,
                122,
                135,
                145,
                6,
                94,
                86
              ], <int>[
                243,
                246,
                37,
                163,
                121,
                25,
                60,
                93,
                60,
                252,
                185,
                70,
                192,
                97,
                251,
                91
              ])] as Map<String, dynamic>),
        url: (pQskvIbs4VZN[_obfStr(<int>[
              203,
              113,
              191,
              249,
              221,
              208,
              170,
              254,
              98,
              138,
              216,
              98
            ], <int>[
              228,
              15,
              218
            ], <int>[
              28,
              76,
              173,
              222,
              54,
              42,
              192,
              59,
              235,
              29,
              0,
              202,
              47,
              48,
              3,
              49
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

class t1vEHvAbhuj {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  t1vEHvAbhuj({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t1vEHvAbhuj.fromJson(Map<String, dynamic> paf94QNJhHO) => t1vEHvAbhuj(
        floatingScreenBottomPic: (paf94QNJhHO[_obfStr(<int>[
              107,
              136,
              110,
              87,
              47,
              242,
              24,
              66,
              187,
              226,
              98,
              158
            ], <int>[
              126,
              180,
              239,
              142,
              45,
              226,
              44,
              67,
              92,
              131,
              77,
              44,
              197,
              123,
              248,
              126,
              163,
              152,
              99,
              23,
              193,
              88,
              2,
              59,
              224,
              56
            ], <int>[
              185,
              62,
              22,
              192,
              108,
              229,
              55,
              194,
              240,
              229,
              110,
              217,
              64,
              51,
              226,
              152
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (paf94QNJhHO[_obfStr(<int>[
              92,
              165,
              237,
              32,
              239,
              18,
              5,
              142,
              131,
              102,
              131,
              14
            ], <int>[
              112,
              88,
              85,
              66,
              108,
              65,
              141,
              97,
              233,
              188,
              148,
              100,
              101,
              68,
              142,
              27,
              77,
              182,
              42,
              168,
              161,
              152,
              92,
              60,
              151,
              242,
              5,
              41,
              208,
              64,
              236
            ], <int>[
              115,
              129,
              17,
              207,
              219,
              119,
              28,
              166,
              46,
              157,
              93,
              231,
              80,
              146,
              188,
              58
            ])] ??
            '') as String,
        floatingScreenNickColor: (paf94QNJhHO[_obfStr(<int>[
              98,
              17,
              181,
              49,
              36,
              81,
              86,
              137,
              86,
              24,
              105,
              32
            ], <int>[
              94,
              61,
              134,
              199,
              173,
              245,
              109,
              87,
              152,
              179,
              237,
              116,
              209,
              120,
              110,
              53,
              213,
              29,
              46,
              109,
              1,
              173,
              118,
              103,
              239,
              198
            ], <int>[
              169,
              186,
              125,
              236,
              185,
              75,
              78,
              0,
              46,
              102,
              139,
              123,
              153,
              180,
              227,
              234
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tVvKmqbbDPAn {
  final String ar;
  final String en;
  final String zh;

  tVvKmqbbDPAn({required this.ar, required this.en, required this.zh});

  factory tVvKmqbbDPAn.fromJson(Map<String, dynamic> p3ZTdVV5mXg) =>
      tVvKmqbbDPAn(
        ar: (p3ZTdVV5mXg[_obfStr(<int>[
              94,
              52,
              19,
              92,
              183,
              56,
              29,
              108,
              165,
              24,
              197,
              169
            ], <int>[
              111,
              59
            ], <int>[
              177,
              67,
              110,
              102,
              214,
              229,
              25,
              95,
              35,
              113,
              122,
              209,
              255,
              14,
              253,
              36
            ])] ??
            '') as String,
        en: (p3ZTdVV5mXg[_obfStr(<int>[
              227,
              197,
              134,
              133,
              250,
              154,
              245,
              115,
              60,
              178,
              102,
              38
            ], <int>[
              108,
              255
            ], <int>[
              250,
              223,
              42,
              203,
              151,
              64,
              30,
              218,
              213,
              32,
              78,
              109,
              1,
              183,
              26,
              25
            ])] ??
            '') as String,
        zh: (p3ZTdVV5mXg[_obfStr(<int>[
              177,
              246,
              248,
              23,
              55,
              75,
              158,
              37,
              236,
              33,
              38,
              101
            ], <int>[
              117,
              104
            ], <int>[
              194,
              251,
              220,
              79,
              255,
              118,
              132,
              94,
              10,
              33,
              118,
              5,
              13,
              133,
              234,
              93
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class ttLjdNbBI43S {
  final num effectType;
  final String name;
  final String previewUrl;
  final t4G2MpBoux9? resExtObj;
  final num resId;
  final num resImgType;
  final tjynBfbVzNLs? resName;
  final String url;

  ttLjdNbBI43S({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory ttLjdNbBI43S.fromJson(Map<String, dynamic> poqZklbG4njbb) =>
      ttLjdNbBI43S(
        effectType: poqZklbG4njbb[_obfStr(<int>[
              105,
              185,
              168,
              96,
              122,
              59,
              61,
              185,
              168,
              90,
              68,
              182
            ], <int>[
              136,
              3,
              200,
              104,
              240,
              150,
              180,
              167,
              174,
              169,
              201
            ], <int>[
              67,
              207,
              238,
              88,
              238,
              13,
              62,
              37,
              160,
              12,
              111,
              71,
              249,
              58,
              244,
              49
            ])] as num? ??
            0,
        name: (poqZklbG4njbb[_obfStr(<int>[
              16,
              17,
              247,
              78,
              5,
              161,
              78,
              27,
              19,
              84,
              134,
              210
            ], <int>[
              118,
              176,
              185,
              133
            ], <int>[
              71,
              227,
              14,
              190,
              60,
              68,
              195,
              37,
              40,
              55,
              168,
              65,
              214,
              243,
              64,
              185
            ])] ??
            '') as String,
        previewUrl: (poqZklbG4njbb[_obfStr(<int>[
              150,
              252,
              54,
              139,
              157,
              133,
              134,
              219,
              222,
              210,
              183,
              244
            ], <int>[
              173,
              22,
              24,
              200,
              72,
              226,
              247,
              64,
              31,
              89,
              34
            ], <int>[
              40,
              225,
              122,
              46,
              160,
              173,
              232,
              127,
              78,
              19,
              142,
              240,
              80,
              93,
              144,
              152
            ])] ??
            '') as String,
        resExtObj: poqZklbG4njbb[_obfStr(<int>[
                  183,
                  129,
                  149,
                  179,
                  9,
                  196,
                  119,
                  245,
                  173,
                  113,
                  250,
                  66
                ], <int>[
                  156,
                  212,
                  115,
                  64,
                  138,
                  140,
                  59,
                  47,
                  227,
                  190,
                  118
                ], <int>[
                  210,
                  29,
                  124,
                  133,
                  220,
                  39,
                  203,
                  50,
                  22,
                  233,
                  245,
                  89,
                  246,
                  170,
                  96,
                  63
                ])] ==
                null
            ? null
            : t4G2MpBoux9.fromJson(poqZklbG4njbb[_obfStr(<int>[
                132,
                145,
                255,
                245,
                248,
                93,
                95,
                42,
                63,
                150,
                22,
                225
              ], <int>[
                110,
                105,
                97,
                34,
                80,
                195,
                232,
                103,
                19,
                122,
                98
              ], <int>[
                100,
                47,
                166,
                112,
                83,
                63,
                116,
                178,
                214,
                102,
                2,
                76,
                193,
                98,
                228,
                136
              ])] as Map<String, dynamic>),
        resId: poqZklbG4njbb[_obfStr(<int>[
              103,
              131,
              31,
              222,
              94,
              176,
              100,
              211,
              160,
              166,
              114,
              39
            ], <int>[
              183,
              47,
              169,
              42,
              113,
              168
            ], <int>[
              62,
              200,
              82,
              197,
              117,
              228,
              43,
              179,
              24,
              132,
              130,
              135,
              79,
              19,
              222,
              165
            ])] as num? ??
            0,
        resImgType: poqZklbG4njbb[_obfStr(<int>[
              15,
              179,
              241,
              198,
              48,
              16,
              155,
              135,
              97,
              44,
              7,
              85
            ], <int>[
              106,
              55,
              169,
              77,
              82,
              100,
              83,
              16,
              197,
              135,
              122,
              188
            ], <int>[
              132,
              43,
              26,
              225,
              114,
              98,
              114,
              38,
              178,
              211,
              38,
              27,
              211,
              45,
              238,
              2
            ])] as num? ??
            0,
        resName: poqZklbG4njbb[_obfStr(<int>[
                  182,
                  140,
                  245,
                  180,
                  169,
                  1,
                  143,
                  180,
                  3,
                  62,
                  60,
                  6
                ], <int>[
                  84,
                  28,
                  237,
                  67,
                  68,
                  143,
                  61,
                  185
                ], <int>[
                  75,
                  58,
                  81,
                  38,
                  199,
                  176,
                  142,
                  95,
                  198,
                  175,
                  127,
                  172,
                  193,
                  64,
                  237,
                  172
                ])] ==
                null
            ? null
            : tjynBfbVzNLs.fromJson(poqZklbG4njbb[_obfStr(<int>[
                189,
                193,
                206,
                179,
                228,
                97,
                222,
                58,
                7,
                103,
                57,
                1
              ], <int>[
                108,
                205,
                162,
                57,
                147,
                54,
                79,
                126
              ], <int>[
                75,
                92,
                253,
                13,
                79,
                52,
                132,
                134,
                153,
                218,
                107,
                250,
                94,
                4,
                91,
                85
              ])] as Map<String, dynamic>),
        url: (poqZklbG4njbb[_obfStr(<int>[
              88,
              40,
              113,
              209,
              191,
              195,
              89,
              229,
              187,
              181,
              201,
              159
            ], <int>[
              236,
              250,
              174
            ], <int>[
              136,
              67,
              77,
              246,
              209,
              121,
              153,
              199,
              33,
              80,
              162,
              178,
              119,
              42,
              255,
              47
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

class t4G2MpBoux9 {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  t4G2MpBoux9({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t4G2MpBoux9.fromJson(Map<String, dynamic> p9u2XDYGa54) => t4G2MpBoux9(
        floatingScreenBottomPic: (p9u2XDYGa54[_obfStr(<int>[
              150,
              223,
              233,
              201,
              175,
              187,
              38,
              213,
              130,
              252,
              2,
              213
            ], <int>[
              137,
              136,
              190,
              221,
              158,
              32,
              128,
              147,
              44,
              179,
              3,
              71,
              10,
              23,
              26,
              198,
              124,
              245,
              81,
              249,
              200,
              88,
              161,
              41,
              87,
              90
            ], <int>[
              128,
              130,
              158,
              152,
              104,
              101,
              214,
              219,
              194,
              62,
              9,
              131,
              21,
              76,
              63,
              241
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p9u2XDYGa54[_obfStr(<int>[
              78,
              91,
              11,
              223,
              97,
              29,
              109,
              219,
              20,
              125,
              114,
              90
            ], <int>[
              225,
              34,
              206,
              232,
              91,
              175,
              89,
              4,
              219,
              201,
              142,
              62,
              79,
              47,
              160,
              55,
              200,
              186,
              34,
              235,
              44,
              9,
              158,
              163,
              11,
              99,
              114,
              179,
              184,
              179,
              38
            ], <int>[
              246,
              167,
              19,
              67,
              37,
              109,
              35,
              228,
              77,
              71,
              189,
              63,
              125,
              194,
              146,
              92
            ])] ??
            '') as String,
        floatingScreenNickColor: (p9u2XDYGa54[_obfStr(<int>[
              124,
              75,
              255,
              125,
              74,
              14,
              111,
              178,
              79,
              221,
              199,
              102
            ], <int>[
              30,
              15,
              204,
              154,
              18,
              25,
              168,
              62,
              215,
              108,
              147,
              23,
              196,
              100,
              31,
              188,
              161,
              200,
              18,
              111,
              83,
              64,
              182,
              192,
              214,
              253
            ], <int>[
              185,
              185,
              0,
              186,
              7,
              141,
              89,
              0,
              59,
              199,
              35,
              87,
              229,
              107,
              211,
              189
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tjynBfbVzNLs {
  final String ar;
  final String en;
  final String zh;

  tjynBfbVzNLs({required this.ar, required this.en, required this.zh});

  factory tjynBfbVzNLs.fromJson(Map<String, dynamic> paSWzpQ3Ubi) =>
      tjynBfbVzNLs(
        ar: (paSWzpQ3Ubi[_obfStr(<int>[
              147,
              237,
              216,
              1,
              216,
              205,
              224,
              118,
              22,
              117,
              96,
              101
            ], <int>[
              229,
              88
            ], <int>[
              250,
              67,
              103,
              81,
              26,
              74,
              11,
              210,
              52,
              134,
              142,
              125,
              0,
              219,
              146,
              86
            ])] ??
            '') as String,
        en: (paSWzpQ3Ubi[_obfStr(<int>[
              12,
              69,
              130,
              244,
              71,
              3,
              94,
              24,
              22,
              57,
              241,
              25
            ], <int>[
              37,
              244
            ], <int>[
              131,
              68,
              91,
              0,
              167,
              240,
              36,
              177,
              103,
              148,
              23,
              225,
              48,
              221,
              166,
              82
            ])] ??
            '') as String,
        zh: (paSWzpQ3Ubi[_obfStr(<int>[
              244,
              241,
              109,
              21,
              99,
              220,
              62,
              69,
              39,
              25,
              202,
              18
            ], <int>[
              35,
              39
            ], <int>[
              189,
              134,
              0,
              125,
              248,
              231,
              104,
              59,
              156,
              233,
              102,
              233,
              121,
              103,
              169,
              225
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tFXPTGb7Clrib {
  final num effectType;
  final num height;
  final String name;
  final String previewUrl;
  final tzdyuacesVrc? resExtObj;
  final num resId;
  final num resImgType;
  final tGZbjdFQAOu? resName;
  final String url;
  final num width;

  tFXPTGb7Clrib({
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

  factory tFXPTGb7Clrib.fromJson(Map<String, dynamic> pMC6pZbTpgvL) =>
      tFXPTGb7Clrib(
        effectType: pMC6pZbTpgvL[_obfStr(<int>[
              224,
              172,
              163,
              57,
              222,
              5,
              175,
              121,
              91,
              52,
              159,
              172
            ], <int>[
              216,
              99,
              165,
              86,
              205,
              188,
              73,
              152,
              234,
              222,
              136
            ], <int>[
              243,
              202,
              196,
              163,
              221,
              23,
              246,
              12,
              23,
              175,
              24,
              79,
              100,
              199,
              234,
              214
            ])] as num? ??
            0,
        height: pMC6pZbTpgvL[_obfStr(<int>[
              109,
              34,
              193,
              152,
              172,
              213,
              8,
              142,
              89,
              141,
              34,
              14
            ], <int>[
              7,
              87,
              28,
              1,
              145,
              181
            ], <int>[
              49,
              24,
              174,
              105,
              176,
              190,
              137,
              36,
              57,
              237,
              21,
              146,
              11,
              235,
              88,
              249
            ])] as num? ??
            0,
        name: (pMC6pZbTpgvL[_obfStr(<int>[
              46,
              13,
              208,
              168,
              235,
              96,
              124,
              5,
              38,
              145,
              116,
              226
            ], <int>[
              254,
              15,
              58,
              163
            ], <int>[
              235,
              8,
              67,
              54,
              63,
              236,
              125,
              98,
              163,
              168,
              141,
              180,
              8,
              250,
              133,
              153
            ])] ??
            '') as String,
        previewUrl: (pMC6pZbTpgvL[_obfStr(<int>[
              9,
              152,
              205,
              175,
              192,
              134,
              201,
              113,
              182,
              50,
              195,
              27
            ], <int>[
              42,
              66,
              53,
              109,
              142,
              170,
              211,
              48,
              190,
              86,
              115
            ], <int>[
              124,
              146,
              18,
              3,
              185,
              88,
              226,
              213,
              22,
              112,
              58,
              247,
              212,
              110,
              131,
              143
            ])] ??
            '') as String,
        resExtObj: pMC6pZbTpgvL[_obfStr(<int>[
                  247,
                  223,
                  125,
                  222,
                  226,
                  101,
                  209,
                  220,
                  227,
                  254,
                  223,
                  141
                ], <int>[
                  68,
                  179,
                  211,
                  107,
                  153,
                  52,
                  98,
                  7,
                  84,
                  33,
                  227
                ], <int>[
                  26,
                  82,
                  238,
                  104,
                  104,
                  160,
                  53,
                  139,
                  31,
                  35,
                  165,
                  130,
                  90,
                  43,
                  203,
                  29
                ])] ==
                null
            ? null
            : tzdyuacesVrc.fromJson(pMC6pZbTpgvL[_obfStr(<int>[
                10,
                101,
                176,
                160,
                215,
                167,
                209,
                3,
                88,
                126,
                243,
                198
              ], <int>[
                118,
                190,
                28,
                24,
                228,
                177,
                122,
                14,
                33,
                114,
                216
              ], <int>[
                192,
                34,
                43,
                60,
                145,
                86,
                78,
                218,
                40,
                136,
                60,
                140,
                94,
                171,
                58,
                3
              ])] as Map<String, dynamic>),
        resId: pMC6pZbTpgvL[_obfStr(<int>[
              229,
              30,
              65,
              61,
              30,
              46,
              38,
              77,
              220,
              211,
              3,
              197
            ], <int>[
              19,
              56,
              184,
              116,
              119,
              61
            ], <int>[
              61,
              61,
              123,
              170,
              122,
              72,
              189,
              236,
              242,
              15,
              181,
              209,
              167,
              190,
              72,
              54
            ])] as num? ??
            0,
        resImgType: pMC6pZbTpgvL[_obfStr(<int>[
              131,
              58,
              148,
              170,
              102,
              172,
              232,
              77,
              248,
              59,
              249,
              200
            ], <int>[
              156,
              121,
              124,
              105,
              14,
              115,
              20,
              40,
              5,
              125,
              37,
              64
            ], <int>[
              233,
              84,
              89,
              224,
              244,
              25,
              36,
              99,
              255,
              164,
              112,
              153,
              237,
              232,
              119,
              99
            ])] as num? ??
            0,
        resName: pMC6pZbTpgvL[_obfStr(<int>[
                  90,
                  104,
                  130,
                  176,
                  13,
                  53,
                  26,
                  73,
                  43,
                  54,
                  239,
                  100
                ], <int>[
                  180,
                  128,
                  18,
                  190,
                  150,
                  56,
                  90,
                  24
                ], <int>[
                  68,
                  99,
                  224,
                  156,
                  197,
                  23,
                  68,
                  58,
                  160,
                  151,
                  119,
                  242,
                  132,
                  207,
                  92,
                  74
                ])] ==
                null
            ? null
            : tGZbjdFQAOu.fromJson(pMC6pZbTpgvL[_obfStr(<int>[
                95,
                4,
                117,
                23,
                116,
                191,
                32,
                184,
                132,
                91,
                187,
                184
              ], <int>[
                43,
                73,
                193,
                238,
                98,
                158,
                103,
                161
              ], <int>[
                78,
                155,
                105,
                50,
                12,
                88,
                121,
                8,
                55,
                237,
                128,
                112,
                32,
                91,
                147,
                203
              ])] as Map<String, dynamic>),
        url: (pMC6pZbTpgvL[_obfStr(<int>[
              11,
              220,
              192,
              155,
              69,
              115,
              184,
              61,
              124,
              115,
              252,
              112
            ], <int>[
              10,
              20,
              121
            ], <int>[
              187,
              135,
              60,
              85,
              211,
              169,
              222,
              250,
              246,
              239,
              131,
              76,
              236,
              45,
              226,
              0
            ])] ??
            '') as String,
        width: pMC6pZbTpgvL[_obfStr(<int>[
              160,
              137,
              0,
              194,
              35,
              151,
              129,
              202,
              123,
              140,
              90,
              195
            ], <int>[
              94,
              251,
              199,
              126,
              212
            ], <int>[
              133,
              67,
              53,
              224,
              95,
              70,
              106,
              130,
              0,
              181,
              198,
              41,
              56,
              194,
              93,
              248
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

class tzdyuacesVrc {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tzdyuacesVrc({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tzdyuacesVrc.fromJson(Map<String, dynamic> p8tRxzbbeCMk) =>
      tzdyuacesVrc(
        floatingScreenBottomPic: (p8tRxzbbeCMk[_obfStr(<int>[
              113,
              203,
              77,
              191,
              112,
              153,
              41,
              164,
              53,
              99,
              223,
              171
            ], <int>[
              31,
              154,
              37,
              114,
              162,
              178,
              6,
              181,
              19,
              166,
              44,
              133,
              113,
              176,
              128,
              236,
              239,
              223,
              146,
              62,
              215,
              213,
              188,
              212,
              253,
              221
            ], <int>[
              111,
              64,
              92,
              202,
              0,
              143,
              11,
              108,
              151,
              224,
              147,
              166,
              139,
              175,
              70,
              76
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p8tRxzbbeCMk[_obfStr(<int>[
              147,
              99,
              92,
              135,
              207,
              37,
              150,
              8,
              211,
              71,
              144,
              4
            ], <int>[
              161,
              102,
              11,
              204,
              175,
              89,
              38,
              7,
              197,
              227,
              180,
              232,
              135,
              249,
              25,
              205,
              113,
              65,
              90,
              159,
              249,
              144,
              141,
              2,
              3,
              109,
              187,
              171,
              233,
              21,
              20
            ], <int>[
              42,
              43,
              195,
              231,
              41,
              100,
              72,
              24,
              248,
              2,
              190,
              188,
              138,
              22,
              203,
              91
            ])] ??
            '') as String,
        floatingScreenNickColor: (p8tRxzbbeCMk[_obfStr(<int>[
              200,
              55,
              54,
              27,
              58,
              248,
              44,
              34,
              217,
              131,
              146,
              211
            ], <int>[
              21,
              141,
              242,
              11,
              145,
              59,
              42,
              169,
              89,
              96,
              40,
              22,
              172,
              48,
              189,
              168,
              25,
              53,
              193,
              22,
              102,
              68,
              91,
              128,
              49,
              211
            ], <int>[
              44,
              16,
              114,
              104,
              114,
              63,
              150,
              177,
              232,
              43,
              131,
              254,
              195,
              172,
              36,
              151
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tGZbjdFQAOu {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  tGZbjdFQAOu(
      {required this.ar,
      required this.en,
      required this.zh,
      required this.zhTw});

  factory tGZbjdFQAOu.fromJson(Map<String, dynamic> pNUeMyab5vz) => tGZbjdFQAOu(
        ar: (pNUeMyab5vz[_obfStr(<int>[
              57,
              136,
              38,
              33,
              111,
              186,
              3,
              230,
              41,
              154,
              0,
              144
            ], <int>[
              121,
              70
            ], <int>[
              208,
              82,
              35,
              184,
              236,
              240,
              28,
              99,
              31,
              163,
              133,
              84,
              204,
              236,
              176,
              183
            ])] ??
            '') as String,
        en: (pNUeMyab5vz[_obfStr(<int>[
              240,
              50,
              131,
              248,
              176,
              163,
              102,
              220,
              148,
              117,
              247,
              169
            ], <int>[
              48,
              230
            ], <int>[
              213,
              187,
              109,
              173,
              7,
              106,
              127,
              46,
              112,
              15,
              207,
              228,
              19,
              158,
              75,
              134
            ])] ??
            '') as String,
        zh: (pNUeMyab5vz[_obfStr(<int>[
              35,
              20,
              70,
              77,
              193,
              40,
              130,
              230,
              58,
              26,
              0,
              172
            ], <int>[
              66,
              125
            ], <int>[
              155,
              226,
              167,
              208,
              117,
              92,
              117,
              4,
              140,
              162,
              199,
              255,
              104,
              97,
              84,
              154
            ])] ??
            '') as String,
        zhTw: (pNUeMyab5vz[_obfStr(<int>[
              164,
              125,
              71,
              176,
              116,
              135,
              252,
              220,
              181,
              198,
              88,
              197
            ], <int>[
              251,
              210,
              57,
              67,
              139
            ], <int>[
              110,
              177,
              75,
              152,
              52,
              139,
              194,
              126,
              27,
              17,
              44,
              189,
              41,
              98,
              220,
              186
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() =>
      {'ar': ar, 'en': en, 'zh': zh, 'zh_tw': zhTw};
}

class tzK8B8ovXC {
  final num effectType;
  final String name;
  final String previewUrl;
  final tPtj9Z9COpF? resExtObj;
  final num resId;
  final num resImgType;
  final tQUnNqcCgyJb? resName;
  final String url;

  tzK8B8ovXC({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tzK8B8ovXC.fromJson(Map<String, dynamic> p4o9NEcXZo) => tzK8B8ovXC(
        effectType: p4o9NEcXZo[_obfStr(<int>[
              199,
              72,
              238,
              198,
              187,
              70,
              107,
              210,
              111,
              229,
              169,
              137
            ], <int>[
              134,
              139,
              83,
              12,
              16,
              97,
              192,
              24,
              175,
              147,
              203
            ], <int>[
              144,
              144,
              45,
              106,
              105,
              22,
              212,
              89,
              254,
              40,
              236,
              30,
              143,
              22,
              38,
              83
            ])] as num? ??
            0,
        name: (p4o9NEcXZo[_obfStr(<int>[
              220,
              109,
              209,
              156,
              62,
              163,
              196,
              59,
              58,
              127,
              200,
              117
            ], <int>[
              105,
              113,
              173,
              36
            ], <int>[
              100,
              145,
              86,
              245,
              182,
              114,
              161,
              104,
              188,
              191,
              76,
              95,
              209,
              141,
              194,
              241
            ])] ??
            '') as String,
        previewUrl: (p4o9NEcXZo[_obfStr(<int>[
              208,
              251,
              85,
              84,
              31,
              97,
              57,
              170,
              42,
              122,
              222,
              228
            ], <int>[
              14,
              12,
              66,
              135,
              147,
              97,
              148,
              151,
              168,
              219,
              77
            ], <int>[
              41,
              83,
              243,
              240,
              239,
              134,
              216,
              139,
              100,
              253,
              41,
              94,
              244,
              143,
              202,
              202
            ])] ??
            '') as String,
        resExtObj: p4o9NEcXZo[_obfStr(<int>[
                  238,
                  214,
                  113,
                  67,
                  143,
                  157,
                  243,
                  92,
                  246,
                  241,
                  121,
                  98
                ], <int>[
                  209,
                  78,
                  97,
                  219,
                  54,
                  88,
                  121,
                  249,
                  144,
                  28,
                  3
                ], <int>[
                  81,
                  247,
                  111,
                  97,
                  22,
                  230,
                  155,
                  36,
                  188,
                  116,
                  220,
                  176,
                  103,
                  233,
                  229,
                  211
                ])] ==
                null
            ? null
            : tPtj9Z9COpF.fromJson(p4o9NEcXZo[_obfStr(<int>[
                141,
                7,
                175,
                1,
                13,
                211,
                67,
                113,
                230,
                220,
                13,
                208
              ], <int>[
                139,
                3,
                255,
                6,
                75,
                190,
                119,
                212,
                177,
                52,
                109
              ], <int>[
                84,
                252,
                70,
                88,
                217,
                243,
                140,
                45,
                208,
                53,
                245,
                95,
                108,
                22,
                227,
                244
              ])] as Map<String, dynamic>),
        resId: p4o9NEcXZo[_obfStr(<int>[
              128,
              85,
              71,
              102,
              235,
              97,
              177,
              10,
              102,
              145,
              175,
              248
            ], <int>[
              137,
              232,
              112,
              43,
              100,
              213
            ], <int>[
              56,
              215,
              182,
              47,
              2,
              125,
              178,
              10,
              253,
              182,
              88,
              49,
              144,
              249,
              195,
              74
            ])] as num? ??
            0,
        resImgType: p4o9NEcXZo[_obfStr(<int>[
              70,
              171,
              59,
              132,
              42,
              208,
              145,
              11,
              253,
              62,
              20,
              208
            ], <int>[
              214,
              79,
              191,
              108,
              217,
              160,
              243,
              164,
              221,
              70,
              156,
              64
            ], <int>[
              180,
              115,
              178,
              51,
              161,
              31,
              226,
              37,
              200,
              64,
              138,
              146,
              21,
              200,
              216,
              192
            ])] as num? ??
            0,
        resName: p4o9NEcXZo[_obfStr(<int>[
                  177,
                  42,
                  245,
                  149,
                  208,
                  13,
                  250,
                  98,
                  78,
                  188,
                  100,
                  32
                ], <int>[
                  104,
                  92,
                  25,
                  97,
                  32,
                  4,
                  125,
                  226
                ], <int>[
                  182,
                  218,
                  232,
                  116,
                  234,
                  106,
                  217,
                  75,
                  35,
                  244,
                  58,
                  43,
                  182,
                  162,
                  122,
                  35
                ])] ==
                null
            ? null
            : tQUnNqcCgyJb.fromJson(p4o9NEcXZo[_obfStr(<int>[
                152,
                243,
                108,
                155,
                67,
                48,
                34,
                26,
                169,
                31,
                231,
                99
              ], <int>[
                204,
                188,
                9,
                218,
                95,
                87,
                186,
                162
              ], <int>[
                25,
                229,
                203,
                255,
                102,
                177,
                191,
                111,
                56,
                214,
                132,
                186,
                91,
                60,
                199,
                163
              ])] as Map<String, dynamic>),
        url: (p4o9NEcXZo[_obfStr(<int>[
              239,
              61,
              223,
              219,
              226,
              71,
              38,
              223,
              101,
              241,
              222,
              3
            ], <int>[
              59,
              239,
              168
            ], <int>[
              196,
              117,
              46,
              25,
              117,
              146,
              148,
              121,
              8,
              66,
              33,
              128,
              108,
              74,
              41,
              36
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

class tPtj9Z9COpF {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tPtj9Z9COpF({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tPtj9Z9COpF.fromJson(Map<String, dynamic> plHutKbmelaib) =>
      tPtj9Z9COpF(
        floatingScreenBottomPic: (plHutKbmelaib[_obfStr(<int>[
              236,
              170,
              137,
              70,
              156,
              179,
              199,
              190,
              60,
              74,
              219,
              69
            ], <int>[
              138,
              168,
              129,
              249,
              61,
              5,
              25,
              51,
              164,
              136,
              164,
              122,
              67,
              61,
              51,
              124,
              166,
              37,
              222,
              233,
              125,
              178,
              221,
              77,
              140,
              34
            ], <int>[
              87,
              152,
              226,
              15,
              193,
              221,
              215,
              218,
              218,
              46,
              89,
              71,
              192,
              218,
              238,
              129
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (plHutKbmelaib[_obfStr(<int>[
              243,
              250,
              216,
              72,
              146,
              245,
              116,
              144,
              3,
              179,
              35,
              134
            ], <int>[
              126,
              106,
              219,
              212,
              51,
              43,
              65,
              146,
              255,
              158,
              85,
              158,
              81,
              190,
              197,
              178,
              112,
              76,
              235,
              94,
              136,
              255,
              47,
              217,
              200,
              214,
              213,
              151,
              125,
              16,
              217
            ], <int>[
              52,
              162,
              100,
              193,
              46,
              204,
              166,
              113,
              216,
              36,
              132,
              133,
              132,
              61,
              12,
              170
            ])] ??
            '') as String,
        floatingScreenNickColor: (plHutKbmelaib[_obfStr(<int>[
              94,
              89,
              5,
              228,
              192,
              195,
              192,
              52,
              125,
              150,
              227,
              227
            ], <int>[
              144,
              103,
              160,
              149,
              45,
              43,
              175,
              237,
              20,
              154,
              244,
              120,
              100,
              163,
              6,
              87,
              14,
              46,
              204,
              119,
              199,
              163,
              200,
              18,
              215,
              230
            ], <int>[
              251,
              96,
              80,
              103,
              174,
              202,
              243,
              223,
              136,
              182,
              22,
              207,
              243,
              93,
              20,
              6
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tQUnNqcCgyJb {
  final String ar;
  final String en;
  final String zh;

  tQUnNqcCgyJb({required this.ar, required this.en, required this.zh});

  factory tQUnNqcCgyJb.fromJson(Map<String, dynamic> pljucDbnf7jib) =>
      tQUnNqcCgyJb(
        ar: (pljucDbnf7jib[_obfStr(<int>[
              206,
              201,
              146,
              16,
              224,
              71,
              83,
              145,
              64,
              92,
              96,
              103
            ], <int>[
              253,
              249
            ], <int>[
              142,
              224,
              234,
              57,
              219,
              157,
              215,
              252,
              224,
              62,
              20,
              225,
              22,
              155,
              89,
              85
            ])] ??
            '') as String,
        en: (pljucDbnf7jib[_obfStr(<int>[
              117,
              240,
              14,
              103,
              173,
              32,
              155,
              151,
              106,
              73,
              222,
              211
            ], <int>[
              208,
              67
            ], <int>[
              98,
              66,
              252,
              85,
              220,
              234,
              221,
              2,
              134,
              47,
              104,
              175,
              10,
              102,
              8,
              165
            ])] ??
            '') as String,
        zh: (pljucDbnf7jib[_obfStr(<int>[
              167,
              195,
              208,
              109,
              220,
              221,
              101,
              51,
              74,
              244,
              192,
              209
            ], <int>[
              51,
              29
            ], <int>[
              28,
              37,
              247,
              55,
              86,
              146,
              160,
              11,
              51,
              229,
              126,
              100,
              36,
              187,
              95,
              44
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class txYCWdcrm1TM {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  txYCWdcrm1TM({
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

  factory txYCWdcrm1TM.fromJson(Map<String, dynamic> pcyv37k9yCN) =>
      txYCWdcrm1TM(
        currentLevelMax: pcyv37k9yCN[_obfStr(<int>[
              249,
              180,
              165,
              4,
              245,
              107,
              102,
              217,
              29,
              166,
              115,
              150
            ], <int>[
              133,
              54,
              39,
              234,
              127,
              34,
              151,
              149,
              244,
              56,
              59,
              185,
              209,
              192,
              245,
              233,
              177
            ], <int>[
              89,
              110,
              121,
              164,
              231,
              209,
              212,
              29,
              202,
              91,
              144,
              11,
              246,
              30,
              246,
              66
            ])] as num? ??
            0,
        currentLevelMin: pcyv37k9yCN[_obfStr(<int>[
              189,
              173,
              231,
              217,
              201,
              6,
              0,
              56,
              154,
              253,
              242,
              33
            ], <int>[
              219,
              11,
              153,
              235,
              13,
              59,
              26,
              100,
              69,
              33,
              66,
              218,
              54,
              212,
              88,
              177,
              204
            ], <int>[
              131,
              140,
              207,
              170,
              157,
              118,
              189,
              211,
              73,
              168,
              121,
              147,
              116,
              45,
              83,
              49
            ])] as num? ??
            0,
        currentValue: pcyv37k9yCN[_obfStr(<int>[
              253,
              40,
              93,
              195,
              177,
              86,
              220,
              48,
              84,
              50,
              40,
              252
            ], <int>[
              78,
              190,
              155,
              47,
              135,
              130,
              54,
              98,
              236,
              207,
              12,
              193,
              99
            ], <int>[
              234,
              136,
              182,
              166,
              17,
              51,
              42,
              230,
              45,
              143,
              245,
              115,
              190,
              10,
              218,
              40
            ])] as num? ??
            0,
        distanceNext: pcyv37k9yCN[_obfStr(<int>[
              89,
              126,
              222,
              120,
              209,
              82,
              97,
              77,
              75,
              100,
              96,
              167
            ], <int>[
              184,
              254,
              203,
              109,
              75,
              110,
              72,
              35,
              195,
              230,
              62,
              221,
              90
            ], <int>[
              157,
              135,
              67,
              234,
              202,
              127,
              8,
              238,
              162,
              111,
              253,
              165,
              237,
              131,
              6,
              251
            ])] as num? ??
            0,
        level: pcyv37k9yCN[_obfStr(<int>[
              93,
              46,
              178,
              35,
              183,
              132,
              193,
              11,
              242,
              254,
              252,
              56
            ], <int>[
              239,
              51,
              37,
              201,
              59
            ], <int>[
              130,
              5,
              112,
              36,
              151,
              152,
              225,
              70,
              119,
              30,
              184,
              144,
              215,
              151,
              249,
              235
            ])] as num? ??
            0,
        levelBackground: (pcyv37k9yCN[_obfStr(<int>[
              159,
              66,
              201,
              97,
              255,
              69,
              18,
              185,
              10,
              111,
              250,
              253
            ], <int>[
              252,
              43,
              172,
              61,
              123,
              236,
              140,
              213,
              106,
              153,
              229,
              25,
              147,
              21,
              238,
              235
            ], <int>[
              177,
              83,
              225,
              18,
              227,
              193,
              225,
              67,
              133,
              108,
              8,
              120,
              183,
              81,
              147,
              168
            ])] ??
            '') as String,
        levelIcon: (pcyv37k9yCN[_obfStr(<int>[
              118,
              217,
              191,
              249,
              193,
              102,
              215,
              242,
              133,
              40,
              190,
              238
            ], <int>[
              202,
              70,
              86,
              180,
              123,
              173,
              210,
              41,
              208,
              138
            ], <int>[
              22,
              204,
              157,
              111,
              216,
              130,
              141,
              233,
              226,
              224,
              143,
              35,
              157,
              154,
              113,
              34
            ])] ??
            '') as String,
        levelLabel: (pcyv37k9yCN[_obfStr(<int>[
              170,
              133,
              193,
              115,
              178,
              45,
              224,
              46,
              154,
              255,
              53,
              221
            ], <int>[
              66,
              234,
              13,
              108,
              242,
              28,
              104,
              141,
              241,
              182,
              131
            ], <int>[
              193,
              195,
              120,
              117,
              76,
              132,
              248,
              155,
              95,
              35,
              143,
              151,
              82,
              135,
              66,
              34
            ])] ??
            '') as String,
        uid: pcyv37k9yCN[_obfStr(<int>[
              153,
              237,
              213,
              126,
              83,
              92,
              234,
              36,
              93,
              49,
              199,
              25
            ], <int>[
              209,
              92,
              194
            ], <int>[
              73,
              195,
              143,
              39,
              188,
              13,
              51,
              194,
              96,
              246,
              170,
              98,
              38,
              76,
              15,
              190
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
