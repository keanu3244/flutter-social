// Models converted from provided TypeScript types for Anchor APIs
import 'status_models.dart';
export 'status_models.dart';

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

// Enums
// 拉黑操作类型（增强枚举）
enum eHQyOHbHE7Oy {
  evSyaQNbPbUQbb(1),
  evV3JuGSQVhf(2);

  final int code;
  const eHQyOHbHE7Oy(this.code);

  static eHQyOHbHE7Oy fromCode(int po8Lt70sExQ) {
    switch (po8Lt70sExQ) {
      case 1:
        return eHQyOHbHE7Oy.evSyaQNbPbUQbb;
      case 2:
      default:
        return eHQyOHbHE7Oy.evV3JuGSQVhf;
    }
  }
}

enum ezV95ubunbnd {
  eviFQzoR8DF8(1),
  evqTWKwbP5yXc(2),
  evwRhKsbfxgxv(3),
  ev7SjY8bYrM8m(4),
  evzjM6sbUnb7U(5),
  ev2nlZe6oc7X(6),
  evmFqifW7Iwib(7),
  evn0d17Csnru(8),
  evs0xhkbBi8Xhb(9),
  // 11: 视频页顶部轮播图（对齐前端 type: 11）
  ev4GyyecdlmPK(11);

  final int code;
  const ezV95ubunbnd(this.code);

  static ezV95ubunbnd fromCode(int pjZ6dyrN3nU) {
    if (pjZ6dyrN3nU <= 1) return ezV95ubunbnd.eviFQzoR8DF8;
    switch (pjZ6dyrN3nU) {
      case 2:
        return ezV95ubunbnd.evqTWKwbP5yXc;
      case 3:
        return ezV95ubunbnd.evwRhKsbfxgxv;
      case 4:
        return ezV95ubunbnd.ev7SjY8bYrM8m;
      case 5:
        return ezV95ubunbnd.evzjM6sbUnb7U;
      case 6:
        return ezV95ubunbnd.ev2nlZe6oc7X;
      case 7:
        return ezV95ubunbnd.evmFqifW7Iwib;
      case 8:
        return ezV95ubunbnd.evn0d17Csnru;
      case 9:
        return ezV95ubunbnd.evs0xhkbBi8Xhb;
      case 11:
        return ezV95ubunbnd.ev4GyyecdlmPK;
      default:
        // 未知类型：尽量回退为首页 Banner，以避免崩溃
        return ezV95ubunbnd.eviFQzoR8DF8;
    }
  }
}

enum eHQTKPhZQ3t {
  ev1tbYlb1Lo3G(0),
  evHKE6Ebv4Vcfb(1),
  evQg1hn9COEJ(2);

  final int code; // 0=默认,1=英语,2=阿语
  const eHQTKPhZQ3t(this.code);

  static eHQTKPhZQ3t fromCode(int pf8bZjIGqdhb) {
    if (pf8bZjIGqdhb <= 0) return eHQTKPhZQ3t.ev1tbYlb1Lo3G;
    if (pf8bZjIGqdhb == 1) return eHQTKPhZQ3t.evHKE6Ebv4Vcfb;
    return eHQTKPhZQ3t.evQg1hn9COEJ; // >=2 归为阿语
  }
}

// Activity config
enum eXrq7IbKtjQg {
  evCPDGtcY4UPbb(1),
  evLB5iVbBkKZq(2),
  evE39EKc3Scgb(3),
  evLP3vdb35uMg(4);

  final int code; // 1..4
  const eXrq7IbKtjQg(this.code);

  static eXrq7IbKtjQg fromCode(int pW6sny5ixhv) {
    if (pW6sny5ixhv <= 1) return eXrq7IbKtjQg.evCPDGtcY4UPbb;
    switch (pW6sny5ixhv) {
      case 2:
        return eXrq7IbKtjQg.evLB5iVbBkKZq;
      case 3:
        return eXrq7IbKtjQg.evE39EKc3Scgb;
      default:
        return eXrq7IbKtjQg.evLP3vdb35uMg; // >=4 归为 game
    }
  }
}

// ClientShowStatus 已抽离至 status_models.dart

class tSYbmm7brdjb {
  final num id;
  final String entranceName;
  final String entrancePic;
  final eXrq7IbKtjQg jmpType;
  final String jmpUrl;
  final num priority;
  final num startTime;
  final num endTime;
  final num type;

