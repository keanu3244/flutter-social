// Models converted from provided TypeScript types for Anchor APIs
import 'status_models.dart';
export 'status_models.dart';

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

// Enums
// 拉黑操作类型（增强枚举）
enum e00BirbWTelx {
  evwNN68b2KsPe(1),
  evIvZvjbewnT9(2);

  final int code;
  const e00BirbWTelx(this.code);

  static e00BirbWTelx fromCode(int pTmJGXLmN7W) {
    switch (pTmJGXLmN7W) {
      case 1:
        return e00BirbWTelx.evwNN68b2KsPe;
      case 2:
      default:
        return e00BirbWTelx.evIvZvjbewnT9;
    }
  }
}

enum eiTaFucJInjB {
  evu0WUbbcGptf(1),
  evHnesqbg9FRQ(2),
  evCf22ccNBZb5(3),
  evUffFWbheLPW(4),
  ev0kCzSbUndA6(5),
  evrJil9kyRwv(6),
  evbSmGdpKCQh(7),
  evRyPLk1CzNm(8),
  evXH7V4Jh99s(9),
  // 11: 视频页顶部轮播图（对齐前端 type: 11）
  evPgraUbGKwP6(11);

  final int code;
  const eiTaFucJInjB(this.code);

  static eiTaFucJInjB fromCode(int pyvlBXwoJnu) {
    if (pyvlBXwoJnu <= 1) return eiTaFucJInjB.evu0WUbbcGptf;
    switch (pyvlBXwoJnu) {
      case 2:
        return eiTaFucJInjB.evHnesqbg9FRQ;
      case 3:
        return eiTaFucJInjB.evCf22ccNBZb5;
      case 4:
        return eiTaFucJInjB.evUffFWbheLPW;
      case 5:
        return eiTaFucJInjB.ev0kCzSbUndA6;
      case 6:
        return eiTaFucJInjB.evrJil9kyRwv;
      case 7:
        return eiTaFucJInjB.evbSmGdpKCQh;
      case 8:
        return eiTaFucJInjB.evRyPLk1CzNm;
      case 9:
        return eiTaFucJInjB.evXH7V4Jh99s;
      case 11:
        return eiTaFucJInjB.evPgraUbGKwP6;
      default:
        // 未知类型：尽量回退为首页 Banner，以避免崩溃
        return eiTaFucJInjB.evu0WUbbcGptf;
    }
  }
}

enum eV38HMB9Gk2 {
  evKZGOMbXIhsX(0),
  evStJvtciIq4jb(1),
  evHXQsMkyQgD(2);

  final int code; // 0=默认,1=英语,2=阿语
  const eV38HMB9Gk2(this.code);

  static eV38HMB9Gk2 fromCode(int pld5ohbuodPt) {
    if (pld5ohbuodPt <= 0) return eV38HMB9Gk2.evKZGOMbXIhsX;
    if (pld5ohbuodPt == 1) return eV38HMB9Gk2.evStJvtciIq4jb;
    return eV38HMB9Gk2.evHXQsMkyQgD; // >=2 归为阿语
  }
}

// Activity config
enum ed42KtcsEvZE {
  evnpuZ7bp29Tx(1),
  evdyq4IbisMUt(2),
  ev2trLPF0pAp(3),
  evgZIfoXoZVZ(4);

  final int code; // 1..4
  const ed42KtcsEvZE(this.code);

  static ed42KtcsEvZE fromCode(int ptH0BhMUdfW) {
    if (ptH0BhMUdfW <= 1) return ed42KtcsEvZE.evnpuZ7bp29Tx;
    switch (ptH0BhMUdfW) {
      case 2:
        return ed42KtcsEvZE.evdyq4IbisMUt;
      case 3:
        return ed42KtcsEvZE.ev2trLPF0pAp;
      default:
        return ed42KtcsEvZE.evgZIfoXoZVZ; // >=4 归为 game
    }
  }
}

// ClientShowStatus 已抽离至 status_models.dart

class tc1Zt4GGewU {
  final num id;
  final String entranceName;
  final String entrancePic;
  final ed42KtcsEvZE jmpType;
  final String jmpUrl;
  final num priority;
  final num startTime;
  final num endTime;
  final num type;