  tSYbmm7brdjb({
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

  factory tSYbmm7brdjb.fromJson(Map<String, dynamic> psVsO2bHtlAH) =>
      tSYbmm7brdjb(
        id: psVsO2bHtlAH[_obfStr(<int>[
              148,
              134,
              90,
              246,
              150,
              103,
              143,
              236,
              143,
              71,
              75,
              253
            ], <int>[
              11,
              165
            ], <int>[
              117,
              142,
              121,
              43,
              127,
              129,
              93,
              145,
              224,
              228,
              173,
              199,
              205,
              28,
              235,
              78
            ])] as num? ??
            0,
        entranceName: (psVsO2bHtlAH[_obfStr(<int>[
              251,
              109,
              47,
              59,
              6,
              25,
              83,
              119,
              173,
              124,
              148,
              190
            ], <int>[
              254,
              168,
              41,
              230,
              118,
              195,
              245,
              11,
              20,
              5,
              213,
              133,
              79
            ], <int>[
              212,
              236,
              124,
              85,
              28,
              194,
              249,
              48,
              82,
              49,
              37,
              204,
              211,
              228,
              192,
              13
            ])] ??
            '') as String,
        entrancePic: (psVsO2bHtlAH[_obfStr(<int>[
              99,
              229,
              156,
              160,
              20,
              48,
              41,
              136,
              7,
              174,
              6,
              75
            ], <int>[
              197,
              196,
              215,
              232,
              97,
              170,
              12,
              91,
              147,
              100,
              117,
              184
            ], <int>[
              67,
              156,
              88,
              54,
              130,
              210,
              180,
              232,
              77,
              202,
              27,
              128,
              201,
              250,
              4,
              255
            ])] ??
            '') as String,
        jmpType: eXrq7IbKtjQg.fromCode((psVsO2bHtlAH[_obfStr(<int>[
                  86,
                  198,
                  221,
                  144,
                  106,
                  83,
                  147,
                  112,
                  42,
                  202,
                  72,
                  27
                ], <int>[
                  113,
                  132,
                  70,
                  239,
                  144,
                  193,
                  245,
                  26
                ], <int>[
                  137,
                  90,
                  56,
                  189,
                  157,
                  138,
                  116,
                  45,
                  202,
                  247,
                  26,
                  189,
                  227,
                  155,
                  180,
                  78
                ])] as num? ??
                1)
            .toInt()),
        jmpUrl: (psVsO2bHtlAH[_obfStr(<int>[
              228,
              12,
              221,
              25,
              222,
              4,
              237,
              128,
              21,
              126,
              89,
              34
            ], <int>[
              24,
              57,
              228,
              28,
              130,
              15,
              86
            ], <int>[
              69,
              51,
              14,
              14,
              103,
              79,
              190,
              59,
              118,
              213,
              186,
              74,
              75,
              26,
              240,
              203
            ])] ??
            '') as String,
        priority: psVsO2bHtlAH[_obfStr(<int>[
              214,
              189,
              17,
              216,
              112,
              249,
              164,
              235,
              109,
              73,
              14,
              132
            ], <int>[
              223,
              145,
              227,
              242,
              47,
              245,
              112,
              170
            ], <int>[
              114,
              141,
              85,
              174,
              121,
              135,
              215,
              82,
              137,
              220,
              17,
              167,
              253,
              10,
              109,
              26
            ])] as num? ??
            0,
        startTime: psVsO2bHtlAH[_obfStr(<int>[
              250,
              42,
              61,
              133,
              181,
              94,
              186,
              93,
              90,
              28,
              9,
              193
            ], <int>[
              220,
              2,
              16,
              144,
              159,
              13,
              167,
              99,
              246,
              45
            ], <int>[
              58,
              51,
              155,
              7,
              202,
              133,
              101,
              199,
              97,
              74,
              36,
              123,
              57,
              70,
              139,
              142
            ])] as num? ??
            0,
        endTime: psVsO2bHtlAH[_obfStr(<int>[
              216,
              233,
              130,
              161,
              140,
              82,
              21,
              175,
              29,
              132,
              136,
              178
            ], <int>[
              121,
              55,
              25,
              211,
              145,
              98,
              226,
              149
            ], <int>[
              113,
              143,
              37,
              187,
              48,
              212,
              135,
              240,
              23,
              10,
              202,
              130,
              125,
              2,
              4,
              75
            ])] as num? ??
            0,
        type: psVsO2bHtlAH[_obfStr(<int>[
              254,
              132,
              254,
              181,
              45,
              65,
              95,
              189,
              151,
              154,
              197,
              66
            ], <int>[
              87,
              160,
              0,
              157
            ], <int>[
              209,
              193,
              0,
              209,
              193,
              24,
              239,
              202,
              239,
              118,
              33,
              174,
              203,
              54,
              242,
              56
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

class tPRBLkcAoTgD {
  final List<tSYbmm7brdjb> list;

  tPRBLkcAoTgD({required this.list});

  factory tPRBLkcAoTgD.fromJson(Map<String, dynamic> pF6QYLbz83xn) {
    final l7qIMAcdMAR = (pF6QYLbz83xn[_obfStr(<int>[
              131,
              100,
              71,
              216,
              105,
              242,
              211,
              47,
              52,
              211,
              144,
              165
            ], <int>[
              74,
              252,
              44,
              241
            ], <int>[
              20,
              42,
              134,
              76,
              200,
              185,
              20,
              95,
              52,
              222,
              149,
              140,
              119,
              255,
              18,
              206
            ])] as List<dynamic>? ??
            [])
        .map((pR3lF4aoA7l) =>
            tSYbmm7brdjb.fromJson(pR3lF4aoA7l as Map<String, dynamic>))
        .toList();
    return tPRBLkcAoTgD(list: l7qIMAcdMAR);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((plYyJbcjU7ohb) => plYyJbcjU7ohb.toJson()).toList()};
}

// Greet list models
class t8MLJ33WGnjb {
  final List<t14VZMb6UWsH> replies;

  t8MLJ33WGnjb({required this.replies});

  factory t8MLJ33WGnjb.fromJson(Map<String, dynamic> pDH5bxID9IB) {
    final lxY08bcxOHTv = (pDH5bxID9IB[_obfStr(<int>[
              83,
              215,
              45,
              43,
              15,
              85,
              120,
              193,
              175,
              95,
              58,
              10
            ], <int>[
              44,
              137,
              101,
              107,
              98,
              151,
              14
            ], <int>[
              95,
              105,
              109,
              207,
              200,
              219,
              223,
              108,
              184,
              212,
              58,
              54,
              162,
              129,
              76,
              30
            ])] as List<dynamic>? ??
            [])
        .map((pABpvGb5VrRY) =>
            t14VZMb6UWsH.fromJson(pABpvGb5VrRY as Map<String, dynamic>))
        .toList();
    return t8MLJ33WGnjb(replies: lxY08bcxOHTv);
  }

  Map<String, dynamic> toJson() => {
        'replies': replies.map((pYmzuSRiYlbb) => pYmzuSRiYlbb.toJson()).toList()
      };
}

class t14VZMb6UWsH {
  final String audioUrl;
  final String coverImageUrl;
  final num duration;
  final num greet;
  final num id;
  final String mediaUrl;
  final num status;
  final String text;

  t14VZMb6UWsH({
    required this.audioUrl,
    required this.coverImageUrl,
    required this.duration,
    required this.greet,
    required this.id,
    required this.mediaUrl,
    required this.status,
    required this.text,
  });

  factory t14VZMb6UWsH.fromJson(Map<String, dynamic> pedDTjb87ws3) =>
      t14VZMb6UWsH(
        audioUrl: (pedDTjb87ws3[_obfStr(<int>[
              127,
              76,
              38,
              8,
              23,
              127,
              243,
              105,
              1,
              31,
              251,
              164
            ], <int>[
              124,
              212,
              34,
              85,
              102,
              81,
              233,
              231,
              110
            ], <int>[
              5,
              82,
              45,
              67,
              212,
              103,
              75,
              12,
              45,
              213,
              226,
              244,
              188,
              131,
              177,
              195
            ])] ??
            '') as String,
        coverImageUrl: (pedDTjb87ws3[_obfStr(<int>[
              99,
              36,
              102,
              13,
              198,
              99,
              119,
              31,
              47,
              70,
              218,
              102
            ], <int>[
              204,
              65,
              36,
              107,
              187,
              45,
              48,
              17,
              72,
              175,
              79,
              89,
              231,
              202,
              179
            ], <int>[
              245,
              168,
              42,
              139,
              230,
              173,
              93,
              10,
              25,
              25,
              22,
              53,
              85,
              31,
              5,
              148
            ])] ??
            '') as String,
        duration: pedDTjb87ws3[_obfStr(<int>[
              189,
              120,
              180,
              228,
              56,
              164,
              186,
              225,
              152,
              125,
              236,
              117
            ], <int>[
              234,
              48,
              45,
              127,
              80,
              99,
              253,
              126
            ], <int>[
              73,
              156,
              128,
              118,
              171,
              93,
              154,
              232,
              176,
              55,
              120,
              47,
              155,
              46,
              72,
              183
            ])] as num? ??
            0,
        greet: pedDTjb87ws3[_obfStr(<int>[
              228,
              43,
              168,
              152,
              122,
              206,
              138,
              161,
              42,
              169,
              59,
              91
            ], <int>[
              106,
              145,
              60,
              181,
              248
            ], <int>[
              44,
              160,
              139,
              41,
              252,
              4,
              83,
              143,
              190,
              179,
              83,
              111,
              13,
              72,
              128,
              239
            ])] as num? ??
            0,
        id: pedDTjb87ws3[_obfStr(<int>[
              7,
              117,
              186,
              138,
              233,
              93,
              43,
              1,
              23,
              106,
              248,
              110
            ], <int>[
              123,
              133
            ], <int>[
              26,
              180,
              105,
              255,
              139,
              165,
              77,
              141,
              170,
              156,
              169,
              250,
              235,
              91,
              10,
              253
            ])] as num? ??
            0,
        mediaUrl: (pedDTjb87ws3[_obfStr(<int>[
              243,
              85,
              247,
              89,
              166,
              71,
              214,
              53,
              193,
              173,
              100,
              106
            ], <int>[
              84,
              95,
              188,
              234,
              231,
              62,
              214,
              154,
              191
            ], <int>[
              122,
              201,
              247,
              248,
              174,
              46,
              76,
              136,
              229,
              199,
              240,
              31,
              197,
              196,
              53,
              204
            ])] ??
            '') as String,
        status: pedDTjb87ws3[_obfStr(<int>[
              157,
              28,
              218,
              215,
              225,
              138,
              107,
              35,
              177,
              119,
              69,
              90
            ], <int>[
              40,
              187,
              243,
              241,
              253,
              84
            ], <int>[
              106,
              175,
              196,
              192,
              68,
              7,
              212,
              226,
              62,
              155,
              135,
              166,
              118,
              144,
              9,
              180
            ])] as num? ??
            0,
        text: (pedDTjb87ws3[_obfStr(<int>[
              254,
              240,
              48,
              158,
              163,
              149,
              242,
              70,
              150,
              79,
              48,
              189
            ], <int>[
              27,
              158,
              212,
              181
            ], <int>[
              80,
              100,
              225,
              200,
              74,
              235,
              6,
              87,
              248,
              221,
              225,
              90,
              138,
              206,
              142,
              57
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
class tYlG62bexEpM {
  final bool isBlack;

  tYlG62bexEpM({required this.isBlack});

  factory tYlG62bexEpM.fromJson(Map<String, dynamic> p9PZJWrsx9gb) =>
      tYlG62bexEpM(
          isBlack: (p9PZJWrsx9gb[_obfStr(<int>[
                46,
                167,
                189,
                229,
                240,
                36,
                105,
                215,
                21,
                166,
                96,
                93
              ], <int>[
                242,
                92,
                213,
                145,
                97,
                36,
                62,
                178
              ], <int>[
                72,
                250,
                143,
                226,
                34,
                146,
                196,
                158,
                165,
                199,
                97,
                160,
                159,
                62,
                240,
                14
              ])] ??
              false) as bool);

  Map<String, dynamic> toJson() => {'is_black': isBlack};
}

// Recommend list models
class tpEkpjblQbGN {
  final List<tZ1yKQlMDt9> list;

  tpEkpjblQbGN({required this.list});

  factory tpEkpjblQbGN.fromJson(Map<String, dynamic> pIEGHGb33so3) {
    final lTSjPob4Gxhi = (pIEGHGb33so3[_obfStr(<int>[
              237,
              216,
              216,
              196,
              86,
              29,
              48,
              4,
              236,
              103,
              192,
              232
            ], <int>[
              126,
              0,
              74,
              63
            ], <int>[
              158,
              48,
              5,
              232,
              69,
              96,
              181,
              125,
              85,
              164,
              19,
              54,
              81,
              115,
              17,
              228
            ])] as List<dynamic>? ??
            [])
        .map((ph7DgSbya9Wo) =>
            tZ1yKQlMDt9.fromJson(ph7DgSbya9Wo as Map<String, dynamic>))
        .toList();
    return tpEkpjblQbGN(list: lTSjPob4Gxhi);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((pq4jvdbD28cL) => pq4jvdbD28cL.toJson()).toList()};
}

class tZ1yKQlMDt9 {
  final num age;
  final tuQ5RzcWpPP? backgroundWall;
  final String birth;
  final bool? call;
  final tswXQacWNJ8W? charmLevel;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final num gender;
  final num goodId;
  final tpjUv2cd6Fq? headFrame;
  final bool isOfficial;
  final bool isSendGreet;
  final bool isSocialAnchor;
  final num level;
  final String nick;
  final num onlineTs;
  final String portrait;
  final t8vrhzRaIMh? roomCard;
  final tUFBjAmfrAQ? roomFrame;
  final t5P2gkc7qDVW? soundPattern;
  final List<teyHbbcfrGAN> titlePlaque;
  final num uid;
  final txwGKfbIOrQh? vehicle;
  final tGEQ2gcOvtTN? wealthLevel;
  final tFM17NAxU96? clientShow; // 客户端展示状态

  tZ1yKQlMDt9({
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

  factory tZ1yKQlMDt9.fromJson(Map<String, dynamic> pt6ltqbyRJTD) =>
      tZ1yKQlMDt9(
        age: pt6ltqbyRJTD[_obfStr(<int>[
              107,
              74,
              230,
              35,
              63,
              187,
              18,
              148,
              132,
              13,
              89,
              185
            ], <int>[
              61,
              85,
              204
            ], <int>[
              191,
              167,
              42,
              71,
              177,
              14,
              166,
              90,
              65,
              111,
              86,
              90,
              48,
              89,
              54,
              190
            ])] as num? ??
            0,
        backgroundWall: pt6ltqbyRJTD[_obfStr(<int>[
                  172,
                  53,
                  176,
                  192,
                  31,
                  234,
                  175,
                  223,
                  63,
                  207,
                  179,
                  44
                ], <int>[
                  106,
                  217,
                  70,
                  39,
                  194,
                  13,
                  195,
                  75,
                  200,
                  174,
                  107,
                  193,
                  128,
                  84,
                  202
                ], <int>[
                  97,
                  58,
                  135,
                  90,
                  166,
                  184,
                  60,
                  122,
                  213,
                  131,
                  224,
                  110,
                  87,
                  140,
                  2,
                  136
                ])] ==
                null
            ? null
            : tuQ5RzcWpPP.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                29,
                2,
                109,
                218,
                217,
                51,
                235,
                116,
                250,
                220,
                122,
                99
              ], <int>[
                106,
                27,
                29,
                185,
                172,
                156,
                109,
                132,
                72,
                201,
                123,
                18,
                32,
                58,
                235
              ], <int>[
                135,
                213,
                17,
                153,
                189,
                58,
                24,
                61,
                49,
                14,
                99,
                222,
                21,
                42,
                104,
                49
              ])] as Map<String, dynamic>),
        birth: (pt6ltqbyRJTD[_obfStr(<int>[
              171,
              57,
              201,
              154,
              22,
              106,
              209,
              104,
              92,
              167,
              46,
              122
            ], <int>[
              34,
              75,
              77,
              199,
              70
            ], <int>[
              189,
              25,
              170,
              113,
              171,
              232,
              128,
              64,
              23,
              60,
              73,
              215,
              112,
              126,
              38,
              221
            ])] ??
            '') as String,
        call: pt6ltqbyRJTD[_obfStr(<int>[
          251,
          250,
          223,
          30,
          149,
          196,
          208,
          235,
          153,
          10,
          44,
          32
        ], <int>[
          213,
          80,
          196,
          215
        ], <int>[
          117,
          136,
          16,
          54,
          61,
          178,
          175,
          211,
          189,
          138,
          189,
          91,
          142,
          78,
          129,
          75
        ])] as bool?,
        charmLevel: pt6ltqbyRJTD[_obfStr(<int>[
                  144,
                  203,
                  119,
                  77,
                  8,
                  49,
                  92,
                  9,
                  208,
                  44,
                  172,
                  223
                ], <int>[
                  41,
                  164,
                  93,
                  34,
                  78,
                  22,
                  199,
                  83,
                  19,
                  110,
                  176
                ], <int>[
                  62,
                  125,
                  49,
                  248,
                  16,
                  86,
                  40,
                  202,
                  112,
                  182,
                  38,
                  132,
                  59,
                  169,
                  63,
                  179
                ])] ==
                null
            ? null
            : tswXQacWNJ8W.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                176,
                123,
                30,
                248,
                221,
                198,
                183,
                66,
                239,
                127,
                176,
                254
              ], <int>[
                83,
                225,
                196,
                66,
                106,
                21,
                142,
                117,
                87,
                81,
                108
              ], <int>[
                147,
                21,
                106,
                6,
                33,
                194,
                205,
                201,
                174,
                229,
                101,
                223,
                79,
                130,
                188,
                217
              ])] as Map<String, dynamic>),
        countryCode: (pt6ltqbyRJTD[_obfStr(<int>[
              176,
              249,
              250,
              151,
              224,
              247,
              166,
              108,
              87,
              251,
              182,
              225
            ], <int>[
              205,
              129,
              27,
              245,
              8,
              53,
              211,
              155,
              2,
              45,
              81,
              189
            ], <int>[
              49,
              244,
              41,
              23,
              106,
              111,
              17,
              191,
              224,
              130,
              88,
              115,
              111,
              148,
              236,
              64
            ])] ??
            '') as String,
        countryFlag: (pt6ltqbyRJTD[_obfStr(<int>[
              41,
              84,
              204,
              16,
              131,
              63,
              59,
              145,
              72,
              122,
              251,
              0
            ], <int>[
              37,
              10,
              201,
              172,
              67,
              38,
              103,
              60,
              7,
              25,
              136,
              130
            ], <int>[
              198,
              34,
              41,
              252,
              216,
              102,
              234,
              231,
              65,
              184,
              42,
              7,
              248,
              245,
              60,
              8
            ])] ??
            '') as String,
        countryName: (pt6ltqbyRJTD[_obfStr(<int>[
              103,
              8,
              164,
              207,
              201,
              170,
              155,
              78,
              80,
              91,
              6,
              60
            ], <int>[
              172,
              97,
              125,
              131,
              217,
              220,
              79,
              226,
              176,
              71,
              229,
              195
            ], <int>[
              139,
              133,
              223,
              96,
              135,
              89,
              95,
              130,
              94,
              56,
              5,
              11,
              88,
              192,
              50,
              54
            ])] ??
            '') as String,
        cv: (pt6ltqbyRJTD[_obfStr(<int>[
              127,
              27,
              84,
              193,
              213,
              154,
              60,
              218,
              74,
              170,
              205,
              164
            ], <int>[
              117,
              213
            ], <int>[
              97,
              209,
              86,
              254,
              230,
              131,
              220,
              114,
              184,
              59,
              7,
              242,
              185,
              95,
              84,
              29
            ])] ??
            '') as String,
        description: (pt6ltqbyRJTD[_obfStr(<int>[
              169,
              37,
              118,
              202,
              105,
              10,
              182,
              18,
              255,
              2,
              164,
              66
            ], <int>[
              112,
              30,
              64,
              207,
              68,
              224,
              52,
              202,
              109,
              214,
              67
            ], <int>[
              67,
              1,
              251,
              115,
              186,
              69,
              205,
              141,
              238,
              144,
              237,
              126,
              96,
              17,
              110,
              6
            ])] ??
            '') as String,
        gender: pt6ltqbyRJTD[_obfStr(<int>[
              117,
              9,
              232,
              6,
              78,
              220,
              2,
              38,
              1,
              22,
              50,
              179
            ], <int>[
              96,
              141,
              70,
              54,
              143,
              203
            ], <int>[
              69,
              52,
              98,
              212,
              244,
              239,
              146,
              213,
              235,
              19,
              90,
              105,
              210,
              7,
              213,
              46
            ])] as num? ??
            0,
        goodId: pt6ltqbyRJTD[_obfStr(<int>[
              242,
              138,
              164,
              89,
              215,
              241,
              69,
              218,
              136,
              20,
              198,
              44
            ], <int>[
              29,
              84,
              74,
              191,
              218,
              52,
              151
            ], <int>[
              56,
              72,
              216,
              160,
              188,
              185,
              120,
              84,
              77,
              188,
              77,
              249,
              158,
              208,
              161,
              18
            ])] as num? ??
            0,
        headFrame: pt6ltqbyRJTD[_obfStr(<int>[
                  5,
                  112,
                  79,
                  215,
                  146,
                  45,
                  241,
                  124,
                  194,
                  104,
                  176,
                  116
                ], <int>[
                  206,
                  148,
                  149,
                  207,
                  244,
                  156,
                  174,
                  244,
                  201,
                  52
                ], <int>[
                  211,
                  178,
                  148,
                  136,
                  15,
                  210,
                  194,
                  50,
                  229,
                  121,
                  18,
                  59,
                  49,
                  138,
                  15,
                  182
                ])] ==
                null
            ? null
            : tpjUv2cd6Fq.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                150,
                189,
                122,
                43,
                20,
                226,
                240,
                55,
                24,
                218,
                119,
                104
              ], <int>[
                160,
                172,
                121,
                134,
                67,
                105,
                121,
                187,
                135,
                42
              ], <int>[
                101,
                169,
                198,
                142,
                45,
                119,
                227,
                31,
                139,
                221,
                9,
                233,
                40,
                76,
                102,
                75
              ])] as Map<String, dynamic>),
        isOfficial: (pt6ltqbyRJTD[_obfStr(<int>[
              119,
              251,
              77,
              21,
              64,
              4,
              154,
              5,
              194,
              166,
              161,
              193
            ], <int>[
              202,
              196,
              2,
              176,
              189,
              160,
              115,
              174,
              187,
              59,
              128
            ], <int>[
              156,
              112,
              11,
              23,
              214,
              247,
              57,
              190,
              184,
              72,
              114,
              166,
              209,
              1,
              17,
              248
            ])] ??
            false) as bool,
        isSendGreet: (pt6ltqbyRJTD[_obfStr(<int>[
              165,
              151,
              54,
              204,
              12,
              213,
              157,
              150,
              23,
              43,
              127,
              135
            ], <int>[
              251,
              224,
              92,
              217,
              78,
              34,
              19,
              185,
              229,
              92,
              144,
              95,
              90
            ], <int>[
              1,
              240,
              50,
              195,
              234,
              189,
              12,
              27,
              70,
              169,
              207,
              54,
              21,
              171,
              160,
              23
            ])] ??
            false) as bool,
        isSocialAnchor: (pt6ltqbyRJTD[_obfStr(<int>[
              209,
              116,
              196,
              194,
              143,
              109,
              93,
              141,
              213,
              102,
              141,
              83
            ], <int>[
              154,
              38,
              98,
              215,
              145,
              50,
              51,
              100,
              143,
              97,
              117,
              77,
              181,
              174,
              61,
              5
            ], <int>[
              192,
              248,
              167,
              1,
              105,
              201,
              229,
              11,
              191,
              240,
              255,
              27,
              42,
              68,
              13,
              154
            ])] ??
            false) as bool,
        level: pt6ltqbyRJTD[_obfStr(<int>[
              7,
              92,
              51,
              64,
              48,
              27,
              85,
              200,
              211,
              31,
              60,
              12
            ], <int>[
              44,
              180,
              158,
              92,
              243
            ], <int>[
              109,
              142,
              55,
              189,
              34,
              29,
              117,
              151,
              229,
              160,
              151,
              26,
              106,
              123,
              38,
              124
            ])] as num? ??
            0,
        nick: (pt6ltqbyRJTD[_obfStr(<int>[
              172,
              64,
              20,
              97,
              184,
              83,
              92,
              182,
              31,
              18,
              160,
              143
            ], <int>[
              96,
              234,
              88,
              93
            ], <int>[
              237,
              157,
              250,
              132,
              102,
              152,
              116,
              116,
              44,
              36,
              51,
              111,
              232,
              151,
              252,
              120
            ])] ??
            '') as String,
        onlineTs: pt6ltqbyRJTD[_obfStr(<int>[
              121,
              216,
              164,
              136,
              192,
              96,
              100,
              48,
              118,
              100,
              22,
              92
            ], <int>[
              87,
              67,
              93,
              4,
              98,
              55,
              39,
              210,
              1
            ], <int>[
              113,
              30,
              232,
              141,
              1,
              20,
              225,
              207,
              189,
              137,
              90,
              234,
              152,
              196,
              22,
              23
            ])] as num? ??
            0,
        portrait: (pt6ltqbyRJTD[_obfStr(<int>[
              22,
              225,
              216,
              41,
              17,
              85,
              198,
              9,
              185,
              107,
              124,
              53
            ], <int>[
              106,
              182,
              233,
              42,
              154,
              0,
              82,
              130
            ], <int>[
              52,
              70,
              136,
              208,
              166,
              123,
              218,
              132,
              66,
              66,
              162,
              225,
              77,
              104,
              198,
              9
            ])] ??
            '') as String,
        roomCard: pt6ltqbyRJTD[_obfStr(<int>[
                  13,
                  100,
                  243,
                  219,
                  131,
                  176,
                  35,
                  20,
                  222,
                  11,
                  203,
                  245
                ], <int>[
                  181,
                  199,
                  252,
                  120,
                  150,
                  58,
                  156,
                  53,
                  17
                ], <int>[
                  23,
                  8,
                  116,
                  24,
                  1,
                  119,
                  249,
                  217,
                  69,
                  167,
                  150,
                  42,
                  196,
                  54,
                  67,
                  214
                ])] ==
                null
            ? null
            : t8vrhzRaIMh.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                89,
                83,
                231,
                187,
                165,
                83,
                34,
                125,
                176,
                190,
                150,
                66
              ], <int>[
                50,
                35,
                34,
                72,
                67,
                131,
                31,
                87,
                218
              ], <int>[
                191,
                42,
                105,
                204,
                126,
                24,
                79,
                70,
                132,
                242,
                161,
                174,
                204,
                88,
                189,
                93
              ])] as Map<String, dynamic>),
        roomFrame: pt6ltqbyRJTD[_obfStr(<int>[
                  35,
                  67,
                  200,
                  194,
                  113,
                  150,
                  40,
                  74,
                  91,
                  148,
                  174,
                  173
                ], <int>[
                  212,
                  174,
                  155,
                  94,
                  213,
                  117,
                  224,
                  161,
                  135,
                  86
                ], <int>[
                  40,
                  205,
                  188,
                  176,
                  69,
                  113,
                  54,
                  31,
                  154,
                  72,
                  122,
                  220,
                  74,
                  65,
                  59,
                  224
                ])] ==
                null
            ? null
            : tUFBjAmfrAQ.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                247,
                152,
                180,
                137,
                95,
                60,
                41,
                26,
                56,
                167,
                219,
                171
              ], <int>[
                132,
                198,
                233,
                205,
                111,
                16,
                180,
                123,
                114,
                224
              ], <int>[
                82,
                52,
                52,
                227,
                228,
                3,
                102,
                51,
                37,
                71,
                12,
                107,
                11,
                138,
                114,
                62
              ])] as Map<String, dynamic>),
        soundPattern: pt6ltqbyRJTD[_obfStr(<int>[
                  166,
                  185,
                  42,
                  3,
                  204,
                  167,
                  240,
                  153,
                  54,
                  206,
                  60,
                  224
                ], <int>[
                  173,
                  115,
                  152,
                  251,
                  63,
                  14,
                  100,
                  163,
                  238,
                  59,
                  179,
                  151,
                  82
                ], <int>[
                  90,
                  165,
                  185,
                  4,
                  209,
                  52,
                  150,
                  166,
                  186,
                  32,
                  212,
                  210,
                  140,
                  145,
                  184,
                  207
                ])] ==
                null
            ? null
            : t5P2gkc7qDVW.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                76,
                155,
                158,
                64,
                134,
                54,
                7,
                95,
                217,
                60,
                119,
                181
              ], <int>[
                79,
                255,
                0,
                128,
                23,
                178,
                60,
                225,
                39,
                29,
                68,
                190,
                143
              ], <int>[
                178,
                63,
                18,
                230,
                79,
                197,
                175,
                171,
                225,
                30,
                90,
                212,
                185,
                136,
                159,
                171
              ])] as Map<String, dynamic>),
        titlePlaque: (pt6ltqbyRJTD[_obfStr(<int>[
                  252,
                  132,
                  44,
                  45,
                  143,
                  234,
                  110,
                  228,
                  200,
                  147,
                  100,
                  33
                ], <int>[
                  21,
                  95,
                  172,
                  129,
                  64,
                  123,
                  43,
                  63,
                  192,
                  126,
                  88,
                  232
                ], <int>[
                  217,
                  170,
                  176,
                  231,
                  118,
                  94,
                  9,
                  4,
                  176,
                  20,
                  231,
                  243,
                  104,
                  47,
                  42,
                  128
                ])] as List<dynamic>? ??
                [])
            .map((pXGfXy7rsQbb) =>
                teyHbbcfrGAN.fromJson(pXGfXy7rsQbb as Map<String, dynamic>))
            .toList(),
        uid: pt6ltqbyRJTD[_obfStr(<int>[
              169,
              16,
              147,
              0,
              94,
              7,
              67,
              116,
              196,
              13,
              76,
              20
            ], <int>[
              253,
              12,
              99
            ], <int>[
              235,
              209,
              194,
              60,
              29,
              61,
              148,
              32,
              50,
              200,
              7,
              52,
              151,
              9,
              142,
              53
            ])] as num? ??
            0,
        vehicle: pt6ltqbyRJTD[_obfStr(<int>[
                  101,
                  176,
                  192,
                  160,
                  116,
                  188,
                  106,
                  155,
                  148,
                  51,
                  120,
                  166
                ], <int>[
                  120,
                  149,
                  145,
                  198,
                  141,
                  126,
                  230
                ], <int>[
                  7,
                  164,
                  109,
                  95,
                  49,
                  132,
                  100,
                  139,
                  220,
                  160,
                  196,
                  21,
                  219,
                  21,
                  95,
                  138
                ])] ==
                null
            ? null
            : txwGKfbIOrQh.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                58,
                14,
                60,
                155,
                226,
                76,
                236,
                25,
                103,
                97,
                234,
                190
              ], <int>[
                128,
                201,
                63,
                237,
                220,
                142,
                88
              ], <int>[
                15,
                137,
                174,
                95,
                10,
                90,
                14,
                145,
                38,
                179,
                136,
                170,
                158,
                108,
                230,
                215
              ])] as Map<String, dynamic>),
        wealthLevel: pt6ltqbyRJTD[_obfStr(<int>[
                  3,
                  114,
                  101,
                  31,
                  250,
                  214,
                  62,
                  121,
                  165,
                  33,
                  64,
                  8
                ], <int>[
                  37,
                  101,
                  245,
                  13,
                  14,
                  106,
                  211,
                  150,
                  116,
                  76,
                  25,
                  19
                ], <int>[
                  43,
                  211,
                  198,
                  213,
                  141,
                  65,
                  169,
                  188,
                  55,
                  64,
                  57,
                  166,
                  136,
                  81,
                  117,
                  220
                ])] ==
                null
            ? null
            : tGEQ2gcOvtTN.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                89,
                253,
                149,
                17,
                33,
                72,
                163,
                37,
                4,
                198,
                46,
                10
              ], <int>[
                41,
                210,
                97,
                220,
                59,
                35,
                74,
                208,
                31,
                40,
                98,
                185
              ], <int>[
                211,
                250,
                36,
                203,
                102,
                169,
                113,
                54,
                182,
                80,
                247,
                128,
                129,
                222,
                227,
                184
              ])] as Map<String, dynamic>),
        clientShow: pt6ltqbyRJTD[_obfStr(<int>[
                  96,
                  195,
                  116,
                  244,
                  236,
                  31,
                  29,
                  249,
                  196,
                  25,
                  203,
                  160
                ], <int>[
                  70,
                  176,
                  235,
                  246,
                  75,
                  161,
                  68,
                  15,
                  191,
                  36,
                  162
                ], <int>[
                  130,
                  85,
                  226,
                  203,
                  155,
                  171,
                  9,
                  231,
                  129,
                  98,
                  136,
                  187,
                  241,
                  137,
                  199,
                  108
                ])] ==
                null
            ? null
            : tFM17NAxU96.fromJson(pt6ltqbyRJTD[_obfStr(<int>[
                134,
                14,
                121,
                12,
                43,
                186,
                201,
                71,
                207,
                182,
                179,
                200
              ], <int>[
                43,
                121,
                4,
                147,
                152,
                171,
                175,
                96,
                6,
                4,
                34
              ], <int>[
                204,
                116,
                49,
                194,
                213,
                101,
                186,
                216,
                111,
                5,
                65,
                68,
                173,
                109,
                18,
                147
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
            titlePlaque.map((pRBW2XbovC0i) => pRBW2XbovC0i.toJson()).toList(),
        'uid': uid,
        'vehicle': vehicle?.toJson(),
        'wealth_level': wealthLevel?.toJson(),
        'client_show': clientShow?.toJson(),
      };
}

// StatusClientShow 已抽离至 status_models.dart

class tuQ5RzcWpPP {
  final num effectType;
  final String name;
  final String previewUrl;
  final ti9fxRHbaB8? resExtObj;
  final num resId;
  final num resImgType;
  final tnAZDnbLtgyN? resName;
  final String url;

  tuQ5RzcWpPP({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tuQ5RzcWpPP.fromJson(Map<String, dynamic> pAazClcnsyPF) =>
      tuQ5RzcWpPP(
        effectType: pAazClcnsyPF[_obfStr(<int>[
              154,
              184,
              70,
              255,
              166,
              124,
              59,
              20,
              212,
              3,
              44,
              84
            ], <int>[
              255,
              203,
              149,
              127,
              187,
              186,
              184,
              235,
              106,
              84,
              146
            ], <int>[
              18,
              177,
              242,
              150,
              141,
              45,
              62,
              251,
              191,
              129,
              236,
              200,
              7,
              83,
              39,
              48
            ])] as num? ??
            0,
        name: (pAazClcnsyPF[_obfStr(<int>[
              23,
              36,
              97,
              215,
              84,
              114,
              33,
              125,
              165,
              211,
              207,
              237
            ], <int>[
              23,
              186,
              160,
              245
            ], <int>[
              147,
              14,
              188,
              90,
              210,
              241,
              91,
              243,
              68,
              249,
              65,
              236,
              98,
              235,
              226,
              148
            ])] ??
            '') as String,
        previewUrl: (pAazClcnsyPF[_obfStr(<int>[
              155,
              180,
              239,
              254,
              96,
              211,
              59,
              16,
              241,
              228,
              109,
              33
            ], <int>[
              38,
              93,
              216,
              169,
              196,
              239,
              198,
              202,
              224,
              42,
              91
            ], <int>[
              156,
              239,
              56,
              59,
              207,
              29,
              223,
              98,
              126,
              236,
              115,
              138,
              67,
              91,
              6,
              185
            ])] ??
            '') as String,
        resExtObj: pAazClcnsyPF[_obfStr(<int>[
                  222,
                  151,
                  102,
                  190,
                  124,
                  237,
                  104,
                  106,
                  162,
                  22,
                  35,
                  57
                ], <int>[
                  249,
                  51,
                  81,
                  240,
                  196,
                  130,
                  140,
                  252,
                  52,
                  73,
                  27
                ], <int>[
                  162,
                  103,
                  205,
                  211,
                  183,
                  28,
                  78,
                  129,
                  213,
                  209,
                  59,
                  65,
                  16,
                  87,
                  130,
                  95
                ])] ==
                null
            ? null
            : ti9fxRHbaB8.fromJson(pAazClcnsyPF[_obfStr(<int>[
                240,
                157,
                47,
                162,
                197,
                131,
                142,
                211,
                243,
                128,
                14,
                61
              ], <int>[
                222,
                238,
                230,
                38,
                239,
                102,
                98,
                232,
                90,
                250,
                65
              ], <int>[
                152,
                232,
                99,
                17,
                103,
                239,
                12,
                83,
                26,
                200,
                74,
                107,
                222,
                32,
                211,
                159
              ])] as Map<String, dynamic>),
        resId: pAazClcnsyPF[_obfStr(<int>[
              240,
              141,
              15,
              253,
              36,
              213,
              172,
              143,
              148,
              2,
              133,
              89
            ], <int>[
              231,
              200,
              194,
              200,
              143,
              191
            ], <int>[
              208,
              162,
              132,
              148,
              147,
              82,
              94,
              118,
              209,
              100,
              249,
              123,
              121,
              17,
              77,
              211
            ])] as num? ??
            0,
        resImgType: pAazClcnsyPF[_obfStr(<int>[
              210,
              7,
              231,
              62,
              173,
              58,
              13,
              238,
              32,
              148,
              128,
              200
            ], <int>[
              210,
              83,
              206,
              123,
              177,
              145,
              117,
              109,
              152,
              223,
              125,
              120
            ], <int>[
              55,
              138,
              152,
              203,
              121,
              248,
              241,
              156,
              2,
              29,
              158,
              123,
              189,
              249,
              54,
              103
            ])] as num? ??
            0,
        resName: pAazClcnsyPF[_obfStr(<int>[
                  113,
                  211,
                  66,
                  212,
                  129,
                  195,
                  237,
                  236,
                  24,
                  157,
                  41,
                  243
                ], <int>[
                  120,
                  58,
                  185,
                  32,
                  244,
                  6,
                  116,
                  87
                ], <int>[
                  182,
                  65,
                  219,
                  215,
                  234,
                  145,
                  203,
                  254,
                  117,
                  147,
                  92,
                  95,
                  85,
                  189,
                  100,
                  178
                ])] ==
                null
            ? null
            : tnAZDnbLtgyN.fromJson(pAazClcnsyPF[_obfStr(<int>[
                207,
                185,
                199,
                131,
                52,
                230,
                103,
                118,
                50,
                166,
                249,
                60
              ], <int>[
                47,
                91,
                176,
                210,
                127,
                24,
                235,
                244
              ], <int>[
                135,
                70,
                50,
                171,
                157,
                53,
                4,
                238,
                72,
                253,
                78,
                63,
                34,
                204,
                90,
                235
              ])] as Map<String, dynamic>),
        url: (pAazClcnsyPF[_obfStr(<int>[
              135,
              125,
              140,
              179,
              249,
              149,
              226,
              58,
              61,
              223,
              118,
              47
            ], <int>[
              139,
              211,
              108
            ], <int>[
              242,
              123,
              178,
              209,
              112,
              147,
              61,
              135,
              144,
              42,
              116,
              213,
              211,
              127,
              7,
              42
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

class ti9fxRHbaB8 {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  ti9fxRHbaB8({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory ti9fxRHbaB8.fromJson(Map<String, dynamic> pnh9g9LPann) => ti9fxRHbaB8(
        floatingScreenBottomPic: (pnh9g9LPann[_obfStr(<int>[
              204,
              102,
              253,
              214,
              87,
              110,
              208,
              224,
              180,
              44,
              16,
              116
            ], <int>[
              34,
              223,
              203,
              44,
              1,
              89,
              206,
              88,
              180,
              243,
              81,
              181,
              106,
              143,
              66,
              111,
              202,
              142,
              186,
              237,
              184,
              246,
              118,
              202,
              26,
              124
            ], <int>[
              255,
              212,
              180,
              221,
              25,
              40,
              152,
              228,
              139,
              12,
              149,
              161,
              249,
              233,
              188,
              183
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pnh9g9LPann[_obfStr(<int>[
              40,
              50,
              4,
              98,
              181,
              243,
              218,
              192,
              255,
              135,
              65,
              161
            ], <int>[
              184,
              189,
              179,
              82,
              162,
              137,
              160,
              148,
              119,
              64,
              183,
              21,
              37,
              197,
              236,
              7,
              64,
              53,
              68,
              131,
              187,
              59,
              115,
              138,
              85,
              21,
              110,
              187,
              25,
              79,
              143
            ], <int>[
              226,
              105,
              93,
              192,
              7,
              31,
              214,
              160,
              38,
              68,
              104,
              180,
              131,
              252,
              148,
              164
            ])] ??
            '') as String,
        floatingScreenNickColor: (pnh9g9LPann[_obfStr(<int>[
              127,
              141,
              77,
              79,
              34,
              86,
              40,
              41,
              156,
              89,
              119,
              23
            ], <int>[
              50,
              175,
              18,
              160,
              160,
              140,
              39,
              64,
              239,
              94,
              181,
              227,
              178,
              182,
              133,
              124,
              40,
              108,
              85,
              94,
              121,
              144,
              135,
              15,
              90,
              180
            ], <int>[
              150,
              92,
              122,
              250,
              102,
              185,
              239,
              53,
              36,
              97,
              17,
              40,
              139,
              233,
              77,
              193
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tnAZDnbLtgyN {
  final String ar;
  final String en;
  final String zh;

  tnAZDnbLtgyN({required this.ar, required this.en, required this.zh});

  factory tnAZDnbLtgyN.fromJson(Map<String, dynamic> pabJHnopq3L) =>
      tnAZDnbLtgyN(
        ar: (pabJHnopq3L[_obfStr(<int>[
              137,
              227,
              82,
              24,
              18,
              204,
              173,
              66,
              180,
              249,
              163,
              116
            ], <int>[
              144,
              79
            ], <int>[
              67,
              164,
              247,
              180,
              173,
              82,
              126,
              147,
              130,
              173,
              201,
              12,
              176,
              3,
              72,
              47
            ])] ??
            '') as String,
        en: (pabJHnopq3L[_obfStr(<int>[
              205,
              85,
              51,
              3,
              238,
              202,
              86,
              162,
              22,
              80,
              236,
              60
            ], <int>[
              250,
              183
            ], <int>[
              192,
              115,
              166,
              148,
              46,
              184,
              232,
              125,
              252,
              63,
              65,
              44,
              210,
              18,
              51,
              167
            ])] ??
            '') as String,
        zh: (pabJHnopq3L[_obfStr(<int>[
              21,
              20,
              49,
              71,
              117,
              251,
              30,
              118,
              92,
              166,
              214,
              132
            ], <int>[
              68,
              38
            ], <int>[
              248,
              42,
              7,
              66,
              185,
              3,
              76,
              169,
              233,
              0,
              233,
              236,
              187,
              56,
              149,
              121
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tswXQacWNJ8W {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  tswXQacWNJ8W({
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

  factory tswXQacWNJ8W.fromJson(Map<String, dynamic> p2OQxrbbQFwy) =>
      tswXQacWNJ8W(
        currentLevelMax: p2OQxrbbQFwy[_obfStr(<int>[
              132,
              186,
              82,
              250,
              37,
              251,
              143,
              21,
              126,
              250,
              130,
              145
            ], <int>[
              114,
              57,
              48,
              105,
              9,
              200,
              161,
              70,
              207,
              227,
              71,
              156,
              185,
              150,
              93,
              158,
              14
            ], <int>[
              26,
              176,
              248,
              98,
              42,
              184,
              206,
              89,
              184,
              199,
              175,
              114,
              51,
              236,
              246,
              255
            ])] as num? ??
            0,
        currentLevelMin: p2OQxrbbQFwy[_obfStr(<int>[
              188,
              230,
              52,
              143,
              78,
              86,
              16,
              203,
              10,
              188,
              134,
              113
            ], <int>[
              37,
              27,
              88,
              139,
              114,
              24,
              176,
              254,
              135,
              249,
              240,
              202,
              242,
              178,
              18,
              207,
              168
            ], <int>[
              182,
              31,
              246,
              240,
              170,
              28,
              190,
              212,
              51,
              191,
              19,
              124,
              132,
              173,
              179,
              102
            ])] as num? ??
            0,
        currentValue: p2OQxrbbQFwy[_obfStr(<int>[
              118,
              134,
              68,
              175,
              51,
              65,
              255,
              150,
              214,
              156,
              20,
              204
            ], <int>[
              89,
              102,
              149,
              205,
              61,
              168,
              50,
              200,
              51,
              209,
              222,
              181,
              18
            ], <int>[
              3,
              198,
              13,
              166,
              251,
              63,
              23,
              158,
              66,
              251,
              76,
              13,
              68,
              4,
              93,
              249
            ])] as num? ??
            0,
        distanceNext: p2OQxrbbQFwy[_obfStr(<int>[
              25,
              45,
              182,
              22,
              128,
              33,
              59,
              193,
              50,
              153,
              242,
              49
            ], <int>[
              164,
              152,
              181,
              188,
              238,
              47,
              199,
              30,
              110,
              176,
              103,
              211,
              140
            ], <int>[
              39,
              162,
              14,
              0,
              135,
              214,
              151,
              170,
              21,
              235,
              177,
              222,
              192,
              4,
              182,
              42
            ])] as num? ??
            0,
        level: p2OQxrbbQFwy[_obfStr(<int>[
              127,
              231,
              249,
              159,
              121,
              89,
              11,
              188,
              105,
              196,
              203,
              2
            ], <int>[
              157,
              231,
              178,
              86,
              122
            ], <int>[
              250,
              135,
              245,
              136,
              41,
              152,
              246,
              31,
              194,
              173,
              205,
              252,
              52,
              134,
              74,
              75
            ])] as num? ??
            0,
        levelBackground: (p2OQxrbbQFwy[_obfStr(<int>[
              23,
              28,
              61,
              37,
              240,
              91,
              59,
              30,
              169,
              225,
              139,
              89
            ], <int>[
              84,
              201,
              22,
              52,
              17,
              151,
              130,
              8,
              75,
              64,
              144,
              12,
              73,
              4,
              43,
              55
            ], <int>[
              194,
              14,
              12,
              87,
              164,
              76,
              245,
              254,
              206,
              152,
              7,
              253,
              54,
              229,
              85,
              132
            ])] ??
            '') as String,
        levelIcon: (p2OQxrbbQFwy[_obfStr(<int>[
              248,
              39,
              203,
              78,
              210,
              238,
              82,
              253,
              95,
              225,
              58,
              202
            ], <int>[
              103,
              84,
              255,
              250,
              170,
              126,
              76,
              141,
              233,
              237
            ], <int>[
              255,
              209,
              183,
              38,
              64,
              54,
              27,
              180,
              127,
              21,
              2,
              187,
              205,
              109,
              39,
              178
            ])] ??
            '') as String,
        levelLabel: (p2OQxrbbQFwy[_obfStr(<int>[
              30,
              233,
              157,
              121,
              200,
              8,
              222,
              222,
              196,
              128,
              216,
              72
            ], <int>[
              5,
              104,
              127,
              238,
              172,
              23,
              182,
              4,
              169,
              154,
              40
            ], <int>[
              141,
              134,
              4,
              96,
              36,
              57,
              51,
              195,
              219,
              200,
              154,
              189,
              238,
              133,
              132,
              31
            ])] ??
            '') as String,
        uid: p2OQxrbbQFwy[_obfStr(<int>[
              255,
              168,
              93,
              60,
              192,
              190,
              11,
              163,
              45,
              0,
              66,
              221
            ], <int>[
              107,
              158,
              62
            ], <int>[
              94,
              1,
              104,
              215,
              40,
              174,
              165,
              166,
              175,
              46,
              77,
              243,
              217,
              171,
              180,
              113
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

class tpjUv2cd6Fq {
  final num effectType;
  final String name;
  final String previewUrl;
  final txHm97bzDdST? resExtObj;
  final num resId;
  final num resImgType;
  final tAXa1XXc3oJ? resName;
  final String url;

  tpjUv2cd6Fq({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tpjUv2cd6Fq.fromJson(Map<String, dynamic> pHxXQrbYHhHX) =>
      tpjUv2cd6Fq(
        effectType: pHxXQrbYHhHX[_obfStr(<int>[
              243,
              5,
              203,
              45,
              208,
              52,
              182,
              106,
              194,
              117,
              56,
              0
            ], <int>[
              54,
              50,
              157,
              158,
              99,
              193,
              139,
              91,
              169,
              108,
              134
            ], <int>[
              233,
              132,
              235,
              203,
              88,
              216,
              99,
              91,
              30,
              82,
              184,
              174,
              115,
              44,
              21,
              62
            ])] as num? ??
            0,
        name: (pHxXQrbYHhHX[_obfStr(<int>[
              82,
              22,
              2,
              49,
              122,
              94,
              102,
              37,
              62,
              42,
              67,
              145
            ], <int>[
              13,
              239,
              73,
              52
            ], <int>[
              211,
              179,
              197,
              157,
              126,
              7,
              48,
              112,
              172,
              166,
              161,
              23,
              70,
              118,
              1,
              81
            ])] ??
            '') as String,
        previewUrl: (pHxXQrbYHhHX[_obfStr(<int>[
              252,
              146,
              215,
              234,
              50,
              13,
              115,
              135,
              170,
              167,
              215,
              50
            ], <int>[
              32,
              6,
              30,
              241,
              201,
              20,
              128,
              191,
              206,
              1,
              230
            ], <int>[
              217,
              96,
              53,
              144,
              25,
              232,
              191,
              202,
              76,
              223,
              196,
              88,
              111,
              3,
              55,
              132
            ])] ??
            '') as String,
        resExtObj: pHxXQrbYHhHX[_obfStr(<int>[
                  43,
                  15,
                  180,
                  239,
                  36,
                  239,
                  220,
                  251,
                  126,
                  164,
                  233,
                  70
                ], <int>[
                  253,
                  151,
                  101,
                  44,
                  137,
                  31,
                  225,
                  61,
                  146,
                  42,
                  124
                ], <int>[
                  181,
                  51,
                  251,
                  145,
                  0,
                  153,
                  150,
                  214,
                  52,
                  116,
                  207,
                  80,
                  189,
                  148,
                  196,
                  151
                ])] ==
                null
            ? null
            : txHm97bzDdST.fromJson(pHxXQrbYHhHX[_obfStr(<int>[
                100,
                152,
                28,
                181,
                178,
                160,
                220,
                156,
                90,
                125,
                71,
                1
              ], <int>[
                24,
                61,
                148,
                186,
                254,
                232,
                28,
                191,
                140,
                142,
                248
              ], <int>[
                92,
                190,
                216,
                203,
                156,
                75,
                24,
                81,
                187,
                135,
                118,
                127,
                91,
                170,
                53,
                236
              ])] as Map<String, dynamic>),
        resId: pHxXQrbYHhHX[_obfStr(<int>[
              246,
              196,
              34,
              63,
              186,
              40,
              218,
              212,
              147,
              196,
              57,
              4
            ], <int>[
              60,
              46,
              83,
              8,
              135,
              224
            ], <int>[
              200,
              24,
              90,
              68,
              47,
              82,
              218,
              91,
              52,
              136,
              111,
              226,
              187,
              174,
              174,
              5
            ])] as num? ??
            0,
        resImgType: pHxXQrbYHhHX[_obfStr(<int>[
              117,
              115,
              130,
              17,
              9,
              160,
              30,
              14,
              80,
              131,
              216,
              43
            ], <int>[
              209,
              26,
              184,
              167,
              247,
              25,
              231,
              255,
              150,
              246,
              222,
              197
            ], <int>[
              178,
              52,
              145,
              150,
              233,
              193,
              232,
              58,
              61,
              30,
              213,
              175,
              162,
              148,
              124,
              47
            ])] as num? ??
            0,
        resName: pHxXQrbYHhHX[_obfStr(<int>[
                  174,
                  110,
                  204,
                  181,
                  204,
                  76,
                  118,
                  127,
                  127,
                  215,
                  139,
                  7
                ], <int>[
                  191,
                  4,
                  95,
                  81,
                  206,
                  106,
                  168,
                  236
                ], <int>[
                  14,
                  90,
                  62,
                  226,
                  252,
                  63,
                  23,
                  227,
                  84,
                  35,
                  185,
                  116,
                  116,
                  70,
                  244,
                  135
                ])] ==
                null
            ? null
            : tAXa1XXc3oJ.fromJson(pHxXQrbYHhHX[_obfStr(<int>[
                68,
                208,
                43,
                247,
                109,
                66,
                156,
                102,
                38,
                37,
                93,
                60
              ], <int>[
                64,
                68,
                200,
                117,
                58,
                139,
                95,
                229
              ], <int>[
                41,
                31,
                26,
                184,
                25,
                20,
                136,
                45,
                8,
                66,
                80,
                128,
                3,
                80,
                25,
                127
              ])] as Map<String, dynamic>),
        url: (pHxXQrbYHhHX[_obfStr(<int>[
              231,
              147,
              92,
              177,
              24,
              48,
              224,
              38,
              228,
              212,
              33,
              7
            ], <int>[
              55,
              97,
              159
            ], <int>[
              89,
              248,
              192,
              75,
              250,
              148,
              124,
              194,
              100,
              147,
              29,
              98,
              127,
              159,
              219,
              9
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

class txHm97bzDdST {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  txHm97bzDdST({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory txHm97bzDdST.fromJson(Map<String, dynamic> pSjx0VHspEJ) =>
      txHm97bzDdST(
        floatingScreenBottomPic: (pSjx0VHspEJ[_obfStr(<int>[
              117,
              74,
              46,
              113,
              78,
              111,
              55,
              26,
              124,
              216,
              253,
              46
            ], <int>[
              227,
              201,
              43,
              124,
              91,
              137,
              36,
              252,
              161,
              13,
              167,
              194,
              25,
              248,
              246,
              44,
              49,
              76,
              204,
              159,
              15,
              1,
              218,
              107,
              48,
              119
            ], <int>[
              62,
              184,
              209,
              182,
              63,
              40,
              192,
              237,
              205,
              77,
              40,
              189,
              112,
              54,
              221,
              99
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pSjx0VHspEJ[_obfStr(<int>[
              96,
              249,
              88,
              163,
              15,
              134,
              121,
              3,
              187,
              185,
              110,
              4
            ], <int>[
              246,
              249,
              162,
              90,
              209,
              55,
              112,
              168,
              178,
              126,
              135,
              21,
              150,
              204,
              96,
              159,
              62,
              138,
              37,
              85,
              50,
              192,
              234,
              79,
              38,
              245,
              196,
              206,
              134,
              204,
              167
            ], <int>[
              214,
              107,
              50,
              119,
              247,
              5,
              149,
              18,
              244,
              194,
              212,
              153,
              97,
              69,
              209,
              219
            ])] ??
            '') as String,
        floatingScreenNickColor: (pSjx0VHspEJ[_obfStr(<int>[
              13,
              176,
              173,
              117,
              91,
              153,
              12,
              68,
              243,
              47,
              65,
              0
            ], <int>[
              227,
              237,
              222,
              156,
              99,
              61,
              203,
              38,
              221,
              162,
              115,
              249,
              88,
              90,
              110,
              99,
              48,
              232,
              181,
              57,
              14,
              164,
              41,
              69,
              5,
              177
            ], <int>[
              76,
              176,
              43,
              59,
              247,
              131,
              210,
              167,
              78,
              155,
              209,
              10,
              12,
              243,
              169,
              149
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tAXa1XXc3oJ {
  final String ar;
  final String en;
  final String zh;

  tAXa1XXc3oJ({required this.ar, required this.en, required this.zh});

  factory tAXa1XXc3oJ.fromJson(Map<String, dynamic> pg8sy1bJYSOe) =>
      tAXa1XXc3oJ(
        ar: (pg8sy1bJYSOe[_obfStr(<int>[
              131,
              96,
              28,
              2,
              213,
              207,
              137,
              173,
              150,
              119,
              36,
              175
            ], <int>[
              81,
              68
            ], <int>[
              106,
              72,
              23,
              17,
              251,
              83,
              22,
              144,
              116,
              6,
              175,
              60,
              180,
              157,
              147,
              229
            ])] ??
            '') as String,
        en: (pg8sy1bJYSOe[_obfStr(<int>[
              222,
              45,
              233,
              67,
              53,
              250,
              161,
              91,
              62,
              144,
              74,
              228
            ], <int>[
              55,
              111
            ], <int>[
              58,
              207,
              141,
              57,
              252,
              137,
              53,
              28,
              229,
              180,
              67,
              30,
              18,
              146,
              227,
              198
            ])] ??
            '') as String,
        zh: (pg8sy1bJYSOe[_obfStr(<int>[
              136,
              17,
              43,
              202,
              164,
              69,
              215,
              57,
              41,
              54,
              202,
              70
            ], <int>[
              196,
              222
            ], <int>[
              71,
              241,
              186,
              151,
              210,
              86,
              89,
              106,
              143,
              64,
              8,
              212,
              174,
              33,
              114,
              149
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t8vrhzRaIMh {
  final num effectType;
  final String name;
  final String previewUrl;
  final tjgGBxbU4aIn? resExtObj;
  final num resId;
  final num resImgType;
  final t6YgyhbVI9Hr? resName;
  final String url;

  t8vrhzRaIMh({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory t8vrhzRaIMh.fromJson(Map<String, dynamic> puWi9rcLb5wV) =>
      t8vrhzRaIMh(
        effectType: puWi9rcLb5wV[_obfStr(<int>[
              135,
              12,
              215,
              215,
              208,
              195,
              157,
              77,
              175,
              96,
              207,
              208
            ], <int>[
              135,
              176,
              119,
              219,
              246,
              247,
              22,
              219,
              8,
              140,
              33
            ], <int>[
              49,
              104,
              58,
              105,
              82,
              204,
              71,
              175,
              213,
              12,
              164,
              167,
              178,
              136,
              149,
              20
            ])] as num? ??
            0,
        name: (puWi9rcLb5wV[_obfStr(<int>[
              210,
              49,
              80,
              48,
              209,
              253,
              194,
              167,
              185,
              23,
              227,
              43
            ], <int>[
              165,
              253,
              77,
              77
            ], <int>[
              147,
              234,
              129,
              12,
              119,
              99,
              158,
              118,
              109,
              224,
              154,
              154,
              213,
              246,
              113,
              47
            ])] ??
            '') as String,
        previewUrl: (puWi9rcLb5wV[_obfStr(<int>[
              2,
              171,
              175,
              228,
              47,
              47,
              97,
              198,
              173,
              102,
              4,
              59
            ], <int>[
              137,
              216,
              198,
              68,
              126,
              8,
              106,
              171,
              123,
              191,
              85
            ], <int>[
              18,
              161,
              100,
              128,
              122,
              150,
              142,
              100,
              65,
              19,
              214,
              126,
              175,
              240,
              144,
              101
            ])] ??
            '') as String,
        resExtObj: puWi9rcLb5wV[_obfStr(<int>[
                  44,
                  230,
                  65,
                  132,
                  81,
                  253,
                  165,
                  138,
                  124,
                  130,
                  11,
                  195
                ], <int>[
                  118,
                  173,
                  177,
                  15,
                  169,
                  244,
                  99,
                  103,
                  167,
                  12,
                  45
                ], <int>[
                  0,
                  49,
                  11,
                  83,
                  14,
                  201,
                  137,
                  81,
                  110,
                  217,
                  5,
                  211,
                  182,
                  78,
                  199,
                  243
                ])] ==
                null
            ? null
            : tjgGBxbU4aIn.fromJson(puWi9rcLb5wV[_obfStr(<int>[
                218,
                14,
                95,
                184,
                203,
                186,
                101,
                183,
                93,
                197,
                18,
                176
              ], <int>[
                246,
                115,
                195,
                125,
                130,
                142,
                106,
                138,
                20,
                156,
                226
              ], <int>[
                92,
                49,
                99,
                248,
                249,
                243,
                19,
                87,
                252,
                38,
                66,
                74,
                166,
                173,
                90,
                156
              ])] as Map<String, dynamic>),
        resId: puWi9rcLb5wV[_obfStr(<int>[
              168,
              229,
              35,
              25,
              15,
              209,
              115,
              234,
              194,
              58,
              40,
              238
            ], <int>[
              106,
              173,
              79,
              6,
              44,
              136
            ], <int>[
              73,
              29,
              125,
              66,
              4,
              60,
              244,
              124,
              49,
              43,
              158,
              223,
              96,
              247,
              115,
              176
            ])] as num? ??
            0,
        resImgType: puWi9rcLb5wV[_obfStr(<int>[
              208,
              234,
              196,
              213,
              64,
              199,
              126,
              255,
              211,
              242,
              105,
              52
            ], <int>[
              150,
              43,
              197,
              179,
              140,
              122,
              90,
              218,
              201,
              244,
              22,
              162
            ], <int>[
              241,
              81,
              250,
              222,
              116,
              103,
              115,
              33,
              246,
              234,
              187,
              82,
              2,
              225,
              206,
              226
            ])] as num? ??
            0,
        resName: puWi9rcLb5wV[_obfStr(<int>[
                  198,
                  197,
                  217,
                  214,
                  175,
                  245,
                  219,
                  119,
                  147,
                  100,
                  89,
                  210
                ], <int>[
                  201,
                  160,
                  211,
                  148,
                  89,
                  92,
                  149,
                  60
                ], <int>[
                  95,
                  223,
                  156,
                  205,
                  170,
                  87,
                  39,
                  117,
                  17,
                  233,
                  79,
                  13,
                  186,
                  179,
                  164,
                  66
                ])] ==
                null
            ? null
            : t6YgyhbVI9Hr.fromJson(puWi9rcLb5wV[_obfStr(<int>[
                219,
                172,
                45,
                188,
                53,
                125,
                165,
                56,
                117,
                138,
                26,
                169
              ], <int>[
                18,
                195,
                211,
                156,
                98,
                63,
                52,
                91
              ], <int>[
                212,
                174,
                205,
                183,
                164,
                80,
                77,
                0,
                178,
                198,
                207,
                253,
                94,
                148,
                76,
                39
              ])] as Map<String, dynamic>),
        url: (puWi9rcLb5wV[_obfStr(<int>[
              2,
              120,
              248,
              247,
              178,
              19,
              3,
              215,
              71,
              95,
              75,
              144
            ], <int>[
              37,
              47,
              145
            ], <int>[
              50,
              144,
              76,
              9,
              79,
              27,
              176,
              124,
              255,
              65,
              200,
              74,
              175,
              107,
              219,
              73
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

class tjgGBxbU4aIn {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tjgGBxbU4aIn({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tjgGBxbU4aIn.fromJson(Map<String, dynamic> p1qEdhbiKGHk) =>
      tjgGBxbU4aIn(
        floatingScreenBottomPic: (p1qEdhbiKGHk[_obfStr(<int>[
              129,
              122,
              191,
              185,
              194,
              98,
              9,
              226,
              11,
              43,
              231,
              127
            ], <int>[
              114,
              124,
              43,
              167,
              215,
              61,
              84,
              251,
              27,
              224,
              235,
              204,
              178,
              133,
              66,
              62,
              130,
              42,
              81,
              10,
              146,
              154,
              197,
              229,
              207,
              14
            ], <int>[
              109,
              236,
              203,
              88,
              120,
              233,
              72,
              227,
              11,
              253,
              97,
              236,
              174,
              212,
              40,
              9
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p1qEdhbiKGHk[_obfStr(<int>[
              229,
              181,
              84,
              0,
              100,
              98,
              138,
              25,
              104,
              10,
              207,
              42
            ], <int>[
              92,
              89,
              201,
              105,
              49,
              70,
              139,
              67,
              199,
              181,
              98,
              40,
              175,
              95,
              166,
              180,
              134,
              127,
              100,
              43,
              76,
              7,
              175,
              11,
              173,
              51,
              83,
              149,
              10,
              100,
              124
            ], <int>[
              57,
              203,
              214,
              190,
              44,
              165,
              215,
              195,
              220,
              33,
              134,
              71,
              65,
              190,
              185,
              140
            ])] ??
            '') as String,
        floatingScreenNickColor: (p1qEdhbiKGHk[_obfStr(<int>[
              227,
              86,
              58,
              166,
              118,
              219,
              255,
              156,
              23,
              220,
              216,
              111
            ], <int>[
              10,
              234,
              202,
              93,
              66,
              155,
              221,
              187,
              253,
              80,
              117,
              48,
              194,
              40,
              213,
              30,
              11,
              87,
              97,
              233,
              243,
              28,
              163,
              120,
              124,
              180
            ], <int>[
              61,
              250,
              58,
              135,
              7,
              82,
              216,
              71,
              179,
              16,
              157,
              187,
              27,
              235,
              59,
              25
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class t6YgyhbVI9Hr {
  final String ar;
  final String en;
  final String zh;

  t6YgyhbVI9Hr({required this.ar, required this.en, required this.zh});

  factory t6YgyhbVI9Hr.fromJson(Map<String, dynamic> pgPl4ybF3hPcb) =>
      t6YgyhbVI9Hr(
        ar: (pgPl4ybF3hPcb[_obfStr(<int>[
              58,
              14,
              255,
              232,
              177,
              111,
              138,
              198,
              182,
              220,
              57,
              69
            ], <int>[
              138,
              248
            ], <int>[
              3,
              135,
              52,
              226,
              13,
              88,
              162,
              193,
              65,
              56,
              224,
              14,
              190,
              213,
              49,
              70
            ])] ??
            '') as String,
        en: (pgPl4ybF3hPcb[_obfStr(<int>[
              22,
              181,
              29,
              88,
              77,
              54,
              205,
              35,
              192,
              58,
              45,
              152
            ], <int>[
              83,
              211
            ], <int>[
              13,
              22,
              0,
              81,
              166,
              69,
              15,
              225,
              28,
              87,
              49,
              200,
              153,
              131,
              231,
              98
            ])] ??
            '') as String,
        zh: (pgPl4ybF3hPcb[_obfStr(<int>[
              4,
              144,
              133,
              57,
              67,
              128,
              87,
              88,
              88,
              116,
              107,
              214
            ], <int>[
              225,
              222
            ], <int>[
              36,
              235,
              138,
              94,
              76,
              102,
              64,
              110,
              189,
              237,
              19,
              234,
              210,
              99,
              47,
              202
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tUFBjAmfrAQ {
  final num effectType;
  final String name;
  final String previewUrl;
  final tH4csRGBlc3? resExtObj;
  final num resId;
  final num resImgType;
  final te1UatbXVrRab? resName;
  final String url;

  tUFBjAmfrAQ({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tUFBjAmfrAQ.fromJson(Map<String, dynamic> ppqrfsbesPaC) =>
      tUFBjAmfrAQ(
        effectType: ppqrfsbesPaC[_obfStr(<int>[
              122,
              149,
              37,
              60,
              148,
              183,
              55,
              161,
              245,
              5,
              117,
              49
            ], <int>[
              44,
              12,
              52,
              67,
              78,
              155,
              32,
              61,
              179,
              215,
              68
            ], <int>[
              237,
              215,
              29,
              194,
              168,
              203,
              165,
              231,
              241,
              72,
              114,
              249,
              243,
              236,
              77,
              129
            ])] as num? ??
            0,
        name: (ppqrfsbesPaC[_obfStr(<int>[
              96,
              85,
              219,
              111,
              55,
              68,
              7,
              183,
              56,
              78,
              135,
              154
            ], <int>[
              226,
              19,
              197,
              45
            ], <int>[
              219,
              154,
              118,
              206,
              55,
              144,
              25,
              3,
              135,
              117,
              77,
              161,
              76,
              194,
              128,
              117
            ])] ??
            '') as String,
        previewUrl: (ppqrfsbesPaC[_obfStr(<int>[
              35,
              14,
              149,
              253,
              251,
              23,
              64,
              19,
              167,
              78,
              84,
              18
            ], <int>[
              111,
              84,
              233,
              71,
              173,
              92,
              123,
              171,
              54,
              118,
              139
            ], <int>[
              44,
              131,
              112,
              234,
              189,
              10,
              93,
              175,
              104,
              134,
              203,
              100,
              28,
              114,
              200,
              255
            ])] ??
            '') as String,
        resExtObj: ppqrfsbesPaC[_obfStr(<int>[
                  114,
                  145,
                  196,
                  214,
                  209,
                  4,
                  230,
                  133,
                  39,
                  236,
                  48,
                  234
                ], <int>[
                  0,
                  30,
                  211,
                  146,
                  123,
                  122,
                  213,
                  228,
                  173,
                  121,
                  110
                ], <int>[
                  246,
                  132,
                  114,
                  245,
                  187,
                  217,
                  194,
                  104,
                  217,
                  58,
                  195,
                  204,
                  17,
                  255,
                  8,
                  186
                ])] ==
                null
            ? null
            : tH4csRGBlc3.fromJson(ppqrfsbesPaC[_obfStr(<int>[
                67,
                219,
                155,
                31,
                144,
                52,
                44,
                0,
                163,
                217,
                158,
                213
              ], <int>[
                100,
                137,
                129,
                136,
                93,
                135,
                91,
                190,
                149,
                224,
                219
              ], <int>[
                132,
                200,
                138,
                40,
                36,
                145,
                23,
                133,
                85,
                38,
                201,
                180,
                90,
                227,
                25,
                76
              ])] as Map<String, dynamic>),
        resId: ppqrfsbesPaC[_obfStr(<int>[
              139,
              62,
              190,
              72,
              210,
              32,
              55,
              93,
              117,
              226,
              167,
              87
            ], <int>[
              46,
              207,
              234,
              141,
              158,
              179
            ], <int>[
              120,
              247,
              158,
              71,
              120,
              49,
              20,
              242,
              215,
              23,
              255,
              198,
              35,
              128,
              47,
              55
            ])] as num? ??
            0,
        resImgType: ppqrfsbesPaC[_obfStr(<int>[
              12,
              19,
              239,
              40,
              179,
              25,
              17,
              125,
              44,
              131,
              93,
              149
            ], <int>[
              180,
              206,
              251,
              204,
              87,
              100,
              135,
              114,
              49,
              151,
              44,
              62
            ], <int>[
              116,
              71,
              214,
              235,
              170,
              29,
              209,
              135,
              164,
              9,
              222,
              80,
              0,
              207,
              89,
              104
            ])] as num? ??
            0,
        resName: ppqrfsbesPaC[_obfStr(<int>[
                  48,
                  31,
                  192,
                  160,
                  239,
                  184,
                  54,
                  41,
                  150,
                  251,
                  138,
                  74
                ], <int>[
                  206,
                  149,
                  220,
                  213,
                  63,
                  137,
                  94,
                  158
                ], <int>[
                  56,
                  43,
                  133,
                  210,
                  54,
                  29,
                  251,
                  87,
                  173,
                  196,
                  20,
                  78,
                  214,
                  70,
                  92,
                  167
                ])] ==
                null
            ? null
            : te1UatbXVrRab.fromJson(ppqrfsbesPaC[_obfStr(<int>[
                7,
                206,
                216,
                72,
                14,
                79,
                74,
                103,
                235,
                101,
                215,
                78
              ], <int>[
                206,
                56,
                251,
                16,
                62,
                71,
                14,
                118
              ], <int>[
                24,
                46,
                70,
                216,
                138,
                15,
                188,
                183,
                197,
                115,
                23,
                219,
                124,
                148,
                161,
                11
              ])] as Map<String, dynamic>),
        url: (ppqrfsbesPaC[_obfStr(<int>[
              46,
              11,
              79,
              17,
              97,
              17,
              255,
              83,
              25,
              209,
              206,
              133
            ], <int>[
              3,
              226,
              61
            ], <int>[
              55,
              45,
              62,
              114,
              240,
              89,
              47,
              16,
              44,
              196,
              172,
              159,
              84,
              251,
              89,
              61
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

class tH4csRGBlc3 {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tH4csRGBlc3({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tH4csRGBlc3.fromJson(Map<String, dynamic> pdFHVzC2NfN) => tH4csRGBlc3(
        floatingScreenBottomPic: (pdFHVzC2NfN[_obfStr(<int>[
              82,
              41,
              39,
              144,
              101,
              72,
              186,
              211,
              231,
              138,
              187,
              157
            ], <int>[
              238,
              76,
              113,
              12,
              129,
              170,
              98,
              78,
              149,
              254,
              95,
              25,
              49,
              40,
              195,
              46,
              104,
              224,
              74,
              99,
              135,
              236,
              214,
              71,
              227,
              25
            ], <int>[
              231,
              139,
              37,
              140,
              35,
              234,
              98,
              53,
              107,
              193,
              234,
              24,
              96,
              134,
              198,
              84
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pdFHVzC2NfN[_obfStr(<int>[
              210,
              188,
              60,
              117,
              127,
              122,
              185,
              138,
              18,
              119,
              244,
              146
            ], <int>[
              211,
              219,
              75,
              228,
              210,
              191,
              103,
              174,
              42,
              238,
              128,
              212,
              26,
              97,
              40,
              93,
              17,
              131,
              105,
              59,
              72,
              40,
              248,
              227,
              64,
              154,
              22,
              96,
              194,
              35,
              209
            ], <int>[
              230,
              138,
              147,
              144,
              165,
              142,
              198,
              106,
              122,
              4,
              241,
              44,
              224,
              193,
              249,
              188
            ])] ??
            '') as String,
        floatingScreenNickColor: (pdFHVzC2NfN[_obfStr(<int>[
              182,
              247,
              35,
              190,
              200,
              30,
              209,
              190,
              71,
              155,
              225,
              207
            ], <int>[
              222,
              46,
              32,
              107,
              201,
              139,
              139,
              23,
              142,
              153,
              218,
              123,
              6,
              27,
              253,
              208,
              0,
              117,
              87,
              30,
              75,
              79,
              203,
              240,
              247,
              41
            ], <int>[
              227,
              245,
              250,
              214,
              204,
              151,
              237,
              227,
              91,
              68,
              54,
              124,
              70,
              215,
              165,
              161
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class te1UatbXVrRab {
  final String ar;
  final String en;
  final String zh;

  te1UatbXVrRab({required this.ar, required this.en, required this.zh});

  factory te1UatbXVrRab.fromJson(Map<String, dynamic> prQA313Xf7O) =>
      te1UatbXVrRab(
        ar: (prQA313Xf7O[_obfStr(<int>[
              100,
              66,
              209,
              196,
              143,
              24,
              184,
              88,
              38,
              108,
              211,
              132
            ], <int>[
              122,
              253
            ], <int>[
              250,
              45,
              94,
              48,
              27,
              149,
              180,
              149,
              138,
              36,
              126,
              181,
              28,
              179,
              118,
              24
            ])] ??
            '') as String,
        en: (prQA313Xf7O[_obfStr(<int>[
              32,
              241,
              112,
              184,
              133,
              107,
              149,
              204,
              157,
              171,
              149,
              225
            ], <int>[
              131,
              75
            ], <int>[
              154,
              110,
              53,
              21,
              67,
              0,
              194,
              127,
              112,
              166,
              101,
              183,
              58,
              214,
              191,
              107
            ])] ??
            '') as String,
        zh: (prQA313Xf7O[_obfStr(<int>[
              215,
              135,
              153,
              226,
              114,
              168,
              139,
              203,
              84,
              75,
              56,
              149
            ], <int>[
              223,
              153
            ], <int>[
              148,
              103,
              87,
              236,
              84,
              142,
              196,
              79,
              126,
              31,
              87,
              229,
              86,
              118,
              200,
              202
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t5P2gkc7qDVW {
  final num effectType;
  final String name;
  final String previewUrl;
  final tyhMyxxbJGm? resExtObj;
  final num resId;
  final num resImgType;
  final txBcETZCWZF? resName;
  final String url;

  t5P2gkc7qDVW({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory t5P2gkc7qDVW.fromJson(Map<String, dynamic> prJ3bYbMFWF8) =>
      t5P2gkc7qDVW(
        effectType: prJ3bYbMFWF8[_obfStr(<int>[
              40,
              139,
              207,
              83,
              253,
              53,
              253,
              57,
              91,
              112,
              230,
              249
            ], <int>[
              177,
              104,
              228,
              119,
              185,
              133,
              185,
              178,
              102,
              154,
              175
            ], <int>[
              119,
              62,
              159,
              164,
              34,
              224,
              100,
              110,
              91,
              148,
              72,
              33,
              30,
              62,
              136,
              176
            ])] as num? ??
            0,
        name: (prJ3bYbMFWF8[_obfStr(<int>[
              162,
              229,
              99,
              62,
              18,
              0,
              18,
              40,
              230,
              40,
              71,
              20
            ], <int>[
              118,
              220,
              24,
              251
            ], <int>[
              203,
              73,
              25,
              157,
              123,
              181,
              53,
              143,
              171,
              105,
              241,
              240,
              141,
              47,
              245,
              127
            ])] ??
            '') as String,
        previewUrl: (prJ3bYbMFWF8[_obfStr(<int>[
              172,
              147,
              67,
              144,
              139,
              42,
              123,
              149,
              15,
              130,
              139,
              208
            ], <int>[
              95,
              19,
              60,
              76,
              159,
              182,
              109,
              151,
              4,
              131,
              142
            ], <int>[
              13,
              130,
              35,
              208,
              64,
              31,
              5,
              246,
              236,
              239,
              39,
              89,
              133,
              56,
              236,
              114
            ])] ??
            '') as String,
        resExtObj: prJ3bYbMFWF8[_obfStr(<int>[
                  36,
                  132,
                  11,
                  202,
                  104,
                  15,
                  77,
                  188,
                  161,
                  102,
                  117,
                  167
                ], <int>[
                  168,
                  255,
                  227,
                  45,
                  253,
                  19,
                  218,
                  161,
                  72,
                  156,
                  141
                ], <int>[
                  6,
                  63,
                  146,
                  87,
                  203,
                  230,
                  222,
                  224,
                  98,
                  164,
                  168,
                  86,
                  93,
                  41,
                  225,
                  82
                ])] ==
                null
            ? null
            : tyhMyxxbJGm.fromJson(prJ3bYbMFWF8[_obfStr(<int>[
                151,
                203,
                225,
                33,
                209,
                25,
                55,
                16,
                241,
                40,
                155,
                20
              ], <int>[
                117,
                159,
                27,
                176,
                39,
                147,
                112,
                59,
                107,
                250,
                29
              ], <int>[
                75,
                164,
                77,
                146,
                100,
                106,
                229,
                10,
                140,
                105,
                184,
                93,
                161,
                74,
                229,
                156
              ])] as Map<String, dynamic>),
        resId: prJ3bYbMFWF8[_obfStr(<int>[
              213,
              59,
              236,
              11,
              90,
              123,
              110,
              55,
              170,
              175,
              237,
              32
            ], <int>[
              6,
              43,
              8,
              11,
              169,
              169
            ], <int>[
              32,
              108,
              212,
              233,
              11,
              147,
              229,
              91,
              95,
              23,
              130,
              85,
              188,
              13,
              31,
              194
            ])] as num? ??
            0,
        resImgType: prJ3bYbMFWF8[_obfStr(<int>[
              108,
              174,
              139,
              25,
              72,
              43,
              107,
              195,
              128,
              25,
              94,
              248
            ], <int>[
              161,
              30,
              68,
              52,
              224,
              203,
              232,
              92,
              6,
              95,
              99,
              110
            ], <int>[
              37,
              76,
              207,
              160,
              141,
              101,
              18,
              76,
              236,
              58,
              223,
              127,
              116,
              122,
              32,
              61
            ])] as num? ??
            0,
        resName: prJ3bYbMFWF8[_obfStr(<int>[
                  15,
                  132,
                  137,
                  17,
                  213,
                  221,
                  182,
                  45,
                  22,
                  182,
                  146,
                  208
                ], <int>[
                  209,
                  40,
                  244,
                  10,
                  71,
                  97,
                  241,
                  192
                ], <int>[
                  13,
                  48,
                  136,
                  190,
                  1,
                  107,
                  37,
                  4,
                  58,
                  244,
                  247,
                  73,
                  246,
                  35,
                  160,
                  104
                ])] ==
                null
            ? null
            : txBcETZCWZF.fromJson(prJ3bYbMFWF8[_obfStr(<int>[
                188,
                130,
                232,
                167,
                71,
                34,
                153,
                40,
                16,
                213,
                201,
                47
              ], <int>[
                194,
                235,
                206,
                226,
                170,
                217,
                163,
                105
              ], <int>[
                128,
                232,
                251,
                28,
                7,
                171,
                167,
                96,
                217,
                184,
                93,
                205,
                112,
                155,
                133,
                76
              ])] as Map<String, dynamic>),
        url: (prJ3bYbMFWF8[_obfStr(<int>[
              189,
              11,
              93,
              8,
              34,
              187,
              154,
              147,
              44,
              216,
              47,
              91
            ], <int>[
              177,
              55,
              98
            ], <int>[
              65,
              45,
              228,
              88,
              120,
              186,
              254,
              194,
              230,
              83,
              131,
              98,
              69,
              138,
              212,
              50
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

class tyhMyxxbJGm {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tyhMyxxbJGm({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tyhMyxxbJGm.fromJson(Map<String, dynamic> pILIXibA08rn) =>
      tyhMyxxbJGm(
        floatingScreenBottomPic: (pILIXibA08rn[_obfStr(<int>[
              122,
              120,
              221,
              67,
              109,
              40,
              43,
              82,
              178,
              235,
              211,
              155
            ], <int>[
              119,
              49,
              110,
              109,
              214,
              151,
              51,
              132,
              173,
              92,
              133,
              40,
              136,
              29,
              194,
              150,
              66,
              57,
              121,
              21,
              44,
              105,
              2,
              237,
              115,
              91
            ], <int>[
              158,
              192,
              81,
              65,
              235,
              200,
              215,
              117,
              232,
              199,
              78,
              191,
              8,
              242,
              120,
              214
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pILIXibA08rn[_obfStr(<int>[
              181,
              236,
              237,
              178,
              130,
              71,
              171,
              224,
              154,
              211,
              112,
              106
            ], <int>[
              26,
              120,
              83,
              160,
              239,
              156,
              127,
              17,
              36,
              112,
              44,
              34,
              155,
              135,
              72,
              185,
              3,
              144,
              154,
              130,
              94,
              211,
              251,
              29,
              200,
              191,
              102,
              63,
              186,
              48,
              8
            ], <int>[
              150,
              249,
              248,
              249,
              79,
              107,
              128,
              226,
              75,
              16,
              188,
              4,
              230,
              32,
              151,
              225
            ])] ??
            '') as String,
        floatingScreenNickColor: (pILIXibA08rn[_obfStr(<int>[
              119,
              41,
              41,
              226,
              6,
              16,
              116,
              228,
              31,
              179,
              23,
              205
            ], <int>[
              186,
              106,
              27,
              5,
              127,
              82,
              195,
              183,
              191,
              252,
              144,
              144,
              84,
              212,
              192,
              78,
              122,
              240,
              30,
              235,
              77,
              86,
              48,
              100,
              219,
              152
            ], <int>[
              110,
              135,
              190,
              237,
              236,
              61,
              119,
              107,
              177,
              46,
              150,
              13,
              119,
              75,
              64,
              248
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class txBcETZCWZF {
  final String ar;
  final String en;
  final String zh;

  txBcETZCWZF({required this.ar, required this.en, required this.zh});

  factory txBcETZCWZF.fromJson(Map<String, dynamic> pcFShpnGkhF) => txBcETZCWZF(
        ar: (pcFShpnGkhF[_obfStr(<int>[
              203,
              16,
              78,
              152,
              76,
              178,
              187,
              26,
              213,
              198,
              173,
              30
            ], <int>[
              159,
              103
            ], <int>[
              100,
              15,
              22,
              99,
              52,
              145,
              38,
              205,
              134,
              246,
              251,
              50,
              90,
              55,
              43,
              85
            ])] ??
            '') as String,
        en: (pcFShpnGkhF[_obfStr(<int>[
              221,
              58,
              186,
              21,
              225,
              74,
              196,
              5,
              102,
              38,
              194,
              229
            ], <int>[
              248,
              222
            ], <int>[
              83,
              188,
              151,
              146,
              232,
              43,
              208,
              39,
              170,
              163,
              15,
              183,
              152,
              255,
              101,
              135
            ])] ??
            '') as String,
        zh: (pcFShpnGkhF[_obfStr(<int>[
              114,
              18,
              89,
              12,
              80,
              63,
              3,
              15,
              116,
              19,
              112,
              154
            ], <int>[
              178,
              254
            ], <int>[
              157,
              93,
              96,
              131,
              122,
              70,
              174,
              234,
              203,
              76,
              56,
              52,
              73,
              83,
              111,
              127
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class teyHbbcfrGAN {
  final num effectType;
  final num height;
  final String name;
  final String previewUrl;
  final tNtKzPbdatyJ? resExtObj;
  final num resId;
  final num resImgType;
  final tQ4gIjbiqtFV? resName;
  final String url;
  final num width;

  teyHbbcfrGAN({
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

  factory teyHbbcfrGAN.fromJson(Map<String, dynamic> pzcMWEbrReHk) =>
      teyHbbcfrGAN(
        effectType: pzcMWEbrReHk[_obfStr(<int>[
              164,
              201,
              223,
              191,
              230,
              111,
              136,
              80,
              32,
              248,
              111,
              88
            ], <int>[
              218,
              113,
              132,
              100,
              87,
              106,
              72,
              42,
              196,
              229,
              232
            ], <int>[
              104,
              147,
              64,
              220,
              30,
              231,
              37,
              192,
              8,
              206,
              46,
              248,
              40,
              221,
              10,
              64
            ])] as num? ??
            0,
        height: pzcMWEbrReHk[_obfStr(<int>[
              184,
              85,
              216,
              178,
              234,
              241,
              247,
              75,
              240,
              171,
              108,
              64
            ], <int>[
              163,
              133,
              137,
              233,
              188,
              246
            ], <int>[
              210,
              131,
              132,
              119,
              109,
              64,
              223,
              245,
              72,
              188,
              121,
              45,
              45,
              12,
              169,
              204
            ])] as num? ??
            0,
        name: (pzcMWEbrReHk[_obfStr(<int>[
              94,
              191,
              134,
              157,
              154,
              10,
              29,
              247,
              33,
              71,
              188,
              164
            ], <int>[
              124,
              245,
              220,
              82
            ], <int>[
              192,
              36,
              195,
              57,
              135,
              255,
              122,
              147,
              241,
              216,
              214,
              232,
              176,
              23,
              179,
              176
            ])] ??
            '') as String,
        previewUrl: (pzcMWEbrReHk[_obfStr(<int>[
              169,
              154,
              231,
              124,
              57,
              153,
              141,
              71,
              202,
              205,
              109,
              155
            ], <int>[
              61,
              117,
              33,
              140,
              143,
              197,
              62,
              170,
              61,
              50,
              63
            ], <int>[
              195,
              32,
              174,
              206,
              113,
              154,
              196,
              228,
              82,
              155,
              53,
              181,
              73,
              93,
              52,
              13
            ])] ??
            '') as String,
        resExtObj: pzcMWEbrReHk[_obfStr(<int>[
                  240,
                  247,
                  121,
                  206,
                  180,
                  90,
                  18,
                  14,
                  69,
                  174,
                  83,
                  232
                ], <int>[
                  241,
                  6,
                  240,
                  47,
                  1,
                  115,
                  172,
                  197,
                  64,
                  208,
                  120
                ], <int>[
                  207,
                  163,
                  170,
                  236,
                  206,
                  29,
                  170,
                  51,
                  3,
                  200,
                  47,
                  249,
                  130,
                  240,
                  243,
                  5
                ])] ==
                null
            ? null
            : tNtKzPbdatyJ.fromJson(pzcMWEbrReHk[_obfStr(<int>[
                204,
                35,
                155,
                250,
                31,
                181,
                5,
                77,
                239,
                101,
                52,
                50
              ], <int>[
                84,
                95,
                200,
                53,
                48,
                93,
                238,
                4,
                52,
                41,
                57
              ], <int>[
                75,
                123,
                156,
                159,
                0,
                171,
                74,
                225,
                109,
                244,
                11,
                212,
                209,
                149,
                216,
                96
              ])] as Map<String, dynamic>),
        resId: pzcMWEbrReHk[_obfStr(<int>[
              14,
              224,
              187,
              123,
              173,
              190,
              30,
              191,
              244,
              39,
              6,
              173
            ], <int>[
              188,
              71,
              242,
              85,
              154,
              160
            ], <int>[
              128,
              140,
              194,
              39,
              227,
              32,
              27,
              202,
              249,
              90,
              126,
              149,
              224,
              62,
              104,
              158
            ])] as num? ??
            0,
        resImgType: pzcMWEbrReHk[_obfStr(<int>[
              209,
              86,
              242,
              221,
              79,
              25,
              236,
              245,
              58,
              136,
              46,
              65
            ], <int>[
              239,
              70,
              35,
              237,
              204,
              203,
              191,
              213,
              64,
              44,
              114,
              70
            ], <int>[
              148,
              221,
              51,
              109,
              201,
              211,
              5,
              163,
              44,
              5,
              194,
              130,
              55,
              41,
              117,
              208
            ])] as num? ??
            0,
        resName: pzcMWEbrReHk[_obfStr(<int>[
                  136,
                  238,
                  37,
                  240,
                  149,
                  162,
                  82,
                  123,
                  40,
                  155,
                  130,
                  57
                ], <int>[
                  68,
                  186,
                  34,
                  141,
                  74,
                  248,
                  144,
                  204
                ], <int>[
                  130,
                  230,
                  66,
                  126,
                  91,
                  31,
                  88,
                  124,
                  56,
                  166,
                  189,
                  29,
                  255,
                  203,
                  206,
                  131
                ])] ==
                null
            ? null
            : tQ4gIjbiqtFV.fromJson(pzcMWEbrReHk[_obfStr(<int>[
                4,
                227,
                158,
                87,
                247,
                253,
                157,
                211,
                4,
                108,
                124,
                147
              ], <int>[
                120,
                77,
                190,
                22,
                193,
                101,
                33,
                46
              ], <int>[
                87,
                164,
                191,
                116,
                127,
                11,
                143,
                57,
                22,
                70,
                196,
                208,
                106,
                201,
                100,
                243
              ])] as Map<String, dynamic>),
        url: (pzcMWEbrReHk[_obfStr(<int>[
              124,
              151,
              71,
              87,
              233,
              5,
              224,
              207,
              99,
              3,
              113,
              211
            ], <int>[
              165,
              219,
              195
            ], <int>[
              188,
              211,
              35,
              88,
              182,
              242,
              26,
              44,
              135,
              92,
              100,
              212,
              242,
              237,
              245,
              101
            ])] ??
            '') as String,
        width: pzcMWEbrReHk[_obfStr(<int>[
              235,
              125,
              125,
              243,
              184,
              130,
              27,
              113,
              238,
              225,
              155,
              80
            ], <int>[
              241,
              0,
              217,
              22,
              29
            ], <int>[
              166,
              113,
              144,
              156,
              187,
              193,
              133,
              50,
              6,
              130,
              9,
              198,
              117,
              97,
              198,
              102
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

class tNtKzPbdatyJ {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tNtKzPbdatyJ({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tNtKzPbdatyJ.fromJson(Map<String, dynamic> pgd6dub8s9iq) =>
      tNtKzPbdatyJ(
        floatingScreenBottomPic: (pgd6dub8s9iq[_obfStr(<int>[
              125,
              96,
              25,
              40,
              170,
              236,
              140,
              37,
              23,
              22,
              196,
              241
            ], <int>[
              30,
              55,
              30,
              39,
              105,
              207,
              31,
              132,
              46,
              141,
              60,
              129,
              165,
              45,
              115,
              171,
              128,
              152,
              92,
              93,
              217,
              81,
              168,
              233,
              28,
              245
            ], <int>[
              148,
              52,
              165,
              66,
              111,
              252,
              44,
              94,
              40,
              163,
              192,
              171,
              6,
              127,
              203,
              200
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pgd6dub8s9iq[_obfStr(<int>[
              34,
              185,
              221,
              254,
              131,
              39,
              190,
              100,
              122,
              253,
              123,
              75
            ], <int>[
              141,
              210,
              225,
              183,
              124,
              177,
              30,
              221,
              118,
              88,
              122,
              211,
              249,
              207,
              80,
              214,
              32,
              229,
              113,
              170,
              217,
              208,
              179,
              48,
              5,
              247,
              122,
              166,
              127,
              57,
              225
            ], <int>[
              123,
              225,
              222,
              143,
              191,
              3,
              44,
              204,
              211,
              160,
              64,
              167,
              94,
              91,
              183,
              253
            ])] ??
            '') as String,
        floatingScreenNickColor: (pgd6dub8s9iq[_obfStr(<int>[
              169,
              83,
              162,
              14,
              114,
              230,
              228,
              41,
              81,
              254,
              236,
              140
            ], <int>[
              106,
              207,
              5,
              107,
              174,
              221,
              224,
              114,
              186,
              33,
              207,
              65,
              95,
              89,
              133,
              6,
              162,
              117,
              171,
              151,
              71,
              17,
              79,
              229,
              111,
              164
            ], <int>[
              31,
              16,
              165,
              43,
              163,
              198,
              151,
              228,
              250,
              46,
              248,
              248,
              194,
              109,
              188,
              186
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tQ4gIjbiqtFV {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  tQ4gIjbiqtFV(
      {required this.ar,
      required this.en,
      required this.zh,
      required this.zhTw});

  factory tQ4gIjbiqtFV.fromJson(Map<String, dynamic> pVEnBbqLSwd) =>
      tQ4gIjbiqtFV(
        ar: (pVEnBbqLSwd[_obfStr(<int>[
              195,
              92,
              110,
              51,
              172,
              103,
              27,
              115,
              187,
              37,
              16,
              92
            ], <int>[
              106,
              235
            ], <int>[
              242,
              101,
              249,
              96,
              208,
              179,
              212,
              84,
              91,
              253,
              168,
              134,
              141,
              9,
              45,
              32
            ])] ??
            '') as String,
        en: (pVEnBbqLSwd[_obfStr(<int>[
              75,
              185,
              118,
              151,
              83,
              3,
              27,
              48,
              185,
              118,
              162,
              177
            ], <int>[
              216,
              109
            ], <int>[
              133,
              158,
              26,
              117,
              91,
              102,
              49,
              82,
              238,
              213,
              177,
              86,
              204,
              13,
              20,
              152
            ])] ??
            '') as String,
        zh: (pVEnBbqLSwd[_obfStr(<int>[
              65,
              67,
              172,
              164,
              222,
              45,
              84,
              126,
              161,
              25,
              184,
              97
            ], <int>[
              192,
              167
            ], <int>[
              130,
              161,
              123,
              85,
              170,
              169,
              97,
              96,
              152,
              45,
              26,
              39,
              30,
              121,
              211,
              16
            ])] ??
            '') as String,
        zhTw: (pVEnBbqLSwd[_obfStr(<int>[
              117,
              128,
              7,
              189,
              141,
              47,
              111,
              11,
              82,
              153,
              219,
              195
            ], <int>[
              107,
              175,
              26,
              80,
              190
            ], <int>[
              149,
              21,
              148,
              131,
              70,
              60,
              124,
              51,
              216,
              201,
              9,
              18,
              97,
              129,
              28,
              97
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() =>
      {'ar': ar, 'en': en, 'zh': zh, 'zh_tw': zhTw};
}

class txwGKfbIOrQh {
  final num effectType;
  final String name;
  final String previewUrl;
  final tU4I0GfoTB1? resExtObj;
  final num resId;
  final num resImgType;
  final tWo7IncqtSVF? resName;
  final String url;

  txwGKfbIOrQh({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory txwGKfbIOrQh.fromJson(Map<String, dynamic> pZjeMrTqk1o) =>
      txwGKfbIOrQh(
        effectType: pZjeMrTqk1o[_obfStr(<int>[
              75,
              210,
              175,
              56,
              39,
              87,
              28,
              134,
              30,
              74,
              202,
              178
            ], <int>[
              24,
              226,
              59,
              198,
              79,
              246,
              229,
              94,
              181,
              154,
              99
            ], <int>[
              105,
              190,
              178,
              128,
              209,
              252,
              101,
              91,
              89,
              46,
              218,
              210,
              219,
              91,
              188,
              7
            ])] as num? ??
            0,
        name: (pZjeMrTqk1o[_obfStr(<int>[
              119,
              202,
              69,
              241,
              137,
              120,
              58,
              237,
              0,
              159,
              252,
              151
            ], <int>[
              47,
              60,
              72,
              165
            ], <int>[
              53,
              74,
              6,
              151,
              72,
              103,
              51,
              201,
              25,
              137,
              177,
              50,
              27,
              108,
              235,
              208
            ])] ??
            '') as String,
        previewUrl: (pZjeMrTqk1o[_obfStr(<int>[
              16,
              44,
              104,
              131,
              157,
              66,
              43,
              173,
              38,
              231,
              35,
              44
            ], <int>[
              109,
              41,
              152,
              113,
              173,
              164,
              243,
              23,
              193,
              29,
              122
            ], <int>[
              204,
              140,
              235,
              158,
              18,
              149,
              114,
              225,
              106,
              112,
              231,
              2,
              52,
              9,
              177,
              148
            ])] ??
            '') as String,
        resExtObj: pZjeMrTqk1o[_obfStr(<int>[
                  191,
                  164,
                  98,
                  82,
                  141,
                  95,
                  229,
                  140,
                  105,
                  161,
                  203,
                  247
                ], <int>[
                  159,
                  188,
                  116,
                  30,
                  109,
                  128,
                  143,
                  20,
                  211,
                  117,
                  31
                ], <int>[
                  171,
                  130,
                  73,
                  209,
                  6,
                  247,
                  41,
                  75,
                  40,
                  1,
                  34,
                  26,
                  129,
                  184,
                  227,
                  180
                ])] ==
                null
            ? null
            : tU4I0GfoTB1.fromJson(pZjeMrTqk1o[_obfStr(<int>[
                37,
                236,
                217,
                61,
                32,
                207,
                213,
                237,
                255,
                160,
                251,
                31
              ], <int>[
                167,
                151,
                207,
                87,
                116,
                212,
                103,
                77,
                112,
                240,
                227
              ], <int>[
                145,
                73,
                46,
                99,
                183,
                68,
                220,
                102,
                171,
                105,
                222,
                192,
                158,
                177,
                31,
                6
              ])] as Map<String, dynamic>),
        resId: pZjeMrTqk1o[_obfStr(<int>[
              213,
              51,
              123,
              120,
              170,
              195,
              39,
              198,
              24,
              27,
              188,
              35
            ], <int>[
              136,
              137,
              120,
              159,
              145,
              63
            ], <int>[
              222,
              247,
              226,
              80,
              229,
              230,
              151,
              199,
              183,
              154,
              32,
              17,
              160,
              96,
              175,
              223
            ])] as num? ??
            0,
        resImgType: pZjeMrTqk1o[_obfStr(<int>[
              157,
              22,
              16,
              221,
              114,
              179,
              56,
              107,
              81,
              233,
              30,
              232
            ], <int>[
              123,
              233,
              205,
              87,
              248,
              174,
              54,
              232,
              175,
              165,
              49,
              82
            ], <int>[
              148,
              187,
              154,
              72,
              146,
              196,
              36,
              62,
              23,
              120,
              213,
              202,
              40,
              7,
              103,
              170
            ])] as num? ??
            0,
        resName: pZjeMrTqk1o[_obfStr(<int>[
                  210,
                  73,
                  99,
                  14,
                  82,
                  99,
                  231,
                  127,
                  114,
                  77,
                  41,
                  15
                ], <int>[
                  214,
                  130,
                  207,
                  108,
                  86,
                  142,
                  126,
                  186
                ], <int>[
                  26,
                  35,
                  240,
                  226,
                  243,
                  82,
                  52,
                  18,
                  23,
                  130,
                  212,
                  107,
                  154,
                  152,
                  232,
                  223
                ])] ==
                null
            ? null
            : tWo7IncqtSVF.fromJson(pZjeMrTqk1o[_obfStr(<int>[
                127,
                135,
                114,
                73,
                175,
                119,
                84,
                202,
                195,
                113,
                161,
                201
              ], <int>[
                204,
                232,
                175,
                186,
                115,
                219,
                144,
                54
              ], <int>[
                227,
                63,
                31,
                10,
                16,
                5,
                40,
                255,
                145,
                143,
                90,
                192,
                97,
                234,
                56,
                179
              ])] as Map<String, dynamic>),
        url: (pZjeMrTqk1o[_obfStr(<int>[
              113,
              61,
              249,
              17,
              86,
              46,
              40,
              19,
              24,
              85,
              112,
              152
            ], <int>[
              243,
              214,
              133
            ], <int>[
              253,
              219,
              5,
              179,
              230,
              149,
              180,
              194,
              24,
              126,
              128,
              121,
              113,
              134,
              173,
              68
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

class tU4I0GfoTB1 {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tU4I0GfoTB1({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tU4I0GfoTB1.fromJson(Map<String, dynamic> pagjIbcqSitu) =>
      tU4I0GfoTB1(
        floatingScreenBottomPic: (pagjIbcqSitu[_obfStr(<int>[
              78,
              74,
              31,
              43,
              175,
              16,
              63,
              182,
              74,
              156,
              9,
              110
            ], <int>[
              210,
              163,
              245,
              13,
              110,
              93,
              246,
              108,
              99,
              239,
              114,
              22,
              162,
              243,
              155,
              74,
              117,
              54,
              59,
              244,
              165,
              66,
              132,
              117,
              169,
              219
            ], <int>[
              26,
              193,
              225,
              209,
              17,
              207,
              16,
              200,
              91,
              125,
              180,
              38,
              208,
              84,
              171,
              88
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pagjIbcqSitu[_obfStr(<int>[
              26,
              61,
              138,
              58,
              178,
              121,
              43,
              10,
              79,
              43,
              106,
              225
            ], <int>[
              187,
              124,
              231,
              249,
              59,
              42,
              89,
              112,
              71,
              140,
              54,
              33,
              227,
              37,
              156,
              244,
              189,
              15,
              166,
              67,
              220,
              151,
              97,
              125,
              99,
              0,
              187,
              23,
              161,
              222,
              119
            ], <int>[
              43,
              245,
              64,
              168,
              130,
              199,
              83,
              236,
              88,
              219,
              184,
              27,
              31,
              108,
              54,
              129
            ])] ??
            '') as String,
        floatingScreenNickColor: (pagjIbcqSitu[_obfStr(<int>[
              28,
              254,
              212,
              44,
              9,
              1,
              20,
              231,
              217,
              125,
              171,
              46
            ], <int>[
              20,
              133,
              1,
              87,
              146,
              195,
              139,
              203,
              132,
              163,
              174,
              29,
              55,
              122,
              142,
              189,
              66,
              92,
              31,
              121,
              50,
              104,
              49,
              67,
              116,
              237
            ], <int>[
              20,
              160,
              140,
              193,
              186,
              203,
              166,
              142,
              1,
              12,
              137,
              50,
              112,
              14,
              126,
              1
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tWo7IncqtSVF {
  final String ar;
  final String en;
  final String zh;

  tWo7IncqtSVF({required this.ar, required this.en, required this.zh});

  factory tWo7IncqtSVF.fromJson(Map<String, dynamic> pex73dc6UEi) =>
      tWo7IncqtSVF(
        ar: (pex73dc6UEi[_obfStr(<int>[
              161,
              143,
              25,
              113,
              182,
              73,
              219,
              119,
              161,
              18,
              96,
              168
            ], <int>[
              198,
              3
            ], <int>[
              162,
              105,
              236,
              78,
              156,
              8,
              218,
              123,
              82,
              205,
              178,
              91,
              249,
              196,
              69,
              64
            ])] ??
            '') as String,
        en: (pex73dc6UEi[_obfStr(<int>[
              223,
              12,
              88,
              232,
              66,
              233,
              231,
              125,
              207,
              188,
              148,
              115
            ], <int>[
              223,
              58
            ], <int>[
              59,
              63,
              221,
              220,
              54,
              202,
              67,
              137,
              60,
              225,
              53,
              7,
              115,
              89,
              175,
              101
            ])] ??
            '') as String,
        zh: (pex73dc6UEi[_obfStr(<int>[
              35,
              220,
              0,
              18,
              92,
              252,
              66,
              94,
              118,
              113,
              36,
              193
            ], <int>[
              145,
              16
            ], <int>[
              67,
              179,
              41,
              200,
              29,
              123,
              120,
              52,
              119,
              64,
              39,
              255,
              166,
              69,
              67,
              21
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tGEQ2gcOvtTN {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  tGEQ2gcOvtTN({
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

  factory tGEQ2gcOvtTN.fromJson(Map<String, dynamic> pheQ6pdZqpy) =>
      tGEQ2gcOvtTN(
        currentLevelMax: pheQ6pdZqpy[_obfStr(<int>[
              117,
              52,
              211,
              180,
              167,
              217,
              28,
              14,
              43,
              236,
              150,
              244
            ], <int>[
              245,
              10,
              21,
              59,
              32,
              29,
              63,
              96,
              209,
              102,
              196,
              147,
              245,
              62,
              110,
              201,
              235
            ], <int>[
              162,
              216,
              108,
              251,
              238,
              233,
              113,
              121,
              251,
              184,
              82,
              4,
              158,
              19,
              255,
              74
            ])] as num? ??
            0,
        currentLevelMin: pheQ6pdZqpy[_obfStr(<int>[
              157,
              5,
              15,
              54,
              98,
              189,
              212,
              17,
              181,
              247,
              107,
              28
            ], <int>[
              50,
              92,
              40,
              93,
              194,
              50,
              66,
              218,
              84,
              233,
              44,
              85,
              46,
              51,
              140,
              52,
              3
            ], <int>[
              185,
              212,
              230,
              2,
              113,
              118,
              106,
              71,
              245,
              7,
              48,
              230,
              156,
              199,
              240,
              221
            ])] as num? ??
            0,
        currentValue: pheQ6pdZqpy[_obfStr(<int>[
              133,
              61,
              49,
              108,
              173,
              234,
              30,
              59,
              201,
              204,
              37,
              152
            ], <int>[
              175,
              59,
              179,
              31,
              119,
              30,
              128,
              125,
              162,
              56,
              161,
              229,
              122
            ], <int>[
              245,
              33,
              104,
              171,
              63,
              112,
              57,
              80,
              219,
              4,
              200,
              81,
              127,
              187,
              157,
              105
            ])] as num? ??
            0,
        distanceNext: pheQ6pdZqpy[_obfStr(<int>[
              15,
              243,
              108,
              85,
              114,
              211,
              122,
              252,
              177,
              226,
              23,
              12
            ], <int>[
              71,
              160,
              174,
              242,
              53,
              80,
              151,
              182,
              181,
              27,
              92,
              44,
              147
            ], <int>[
              62,
              45,
              159,
              165,
              244,
              150,
              193,
              124,
              13,
              251,
              3,
              169,
              220,
              198,
              218,
              74
            ])] as num? ??
            0,
        level: pheQ6pdZqpy[_obfStr(<int>[
              227,
              17,
              78,
              25,
              27,
              198,
              208,
              50,
              245,
              53,
              253,
              201
            ], <int>[
              127,
              49,
              237,
              77,
              46
            ], <int>[
              134,
              142,
              77,
              36,
              77,
              254,
              28,
              184,
              152,
              185,
              207,
              210,
              80,
              160,
              174,
              247
            ])] as num? ??
            0,
        levelBackground: (pheQ6pdZqpy[_obfStr(<int>[
              224,
              161,
              29,
              182,
              39,
              68,
              255,
              89,
              111,
              101,
              112,
              151
            ], <int>[
              22,
              23,
              191,
              216,
              111,
              73,
              224,
              220,
              97,
              244,
              82,
              238,
              144,
              60,
              43,
              192
            ], <int>[
              26,
              1,
              108,
              218,
              241,
              180,
              3,
              255,
              100,
              52,
              2,
              241,
              110,
              179,
              198,
              150
            ])] ??
            '') as String,
        levelIcon: (pheQ6pdZqpy[_obfStr(<int>[
              58,
              162,
              162,
              233,
              216,
              170,
              141,
              183,
              22,
              138,
              187,
              129
            ], <int>[
              101,
              16,
              18,
              103,
              115,
              221,
              6,
              9,
              104,
              250
            ], <int>[
              9,
              59,
              220,
              150,
              1,
              112,
              250,
              16,
              104,
              138,
              58,
              19,
              52,
              216,
              140,
              2
            ])] ??
            '') as String,
        levelLabel: (pheQ6pdZqpy[_obfStr(<int>[
              252,
              131,
              155,
              115,
              253,
              169,
              237,
              103,
              58,
              183,
              122,
              23
            ], <int>[
              108,
              21,
              183,
              115,
              116,
              187,
              237,
              35,
              96,
              75,
              192
            ], <int>[
              62,
              0,
              108,
              3,
              168,
              81,
              2,
              156,
              25,
              9,
              25,
              129,
              135,
              166,
              242,
              114
            ])] ??
            '') as String,
        uid: pheQ6pdZqpy[_obfStr(<int>[
              233,
              249,
              122,
              248,
              255,
              209,
              112,
              198,
              186,
              219,
              227,
              205
            ], <int>[
              179,
              201,
              231
            ], <int>[
              190,
              192,
              169,
              190,
              134,
              140,
              87,
              64,
              173,
              183,
              14,
              89,
              11,
              157,
              200,
              182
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