  tc1Zt4GGewU({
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

  factory tc1Zt4GGewU.fromJson(Map<String, dynamic> pD0w0NbBR6Yc) =>
      tc1Zt4GGewU(
        id: pD0w0NbBR6Yc[_obfStr(<int>[
              51,
              197,
              152,
              148,
              99,
              60,
              84,
              121,
              197,
              98,
              159,
              96
            ], <int>[
              134,
              159
            ], <int>[
              250,
              36,
              244,
              195,
              171,
              69,
              148,
              144,
              103,
              88,
              199,
              99,
              173,
              146,
              79,
              252
            ])] as num? ??
            0,
        entranceName: (pD0w0NbBR6Yc[_obfStr(<int>[
              146,
              107,
              245,
              224,
              237,
              168,
              168,
              166,
              103,
              190,
              192,
              199
            ], <int>[
              40,
              131,
              51,
              208,
              107,
              199,
              154,
              234,
              65,
              215,
              89,
              220,
              51
            ], <int>[
              39,
              194,
              206,
              4,
              114,
              48,
              46,
              142,
              216,
              199,
              182,
              194,
              48,
              82,
              119,
              107
            ])] ??
            '') as String,
        entrancePic: (pD0w0NbBR6Yc[_obfStr(<int>[
              125,
              248,
              207,
              202,
              100,
              87,
              248,
              183,
              69,
              201,
              50,
              189
            ], <int>[
              152,
              243,
              124,
              103,
              71,
              177,
              207,
              86,
              178,
              102,
              9,
              127
            ], <int>[
              191,
              28,
              151,
              192,
              213,
              170,
              133,
              8,
              9,
              240,
              26,
              59,
              146,
              123,
              72,
              195
            ])] ??
            '') as String,
        jmpType: ed42KtcsEvZE.fromCode((pD0w0NbBR6Yc[_obfStr(<int>[
                  164,
                  243,
                  69,
                  196,
                  48,
                  161,
                  218,
                  103,
                  99,
                  16,
                  242,
                  42
                ], <int>[
                  8,
                  176,
                  132,
                  69,
                  127,
                  60,
                  167,
                  230
                ], <int>[
                  32,
                  198,
                  67,
                  91,
                  26,
                  22,
                  201,
                  161,
                  111,
                  202,
                  41,
                  36,
                  169,
                  220,
                  230,
                  60
                ])] as num? ??
                1)
            .toInt()),
        jmpUrl: (pD0w0NbBR6Yc[_obfStr(<int>[
              89,
              103,
              227,
              162,
              253,
              153,
              58,
              9,
              148,
              119,
              218,
              58
            ], <int>[
              140,
              153,
              39,
              156,
              174,
              240,
              194
            ], <int>[
              207,
              58,
              203,
              85,
              61,
              60,
              32,
              98,
              138,
              89,
              73,
              177,
              72,
              114,
              141,
              178
            ])] ??
            '') as String,
        priority: pD0w0NbBR6Yc[_obfStr(<int>[
              208,
              236,
              62,
              143,
              199,
              130,
              248,
              218,
              164,
              209,
              88,
              158
            ], <int>[
              154,
              156,
              89,
              221,
              74,
              166,
              18,
              170
            ], <int>[
              129,
              204,
              112,
              190,
              111,
              157,
              66,
              156,
              31,
              6,
              38,
              16,
              194,
              89,
              179,
              231
            ])] as num? ??
            0,
        startTime: pD0w0NbBR6Yc[_obfStr(<int>[
              73,
              75,
              188,
              94,
              167,
              239,
              26,
              5,
              143,
              95,
              219,
              156
            ], <int>[
              202,
              13,
              92,
              214,
              78,
              204,
              235,
              217,
              16,
              218
            ], <int>[
              182,
              104,
              210,
              69,
              19,
              166,
              75,
              250,
              234,
              112,
              93,
              224,
              212,
              164,
              187,
              166
            ])] as num? ??
            0,
        endTime: pD0w0NbBR6Yc[_obfStr(<int>[
              3,
              221,
              135,
              175,
              231,
              129,
              250,
              235,
              251,
              28,
              221,
              66
            ], <int>[
              101,
              255,
              23,
              129,
              25,
              221,
              255,
              203
            ], <int>[
              124,
              93,
              186,
              203,
              30,
              138,
              142,
              74,
              238,
              135,
              162,
              248,
              103,
              149,
              118,
              199
            ])] as num? ??
            0,
        type: pD0w0NbBR6Yc[_obfStr(<int>[
              176,
              88,
              241,
              145,
              188,
              102,
              89,
              161,
              137,
              173,
              76,
              88
            ], <int>[
              92,
              239,
              65,
              70
            ], <int>[
              51,
              63,
              40,
              253,
              67,
              62,
              211,
              237,
              163,
              230,
              214,
              90,
              240,
              55,
              206,
              40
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

class tkgBarbAzwp1 {
  final List<tc1Zt4GGewU> list;

  tkgBarbAzwp1({required this.list});

  factory tkgBarbAzwp1.fromJson(Map<String, dynamic> p4SjQbct4Qy2) {
    final l1BjMlW1xdK = (p4SjQbct4Qy2[_obfStr(<int>[
              137,
              246,
              23,
              228,
              72,
              194,
              229,
              77,
              209,
              68,
              212,
              117
            ], <int>[
              24,
              232,
              221,
              221
            ], <int>[
              39,
              151,
              99,
              236,
              23,
              222,
              147,
              153,
              55,
              43,
              68,
              5,
              228,
              93,
              246,
              56
            ])] as List<dynamic>? ??
            [])
        .map((p3CHjmQxK7gb) =>
            tc1Zt4GGewU.fromJson(p3CHjmQxK7gb as Map<String, dynamic>))
        .toList();
    return tkgBarbAzwp1(list: l1BjMlW1xdK);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((pA9t2ZbDagnm) => pA9t2ZbDagnm.toJson()).toList()};
}

// Greet list models
class tf6olNgZqve {
  final List<tsBT81bHOXa2> replies;

  tf6olNgZqve({required this.replies});

  factory tf6olNgZqve.fromJson(Map<String, dynamic> p3tNGX2zFou) {
    final l2G87RbtKbgy = (p3tNGX2zFou[_obfStr(<int>[
              137,
              18,
              172,
              47,
              112,
              46,
              109,
              117,
              97,
              130,
              208,
              238
            ], <int>[
              171,
              90,
              43,
              33,
              52,
              17,
              239
            ], <int>[
              136,
              88,
              60,
              163,
              132,
              0,
              239,
              84,
              114,
              55,
              231,
              6,
              16,
              35,
              233,
              240
            ])] as List<dynamic>? ??
            [])
        .map((p6jsEAbMzARB) =>
            tsBT81bHOXa2.fromJson(p6jsEAbMzARB as Map<String, dynamic>))
        .toList();
    return tf6olNgZqve(replies: l2G87RbtKbgy);
  }

  Map<String, dynamic> toJson() =>
      {'replies': replies.map((poGFVkwqg3h) => poGFVkwqg3h.toJson()).toList()};
}

class tsBT81bHOXa2 {
  final String audioUrl;
  final String coverImageUrl;
  final num duration;
  final num greet;
  final num id;
  final String mediaUrl;
  final num status;
  final String text;

  tsBT81bHOXa2({
    required this.audioUrl,
    required this.coverImageUrl,
    required this.duration,
    required this.greet,
    required this.id,
    required this.mediaUrl,
    required this.status,
    required this.text,
  });

  factory tsBT81bHOXa2.fromJson(Map<String, dynamic> pqiavS7TElx) =>
      tsBT81bHOXa2(
        audioUrl: (pqiavS7TElx[_obfStr(<int>[
              95,
              174,
              203,
              17,
              93,
              36,
              250,
              44,
              18,
              41,
              68,
              67
            ], <int>[
              168,
              94,
              68,
              208,
              205,
              150,
              108,
              180,
              123
            ], <int>[
              228,
              110,
              2,
              173,
              1,
              85,
              147,
              188,
              217,
              156,
              14,
              211,
              148,
              186,
              100,
              129
            ])] ??
            '') as String,
        coverImageUrl: (pqiavS7TElx[_obfStr(<int>[
              56,
              228,
              167,
              37,
              112,
              102,
              243,
              97,
              168,
              77,
              69,
              81
            ], <int>[
              23,
              210,
              191,
              84,
              87,
              190,
              90,
              167,
              103,
              255,
              224,
              90,
              158,
              188,
              205
            ], <int>[
              36,
              80,
              83,
              59,
              102,
              16,
              145,
              203,
              248,
              216,
              135,
              166,
              121,
              82,
              79,
              214
            ])] ??
            '') as String,
        duration: pqiavS7TElx[_obfStr(<int>[
              225,
              196,
              68,
              43,
              173,
              139,
              50,
              52,
              166,
              111,
              164,
              215
            ], <int>[
              2,
              95,
              205,
              252,
              165,
              126,
              148,
              145
            ], <int>[
              32,
              131,
              249,
              48,
              8,
              220,
              255,
              211,
              187,
              243,
              200,
              2,
              130,
              122,
              155,
              230
            ])] as num? ??
            0,
        greet: pqiavS7TElx[_obfStr(<int>[
              106,
              196,
              102,
              152,
              179,
              118,
              38,
              57,
              228,
              41,
              10,
              200
            ], <int>[
              206,
              182,
              121,
              201,
              194
            ], <int>[
              248,
              126,
              126,
              129,
              219,
              20,
              62,
              163,
              76,
              147,
              100,
              143,
              88,
              65,
              68,
              217
            ])] as num? ??
            0,
        id: pqiavS7TElx[_obfStr(<int>[
              154,
              16,
              35,
              97,
              23,
              87,
              62,
              236,
              24,
              30,
              163,
              194
            ], <int>[
              245,
              106
            ], <int>[
              80,
              154,
              239,
              138,
              244,
              112,
              253,
              6,
              64,
              91,
              211,
              231,
              215,
              225,
              103,
              69
            ])] as num? ??
            0,
        mediaUrl: (pqiavS7TElx[_obfStr(<int>[
              252,
              203,
              25,
              225,
              36,
              4,
              30,
              131,
              190,
              92,
              142,
              183
            ], <int>[
              186,
              203,
              242,
              77,
              22,
              102,
              122,
              215,
              167
            ], <int>[
              49,
              159,
              36,
              185,
              189,
              142,
              140,
              176,
              150,
              109,
              61,
              121,
              87,
              100,
              149,
              24
            ])] ??
            '') as String,
        status: pqiavS7TElx[_obfStr(<int>[
              52,
              238,
              218,
              243,
              252,
              182,
              150,
              252,
              232,
              67,
              35,
              135
            ], <int>[
              84,
              108,
              34,
              114,
              35,
              200
            ], <int>[
              16,
              24,
              134,
              247,
              236,
              214,
              198,
              83,
              52,
              236,
              168,
              237,
              61,
              43,
              28,
              227
            ])] as num? ??
            0,
        text: (pqiavS7TElx[_obfStr(<int>[
              98,
              164,
              158,
              121,
              158,
              224,
              223,
              57,
              85,
              25,
              106,
              169
            ], <int>[
              209,
              233,
              242,
              176
            ], <int>[
              164,
              200,
              176,
              77,
              153,
              205,
              252,
              249,
              21,
              10,
              248,
              0,
              165,
              51,
              3,
              152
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
class t1dvJickAd6r {
  final bool isBlack;

  t1dvJickAd6r({required this.isBlack});

  factory t1dvJickAd6r.fromJson(Map<String, dynamic> pOmIOSvijLZ) =>
      t1dvJickAd6r(
          isBlack: (pOmIOSvijLZ[_obfStr(<int>[
                65,
                240,
                31,
                226,
                218,
                146,
                141,
                187,
                148,
                251,
                163,
                111
              ], <int>[
                132,
                9,
                33,
                118,
                177,
                203,
                80,
                225
              ], <int>[
                235,
                46,
                103,
                85,
                123,
                127,
                204,
                240,
                9,
                138,
                11,
                122,
                232,
                39,
                102,
                24
              ])] ??
              false) as bool);

  Map<String, dynamic> toJson() => {'is_black': isBlack};
}

// Recommend list models
class tj8IPkqorDe {
  final List<tVvxuhbJkv2z> list;

  tj8IPkqorDe({required this.list});

  factory tj8IPkqorDe.fromJson(Map<String, dynamic> p9byCRbvTVh8) {
    final lzz8etcJ3oNN = (p9byCRbvTVh8[_obfStr(<int>[
              172,
              168,
              49,
              216,
              79,
              103,
              200,
              100,
              68,
              54,
              37,
              177
            ], <int>[
              116,
              255,
              235,
              158
            ], <int>[
              211,
              164,
              90,
              96,
              74,
              169,
              67,
              197,
              56,
              149,
              1,
              204,
              173,
              90,
              200,
              166
            ])] as List<dynamic>? ??
            [])
        .map((pqcEZ1b8kEO2) =>
            tVvxuhbJkv2z.fromJson(pqcEZ1b8kEO2 as Map<String, dynamic>))
        .toList();
    return tj8IPkqorDe(list: lzz8etcJ3oNN);
  }

  Map<String, dynamic> toJson() =>
      {'list': list.map((pX1PR3mYySo) => pX1PR3mYySo.toJson()).toList()};
}

class tVvxuhbJkv2z {
  final num age;
  final te4KEsnYHvz? backgroundWall;
  final String birth;
  final bool? call;
  final tP36Zkbuk3YA? charmLevel;
  final String countryCode;
  final String countryFlag;
  final String countryName;
  final String cv;
  final String description;
  final num gender;
  final num goodId;
  final twWR1YUsKVR? headFrame;
  final bool isOfficial;
  final bool isSendGreet;
  final bool isSocialAnchor;
  final num level;
  final String nick;
  final num onlineTs;
  final String portrait;
  final tCHWwbYgvts? roomCard;
  final tuhmjjOrazQ? roomFrame;
  final tCXmzQbed47j? soundPattern;
  final List<tl5wl9bJuLu2> titlePlaque;
  final num uid;
  final tU17ty2R3JS? vehicle;
  final t29NqdcVWqQ? wealthLevel;
  final tRX9qOgNg6q? clientShow; // 客户端展示状态

  tVvxuhbJkv2z({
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

  factory tVvxuhbJkv2z.fromJson(Map<String, dynamic> ppQES5bCKV1B) =>
      tVvxuhbJkv2z(
        age: ppQES5bCKV1B[_obfStr(<int>[
              169,
              138,
              95,
              243,
              64,
              142,
              10,
              172,
              158,
              93,
              224,
              195
            ], <int>[
              24,
              141,
              194
            ], <int>[
              166,
              82,
              177,
              167,
              254,
              55,
              188,
              71,
              174,
              89,
              91,
              12,
              232,
              98,
              74,
              82
            ])] as num? ??
            0,
        backgroundWall: ppQES5bCKV1B[_obfStr(<int>[
                  90,
                  198,
                  197,
                  149,
                  212,
                  4,
                  60,
                  135,
                  195,
                  94,
                  237,
                  25
                ], <int>[
                  190,
                  255,
                  231,
                  0,
                  253,
                  55,
                  227,
                  175,
                  3,
                  94,
                  203,
                  7,
                  252,
                  21,
                  124
                ], <int>[
                  125,
                  224,
                  28,
                  42,
                  175,
                  25,
                  74,
                  67,
                  111,
                  10,
                  14,
                  247,
                  28,
                  237,
                  169,
                  239
                ])] ==
                null
            ? null
            : te4KEsnYHvz.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                133,
                51,
                88,
                62,
                183,
                167,
                229,
                87,
                61,
                151,
                70,
                212
              ], <int>[
                163,
                114,
                155,
                243,
                103,
                71,
                87,
                25,
                218,
                97,
                84,
                27,
                99,
                241,
                153
              ], <int>[
                66,
                133,
                119,
                243,
                75,
                136,
                247,
                7,
                183,
                148,
                219,
                123,
                150,
                165,
                176,
                159
              ])] as Map<String, dynamic>),
        birth: (ppQES5bCKV1B[_obfStr(<int>[
              144,
              124,
              50,
              138,
              43,
              177,
              216,
              62,
              248,
              217,
              77,
              227
            ], <int>[
              81,
              151,
              156,
              241,
              195
            ], <int>[
              101,
              88,
              191,
              197,
              72,
              120,
              119,
              166,
              215,
              14,
              98,
              225,
              192,
              212,
              116,
              149
            ])] ??
            '') as String,
        call: ppQES5bCKV1B[_obfStr(<int>[
          144,
          51,
          223,
          74,
          40,
          177,
          23,
          187,
          4,
          5,
          15,
          168
        ], <int>[
          124,
          162,
          189,
          159
        ], <int>[
          239,
          69,
          195,
          243,
          173,
          223,
          3,
          141,
          192,
          247,
          202,
          115,
          211,
          86,
          196,
          151
        ])] as bool?,
        charmLevel: ppQES5bCKV1B[_obfStr(<int>[
                  169,
                  161,
                  189,
                  163,
                  8,
                  95,
                  186,
                  209,
                  103,
                  249,
                  246,
                  76
                ], <int>[
                  139,
                  107,
                  134,
                  129,
                  193,
                  178,
                  5,
                  139,
                  21,
                  164,
                  141
                ], <int>[
                  96,
                  72,
                  36,
                  103,
                  155,
                  175,
                  42,
                  184,
                  230,
                  159,
                  32,
                  44,
                  144,
                  20,
                  216,
                  225
                ])] ==
                null
            ? null
            : tP36Zkbuk3YA.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                133,
                223,
                201,
                250,
                212,
                190,
                33,
                187,
                239,
                156,
                54,
                69
              ], <int>[
                128,
                11,
                47,
                250,
                119,
                29,
                12,
                19,
                67,
                95,
                13
              ], <int>[
                198,
                138,
                199,
                4,
                170,
                128,
                211,
                232,
                48,
                62,
                83,
                38,
                125,
                115,
                63,
                226
              ])] as Map<String, dynamic>),
        countryCode: (ppQES5bCKV1B[_obfStr(<int>[
              37,
              214,
              75,
              191,
              248,
              125,
              136,
              99,
              113,
              231,
              184,
              210
            ], <int>[
              120,
              157,
              238,
              19,
              36,
              130,
              110,
              46,
              211,
              101,
              194,
              132
            ], <int>[
              133,
              68,
              55,
              217,
              136,
              195,
              6,
              31,
              138,
              15,
              180,
              32,
              85,
              87,
              221,
              64
            ])] ??
            '') as String,
        countryFlag: (ppQES5bCKV1B[_obfStr(<int>[
              248,
              34,
              76,
              113,
              216,
              22,
              255,
              188,
              85,
              63,
              135,
              174
            ], <int>[
              10,
              225,
              33,
              149,
              177,
              254,
              142,
              93,
              5,
              109,
              119,
              145
            ], <int>[
              81,
              207,
              255,
              102,
              210,
              77,
              195,
              219,
              50,
              135,
              71,
              219,
              63,
              16,
              75,
              122
            ])] ??
            '') as String,
        countryName: (ppQES5bCKV1B[_obfStr(<int>[
              8,
              212,
              24,
              87,
              218,
              171,
              55,
              111,
              164,
              142,
              130,
              8
            ], <int>[
              139,
              208,
              43,
              244,
              68,
              8,
              83,
              161,
              125,
              197,
              61,
              52
            ], <int>[
              142,
              250,
              94,
              25,
              128,
              58,
              3,
              103,
              55,
              165,
              88,
              2,
              128,
              167,
              242,
              197
            ])] ??
            '') as String,
        cv: (ppQES5bCKV1B[_obfStr(<int>[
              178,
              49,
              246,
              70,
              175,
              122,
              105,
              137,
              251,
              26,
              10,
              28
            ], <int>[
              129,
              176
            ], <int>[
              204,
              151,
              125,
              251,
              63,
              235,
              139,
              152,
              157,
              38,
              18,
              85,
              246,
              231,
              122,
              58
            ])] ??
            '') as String,
        description: (ppQES5bCKV1B[_obfStr(<int>[
              105,
              163,
              21,
              223,
              172,
              216,
              161,
              112,
              89,
              206,
              174,
              112
            ], <int>[
              247,
              110,
              112,
              44,
              7,
              62,
              209,
              67,
              65,
              128,
              148
            ], <int>[
              140,
              191,
              209,
              254,
              176,
              4,
              53,
              120,
              193,
              138,
              75,
              237,
              197,
              53,
              250,
              71
            ])] ??
            '') as String,
        gender: ppQES5bCKV1B[_obfStr(<int>[
              40,
              216,
              215,
              60,
              70,
              68,
              130,
              98,
              158,
              236,
              126,
              91
            ], <int>[
              90,
              5,
              255,
              97,
              96,
              255
            ], <int>[
              144,
              250,
              82,
              5,
              163,
              107,
              209,
              170,
              125,
              208,
              81,
              83,
              60,
              167,
              65,
              71
            ])] as num? ??
            0,
        goodId: ppQES5bCKV1B[_obfStr(<int>[
              198,
              158,
              87,
              35,
              174,
              145,
              4,
              114,
              13,
              112,
              234,
              241
            ], <int>[
              17,
              82,
              16,
              159,
              209,
              97,
              141
            ], <int>[
              69,
              96,
              140,
              137,
              57,
              227,
              82,
              137,
              153,
              3,
              143,
              136,
              110,
              246,
              178,
              77
            ])] as num? ??
            0,
        headFrame: ppQES5bCKV1B[_obfStr(<int>[
                  75,
                  91,
                  117,
                  160,
                  215,
                  49,
                  110,
                  26,
                  228,
                  246,
                  196,
                  135
                ], <int>[
                  91,
                  20,
                  199,
                  202,
                  46,
                  9,
                  131,
                  184,
                  91,
                  68
                ], <int>[
                  166,
                  130,
                  239,
                  231,
                  46,
                  135,
                  199,
                  128,
                  243,
                  76,
                  157,
                  178,
                  155,
                  43,
                  127,
                  132
                ])] ==
                null
            ? null
            : twWR1YUsKVR.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                37,
                98,
                245,
                131,
                154,
                149,
                119,
                255,
                23,
                94,
                10,
                62
              ], <int>[
                242,
                16,
                69,
                198,
                15,
                45,
                50,
                192,
                83,
                64
              ], <int>[
                23,
                155,
                93,
                236,
                132,
                65,
                94,
                248,
                184,
                73,
                159,
                77,
                134,
                194,
                87,
                243
              ])] as Map<String, dynamic>),
        isOfficial: (ppQES5bCKV1B[_obfStr(<int>[
              2,
              167,
              60,
              245,
              209,
              138,
              226,
              167,
              99,
              6,
              206,
              220
            ], <int>[
              207,
              185,
              7,
              206,
              68,
              233,
              166,
              230,
              232,
              202,
              163
            ], <int>[
              250,
              213,
              165,
              93,
              115,
              69,
              32,
              219,
              123,
              255,
              230,
              30,
              126,
              140,
              54,
              202
            ])] ??
            false) as bool,
        isSendGreet: (ppQES5bCKV1B[_obfStr(<int>[
              216,
              182,
              5,
              136,
              27,
              117,
              225,
              212,
              227,
              135,
              46,
              133
            ], <int>[
              150,
              144,
              42,
              40,
              250,
              158,
              76,
              204,
              141,
              209,
              215,
              177,
              201
            ], <int>[
              48,
              10,
              44,
              171,
              17,
              37,
              85,
              220,
              93,
              48,
              161,
              16,
              53,
              55,
              51,
              140
            ])] ??
            false) as bool,
        isSocialAnchor: (ppQES5bCKV1B[_obfStr(<int>[
              97,
              82,
              140,
              182,
              202,
              219,
              129,
              51,
              67,
              153,
              34,
              223
            ], <int>[
              193,
              106,
              39,
              34,
              201,
              236,
              234,
              20,
              115,
              211,
              30,
              122,
              124,
              244,
              20,
              138
            ], <int>[
              171,
              236,
              160,
              92,
              131,
              18,
              44,
              157,
              173,
              70,
              80,
              69,
              92,
              50,
              73,
              83
            ])] ??
            false) as bool,
        level: ppQES5bCKV1B[_obfStr(<int>[
              73,
              35,
              63,
              68,
              14,
              128,
              161,
              66,
              47,
              157,
              226,
              39
            ], <int>[
              180,
              103,
              129,
              32,
              93
            ], <int>[
              134,
              209,
              16,
              174,
              118,
              232,
              0,
              200,
              106,
              100,
              200,
              73,
              84,
              237,
              75,
              101
            ])] as num? ??
            0,
        nick: (ppQES5bCKV1B[_obfStr(<int>[
              149,
              116,
              169,
              93,
              192,
              154,
              180,
              59,
              185,
              45,
              27,
              230
            ], <int>[
              78,
              19,
              15,
              249
            ], <int>[
              113,
              38,
              113,
              98,
              214,
              67,
              172,
              15,
              210,
              141,
              124,
              254,
              36,
              26,
              166,
              146
            ])] ??
            '') as String,
        onlineTs: ppQES5bCKV1B[_obfStr(<int>[
              67,
              196,
              164,
              174,
              183,
              74,
              226,
              95,
              64,
              104,
              170,
              35
            ], <int>[
              129,
              205,
              71,
              211,
              65,
              172,
              175,
              219,
              10
            ], <int>[
              204,
              79,
              8,
              216,
              101,
              160,
              160,
              22,
              1,
              189,
              249,
              124,
              207,
              11,
              196,
              181
            ])] as num? ??
            0,
        portrait: (ppQES5bCKV1B[_obfStr(<int>[
              115,
              175,
              230,
              191,
              47,
              205,
              205,
              54,
              116,
              239,
              211,
              156
            ], <int>[
              210,
              137,
              116,
              48,
              216,
              117,
              120,
              244
            ], <int>[
              74,
              247,
              101,
              22,
              212,
              195,
              241,
              148,
              185,
              134,
              153,
              103,
              237,
              156,
              81,
              12
            ])] ??
            '') as String,
        roomCard: ppQES5bCKV1B[_obfStr(<int>[
                  12,
                  177,
                  134,
                  223,
                  170,
                  170,
                  80,
                  0,
                  58,
                  187,
                  202,
                  90
                ], <int>[
                  200,
                  247,
                  28,
                  27,
                  106,
                  175,
                  216,
                  88,
                  76
                ], <int>[
                  144,
                  4,
                  164,
                  193,
                  31,
                  46,
                  235,
                  228,
                  109,
                  215,
                  139,
                  30,
                  237,
                  49,
                  59,
                  150
                ])] ==
                null
            ? null
            : tCHWwbYgvts.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                62,
                170,
                172,
                12,
                19,
                14,
                47,
                80,
                97,
                14,
                196,
                235
              ], <int>[
                168,
                100,
                147,
                16,
                74,
                153,
                187,
                137,
                118
              ], <int>[
                161,
                44,
                62,
                32,
                172,
                27,
                149,
                25,
                157,
                127,
                215,
                62,
                179,
                101,
                240,
                33
              ])] as Map<String, dynamic>),
        roomFrame: ppQES5bCKV1B[_obfStr(<int>[
                  175,
                  179,
                  156,
                  150,
                  78,
                  28,
                  222,
                  36,
                  186,
                  58,
                  18,
                  206
                ], <int>[
                  0,
                  130,
                  3,
                  129,
                  90,
                  104,
                  63,
                  180,
                  163,
                  219
                ], <int>[
                  246,
                  130,
                  221,
                  63,
                  5,
                  167,
                  249,
                  17,
                  38,
                  110,
                  162,
                  171,
                  10,
                  179,
                  57,
                  255
                ])] ==
                null
            ? null
            : tuhmjjOrazQ.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                13,
                196,
                39,
                52,
                196,
                231,
                61,
                198,
                192,
                48,
                48,
                30
              ], <int>[
                25,
                112,
                2,
                43,
                231,
                91,
                6,
                117,
                173,
                122
              ], <int>[
                65,
                203,
                31,
                222,
                217,
                4,
                26,
                124,
                235,
                18,
                141,
                19,
                66,
                44,
                10,
                67
              ])] as Map<String, dynamic>),
        soundPattern: ppQES5bCKV1B[_obfStr(<int>[
                  233,
                  125,
                  98,
                  160,
                  56,
                  10,
                  119,
                  217,
                  4,
                  99,
                  206,
                  194
                ], <int>[
                  196,
                  0,
                  185,
                  88,
                  240,
                  5,
                  153,
                  126,
                  149,
                  230,
                  160,
                  184,
                  218
                ], <int>[
                  174,
                  96,
                  255,
                  65,
                  99,
                  111,
                  104,
                  107,
                  187,
                  73,
                  51,
                  62,
                  250,
                  101,
                  130,
                  238
                ])] ==
                null
            ? null
            : tCXmzQbed47j.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                40,
                71,
                123,
                217,
                39,
                215,
                33,
                184,
                228,
                82,
                109,
                200
              ], <int>[
                171,
                95,
                255,
                97,
                188,
                51,
                36,
                7,
                28,
                37,
                4,
                138,
                114
              ], <int>[
                190,
                155,
                123,
                37,
                88,
                33,
                70,
                179,
                112,
                9,
                140,
                41,
                215,
                99,
                46,
                74
              ])] as Map<String, dynamic>),
        titlePlaque: (ppQES5bCKV1B[_obfStr(<int>[
                  178,
                  130,
                  56,
                  68,
                  48,
                  33,
                  157,
                  156,
                  81,
                  251,
                  246,
                  234
                ], <int>[
                  135,
                  40,
                  67,
                  67,
                  246,
                  152,
                  169,
                  244,
                  56,
                  211,
                  3,
                  103
                ], <int>[
                  160,
                  82,
                  130,
                  10,
                  63,
                  24,
                  199,
                  195,
                  214,
                  143,
                  94,
                  183,
                  210,
                  109,
                  101,
                  52
                ])] as List<dynamic>? ??
                [])
            .map((pMC1GjOWpiZ) =>
                tl5wl9bJuLu2.fromJson(pMC1GjOWpiZ as Map<String, dynamic>))
            .toList(),
        uid: ppQES5bCKV1B[_obfStr(<int>[
              235,
              0,
              136,
              249,
              244,
              91,
              188,
              226,
              176,
              193,
              229,
              149
            ], <int>[
              184,
              156,
              188
            ], <int>[
              188,
              108,
              114,
              42,
              79,
              208,
              98,
              195,
              28,
              51,
              69,
              197,
              11,
              255,
              207,
              90
            ])] as num? ??
            0,
        vehicle: ppQES5bCKV1B[_obfStr(<int>[
                  41,
                  125,
                  208,
                  114,
                  246,
                  120,
                  136,
                  130,
                  205,
                  154,
                  57,
                  113
                ], <int>[
                  110,
                  211,
                  224,
                  110,
                  92,
                  104,
                  150
                ], <int>[
                  152,
                  51,
                  241,
                  223,
                  13,
                  249,
                  140,
                  150,
                  255,
                  5,
                  23,
                  215,
                  81,
                  1,
                  47,
                  208
                ])] ==
                null
            ? null
            : tU17ty2R3JS.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                208,
                102,
                143,
                148,
                120,
                153,
                25,
                107,
                76,
                188,
                55,
                64
              ], <int>[
                226,
                122,
                136,
                170,
                9,
                26,
                203
              ], <int>[
                216,
                96,
                47,
                132,
                221,
                162,
                172,
                170,
                192,
                0,
                189,
                134,
                134,
                102,
                144,
                253
              ])] as Map<String, dynamic>),
        wealthLevel: ppQES5bCKV1B[_obfStr(<int>[
                  164,
                  137,
                  213,
                  26,
                  35,
                  162,
                  220,
                  230,
                  252,
                  86,
                  148,
                  150
                ], <int>[
                  69,
                  173,
                  205,
                  245,
                  51,
                  45,
                  191,
                  65,
                  85,
                  95,
                  224,
                  109
                ], <int>[
                  195,
                  231,
                  181,
                  162,
                  219,
                  95,
                  96,
                  98,
                  224,
                  45,
                  118,
                  146,
                  181,
                  209,
                  54,
                  107
                ])] ==
                null
            ? null
            : t29NqdcVWqQ.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                93,
                198,
                126,
                180,
                13,
                83,
                159,
                30,
                43,
                21,
                18,
                150
              ], <int>[
                154,
                141,
                224,
                222,
                90,
                117,
                148,
                83,
                134,
                45,
                61,
                54
              ], <int>[
                35,
                52,
                182,
                245,
                64,
                7,
                144,
                69,
                228,
                41,
                15,
                111,
                110,
                182,
                0,
                102
              ])] as Map<String, dynamic>),
        clientShow: ppQES5bCKV1B[_obfStr(<int>[
                  32,
                  107,
                  201,
                  4,
                  61,
                  167,
                  159,
                  237,
                  48,
                  249,
                  111,
                  248
                ], <int>[
                  36,
                  47,
                  236,
                  49,
                  235,
                  241,
                  57,
                  93,
                  169,
                  97,
                  165
                ], <int>[
                  51,
                  67,
                  137,
                  36,
                  14,
                  201,
                  114,
                  188,
                  148,
                  32,
                  115,
                  117,
                  107,
                  254,
                  9,
                  250
                ])] ==
                null
            ? null
            : tRX9qOgNg6q.fromJson(ppQES5bCKV1B[_obfStr(<int>[
                131,
                167,
                25,
                180,
                218,
                109,
                127,
                104,
                65,
                160,
                92,
                137
              ], <int>[
                41,
                177,
                186,
                169,
                172,
                64,
                113,
                57,
                138,
                139,
                223
              ], <int>[
                145,
                197,
                140,
                210,
                51,
                87,
                42,
                96,
                14,
                206,
                175,
                166,
                221,
                220,
                86,
                79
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
            titlePlaque.map((pP9BV8bMcVAb) => pP9BV8bMcVAb.toJson()).toList(),
        'uid': uid,
        'vehicle': vehicle?.toJson(),
        'wealth_level': wealthLevel?.toJson(),
        'client_show': clientShow?.toJson(),
      };
}

// StatusClientShow 已抽离至 status_models.dart

class te4KEsnYHvz {
  final num effectType;
  final String name;
  final String previewUrl;
  final tB2vWHTYmym? resExtObj;
  final num resId;
  final num resImgType;
  final tDaXrobrf280? resName;
  final String url;

  te4KEsnYHvz({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory te4KEsnYHvz.fromJson(Map<String, dynamic> pSbY1SbsVnQgb) =>
      te4KEsnYHvz(
        effectType: pSbY1SbsVnQgb[_obfStr(<int>[
              102,
              222,
              157,
              21,
              41,
              85,
              9,
              255,
              7,
              251,
              133,
              128
            ], <int>[
              51,
              81,
              196,
              16,
              83,
              203,
              5,
              25,
              219,
              220,
              213
            ], <int>[
              128,
              8,
              147,
              237,
              156,
              177,
              40,
              3,
              151,
              70,
              86,
              87,
              124,
              146,
              76,
              56
            ])] as num? ??
            0,
        name: (pSbY1SbsVnQgb[_obfStr(<int>[
              33,
              233,
              5,
              205,
              98,
              4,
              1,
              56,
              75,
              38,
              90,
              106
            ], <int>[
              11,
              46,
              173,
              10
            ], <int>[
              54,
              34,
              183,
              95,
              69,
              174,
              34,
              60,
              145,
              85,
              14,
              177,
              174,
              0,
              68,
              29
            ])] ??
            '') as String,
        previewUrl: (pSbY1SbsVnQgb[_obfStr(<int>[
              136,
              72,
              230,
              112,
              130,
              128,
              241,
              60,
              39,
              224,
              9,
              102
            ], <int>[
              150,
              112,
              123,
              173,
              141,
              221,
              148,
              143,
              86,
              95,
              175
            ], <int>[
              70,
              252,
              235,
              220,
              103,
              198,
              160,
              253,
              25,
              10,
              150,
              181,
              97,
              117,
              208,
              164
            ])] ??
            '') as String,
        resExtObj: pSbY1SbsVnQgb[_obfStr(<int>[
                  210,
                  212,
                  225,
                  183,
                  93,
                  227,
                  216,
                  237,
                  52,
                  194,
                  9,
                  75
                ], <int>[
                  224,
                  81,
                  243,
                  161,
                  170,
                  197,
                  234,
                  226,
                  142,
                  98,
                  102
                ], <int>[
                  164,
                  59,
                  198,
                  28,
                  29,
                  7,
                  59,
                  57,
                  69,
                  207,
                  139,
                  96,
                  209,
                  207,
                  34,
                  163
                ])] ==
                null
            ? null
            : tB2vWHTYmym.fromJson(pSbY1SbsVnQgb[_obfStr(<int>[
                194,
                228,
                103,
                194,
                175,
                169,
                170,
                42,
                95,
                171,
                236,
                147
              ], <int>[
                213,
                134,
                30,
                49,
                48,
                247,
                107,
                43,
                243,
                97,
                54
              ], <int>[
                153,
                1,
                217,
                126,
                217,
                125,
                117,
                20,
                137,
                164,
                134,
                123,
                165,
                248,
                171,
                95
              ])] as Map<String, dynamic>),
        resId: pSbY1SbsVnQgb[_obfStr(<int>[
              142,
              86,
              187,
              172,
              157,
              105,
              33,
              153,
              52,
              51,
              34,
              166
            ], <int>[
              184,
              211,
              255,
              52,
              112,
              232
            ], <int>[
              215,
              94,
              161,
              190,
              174,
              2,
              235,
              83,
              97,
              253,
              24,
              113,
              127,
              106,
              136,
              52
            ])] as num? ??
            0,
        resImgType: pSbY1SbsVnQgb[_obfStr(<int>[
              255,
              70,
              164,
              175,
              255,
              115,
              39,
              193,
              39,
              130,
              78,
              73
            ], <int>[
              214,
              37,
              240,
              126,
              184,
              150,
              239,
              61,
              71,
              106,
              248,
              215
            ], <int>[
              167,
              30,
              96,
              79,
              233,
              157,
              84,
              61,
              87,
              228,
              174,
              111,
              198,
              193,
              68,
              193
            ])] as num? ??
            0,
        resName: pSbY1SbsVnQgb[_obfStr(<int>[
                  170,
                  226,
                  17,
                  109,
                  124,
                  243,
                  105,
                  246,
                  197,
                  150,
                  136,
                  202
                ], <int>[
                  102,
                  3,
                  1,
                  252,
                  109,
                  205,
                  205,
                  245
                ], <int>[
                  102,
                  11,
                  220,
                  253,
                  215,
                  179,
                  39,
                  68,
                  197,
                  210,
                  186,
                  174,
                  214,
                  44,
                  211,
                  101
                ])] ==
                null
            ? null
            : tDaXrobrf280.fromJson(pSbY1SbsVnQgb[_obfStr(<int>[
                214,
                33,
                111,
                172,
                71,
                219,
                148,
                106,
                106,
                133,
                46,
                138
              ], <int>[
                17,
                176,
                20,
                141,
                232,
                212,
                72,
                34
              ], <int>[
                50,
                128,
                197,
                221,
                74,
                218,
                35,
                145,
                19,
                144,
                216,
                93,
                168,
                169,
                134,
                25
              ])] as Map<String, dynamic>),
        url: (pSbY1SbsVnQgb[_obfStr(<int>[
              248,
              252,
              215,
              163,
              178,
              234,
              56,
              210,
              59,
              189,
              128,
              58
            ], <int>[
              114,
              48,
              95
            ], <int>[
              112,
              134,
              88,
              28,
              77,
              35,
              220,
              50,
              15,
              117,
              130,
              100,
              144,
              44,
              170,
              28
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

class tB2vWHTYmym {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tB2vWHTYmym({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tB2vWHTYmym.fromJson(Map<String, dynamic> p2QmpspPwrR) => tB2vWHTYmym(
        floatingScreenBottomPic: (p2QmpspPwrR[_obfStr(<int>[
              42,
              229,
              181,
              156,
              65,
              48,
              220,
              253,
              214,
              188,
              13,
              34
            ], <int>[
              91,
              47,
              134,
              80,
              80,
              227,
              158,
              34,
              79,
              111,
              230,
              204,
              155,
              205,
              22,
              42,
              64,
              205,
              129,
              87,
              114,
              209,
              118,
              195,
              28,
              23
            ], <int>[
              219,
              47,
              149,
              2,
              216,
              161,
              3,
              184,
              181,
              65,
              68,
              248,
              17,
              165,
              6,
              187
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p2QmpspPwrR[_obfStr(<int>[
              9,
              90,
              54,
              77,
              235,
              219,
              223,
              62,
              144,
              221,
              77,
              215
            ], <int>[
              77,
              166,
              185,
              129,
              30,
              237,
              45,
              115,
              120,
              159,
              117,
              140,
              189,
              212,
              186,
              18,
              189,
              246,
              65,
              212,
              73,
              46,
              173,
              56,
              0,
              30,
              210,
              40,
              175,
              146,
              231
            ], <int>[
              47,
              238,
              21,
              123,
              205,
              195,
              254,
              125,
              125,
              219,
              142,
              79,
              38,
              168,
              125,
              248
            ])] ??
            '') as String,
        floatingScreenNickColor: (p2QmpspPwrR[_obfStr(<int>[
              160,
              189,
              202,
              105,
              109,
              116,
              71,
              16,
              91,
              148,
              207,
              155
            ], <int>[
              191,
              57,
              242,
              71,
              151,
              89,
              245,
              9,
              204,
              168,
              80,
              27,
              227,
              22,
              194,
              24,
              187,
              22,
              25,
              47,
              51,
              68,
              53,
              199,
              128,
              111
            ], <int>[
              46,
              1,
              65,
              216,
              34,
              112,
              204,
              63,
              132,
              251,
              104,
              236,
              123,
              30,
              118,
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

class tDaXrobrf280 {
  final String ar;
  final String en;
  final String zh;

  tDaXrobrf280({required this.ar, required this.en, required this.zh});

  factory tDaXrobrf280.fromJson(Map<String, dynamic> pn6MKNoE9N4) =>
      tDaXrobrf280(
        ar: (pn6MKNoE9N4[_obfStr(<int>[
              200,
              233,
              189,
              123,
              201,
              242,
              152,
              22,
              29,
              178,
              27,
              230
            ], <int>[
              253,
              208
            ], <int>[
              236,
              132,
              124,
              190,
              175,
              2,
              75,
              166,
              142,
              122,
              124,
              171,
              95,
              33,
              18,
              43
            ])] ??
            '') as String,
        en: (pn6MKNoE9N4[_obfStr(<int>[
              147,
              98,
              118,
              31,
              44,
              120,
              83,
              109,
              214,
              130,
              91,
              114
            ], <int>[
              125,
              193
            ], <int>[
              18,
              48,
              250,
              2,
              254,
              35,
              199,
              123,
              184,
              186,
              74,
              60,
              218,
              69,
              57,
              10
            ])] ??
            '') as String,
        zh: (pn6MKNoE9N4[_obfStr(<int>[
              215,
              218,
              13,
              149,
              4,
              12,
              58,
              41,
              21,
              19,
              158,
              228
            ], <int>[
              128,
              180
            ], <int>[
              223,
              1,
              201,
              13,
              16,
              108,
              53,
              0,
              80,
              240,
              171,
              145,
              136,
              71,
              106,
              82
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tP36Zkbuk3YA {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  tP36Zkbuk3YA({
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

  factory tP36Zkbuk3YA.fromJson(Map<String, dynamic> pXaZJBbkObi0) =>
      tP36Zkbuk3YA(
        currentLevelMax: pXaZJBbkObi0[_obfStr(<int>[
              112,
              77,
              151,
              96,
              128,
              178,
              9,
              209,
              105,
              227,
              221,
              58
            ], <int>[
              113,
              104,
              108,
              74,
              21,
              166,
              190,
              142,
              179,
              193,
              61,
              169,
              238,
              5,
              21,
              21,
              92
            ], <int>[
              231,
              118,
              212,
              135,
              212,
              221,
              55,
              78,
              169,
              41,
              212,
              94,
              115,
              12,
              130,
              27
            ])] as num? ??
            0,
        currentLevelMin: pXaZJBbkObi0[_obfStr(<int>[
              48,
              249,
              81,
              236,
              81,
              3,
              23,
              182,
              37,
              193,
              77,
              37
            ], <int>[
              17,
              146,
              194,
              57,
              93,
              35,
              227,
              155,
              219,
              245,
              156,
              232,
              141,
              160,
              116,
              16,
              181
            ], <int>[
              51,
              51,
              29,
              229,
              8,
              2,
              210,
              125,
              27,
              45,
              144,
              231,
              58,
              228,
              185,
              170
            ])] as num? ??
            0,
        currentValue: pXaZJBbkObi0[_obfStr(<int>[
              222,
              32,
              182,
              160,
              26,
              72,
              51,
              67,
              123,
              87,
              81,
              91
            ], <int>[
              192,
              58,
              159,
              253,
              183,
              185,
              77,
              194,
              128,
              129,
              131,
              175,
              104
            ], <int>[
              91,
              60,
              243,
              171,
              244,
              228,
              119,
              179,
              38,
              27,
              223,
              231,
              220,
              2,
              8,
              237
            ])] as num? ??
            0,
        distanceNext: pXaZJBbkObi0[_obfStr(<int>[
              236,
              149,
              201,
              4,
              91,
              73,
              237,
              39,
              209,
              251,
              209,
              37
            ], <int>[
              224,
              246,
              173,
              173,
              237,
              92,
              122,
              201,
              193,
              4,
              79,
              163,
              194
            ], <int>[
              54,
              24,
              177,
              139,
              203,
              126,
              94,
              50,
              118,
              136,
              250,
              75,
              36,
              84,
              210,
              64
            ])] as num? ??
            0,
        level: pXaZJBbkObi0[_obfStr(<int>[
              22,
              114,
              216,
              39,
              72,
              34,
              243,
              195,
              178,
              32,
              136,
              16
            ], <int>[
              138,
              228,
              203,
              165,
              57
            ], <int>[
              174,
              121,
              229,
              191,
              125,
              16,
              67,
              175,
              111,
              123,
              93,
              247,
              56,
              61,
              52,
              124
            ])] as num? ??
            0,
        levelBackground: (pXaZJBbkObi0[_obfStr(<int>[
              245,
              129,
              82,
              0,
              238,
              128,
              202,
              101,
              169,
              51,
              89,
              63
            ], <int>[
              156,
              68,
              151,
              140,
              216,
              201,
              169,
              103,
              45,
              135,
              141,
              216,
              93,
              191,
              43,
              95
            ], <int>[
              7,
              169,
              160,
              126,
              77,
              74,
              234,
              215,
              136,
              185,
              204,
              5,
              27,
              159,
              220,
              158
            ])] ??
            '') as String,
        levelIcon: (pXaZJBbkObi0[_obfStr(<int>[
              144,
              48,
              68,
              170,
              28,
              110,
              118,
              192,
              159,
              50,
              81,
              65
            ], <int>[
              15,
              52,
              163,
              210,
              124,
              136,
              126,
              196,
              110,
              61
            ], <int>[
              198,
              25,
              120,
              36,
              229,
              111,
              47,
              255,
              213,
              145,
              70,
              154,
              213,
              129,
              150,
              205
            ])] ??
            '') as String,
        levelLabel: (pXaZJBbkObi0[_obfStr(<int>[
              20,
              249,
              165,
              139,
              103,
              251,
              71,
              230,
              35,
              78,
              245,
              139
            ], <int>[
              106,
              181,
              92,
              123,
              99,
              169,
              189,
              228,
              72,
              145,
              200
            ], <int>[
              5,
              3,
              36,
              167,
              75,
              23,
              53,
              121,
              146,
              100,
              36,
              114,
              249,
              149,
              143,
              236
            ])] ??
            '') as String,
        uid: pXaZJBbkObi0[_obfStr(<int>[
              250,
              40,
              45,
              175,
              241,
              52,
              39,
              242,
              205,
              20,
              40,
              172
            ], <int>[
              228,
              186,
              121
            ], <int>[
              29,
              21,
              38,
              114,
              24,
              248,
              140,
              213,
              209,
              27,
              143,
              104,
              223,
              40,
              240,
              158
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

class twWR1YUsKVR {
  final num effectType;
  final String name;
  final String previewUrl;
  final twFa9SbteYMg? resExtObj;
  final num resId;
  final num resImgType;
  final t5pI783FLAe? resName;
  final String url;

  twWR1YUsKVR({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory twWR1YUsKVR.fromJson(Map<String, dynamic> pEw4wmbMoZtm) =>
      twWR1YUsKVR(
        effectType: pEw4wmbMoZtm[_obfStr(<int>[
              54,
              29,
              17,
              165,
              131,
              60,
              20,
              125,
              115,
              40,
              205,
              14
            ], <int>[
              81,
              97,
              195,
              175,
              213,
              157,
              203,
              26,
              213,
              192,
              36
            ], <int>[
              141,
              176,
              37,
              71,
              97,
              122,
              67,
              57,
              114,
              26,
              184,
              17,
              4,
              118,
              248,
              97
            ])] as num? ??
            0,
        name: (pEw4wmbMoZtm[_obfStr(<int>[
              106,
              255,
              149,
              180,
              42,
              9,
              222,
              52,
              232,
              173,
              169,
              151
            ], <int>[
              156,
              87,
              153,
              98
            ], <int>[
              213,
              23,
              42,
              252,
              194,
              186,
              173,
              252,
              16,
              48,
              5,
              133,
              196,
              86,
              100,
              209
            ])] ??
            '') as String,
        previewUrl: (pEw4wmbMoZtm[_obfStr(<int>[
              136,
              161,
              178,
              139,
              84,
              39,
              227,
              142,
              81,
              161,
              184,
              202
            ], <int>[
              50,
              12,
              156,
              18,
              64,
              166,
              179,
              141,
              38,
              106,
              171
            ], <int>[
              221,
              119,
              45,
              218,
              20,
              32,
              169,
              240,
              215,
              47,
              6,
              231,
              101,
              200,
              233,
              28
            ])] ??
            '') as String,
        resExtObj: pEw4wmbMoZtm[_obfStr(<int>[
                  59,
                  186,
                  67,
                  0,
                  164,
                  55,
                  18,
                  68,
                  72,
                  23,
                  243,
                  33
                ], <int>[
                  233,
                  200,
                  194,
                  114,
                  128,
                  14,
                  182,
                  54,
                  219,
                  221,
                  162
                ], <int>[
                  79,
                  120,
                  157,
                  74,
                  63,
                  16,
                  174,
                  24,
                  131,
                  202,
                  145,
                  30,
                  51,
                  143,
                  24,
                  173
                ])] ==
                null
            ? null
            : twFa9SbteYMg.fromJson(pEw4wmbMoZtm[_obfStr(<int>[
                132,
                132,
                25,
                133,
                123,
                40,
                85,
                47,
                155,
                166,
                8,
                132
              ], <int>[
                120,
                39,
                174,
                9,
                144,
                215,
                221,
                180,
                48,
                101,
                170
              ], <int>[
                207,
                244,
                81,
                24,
                143,
                23,
                165,
                201,
                232,
                114,
                73,
                24,
                98,
                117,
                201,
                220
              ])] as Map<String, dynamic>),
        resId: pEw4wmbMoZtm[_obfStr(<int>[
              8,
              39,
              248,
              10,
              87,
              114,
              106,
              207,
              42,
              237,
              24,
              173
            ], <int>[
              168,
              72,
              250,
              161,
              15,
              200
            ], <int>[
              24,
              226,
              140,
              90,
              73,
              193,
              49,
              60,
              250,
              29,
              66,
              2,
              79,
              194,
              88,
              25
            ])] as num? ??
            0,
        resImgType: pEw4wmbMoZtm[_obfStr(<int>[
              198,
              178,
              133,
              18,
              21,
              31,
              11,
              208,
              234,
              255,
              255,
              70
            ], <int>[
              91,
              18,
              251,
              127,
              28,
              24,
              221,
              29,
              21,
              217,
              72,
              61
            ], <int>[
              62,
              1,
              178,
              10,
              4,
              239,
              227,
              254,
              213,
              120,
              166,
              206,
              29,
              55,
              28,
              86
            ])] as num? ??
            0,
        resName: pEw4wmbMoZtm[_obfStr(<int>[
                  59,
                  12,
                  189,
                  7,
                  166,
                  62,
                  230,
                  34,
                  199,
                  207,
                  138,
                  93
                ], <int>[
                  152,
                  234,
                  122,
                  48,
                  3,
                  132,
                  136,
                  183
                ], <int>[
                  175,
                  251,
                  47,
                  178,
                  244,
                  17,
                  186,
                  102,
                  66,
                  176,
                  134,
                  178,
                  124,
                  23,
                  151,
                  98
                ])] ==
                null
            ? null
            : t5pI783FLAe.fromJson(pEw4wmbMoZtm[_obfStr(<int>[
                211,
                70,
                94,
                101,
                55,
                105,
                136,
                151,
                77,
                153,
                28,
                217
              ], <int>[
                168,
                38,
                210,
                214,
                158,
                101,
                243,
                205
              ], <int>[
                150,
                63,
                22,
                179,
                26,
                17,
                119,
                32,
                30,
                161,
                37,
                21,
                198,
                195,
                229,
                105
              ])] as Map<String, dynamic>),
        url: (pEw4wmbMoZtm[_obfStr(<int>[
              200,
              141,
              52,
              53,
              65,
              28,
              100,
              69,
              78,
              7,
              75,
              4
            ], <int>[
              200,
              239,
              5
            ], <int>[
              193,
              52,
              126,
              181,
              5,
              203,
              106,
              38,
              49,
              114,
              86,
              147,
              64,
              126,
              124,
              38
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

class twFa9SbteYMg {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  twFa9SbteYMg({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory twFa9SbteYMg.fromJson(Map<String, dynamic> pFYt1nHg16D) =>
      twFa9SbteYMg(
        floatingScreenBottomPic: (pFYt1nHg16D[_obfStr(<int>[
              141,
              185,
              152,
              255,
              114,
              248,
              45,
              161,
              164,
              214,
              47,
              156
            ], <int>[
              187,
              57,
              99,
              147,
              233,
              113,
              27,
              148,
              223,
              184,
              16,
              34,
              24,
              175,
              79,
              12,
              199,
              194,
              244,
              254,
              155,
              244,
              227,
              187,
              150,
              155
            ], <int>[
              168,
              30,
              62,
              33,
              143,
              112,
              76,
              136,
              249,
              46,
              218,
              159,
              232,
              30,
              86,
              35
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pFYt1nHg16D[_obfStr(<int>[
              225,
              117,
              116,
              117,
              72,
              170,
              152,
              230,
              254,
              11,
              19,
              111
            ], <int>[
              176,
              99,
              49,
              125,
              140,
              121,
              196,
              112,
              82,
              73,
              100,
              38,
              10,
              79,
              225,
              45,
              4,
              238,
              207,
              69,
              200,
              231,
              88,
              97,
              232,
              223,
              125,
              54,
              56,
              189,
              53
            ], <int>[
              74,
              214,
              247,
              145,
              95,
              35,
              231,
              46,
              48,
              2,
              146,
              111,
              9,
              124,
              179,
              26
            ])] ??
            '') as String,
        floatingScreenNickColor: (pFYt1nHg16D[_obfStr(<int>[
              16,
              15,
              250,
              173,
              3,
              66,
              155,
              164,
              196,
              127,
              73,
              19
            ], <int>[
              155,
              48,
              250,
              170,
              69,
              209,
              191,
              175,
              190,
              196,
              205,
              130,
              49,
              142,
              244,
              111,
              194,
              171,
              115,
              187,
              208,
              92,
              155,
              96,
              160,
              92
            ], <int>[
              107,
              167,
              29,
              185,
              168,
              147,
              75,
              157,
              106,
              30,
              52,
              8,
              8,
              191,
              144,
              198
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class t5pI783FLAe {
  final String ar;
  final String en;
  final String zh;

  t5pI783FLAe({required this.ar, required this.en, required this.zh});

  factory t5pI783FLAe.fromJson(Map<String, dynamic> pMvtM9b4B4wF) =>
      t5pI783FLAe(
        ar: (pMvtM9b4B4wF[_obfStr(<int>[
              147,
              68,
              53,
              148,
              129,
              34,
              235,
              129,
              227,
              58,
              239,
              4
            ], <int>[
              239,
              106
            ], <int>[
              48,
              183,
              127,
              116,
              167,
              234,
              80,
              16,
              40,
              125,
              136,
              249,
              213,
              90,
              6,
              86
            ])] ??
            '') as String,
        en: (pMvtM9b4B4wF[_obfStr(<int>[
              161,
              2,
              79,
              95,
              17,
              194,
              133,
              2,
              133,
              77,
              126,
              106
            ], <int>[
              100,
              128
            ], <int>[
              52,
              45,
              108,
              63,
              253,
              168,
              83,
              165,
              168,
              12,
              194,
              173,
              191,
              125,
              33,
              38
            ])] ??
            '') as String,
        zh: (pMvtM9b4B4wF[_obfStr(<int>[
              139,
              211,
              87,
              124,
              44,
              118,
              113,
              76,
              116,
              231,
              189,
              158
            ], <int>[
              57,
              76
            ], <int>[
              108,
              108,
              175,
              181,
              223,
              109,
              173,
              245,
              178,
              86,
              18,
              194,
              204,
              250,
              140,
              225
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tCHWwbYgvts {
  final num effectType;
  final String name;
  final String previewUrl;
  final tudtPmcKjDps? resExtObj;
  final num resId;
  final num resImgType;
  final tK6NGhbhd8ZG? resName;
  final String url;

  tCHWwbYgvts({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tCHWwbYgvts.fromJson(Map<String, dynamic> ptuVZ3bBCrZ9) =>
      tCHWwbYgvts(
        effectType: ptuVZ3bBCrZ9[_obfStr(<int>[
              171,
              83,
              92,
              56,
              222,
              255,
              118,
              177,
              145,
              10,
              113,
              185
            ], <int>[
              22,
              67,
              20,
              129,
              65,
              212,
              117,
              151,
              252,
              153,
              33
            ], <int>[
              255,
              185,
              71,
              48,
              171,
              13,
              57,
              88,
              63,
              168,
              201,
              35,
              121,
              188,
              114,
              51
            ])] as num? ??
            0,
        name: (ptuVZ3bBCrZ9[_obfStr(<int>[
              10,
              37,
              44,
              210,
              218,
              82,
              117,
              145,
              83,
              250,
              72,
              179
            ], <int>[
              201,
              186,
              139,
              137
            ], <int>[
              247,
              56,
              135,
              121,
              76,
              139,
              202,
              62,
              6,
              217,
              154,
              147,
              0,
              16,
              209,
              57
            ])] ??
            '') as String,
        previewUrl: (ptuVZ3bBCrZ9[_obfStr(<int>[
              12,
              6,
              218,
              42,
              229,
              85,
              63,
              245,
              55,
              166,
              109,
              213
            ], <int>[
              254,
              179,
              80,
              19,
              223,
              158,
              73,
              37,
              128,
              66,
              222
            ], <int>[
              140,
              147,
              137,
              218,
              139,
              46,
              50,
              224,
              190,
              165,
              224,
              57,
              245,
              182,
              23,
              245
            ])] ??
            '') as String,
        resExtObj: ptuVZ3bBCrZ9[_obfStr(<int>[
                  108,
                  59,
                  58,
                  125,
                  124,
                  205,
                  105,
                  211,
                  43,
                  120,
                  5,
                  148
                ], <int>[
                  166,
                  12,
                  54,
                  108,
                  240,
                  0,
                  98,
                  217,
                  223,
                  73,
                  21
                ], <int>[
                  63,
                  192,
                  48,
                  151,
                  178,
                  221,
                  90,
                  251,
                  250,
                  111,
                  22,
                  15,
                  224,
                  151,
                  88,
                  12
                ])] ==
                null
            ? null
            : tudtPmcKjDps.fromJson(ptuVZ3bBCrZ9[_obfStr(<int>[
                73,
                96,
                154,
                207,
                77,
                237,
                194,
                241,
                196,
                82,
                80,
                59
              ], <int>[
                55,
                78,
                133,
                70,
                181,
                170,
                244,
                75,
                165,
                135,
                75
              ], <int>[
                76,
                151,
                175,
                88,
                254,
                116,
                168,
                114,
                87,
                141,
                231,
                97,
                42,
                244,
                115,
                146
              ])] as Map<String, dynamic>),
        resId: ptuVZ3bBCrZ9[_obfStr(<int>[
              235,
              99,
              33,
              119,
              228,
              206,
              21,
              204,
              66,
              213,
              174,
              130
            ], <int>[
              89,
              47,
              131,
              103,
              77,
              27
            ], <int>[
              21,
              133,
              180,
              209,
              58,
              158,
              200,
              17,
              179,
              67,
              118,
              249,
              144,
              74,
              158,
              21
            ])] as num? ??
            0,
        resImgType: ptuVZ3bBCrZ9[_obfStr(<int>[
              120,
              8,
              202,
              92,
              110,
              189,
              158,
              34,
              94,
              79,
              38,
              97
            ], <int>[
              171,
              211,
              198,
              138,
              104,
              95,
              120,
              62,
              223,
              238,
              150,
              210
            ], <int>[
              103,
              51,
              124,
              230,
              72,
              130,
              18,
              42,
              126,
              213,
              170,
              2,
              145,
              223,
              177,
              82
            ])] as num? ??
            0,
        resName: ptuVZ3bBCrZ9[_obfStr(<int>[
                  117,
                  60,
                  73,
                  87,
                  94,
                  41,
                  239,
                  114,
                  66,
                  248,
                  200,
                  9
                ], <int>[
                  117,
                  64,
                  16,
                  140,
                  169,
                  249,
                  96,
                  84
                ], <int>[
                  69,
                  23,
                  130,
                  187,
                  28,
                  83,
                  147,
                  154,
                  254,
                  119,
                  30,
                  62,
                  107,
                  53,
                  60,
                  50
                ])] ==
                null
            ? null
            : tK6NGhbhd8ZG.fromJson(ptuVZ3bBCrZ9[_obfStr(<int>[
                192,
                24,
                41,
                253,
                49,
                119,
                100,
                59,
                236,
                188,
                18,
                135
              ], <int>[
                183,
                158,
                224,
                43,
                184,
                74,
                20,
                31
              ], <int>[
                133,
                192,
                195,
                35,
                42,
                111,
                122,
                53,
                208,
                36,
                10,
                11,
                252,
                100,
                65,
                33
              ])] as Map<String, dynamic>),
        url: (ptuVZ3bBCrZ9[_obfStr(<int>[
              47,
              51,
              21,
              141,
              223,
              165,
              163,
              60,
              147,
              195,
              77,
              236
            ], <int>[
              218,
              80,
              222
            ], <int>[
              15,
              149,
              217,
              53,
              103,
              25,
              183,
              36,
              52,
              102,
              227,
              213,
              54,
              85,
              210,
              2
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

class tudtPmcKjDps {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tudtPmcKjDps({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tudtPmcKjDps.fromJson(Map<String, dynamic> pxOLTVNayzgb) =>
      tudtPmcKjDps(
        floatingScreenBottomPic: (pxOLTVNayzgb[_obfStr(<int>[
              5,
              84,
              148,
              245,
              100,
              28,
              164,
              126,
              6,
              148,
              93,
              29
            ], <int>[
              122,
              222,
              252,
              235,
              63,
              233,
              253,
              80,
              14,
              69,
              33,
              215,
              107,
              245,
              151,
              242,
              125,
              161,
              177,
              29,
              197,
              221,
              39,
              47,
              245,
              116
            ], <int>[
              152,
              113,
              245,
              186,
              39,
              239,
              42,
              123,
              178,
              192,
              103,
              171,
              120,
              170,
              154,
              240
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pxOLTVNayzgb[_obfStr(<int>[
              255,
              65,
              0,
              146,
              204,
              158,
              50,
              133,
              101,
              159,
              120,
              247
            ], <int>[
              0,
              68,
              163,
              232,
              10,
              39,
              154,
              26,
              195,
              111,
              178,
              9,
              126,
              30,
              6,
              235,
              124,
              240,
              174,
              35,
              10,
              127,
              206,
              210,
              241,
              111,
              155,
              151,
              131,
              211,
              60
            ], <int>[
              213,
              51,
              78,
              4,
              188,
              175,
              185,
              74,
              53,
              71,
              201,
              226,
              56,
              201,
              146,
              157
            ])] ??
            '') as String,
        floatingScreenNickColor: (pxOLTVNayzgb[_obfStr(<int>[
              183,
              19,
              191,
              30,
              109,
              26,
              87,
              39,
              90,
              221,
              45,
              121
            ], <int>[
              150,
              116,
              251,
              144,
              10,
              131,
              118,
              124,
              220,
              233,
              27,
              128,
              118,
              135,
              226,
              199,
              161,
              2,
              211,
              49,
              35,
              199,
              138,
              39,
              140,
              119
            ], <int>[
              7,
              43,
              149,
              184,
              198,
              49,
              14,
              108,
              188,
              165,
              190,
              146,
              199,
              190,
              219,
              102
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tK6NGhbhd8ZG {
  final String ar;
  final String en;
  final String zh;

  tK6NGhbhd8ZG({required this.ar, required this.en, required this.zh});

  factory tK6NGhbhd8ZG.fromJson(Map<String, dynamic> pvRki9bUQ7h) =>
      tK6NGhbhd8ZG(
        ar: (pvRki9bUQ7h[_obfStr(<int>[
              128,
              214,
              223,
              26,
              74,
              97,
              124,
              218,
              51,
              11,
              47,
              88
            ], <int>[
              9,
              138
            ], <int>[
              237,
              133,
              147,
              200,
              109,
              131,
              222,
              237,
              200,
              244,
              182,
              78,
              197,
              125,
              95,
              59
            ])] ??
            '') as String,
        en: (pvRki9bUQ7h[_obfStr(<int>[
              64,
              217,
              132,
              37,
              70,
              157,
              162,
              143,
              171,
              214,
              202,
              163
            ], <int>[
              161,
              192
            ], <int>[
              168,
              115,
              160,
              229,
              61,
              245,
              17,
              132,
              83,
              182,
              132,
              213,
              113,
              54,
              3,
              186
            ])] ??
            '') as String,
        zh: (pvRki9bUQ7h[_obfStr(<int>[
              32,
              45,
              69,
              194,
              177,
              58,
              107,
              232,
              63,
              61,
              188,
              111
            ], <int>[
              115,
              218
            ], <int>[
              171,
              149,
              153,
              137,
              236,
              249,
              161,
              80,
              204,
              247,
              249,
              187,
              9,
              27,
              45,
              225
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tuhmjjOrazQ {
  final num effectType;
  final String name;
  final String previewUrl;
  final tcPAbrMBxFM? resExtObj;
  final num resId;
  final num resImgType;
  final t8HmlSb16yp8? resName;
  final String url;

  tuhmjjOrazQ({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tuhmjjOrazQ.fromJson(Map<String, dynamic> p4Ll95bztMGfb) =>
      tuhmjjOrazQ(
        effectType: p4Ll95bztMGfb[_obfStr(<int>[
              218,
              181,
              39,
              157,
              194,
              120,
              160,
              129,
              43,
              146,
              187,
              79
            ], <int>[
              237,
              143,
              133,
              6,
              89,
              56,
              122,
              253,
              162,
              126,
              109
            ], <int>[
              95,
              16,
              172,
              62,
              210,
              74,
              97,
              223,
              24,
              91,
              0,
              183,
              231,
              87,
              246,
              214
            ])] as num? ??
            0,
        name: (p4Ll95bztMGfb[_obfStr(<int>[
              238,
              245,
              94,
              113,
              72,
              75,
              168,
              226,
              152,
              255,
              120,
              79
            ], <int>[
              127,
              216,
              136,
              85
            ], <int>[
              149,
              35,
              124,
              146,
              192,
              217,
              27,
              154,
              30,
              109,
              186,
              171,
              77,
              212,
              58,
              113
            ])] ??
            '') as String,
        previewUrl: (p4Ll95bztMGfb[_obfStr(<int>[
              59,
              228,
              60,
              9,
              96,
              52,
              252,
              151,
              251,
              83,
              36,
              125
            ], <int>[
              228,
              146,
              62,
              0,
              224,
              192,
              12,
              135,
              217,
              2,
              193
            ], <int>[
              162,
              255,
              29,
              115,
              53,
              204,
              176,
              4,
              251,
              187,
              29,
              25,
              135,
              32,
              82,
              3
            ])] ??
            '') as String,
        resExtObj: p4Ll95bztMGfb[_obfStr(<int>[
                  114,
                  182,
                  112,
                  156,
                  23,
                  233,
                  215,
                  71,
                  55,
                  75,
                  23,
                  196
                ], <int>[
                  40,
                  139,
                  29,
                  94,
                  15,
                  47,
                  137,
                  24,
                  74,
                  125,
                  204
                ], <int>[
                  14,
                  47,
                  33,
                  211,
                  117,
                  105,
                  17,
                  248,
                  234,
                  234,
                  40,
                  123,
                  197,
                  155,
                  32,
                  65
                ])] ==
                null
            ? null
            : tcPAbrMBxFM.fromJson(p4Ll95bztMGfb[_obfStr(<int>[
                90,
                66,
                122,
                151,
                18,
                62,
                253,
                180,
                0,
                16,
                254,
                166
              ], <int>[
                2,
                57,
                154,
                44,
                233,
                193,
                54,
                77,
                63,
                171,
                174
              ], <int>[
                136,
                9,
                18,
                189,
                215,
                0,
                126,
                234,
                210,
                61,
                228,
                131,
                179,
                97,
                15,
                136
              ])] as Map<String, dynamic>),
        resId: p4Ll95bztMGfb[_obfStr(<int>[
              81,
              27,
              188,
              139,
              71,
              88,
              39,
              207,
              14,
              37,
              208,
              30
            ], <int>[
              4,
              239,
              14,
              199,
              245,
              222
            ], <int>[
              146,
              41,
              164,
              234,
              14,
              12,
              76,
              227,
              248,
              185,
              237,
              239,
              60,
              245,
              112,
              224
            ])] as num? ??
            0,
        resImgType: p4Ll95bztMGfb[_obfStr(<int>[
              130,
              119,
              181,
              77,
              54,
              18,
              199,
              170,
              174,
              210,
              30,
              77
            ], <int>[
              53,
              13,
              67,
              75,
              89,
              221,
              57,
              87,
              56,
              137,
              233,
              26
            ], <int>[
              46,
              23,
              239,
              147,
              179,
              172,
              198,
              192,
              204,
              166,
              249,
              159,
              70,
              101,
              235,
              180
            ])] as num? ??
            0,
        resName: p4Ll95bztMGfb[_obfStr(<int>[
                  42,
                  61,
                  195,
                  23,
                  204,
                  108,
                  23,
                  158,
                  140,
                  216,
                  206,
                  252
                ], <int>[
                  100,
                  217,
                  67,
                  203,
                  49,
                  202,
                  82,
                  214
                ], <int>[
                  104,
                  245,
                  24,
                  74,
                  163,
                  59,
                  39,
                  120,
                  185,
                  219,
                  169,
                  208,
                  109,
                  120,
                  51,
                  238
                ])] ==
                null
            ? null
            : t8HmlSb16yp8.fromJson(p4Ll95bztMGfb[_obfStr(<int>[
                126,
                41,
                164,
                138,
                21,
                99,
                87,
                143,
                78,
                151,
                171,
                80
              ], <int>[
                98,
                191,
                26,
                193,
                144,
                196,
                11,
                231
              ], <int>[
                66,
                213,
                86,
                10,
                58,
                129,
                2,
                177,
                77,
                218,
                228,
                184,
                15,
                172,
                211,
                3
              ])] as Map<String, dynamic>),
        url: (p4Ll95bztMGfb[_obfStr(<int>[
              38,
              131,
              65,
              169,
              228,
              147,
              197,
              200,
              229,
              188,
              246,
              120
            ], <int>[
              209,
              115,
              124
            ], <int>[
              3,
              66,
              222,
              57,
              7,
              32,
              119,
              232,
              10,
              28,
              74,
              216,
              181,
              192,
              81,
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

class tcPAbrMBxFM {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tcPAbrMBxFM({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tcPAbrMBxFM.fromJson(Map<String, dynamic> pns1iogaVn8) => tcPAbrMBxFM(
        floatingScreenBottomPic: (pns1iogaVn8[_obfStr(<int>[
              222,
              252,
              195,
              39,
              40,
              168,
              44,
              47,
              54,
              221,
              212,
              176
            ], <int>[
              212,
              22,
              226,
              249,
              86,
              199,
              247,
              144,
              99,
              93,
              129,
              72,
              248,
              181,
              154,
              191,
              40,
              208,
              164,
              70,
              105,
              119,
              229,
              158,
              170,
              118
            ], <int>[
              26,
              17,
              243,
              174,
              247,
              7,
              57,
              112,
              88,
              93,
              40,
              214,
              124,
              209,
              205,
              3
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (pns1iogaVn8[_obfStr(<int>[
              195,
              94,
              194,
              9,
              219,
              242,
              179,
              155,
              59,
              102,
              164,
              181
            ], <int>[
              178,
              242,
              190,
              111,
              49,
              198,
              63,
              78,
              53,
              137,
              87,
              134,
              220,
              234,
              159,
              253,
              157,
              131,
              85,
              215,
              248,
              254,
              231,
              93,
              119,
              224,
              195,
              123,
              156,
              124,
              195
            ], <int>[
              241,
              15,
              123,
              221,
              38,
              168,
              209,
              147,
              170,
              83,
              203,
              152,
              111,
              218,
              227,
              141
            ])] ??
            '') as String,
        floatingScreenNickColor: (pns1iogaVn8[_obfStr(<int>[
              42,
              141,
              239,
              187,
              109,
              136,
              218,
              190,
              177,
              121,
              196,
              240
            ], <int>[
              206,
              237,
              170,
              125,
              205,
              217,
              93,
              217,
              228,
              252,
              62,
              14,
              170,
              219,
              205,
              213,
              142,
              31,
              201,
              153,
              101,
              33,
              183,
              136,
              190,
              185
            ], <int>[
              40,
              8,
              193,
              239,
              74,
              118,
              185,
              44,
              123,
              32,
              52,
              241,
              71,
              117,
              117,
              188
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class t8HmlSb16yp8 {
  final String ar;
  final String en;
  final String zh;

  t8HmlSb16yp8({required this.ar, required this.en, required this.zh});

  factory t8HmlSb16yp8.fromJson(Map<String, dynamic> puILM82CNOs) =>
      t8HmlSb16yp8(
        ar: (puILM82CNOs[_obfStr(<int>[
              27,
              8,
              140,
              252,
              69,
              30,
              142,
              2,
              91,
              43,
              119,
              2
            ], <int>[
              98,
              17
            ], <int>[
              192,
              176,
              96,
              17,
              28,
              29,
              233,
              214,
              42,
              167,
              155,
              247,
              102,
              100,
              228,
              169
            ])] ??
            '') as String,
        en: (puILM82CNOs[_obfStr(<int>[
              88,
              73,
              121,
              247,
              23,
              46,
              24,
              232,
              160,
              235,
              64,
              129
            ], <int>[
              174,
              169
            ], <int>[
              135,
              164,
              51,
              112,
              192,
              196,
              5,
              128,
              141,
              239,
              168,
              206,
              158,
              138,
              254,
              25
            ])] ??
            '') as String,
        zh: (puILM82CNOs[_obfStr(<int>[
              140,
              28,
              249,
              145,
              36,
              196,
              83,
              209,
              99,
              184,
              25,
              74
            ], <int>[
              4,
              164
            ], <int>[
              177,
              95,
              50,
              155,
              0,
              187,
              104,
              71,
              89,
              176,
              141,
              67,
              158,
              166,
              120,
              181
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tCXmzQbed47j {
  final num effectType;
  final String name;
  final String previewUrl;
  final tI04BuYwQ32? resExtObj;
  final num resId;
  final num resImgType;
  final thuFGNAFVGV? resName;
  final String url;

  tCXmzQbed47j({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tCXmzQbed47j.fromJson(Map<String, dynamic> pV1uWiczptnib) =>
      tCXmzQbed47j(
        effectType: pV1uWiczptnib[_obfStr(<int>[
              164,
              186,
              249,
              203,
              97,
              165,
              118,
              19,
              169,
              51,
              73,
              182
            ], <int>[
              216,
              218,
              42,
              133,
              224,
              70,
              61,
              176,
              212,
              135,
              124
            ], <int>[
              14,
              113,
              254,
              113,
              184,
              137,
              167,
              85,
              177,
              53,
              246,
              137,
              158,
              104,
              54,
              89
            ])] as num? ??
            0,
        name: (pV1uWiczptnib[_obfStr(<int>[
              200,
              233,
              160,
              193,
              218,
              30,
              113,
              241,
              181,
              58,
              18,
              140
            ], <int>[
              6,
              11,
              130,
              157
            ], <int>[
              49,
              1,
              145,
              57,
              76,
              110,
              57,
              235,
              160,
              122,
              47,
              11,
              141,
              17,
              8,
              91
            ])] ??
            '') as String,
        previewUrl: (pV1uWiczptnib[_obfStr(<int>[
              71,
              14,
              103,
              153,
              240,
              232,
              133,
              69,
              90,
              11,
              74,
              222
            ], <int>[
              239,
              246,
              60,
              41,
              15,
              227,
              237,
              5,
              48,
              105,
              69
            ], <int>[
              25,
              83,
              6,
              9,
              86,
              79,
              3,
              245,
              181,
              210,
              218,
              4,
              100,
              203,
              245,
              247
            ])] ??
            '') as String,
        resExtObj: pV1uWiczptnib[_obfStr(<int>[
                  148,
                  80,
                  93,
                  16,
                  166,
                  184,
                  117,
                  124,
                  176,
                  99,
                  30,
                  22
                ], <int>[
                  181,
                  228,
                  32,
                  147,
                  246,
                  11,
                  65,
                  240,
                  102,
                  170,
                  115
                ], <int>[
                  249,
                  87,
                  225,
                  16,
                  209,
                  204,
                  214,
                  189,
                  164,
                  33,
                  115,
                  145,
                  17,
                  205,
                  33,
                  217
                ])] ==
                null
            ? null
            : tI04BuYwQ32.fromJson(pV1uWiczptnib[_obfStr(<int>[
                149,
                203,
                82,
                2,
                0,
                167,
                77,
                136,
                182,
                34,
                148,
                239
              ], <int>[
                68,
                13,
                134,
                169,
                153,
                150,
                167,
                21,
                63,
                184,
                137
              ], <int>[
                104,
                129,
                168,
                0,
                245,
                234,
                235,
                224,
                117,
                96,
                142,
                207,
                45,
                163,
                237,
                5
              ])] as Map<String, dynamic>),
        resId: pV1uWiczptnib[_obfStr(<int>[
              197,
              250,
              0,
              210,
              113,
              60,
              40,
              61,
              172,
              185,
              110,
              148
            ], <int>[
              221,
              179,
              129,
              199,
              83,
              186
            ], <int>[
              207,
              224,
              29,
              187,
              26,
              143,
              32,
              157,
              147,
              57,
              136,
              179,
              55,
              55,
              65,
              185
            ])] as num? ??
            0,
        resImgType: pV1uWiczptnib[_obfStr(<int>[
              131,
              71,
              36,
              147,
              170,
              19,
              226,
              79,
              80,
              181,
              15,
              235
            ], <int>[
              180,
              158,
              40,
              30,
              70,
              217,
              141,
              36,
              76,
              30,
              207,
              229
            ], <int>[
              68,
              221,
              12,
              126,
              199,
              27,
              245,
              225,
              93,
              226,
              124,
              41,
              84,
              97,
              229,
              161
            ])] as num? ??
            0,
        resName: pV1uWiczptnib[_obfStr(<int>[
                  212,
                  47,
                  90,
                  22,
                  148,
                  143,
                  69,
                  25,
                  197,
                  162,
                  69,
                  28
                ], <int>[
                  128,
                  232,
                  163,
                  204,
                  133,
                  189,
                  168,
                  42
                ], <int>[
                  175,
                  50,
                  232,
                  40,
                  106,
                  225,
                  161,
                  76,
                  32,
                  115,
                  142,
                  250,
                  224,
                  93,
                  30,
                  220
                ])] ==
                null
            ? null
            : thuFGNAFVGV.fromJson(pV1uWiczptnib[_obfStr(<int>[
                129,
                49,
                73,
                67,
                43,
                166,
                222,
                245,
                3,
                145,
                213,
                49
              ], <int>[
                80,
                206,
                247,
                231,
                115,
                33,
                189,
                32
              ], <int>[
                28,
                66,
                18,
                35,
                228,
                38,
                112,
                130,
                203,
                48,
                93,
                159,
                186,
                45,
                110,
                228
              ])] as Map<String, dynamic>),
        url: (pV1uWiczptnib[_obfStr(<int>[
              231,
              33,
              184,
              209,
              244,
              46,
              75,
              31,
              185,
              137,
              88,
              173
            ], <int>[
              84,
              30,
              59
            ], <int>[
              102,
              137,
              195,
              247,
              102,
              173,
              234,
              202,
              121,
              135,
              88,
              133,
              159,
              206,
              136,
              128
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

class tI04BuYwQ32 {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tI04BuYwQ32({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tI04BuYwQ32.fromJson(Map<String, dynamic> p6Gov4QAW9z) => tI04BuYwQ32(
        floatingScreenBottomPic: (p6Gov4QAW9z[_obfStr(<int>[
              8,
              24,
              80,
              209,
              33,
              231,
              115,
              86,
              146,
              183,
              85,
              21
            ], <int>[
              168,
              197,
              97,
              255,
              196,
              206,
              71,
              180,
              25,
              253,
              124,
              178,
              251,
              33,
              110,
              78,
              47,
              223,
              247,
              245,
              231,
              217,
              11,
              152,
              161,
              34
            ], <int>[
              119,
              8,
              173,
              118,
              116,
              119,
              197,
              41,
              63,
              49,
              118,
              220,
              168,
              247,
              100,
              127
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p6Gov4QAW9z[_obfStr(<int>[
              253,
              137,
              136,
              224,
              143,
              52,
              145,
              202,
              191,
              171,
              235,
              204
            ], <int>[
              93,
              142,
              29,
              189,
              79,
              192,
              156,
              105,
              108,
              134,
              208,
              133,
              191,
              181,
              162,
              2,
              101,
              230,
              254,
              209,
              98,
              177,
              135,
              120,
              218,
              231,
              16,
              125,
              181,
              37,
              225
            ], <int>[
              48,
              113,
              211,
              33,
              38,
              82,
              200,
              72,
              114,
              85,
              51,
              68,
              196,
              27,
              149,
              126
            ])] ??
            '') as String,
        floatingScreenNickColor: (p6Gov4QAW9z[_obfStr(<int>[
              31,
              91,
              52,
              236,
              203,
              124,
              35,
              241,
              200,
              182,
              174,
              125
            ], <int>[
              32,
              22,
              63,
              121,
              118,
              121,
              32,
              181,
              74,
              136,
              122,
              223,
              213,
              120,
              18,
              118,
              205,
              216,
              54,
              220,
              117,
              143,
              104,
              124,
              73,
              152
            ], <int>[
              150,
              132,
              243,
              135,
              52,
              28,
              241,
              162,
              224,
              90,
              9,
              237,
              16,
              140,
              71,
              26
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class thuFGNAFVGV {
  final String ar;
  final String en;
  final String zh;

  thuFGNAFVGV({required this.ar, required this.en, required this.zh});

  factory thuFGNAFVGV.fromJson(Map<String, dynamic> pzdpcs7jZyl) => thuFGNAFVGV(
        ar: (pzdpcs7jZyl[_obfStr(<int>[
              207,
              40,
              4,
              72,
              180,
              170,
              40,
              255,
              66,
              207,
              125,
              56
            ], <int>[
              35,
              165
            ], <int>[
              86,
              243,
              123,
              246,
              102,
              25,
              76,
              207,
              21,
              183,
              105,
              211,
              176,
              162,
              203,
              205
            ])] ??
            '') as String,
        en: (pzdpcs7jZyl[_obfStr(<int>[
              162,
              68,
              170,
              116,
              38,
              52,
              185,
              102,
              181,
              139,
              74,
              70
            ], <int>[
              229,
              47
            ], <int>[
              254,
              160,
              49,
              176,
              207,
              34,
              23,
              82,
              100,
              233,
              11,
              191,
              143,
              223,
              62,
              215
            ])] ??
            '') as String,
        zh: (pzdpcs7jZyl[_obfStr(<int>[
              170,
              212,
              141,
              95,
              25,
              72,
              114,
              163,
              223,
              171,
              106,
              161
            ], <int>[
              255,
              251
            ], <int>[
              84,
              90,
              69,
              70,
              176,
              113,
              253,
              23,
              83,
              124,
              166,
              61,
              89,
              198,
              61,
              156
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class tl5wl9bJuLu2 {
  final num effectType;
  final num height;
  final String name;
  final String previewUrl;
  final t4vkSVbWO6reb? resExtObj;
  final num resId;
  final num resImgType;
  final tMILGg3kNdv? resName;
  final String url;
  final num width;

  tl5wl9bJuLu2({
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

  factory tl5wl9bJuLu2.fromJson(Map<String, dynamic> peAk5jcRV6CK) =>
      tl5wl9bJuLu2(
        effectType: peAk5jcRV6CK[_obfStr(<int>[
              124,
              185,
              228,
              75,
              33,
              148,
              39,
              31,
              153,
              69,
              214,
              168
            ], <int>[
              85,
              101,
              92,
              57,
              166,
              114,
              95,
              158,
              128,
              152,
              253
            ], <int>[
              6,
              160,
              101,
              181,
              210,
              61,
              122,
              226,
              236,
              212,
              84,
              232,
              15,
              96,
              138,
              42
            ])] as num? ??
            0,
        height: peAk5jcRV6CK[_obfStr(<int>[
              208,
              92,
              166,
              114,
              240,
              210,
              190,
              243,
              121,
              141,
              70,
              29
            ], <int>[
              71,
              159,
              124,
              122,
              28,
              87
            ], <int>[
              26,
              107,
              141,
              230,
              127,
              92,
              148,
              241,
              81,
              74,
              112,
              208,
              137,
              197,
              21,
              88
            ])] as num? ??
            0,
        name: (peAk5jcRV6CK[_obfStr(<int>[
              116,
              132,
              23,
              156,
              48,
              87,
              48,
              102,
              214,
              166,
              32,
              176
            ], <int>[
              236,
              157,
              36,
              67
            ], <int>[
              92,
              29,
              171,
              137,
              41,
              245,
              11,
              152,
              132,
              174,
              86,
              207,
              166,
              81,
              91,
              125
            ])] ??
            '') as String,
        previewUrl: (peAk5jcRV6CK[_obfStr(<int>[
              247,
              96,
              195,
              194,
              163,
              126,
              141,
              121,
              32,
              193,
              177,
              92
            ], <int>[
              186,
              52,
              139,
              213,
              252,
              37,
              197,
              71,
              164,
              109,
              159
            ], <int>[
              124,
              52,
              51,
              203,
              228,
              138,
              26,
              82,
              34,
              163,
              171,
              204,
              217,
              154,
              30,
              239
            ])] ??
            '') as String,
        resExtObj: peAk5jcRV6CK[_obfStr(<int>[
                  214,
                  64,
                  42,
                  102,
                  75,
                  219,
                  29,
                  242,
                  41,
                  207,
                  178,
                  150
                ], <int>[
                  75,
                  116,
                  13,
                  29,
                  41,
                  114,
                  144,
                  154,
                  92,
                  35,
                  130
                ], <int>[
                  196,
                  89,
                  155,
                  181,
                  214,
                  84,
                  203,
                  135,
                  111,
                  93,
                  117,
                  185,
                  62,
                  30,
                  163,
                  222
                ])] ==
                null
            ? null
            : t4vkSVbWO6reb.fromJson(peAk5jcRV6CK[_obfStr(<int>[
                232,
                26,
                246,
                92,
                112,
                139,
                189,
                52,
                2,
                13,
                60,
                20
              ], <int>[
                67,
                120,
                163,
                245,
                11,
                41,
                85,
                240,
                188,
                190,
                241
              ], <int>[
                194,
                242,
                34,
                77,
                240,
                217,
                121,
                178,
                221,
                164,
                101,
                189,
                110,
                172,
                217,
                126
              ])] as Map<String, dynamic>),
        resId: peAk5jcRV6CK[_obfStr(<int>[
              59,
              196,
              23,
              111,
              3,
              255,
              35,
              190,
              175,
              132,
              66,
              240
            ], <int>[
              182,
              204,
              19,
              159,
              18,
              120
            ], <int>[
              35,
              18,
              115,
              205,
              55,
              158,
              163,
              163,
              133,
              214,
              215,
              122,
              6,
              87,
              162,
              106
            ])] as num? ??
            0,
        resImgType: peAk5jcRV6CK[_obfStr(<int>[
              167,
              143,
              100,
              81,
              103,
              33,
              47,
              171,
              36,
              113,
              46,
              183
            ], <int>[
              242,
              107,
              201,
              67,
              17,
              84,
              98,
              151,
              99,
              88,
              94,
              139
            ], <int>[
              94,
              243,
              36,
              247,
              178,
              242,
              4,
              85,
              116,
              200,
              89,
              21,
              56,
              214,
              114,
              130
            ])] as num? ??
            0,
        resName: peAk5jcRV6CK[_obfStr(<int>[
                  110,
                  236,
                  223,
                  117,
                  236,
                  250,
                  94,
                  135,
                  188,
                  44,
                  1,
                  9
                ], <int>[
                  155,
                  138,
                  15,
                  202,
                  75,
                  181,
                  118,
                  1
                ], <int>[
                  163,
                  9,
                  159,
                  61,
                  51,
                  170,
                  27,
                  168,
                  174,
                  184,
                  129,
                  26,
                  5,
                  29,
                  207,
                  6
                ])] ==
                null
            ? null
            : tMILGg3kNdv.fromJson(peAk5jcRV6CK[_obfStr(<int>[
                156,
                15,
                77,
                64,
                188,
                240,
                198,
                198,
                63,
                138,
                35,
                160
              ], <int>[
                46,
                184,
                220,
                250,
                31,
                238,
                209,
                22
              ], <int>[
                103,
                109,
                106,
                227,
                81,
                30,
                71,
                56,
                123,
                2,
                150,
                245,
                96,
                17,
                66,
                127
              ])] as Map<String, dynamic>),
        url: (peAk5jcRV6CK[_obfStr(<int>[
              5,
              63,
              49,
              173,
              69,
              61,
              222,
              62,
              150,
              7,
              163,
              212
            ], <int>[
              212,
              241,
              103
            ], <int>[
              54,
              190,
              183,
              145,
              105,
              102,
              196,
              207,
              247,
              121,
              150,
              30,
              64,
              107,
              129,
              115
            ])] ??
            '') as String,
        width: peAk5jcRV6CK[_obfStr(<int>[
              75,
              135,
              41,
              200,
              122,
              115,
              66,
              45,
              200,
              111,
              63,
              42
            ], <int>[
              8,
              8,
              60,
              81,
              4
            ], <int>[
              4,
              90,
              75,
              217,
              178,
              234,
              215,
              12,
              122,
              203,
              158,
              87,
              204,
              170,
              135,
              93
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

class t4vkSVbWO6reb {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  t4vkSVbWO6reb({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory t4vkSVbWO6reb.fromJson(Map<String, dynamic> p1NhDJbjIINbb) =>
      t4vkSVbWO6reb(
        floatingScreenBottomPic: (p1NhDJbjIINbb[_obfStr(<int>[
              38,
              238,
              71,
              158,
              150,
              93,
              221,
              82,
              252,
              229,
              44,
              247
            ], <int>[
              189,
              103,
              145,
              235,
              46,
              5,
              172,
              70,
              55,
              160,
              248,
              90,
              27,
              37,
              79,
              107,
              162,
              2,
              10,
              28,
              122,
              118,
              6,
              188,
              96,
              82
            ], <int>[
              170,
              229,
              6,
              239,
              245,
              214,
              104,
              212,
              88,
              14,
              125,
              213,
              100,
              134,
              175,
              190
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p1NhDJbjIINbb[_obfStr(<int>[
              214,
              147,
              133,
              73,
              124,
              79,
              171,
              0,
              204,
              94,
              211,
              227
            ], <int>[
              149,
              109,
              85,
              28,
              206,
              227,
              22,
              51,
              64,
              140,
              200,
              41,
              206,
              153,
              102,
              159,
              9,
              123,
              116,
              48,
              234,
              79,
              221,
              41,
              201,
              88,
              251,
              178,
              143,
              175,
              90
            ], <int>[
              23,
              82,
              133,
              42,
              186,
              14,
              166,
              143,
              27,
              151,
              158,
              56,
              134,
              93,
              80,
              184
            ])] ??
            '') as String,
        floatingScreenNickColor: (p1NhDJbjIINbb[_obfStr(<int>[
              139,
              97,
              110,
              187,
              176,
              69,
              217,
              75,
              5,
              193,
              138,
              215
            ], <int>[
              49,
              175,
              95,
              198,
              19,
              61,
              222,
              49,
              228,
              34,
              16,
              171,
              32,
              115,
              88,
              253,
              157,
              119,
              181,
              24,
              234,
              121,
              119,
              160,
              97,
              79
            ], <int>[
              35,
              127,
              114,
              12,
              62,
              23,
              245,
              14,
              253,
              193,
              148,
              170,
              122,
              137,
              196,
              188
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'floating_screen_bottom_pic': floatingScreenBottomPic,
        'floating_screen_bottom_pic_path': floatingScreenBottomPicPath,
        'floating_screen_nick_color': floatingScreenNickColor,
      };
}

class tMILGg3kNdv {
  final String ar;
  final String en;
  final String zh;
  final String zhTw;

  tMILGg3kNdv(
      {required this.ar,
      required this.en,
      required this.zh,
      required this.zhTw});

  factory tMILGg3kNdv.fromJson(Map<String, dynamic> pdA66O1IfgD) => tMILGg3kNdv(
        ar: (pdA66O1IfgD[_obfStr(<int>[
              134,
              22,
              242,
              106,
              5,
              205,
              216,
              167,
              215,
              198,
              223,
              231
            ], <int>[
              245,
              124
            ], <int>[
              215,
              233,
              83,
              68,
              161,
              118,
              198,
              82,
              155,
              162,
              216,
              8,
              248,
              63,
              18,
              174
            ])] ??
            '') as String,
        en: (pdA66O1IfgD[_obfStr(<int>[
              15,
              63,
              137,
              208,
              146,
              98,
              123,
              190,
              3,
              108,
              173,
              15
            ], <int>[
              77,
              214
            ], <int>[
              223,
              148,
              207,
              198,
              208,
              138,
              230,
              125,
              169,
              220,
              253,
              33,
              75,
              122,
              131,
              154
            ])] ??
            '') as String,
        zh: (pdA66O1IfgD[_obfStr(<int>[
              175,
              155,
              4,
              41,
              76,
              215,
              200,
              108,
              142,
              163,
              112,
              254
            ], <int>[
              121,
              187
            ], <int>[
              140,
              19,
              175,
              49,
              15,
              229,
              226,
              240,
              6,
              163,
              41,
              109,
              90,
              225,
              24,
              63
            ])] ??
            '') as String,
        zhTw: (pdA66O1IfgD[_obfStr(<int>[
              131,
              44,
              146,
              153,
              164,
              27,
              46,
              116,
              193,
              245,
              129,
              135
            ], <int>[
              179,
              174,
              95,
              9,
              23
            ], <int>[
              87,
              0,
              200,
              225,
              190,
              134,
              118,
              76,
              191,
              155,
              239,
              15,
              91,
              16,
              15,
              176
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() =>
      {'ar': ar, 'en': en, 'zh': zh, 'zh_tw': zhTw};
}

class tU17ty2R3JS {
  final num effectType;
  final String name;
  final String previewUrl;
  final tHLYjtaeVDm? resExtObj;
  final num resId;
  final num resImgType;
  final ttUXHfcNkUZW? resName;
  final String url;

  tU17ty2R3JS({
    required this.effectType,
    required this.name,
    required this.previewUrl,
    required this.resExtObj,
    required this.resId,
    required this.resImgType,
    required this.resName,
    required this.url,
  });

  factory tU17ty2R3JS.fromJson(Map<String, dynamic> pWZBLGWlY1G) => tU17ty2R3JS(
        effectType: pWZBLGWlY1G[_obfStr(<int>[
              35,
              34,
              130,
              122,
              243,
              142,
              13,
              56,
              201,
              159,
              189,
              164
            ], <int>[
              222,
              85,
              55,
              153,
              36,
              70,
              184,
              84,
              126,
              135,
              56
            ], <int>[
              93,
              72,
              46,
              62,
              252,
              205,
              83,
              129,
              131,
              59,
              229,
              240,
              17,
              29,
              208,
              61
            ])] as num? ??
            0,
        name: (pWZBLGWlY1G[_obfStr(<int>[
              83,
              46,
              244,
              249,
              194,
              32,
              99,
              247,
              161,
              125,
              171,
              73
            ], <int>[
              109,
              231,
              119,
              252
            ], <int>[
              96,
              67,
              194,
              47,
              55,
              72,
              255,
              203,
              85,
              128,
              238,
              10,
              150,
              191,
              210,
              107
            ])] ??
            '') as String,
        previewUrl: (pWZBLGWlY1G[_obfStr(<int>[
              88,
              55,
              220,
              93,
              176,
              181,
              45,
              27,
              166,
              203,
              140,
              180
            ], <int>[
              202,
              125,
              92,
              237,
              54,
              10,
              83,
              238,
              18,
              204,
              128
            ], <int>[
              97,
              163,
              241,
              35,
              141,
              41,
              20,
              56,
              144,
              13,
              226,
              154,
              67,
              215,
              179,
              126
            ])] ??
            '') as String,
        resExtObj: pWZBLGWlY1G[_obfStr(<int>[
                  4,
                  172,
                  133,
                  27,
                  146,
                  143,
                  6,
                  29,
                  177,
                  241,
                  106,
                  122
                ], <int>[
                  31,
                  229,
                  230,
                  208,
                  184,
                  115,
                  133,
                  168,
                  81,
                  8,
                  85
                ], <int>[
                  166,
                  41,
                  19,
                  177,
                  218,
                  153,
                  188,
                  43,
                  69,
                  36,
                  246,
                  97,
                  223,
                  59,
                  91,
                  87
                ])] ==
                null
            ? null
            : tHLYjtaeVDm.fromJson(pWZBLGWlY1G[_obfStr(<int>[
                45,
                106,
                160,
                223,
                95,
                82,
                203,
                47,
                29,
                172,
                32,
                170
              ], <int>[
                97,
                127,
                194,
                97,
                232,
                222,
                83,
                169,
                109,
                232,
                132
              ], <int>[
                123,
                246,
                24,
                251,
                161,
                8,
                245,
                253,
                249,
                148,
                60,
                222,
                25,
                90,
                231,
                94
              ])] as Map<String, dynamic>),
        resId: pWZBLGWlY1G[_obfStr(<int>[
              144,
              85,
              191,
              78,
              177,
              127,
              151,
              142,
              252,
              150,
              47,
              123
            ], <int>[
              105,
              66,
              80,
              45,
              133,
              44
            ], <int>[
              211,
              203,
              103,
              248,
              5,
              90,
              197,
              151,
              106,
              128,
              21,
              59,
              243,
              94,
              75,
              153
            ])] as num? ??
            0,
        resImgType: pWZBLGWlY1G[_obfStr(<int>[
              73,
              135,
              131,
              208,
              160,
              73,
              205,
              11,
              139,
              89,
              190,
              201
            ], <int>[
              71,
              248,
              159,
              214,
              0,
              214,
              228,
              150,
              189,
              197,
              105,
              94
            ], <int>[
              63,
              199,
              32,
              183,
              123,
              74,
              53,
              124,
              243,
              154,
              47,
              103,
              53,
              33,
              126,
              184
            ])] as num? ??
            0,
        resName: pWZBLGWlY1G[_obfStr(<int>[
                  134,
                  134,
                  226,
                  172,
                  177,
                  172,
                  121,
                  70,
                  242,
                  224,
                  68,
                  205
                ], <int>[
                  237,
                  86,
                  124,
                  211,
                  121,
                  33,
                  218,
                  155
                ], <int>[
                  135,
                  83,
                  223,
                  88,
                  135,
                  101,
                  199,
                  170,
                  78,
                  71,
                  241,
                  77,
                  147,
                  219,
                  149,
                  251
                ])] ==
                null
            ? null
            : ttUXHfcNkUZW.fromJson(pWZBLGWlY1G[_obfStr(<int>[
                105,
                80,
                15,
                215,
                72,
                242,
                102,
                103,
                12,
                69,
                104,
                46
              ], <int>[
                167,
                183,
                181,
                103,
                16,
                101,
                37,
                4
              ], <int>[
                79,
                167,
                108,
                149,
                255,
                145,
                186,
                217,
                191,
                132,
                192,
                98,
                249,
                149,
                128,
                214
              ])] as Map<String, dynamic>),
        url: (pWZBLGWlY1G[_obfStr(<int>[
              71,
              213,
              231,
              246,
              112,
              206,
              28,
              212,
              79,
              253,
              253,
              0
            ], <int>[
              76,
              220,
              232
            ], <int>[
              243,
              235,
              130,
              218,
              245,
              140,
              24,
              8,
              249,
              187,
              56,
              41,
              74,
              25,
              77,
              244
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

class tHLYjtaeVDm {
  final String floatingScreenBottomPic;
  final String floatingScreenBottomPicPath;
  final String floatingScreenNickColor;

  tHLYjtaeVDm({
    required this.floatingScreenBottomPic,
    required this.floatingScreenBottomPicPath,
    required this.floatingScreenNickColor,
  });

  factory tHLYjtaeVDm.fromJson(Map<String, dynamic> p7Z1mkcJpcdfb) =>
      tHLYjtaeVDm(
        floatingScreenBottomPic: (p7Z1mkcJpcdfb[_obfStr(<int>[
              144,
              211,
              5,
              17,
              35,
              226,
              137,
              229,
              173,
              42,
              37,
              136
            ], <int>[
              236,
              229,
              229,
              36,
              1,
              246,
              52,
              153,
              247,
              163,
              115,
              174,
              172,
              219,
              66,
              44,
              20,
              99,
              241,
              32,
              114,
              210,
              242,
              123,
              216,
              68
            ], <int>[
              253,
              215,
              199,
              89,
              47,
              99,
              23,
              132,
              136,
              239,
              171,
              23,
              3,
              210,
              4,
              234
            ])] ??
            '') as String,
        floatingScreenBottomPicPath: (p7Z1mkcJpcdfb[_obfStr(<int>[
              238,
              54,
              37,
              186,
              63,
              242,
              47,
              59,
              156,
              223,
              48,
              129
            ], <int>[
              191,
              99,
              189,
              199,
              56,
              112,
              84,
              23,
              117,
              191,
              234,
              135,
              4,
              162,
              27,
              178,
              167,
              97,
              183,
              141,
              160,
              186,
              62,
              100,
              172,
              154,
              124,
              147,
              137,
              237,
              7
            ], <int>[
              113,
              137,
              56,
              92,
              58,
              152,
              106,
              136,
              199,
              40,
              199,
              207,
              32,
              98,
              72,
              217
            ])] ??
            '') as String,
        floatingScreenNickColor: (p7Z1mkcJpcdfb[_obfStr(<int>[
              134,
              100,
              109,
              119,
              252,
              53,
              108,
              117,
              248,
              154,
              118,
              29
            ], <int>[
              198,
              172,
              64,
              83,
              54,
              20,
              48,
              175,
              72,
              150,
              40,
              236,
              149,
              69,
              229,
              15,
              177,
              72,
              161,
              227,
              174,
              12,
              224,
              191,
              82,
              178
            ], <int>[
              55,
              20,
              43,
              217,
              143,
              208,
              215,
              235,
              161,
              56,
              156,
              137,
              140,
              113,
              32,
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

class ttUXHfcNkUZW {
  final String ar;
  final String en;
  final String zh;

  ttUXHfcNkUZW({required this.ar, required this.en, required this.zh});

  factory ttUXHfcNkUZW.fromJson(Map<String, dynamic> p29DqvcIbdub) =>
      ttUXHfcNkUZW(
        ar: (p29DqvcIbdub[_obfStr(<int>[
              209,
              94,
              99,
              130,
              140,
              86,
              116,
              213,
              244,
              49,
              15,
              176
            ], <int>[
              130,
              185
            ], <int>[
              44,
              125,
              7,
              137,
              110,
              20,
              64,
              76,
              164,
              148,
              109,
              198,
              187,
              22,
              219,
              224
            ])] ??
            '') as String,
        en: (p29DqvcIbdub[_obfStr(<int>[
              28,
              237,
              227,
              203,
              47,
              112,
              156,
              62,
              41,
              248,
              254,
              196
            ], <int>[
              221,
              236
            ], <int>[
              156,
              34,
              97,
              98,
              123,
              12,
              134,
              103,
              30,
              34,
              221,
              148,
              81,
              145,
              15,
              57
            ])] ??
            '') as String,
        zh: (p29DqvcIbdub[_obfStr(<int>[
              92,
              135,
              36,
              232,
              15,
              250,
              56,
              117,
              104,
              13,
              248,
              187
            ], <int>[
              10,
              23
            ], <int>[
              107,
              200,
              113,
              84,
              233,
              243,
              126,
              6,
              43,
              214,
              49,
              187,
              67,
              29,
              43,
              147
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {'ar': ar, 'en': en, 'zh': zh};
}

class t29NqdcVWqQ {
  final num currentLevelMax;
  final num currentLevelMin;
  final num currentValue;
  final num distanceNext;
  final num level;
  final String levelBackground;
  final String levelIcon;
  final String levelLabel;
  final num uid;

  t29NqdcVWqQ({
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

  factory t29NqdcVWqQ.fromJson(Map<String, dynamic> pv5Cq1qqRtdb) =>
      t29NqdcVWqQ(
        currentLevelMax: pv5Cq1qqRtdb[_obfStr(<int>[
              41,
              49,
              66,
              30,
              42,
              113,
              60,
              7,
              125,
              45,
              215,
              70
            ], <int>[
              101,
              78,
              160,
              188,
              235,
              110,
              47,
              28,
              156,
              65,
              248,
              4,
              147,
              131,
              76,
              173,
              3
            ], <int>[
              185,
              55,
              170,
              42,
              65,
              166,
              186,
              223,
              156,
              111,
              84,
              238,
              133,
              18,
              188,
              197
            ])] as num? ??
            0,
        currentLevelMin: pv5Cq1qqRtdb[_obfStr(<int>[
              131,
              88,
              163,
              173,
              205,
              105,
              185,
              84,
              65,
              112,
              171,
              143
            ], <int>[
              87,
              103,
              35,
              192,
              244,
              25,
              240,
              4,
              212,
              101,
              3,
              234,
              240,
              49,
              225,
              42,
              208
            ], <int>[
              56,
              39,
              117,
              241,
              42,
              165,
              96,
              97,
              199,
              0,
              27,
              251,
              80,
              142,
              247,
              99
            ])] as num? ??
            0,
        currentValue: pv5Cq1qqRtdb[_obfStr(<int>[
              250,
              120,
              179,
              43,
              48,
              241,
              250,
              88,
              142,
              70,
              129,
              63
            ], <int>[
              129,
              199,
              1,
              157,
              231,
              247,
              103,
              25,
              4,
              105,
              10,
              238,
              195
            ], <int>[
              233,
              118,
              202,
              185,
              202,
              12,
              50,
              255,
              0,
              9,
              166,
              97,
              4,
              142,
              169,
              155
            ])] as num? ??
            0,
        distanceNext: pv5Cq1qqRtdb[_obfStr(<int>[
              29,
              69,
              29,
              188,
              147,
              42,
              132,
              26,
              201,
              48,
              92,
              7
            ], <int>[
              165,
              189,
              163,
              19,
              111,
              117,
              194,
              175,
              69,
              234,
              19,
              194,
              205
            ], <int>[
              215,
              167,
              37,
              168,
              64,
              29,
              116,
              80,
              7,
              52,
              97,
              248,
              145,
              227,
              134,
              187
            ])] as num? ??
            0,
        level: pv5Cq1qqRtdb[_obfStr(<int>[
              90,
              59,
              177,
              200,
              213,
              131,
              135,
              95,
              211,
              66,
              187,
              101
            ], <int>[
              18,
              78,
              184,
              243,
              241
            ], <int>[
              33,
              56,
              147,
              179,
              154,
              61,
              160,
              113,
              203,
              220,
              193,
              178,
              93,
              229,
              23,
              95
            ])] as num? ??
            0,
        levelBackground: (pv5Cq1qqRtdb[_obfStr(<int>[
              24,
              80,
              36,
              230,
              194,
              163,
              213,
              64,
              87,
              187,
              158,
              130
            ], <int>[
              17,
              33,
              36,
              27,
              194,
              65,
              73,
              197,
              155,
              123,
              214,
              34,
              80,
              35,
              57,
              1
            ], <int>[
              135,
              130,
              162,
              172,
              147,
              170,
              71,
              212,
              21,
              37,
              73,
              58,
              48,
              167,
              120,
              126
            ])] ??
            '') as String,
        levelIcon: (pv5Cq1qqRtdb[_obfStr(<int>[
              7,
              202,
              178,
              130,
              211,
              148,
              81,
              126,
              212,
              209,
              91,
              247
            ], <int>[
              98,
              200,
              162,
              234,
              157,
              93,
              40,
              193,
              1,
              37
            ], <int>[
              237,
              200,
              183,
              21,
              17,
              59,
              51,
              14,
              3,
              33,
              127,
              79,
              185,
              39,
              146,
              227
            ])] ??
            '') as String,
        levelLabel: (pv5Cq1qqRtdb[_obfStr(<int>[
              209,
              176,
              251,
              42,
              20,
              81,
              7,
              144,
              149,
              112,
              173,
              178
            ], <int>[
              31,
              78,
              169,
              255,
              10,
              100,
              63,
              236,
              130,
              36,
              117
            ], <int>[
              198,
              40,
              205,
              96,
              147,
              234,
              153,
              181,
              94,
              2,
              136,
              240,
              8,
              160,
              136,
              127
            ])] ??
            '') as String,
        uid: pv5Cq1qqRtdb[_obfStr(<int>[
              155,
              150,
              177,
              194,
              104,
              119,
              131,
              227,
              190,
              192,
              174,
              113
            ], <int>[
              9,
              52,
              76
            ], <int>[
              240,
              173,
              226,
              138,
              131,
              172,
              92,
              69,
              192,
              99,
              158,
              73,
              68,
              205,
              174,
              165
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
