// IM 相关数据模型（由 TS 接口转为 Dart）
// 说明：字段尽量与后端返回保持一致，均为可选，便于兼容

import 'user_models.dart';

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

// 获取快捷语返回数据
class tC0mmuYKy8i {
  // 其它动态键值：任意 key -> 文本数组
  final Map<String, List<String>> entries;
  final List<String>? hiText;
  final List<String>? enText;
  final List<String>? arText;

  const tC0mmuYKy8i({
    required this.entries,
    this.hiText,
    this.enText,
    this.arText,
  });

  factory tC0mmuYKy8i.fromJson(Map<String, dynamic> pVwxnSf4KCO) {
    final lPfS2LPZDSc = <String, List<String>>{};
    for (final e in pVwxnSf4KCO.entries) {
      final lzNGYMbi0mvN = e.value;
      if (lzNGYMbi0mvN is List) {
        lPfS2LPZDSc[e.key] =
            lzNGYMbi0mvN.map((pdzyPTca8dC) => pdzyPTca8dC.toString()).toList();
      }
    }
    return tC0mmuYKy8i(
      entries: lPfS2LPZDSc,
      hiText: (pVwxnSf4KCO[_obfStr(<int>[
        10,
        199,
        180,
        34,
        131,
        75,
        43,
        203,
        194,
        233,
        60,
        147
      ], <int>[
        223,
        125,
        221,
        168,
        202,
        69,
        19
      ], <int>[
        60,
        96,
        27,
        151,
        233,
        6,
        44,
        64,
        243,
        202,
        122,
        251,
        0,
        251,
        204,
        11
      ])] as List?)
          ?.map((pJbgMT2o7FQ) => pJbgMT2o7FQ.toString())
          .toList(),
      enText: (pVwxnSf4KCO[_obfStr(<int>[
        203,
        202,
        164,
        162,
        230,
        62,
        80,
        235,
        67,
        252,
        25,
        172
      ], <int>[
        10,
        122,
        223,
        140,
        19,
        174,
        174
      ], <int>[
        128,
        254,
        153,
        226,
        173,
        2,
        15,
        173,
        197,
        92,
        101,
        156,
        23,
        241,
        83,
        22
      ])] as List?)
          ?.map((pGxJatbZnoM0) => pGxJatbZnoM0.toString())
          .toList(),
      arText: (pVwxnSf4KCO[_obfStr(<int>[
        222,
        213,
        103,
        62,
        26,
        94,
        14,
        225,
        46,
        8,
        68,
        53
      ], <int>[
        200,
        10,
        88,
        212,
        1,
        92,
        94
      ], <int>[
        176,
        36,
        156,
        230,
        10,
        32,
        155,
        128,
        219,
        219,
        218,
        13,
        236,
        210,
        204,
        65
      ])] as List?)
          ?.map((pjwm6xbVXg2r) => pjwm6xbVXg2r.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        ...entries,
        if (hiText != null) 'hi_text': hiText,
        if (enText != null) 'en_text': enText,
        if (arText != null) 'ar_text': arText,
      };
}

class tvL3CubDAD8 {
  final int? num;
  const tvL3CubDAD8({this.num});

  factory tvL3CubDAD8.fromJson(Map<String, dynamic> p2abncbn5rTh) =>
      tvL3CubDAD8(
          num: p2abncbn5rTh[_obfStr(<int>[
        105,
        225,
        25,
        44,
        231,
        150,
        177,
        64,
        112,
        59,
        218,
        51
      ], <int>[
        210,
        160,
        211
      ], <int>[
        38,
        254,
        51,
        43,
        182,
        114,
        53,
        248,
        123,
        185,
        210,
        221,
        248,
        242,
        7,
        90
      ])] as int?);

  Map<String, dynamic> toJson() => {'num': num};
}

// 会话是否有更多（1 有更多 0 没有更多）
enum e4Eb0vbAJYez {
  evI4YScVzkCcb(1),
  evxzJFXb4gl8m(0);

  final int value;
  const e4Eb0vbAJYez(this.value);

  static e4Eb0vbAJYez? fromJson(dynamic pld6wqbFqcxs) {
    if (pld6wqbFqcxs is int) {
      return pld6wqbFqcxs == 1
          ? e4Eb0vbAJYez.evI4YScVzkCcb
          : e4Eb0vbAJYez.evxzJFXb4gl8m;
    }
    return null;
  }
}

class tg0NZibl5i4W {
  final List<tTRZQkYQ2D0>? contacts;
  final e4Eb0vbAJYez? hasMore;
  final int? nextBusType;
  final int? nextVersionId;

  const tg0NZibl5i4W({
    this.contacts,
    this.hasMore,
    this.nextBusType,
    this.nextVersionId,
  });

  factory tg0NZibl5i4W.fromJson(Map<String, dynamic> pFt6fccEJQrA) =>
      tg0NZibl5i4W(
        contacts: (pFt6fccEJQrA[_obfStr(<int>[
          142,
          125,
          78,
          232,
          31,
          12,
          110,
          80,
          129,
          115,
          55,
          227
        ], <int>[
          141,
          55,
          73,
          104,
          14,
          135,
          121,
          215
        ], <int>[
          57,
          242,
          209,
          50,
          157,
          196,
          209,
          124,
          7,
          101,
          185,
          239,
          14,
          230,
          0,
          204
        ])] as List?)
            ?.map((phGzrsuUf8db) =>
                tTRZQkYQ2D0.fromJson(phGzrsuUf8db as Map<String, dynamic>))
            .toList(),
        hasMore: e4Eb0vbAJYez.fromJson(pFt6fccEJQrA[_obfStr(<int>[
          190,
          93,
          176,
          129,
          186,
          123,
          250,
          17,
          142,
          235,
          248,
          35
        ], <int>[
          161,
          186,
          119,
          206,
          189,
          34,
          122,
          108
        ], <int>[
          10,
          49,
          59,
          33,
          211,
          20,
          134,
          12,
          223,
          17,
          184,
          168,
          27,
          62,
          71,
          201
        ])]),
        nextBusType: pFt6fccEJQrA[_obfStr(<int>[
          64,
          158,
          120,
          55,
          17,
          238,
          17,
          116,
          222,
          7,
          9,
          184
        ], <int>[
          138,
          2,
          186,
          185,
          206,
          38,
          184,
          239,
          27,
          123,
          114,
          149,
          160
        ], <int>[
          184,
          212,
          174,
          144,
          56,
          60,
          117,
          71,
          151,
          161,
          210,
          32,
          68,
          88,
          172,
          173
        ])] as int?,
        nextVersionId: pFt6fccEJQrA[_obfStr(<int>[
          57,
          233,
          230,
          32,
          164,
          117,
          43,
          12,
          225,
          78,
          69,
          9
        ], <int>[
          28,
          43,
          237,
          163,
          18,
          179,
          7,
          132,
          19,
          229,
          7,
          193,
          138,
          64,
          35
        ], <int>[
          80,
          130,
          206,
          230,
          143,
          222,
          44,
          189,
          150,
          104,
          104,
          178,
          150,
          40,
          51,
          28
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'contacts':
            contacts?.map((phdaUPb1KIqP) => phdaUPb1KIqP.toJson()).toList(),
        'has_more': hasMore?.value,
        'next_bus_type': nextBusType,
        'next_version_id': nextVersionId,
      };
}

class tjnBUJysIIeb {
  final List<t1S1ChcMDi2db>? list;
  final int? hasMore; // 1 有更多 0 没有更多
  final int? nextVersionId;

  const tjnBUJysIIeb({this.list, this.hasMore, this.nextVersionId});

  factory tjnBUJysIIeb.fromJson(Map<String, dynamic> pkRiTobx8ipF) =>
      tjnBUJysIIeb(
        list: (pkRiTobx8ipF[_obfStr(<int>[
          41,
          76,
          234,
          76,
          116,
          208,
          214,
          125,
          22,
          228,
          148,
          30
        ], <int>[
          70,
          18,
          69,
          229
        ], <int>[
          134,
          141,
          133,
          95,
          210,
          180,
          29,
          227,
          204,
          195,
          77,
          199,
          227,
          190,
          120,
          76
        ])] as List?)
            ?.map((pvKy3OnIuHs) =>
                t1S1ChcMDi2db.fromJson(pvKy3OnIuHs as Map<String, dynamic>))
            .toList(),
        hasMore: pkRiTobx8ipF[_obfStr(<int>[
          244,
          69,
          105,
          192,
          44,
          200,
          211,
          218,
          93,
          120,
          140,
          92
        ], <int>[
          218,
          113,
          63,
          248,
          210,
          247,
          140,
          130
        ], <int>[
          146,
          174,
          247,
          111,
          23,
          250,
          183,
          40,
          213,
          187,
          10,
          215,
          114,
          149,
          221,
          176
        ])] as int?,
        nextVersionId: pkRiTobx8ipF[_obfStr(<int>[
          212,
          75,
          213,
          92,
          143,
          39,
          113,
          157,
          115,
          45,
          140,
          183
        ], <int>[
          226,
          6,
          93,
          252,
          175,
          171,
          224,
          38,
          57,
          213,
          81,
          69,
          71,
          191,
          182
        ], <int>[
          141,
          119,
          144,
          175,
          120,
          118,
          67,
          78,
          195,
          89,
          28,
          77,
          85,
          72,
          76,
          141
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'list': list?.map((pjac13bGWDCdb) => pjac13bGWDCdb.toJson()).toList(),
        'has_more': hasMore,
        'next_version_id': nextVersionId,
      };
}

// 1 单聊 2 群聊
enum eLv1O6vCzPab {
  evOYAuobrjXHr(1),
  evliAVUbgaIubb(2);

  final int value;
  const eLv1O6vCzPab(this.value);

  static eLv1O6vCzPab? fromJson(dynamic pydu9TSad1I) {
    if (pydu9TSad1I is int) {
      return pydu9TSad1I == 2
          ? eLv1O6vCzPab.evliAVUbgaIubb
          : eLv1O6vCzPab.evOYAuobrjXHr;
    }
    return null;
  }
}

class tTRZQkYQ2D0 {
  final int? contactId;
  final eLv1O6vCzPab? contactType;
  final int? contactBusType;
  final t2wJicbclzBy? peerUser;
  final int? versionId;
  final int? updateTime;
  final int? updateTimeMs;
  final t1S1ChcMDi2db? lastMsg;
  final int? unreadGiftCount;
  final int? unreadCount;
  final String? unreadContent;
  final bool? isOfficial;

  const tTRZQkYQ2D0({
    this.contactId,
    this.contactType,
    this.contactBusType,
    this.peerUser,
    this.versionId,
    this.updateTime,
    this.updateTimeMs,
    this.lastMsg,
    this.unreadGiftCount,
    this.unreadCount,
    this.unreadContent,
    this.isOfficial,
  });

  factory tTRZQkYQ2D0.fromJson(Map<String, dynamic> po3kZfbMRqgbb) =>
      tTRZQkYQ2D0(
        contactId: po3kZfbMRqgbb[_obfStr(<int>[
          242,
          120,
          11,
          43,
          205,
          4,
          3,
          193,
          86,
          38,
          125,
          88
        ], <int>[
          190,
          126,
          140,
          182,
          144,
          221,
          118,
          74,
          59,
          125
        ], <int>[
          55,
          70,
          28,
          224,
          228,
          169,
          19,
          52,
          187,
          1,
          73,
          12,
          139,
          151,
          43,
          67
        ])] as int?,
        contactType: eLv1O6vCzPab.fromJson(po3kZfbMRqgbb[_obfStr(<int>[
          133,
          195,
          210,
          244,
          188,
          228,
          248,
          89,
          76,
          8,
          9,
          187
        ], <int>[
          18,
          9,
          107,
          146,
          183,
          156,
          225,
          137,
          52,
          240,
          210,
          37
        ], <int>[
          163,
          13,
          75,
          186,
          24,
          235,
          22,
          208,
          60,
          18,
          169,
          141,
          44,
          164,
          255,
          93
        ])]),
        contactBusType: po3kZfbMRqgbb[_obfStr(<int>[
          4,
          237,
          204,
          159,
          218,
          84,
          154,
          74,
          169,
          210,
          185,
          244
        ], <int>[
          77,
          146,
          96,
          200,
          87,
          210,
          202,
          166,
          127,
          246,
          69,
          11,
          194,
          104,
          78,
          6
        ], <int>[
          171,
          194,
          107,
          218,
          70,
          212,
          6,
          150,
          209,
          14,
          191,
          254,
          175,
          251,
          198,
          53
        ])] as int?,
        peerUser: po3kZfbMRqgbb[_obfStr(<int>[
                  170,
                  75,
                  251,
                  192,
                  229,
                  78,
                  251,
                  168,
                  27,
                  97,
                  208,
                  230
                ], <int>[
                  29,
                  23,
                  179,
                  254,
                  85,
                  12,
                  162,
                  79,
                  201
                ], <int>[
                  26,
                  115,
                  61,
                  11,
                  166,
                  185,
                  12,
                  4,
                  19,
                  251,
                  149,
                  75,
                  194,
                  118,
                  194,
                  128
                ])] ==
                null
            ? null
            : t2wJicbclzBy.fromJson(po3kZfbMRqgbb[_obfStr(<int>[
                231,
                91,
                43,
                176,
                156,
                51,
                127,
                139,
                218,
                80,
                110,
                231
              ], <int>[
                255,
                85,
                126,
                250,
                192,
                224,
                32,
                186,
                180
              ], <int>[
                20,
                163,
                86,
                161,
                154,
                207,
                72,
                192,
                24,
                100,
                93,
                84,
                124,
                86,
                120,
                26
              ])] as Map<String, dynamic>),
        versionId: po3kZfbMRqgbb[_obfStr(<int>[
          152,
          175,
          111,
          168,
          234,
          254,
          77,
          149,
          156,
          5,
          147,
          179
        ], <int>[
          160,
          22,
          81,
          76,
          234,
          64,
          248,
          40,
          124,
          187
        ], <int>[
          145,
          236,
          244,
          245,
          212,
          218,
          132,
          13,
          215,
          31,
          173,
          53,
          248,
          15,
          199,
          116
        ])] as int?,
        updateTime: po3kZfbMRqgbb[_obfStr(<int>[
          95,
          231,
          199,
          159,
          191,
          35,
          174,
          99,
          109,
          13,
          254,
          164
        ], <int>[
          163,
          139,
          152,
          121,
          194,
          7,
          203,
          216,
          30,
          195,
          88
        ], <int>[
          43,
          232,
          27,
          140,
          120,
          168,
          209,
          73,
          186,
          186,
          188,
          42,
          180,
          101,
          172,
          133
        ])] as int?,
        updateTimeMs: po3kZfbMRqgbb[_obfStr(<int>[
          137,
          14,
          245,
          79,
          127,
          152,
          141,
          46,
          112,
          122,
          36,
          245
        ], <int>[
          235,
          21,
          139,
          77,
          222,
          97,
          205,
          8,
          41,
          30,
          201,
          14,
          137,
          232
        ], <int>[
          45,
          232,
          214,
          6,
          242,
          60,
          136,
          142,
          77,
          231,
          148,
          172,
          168,
          107,
          70,
          67
        ])] as int?,
        lastMsg: po3kZfbMRqgbb[_obfStr(<int>[
                  110,
                  145,
                  78,
                  151,
                  234,
                  177,
                  231,
                  51,
                  123,
                  1,
                  109,
                  110
                ], <int>[
                  143,
                  28,
                  14,
                  190,
                  103,
                  53,
                  86,
                  183
                ], <int>[
                  155,
                  106,
                  127,
                  149,
                  13,
                  41,
                  83,
                  45,
                  91,
                  207,
                  109,
                  191,
                  234,
                  108,
                  183,
                  29
                ])] ==
                null
            ? null
            : t1S1ChcMDi2db.fromJson(po3kZfbMRqgbb[_obfStr(<int>[
                26,
                45,
                11,
                8,
                57,
                46,
                163,
                66,
                14,
                101,
                208,
                131
              ], <int>[
                72,
                205,
                11,
                216,
                131,
                80,
                31,
                179
              ], <int>[
                179,
                98,
                69,
                238,
                186,
                50,
                199,
                122,
                205,
                53,
                37,
                50,
                217,
                174,
                96,
                81
              ])] as Map<String, dynamic>),
        unreadGiftCount: po3kZfbMRqgbb[_obfStr(<int>[
          239,
          254,
          201,
          27,
          232,
          163,
          41,
          180,
          132,
          48,
          162,
          246
        ], <int>[
          7,
          122,
          153,
          16,
          211,
          93,
          199,
          20,
          169,
          163,
          224,
          31,
          80,
          9,
          184,
          73,
          243
        ], <int>[
          246,
          190,
          35,
          176,
          219,
          33,
          213,
          220,
          90,
          79,
          177,
          96,
          143,
          115,
          148,
          195
        ])] as int?,
        unreadCount: po3kZfbMRqgbb[_obfStr(<int>[
          253,
          134,
          195,
          177,
          56,
          250,
          202,
          8,
          134,
          143,
          55,
          8
        ], <int>[
          13,
          112,
          190,
          143,
          216,
          196,
          125,
          198,
          124,
          3,
          42,
          98
        ], <int>[
          171,
          16,
          203,
          12,
          51,
          182,
          242,
          48,
          76,
          7,
          103,
          65,
          142,
          51,
          176,
          140
        ])] as int?,
        unreadContent: po3kZfbMRqgbb[_obfStr(<int>[
          139,
          239,
          95,
          251,
          100,
          165,
          51,
          129,
          252,
          109,
          194,
          82
        ], <int>[
          221,
          3,
          132,
          31,
          71,
          240,
          192,
          47,
          97,
          59,
          187,
          43,
          87,
          218
        ], <int>[
          127,
          145,
          12,
          203,
          217,
          27,
          183,
          87,
          29,
          47,
          243,
          203,
          145,
          119,
          128,
          199
        ])]
            ?.toString(),
        isOfficial: po3kZfbMRqgbb[_obfStr(<int>[
          72,
          87,
          63,
          70,
          188,
          85,
          77,
          246,
          39,
          70,
          211,
          51
        ], <int>[
          185,
          76,
          55,
          138,
          176,
          113,
          190,
          95,
          237,
          51,
          126
        ], <int>[
          68,
          143,
          197,
          243,
          124,
          132,
          136,
          210,
          83,
          11,
          95,
          88,
          237,
          56,
          241,
          8
        ])] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'contact_id': contactId,
        'contact_type': contactType?.value,
        'contact_bus_type': contactBusType,
        'peer_user': peerUser?.toJson(),
        'version_id': versionId,
        'update_time': updateTime,
        'update_time_ms': updateTimeMs,
        'last_msg': lastMsg?.toJson(),
        'unread_gift_count': unreadGiftCount,
        'unread_count': unreadCount,
        'unread_content': unreadContent,
        'is_official': isOfficial,
      };
}

// 消息类型 1 文本 | 2 图片 | 3 语音 | 4 礼物 | 5 Tips | 6 卡片 | 7 分享房间 | 8 视频聊天 | 9 视频 | 10 私密视频 | 11 私密图片
enum ekoemYbVcl3c {
  evKKhCfFMP07(1),
  evJhHP0MBJhdb(2),
  evZXEfhaOCWdb(3),
  evIwqvt2PyB5(4),
  evUul5hbFztk4(5),
  evk0cec4KvvF(6),
  evyUv8nbpaIQd(7),
  evVBinLb2GWjR(8),
  evSrbt0bZ8PzX(9),
  evSIqMVbkA62d(10),
  evTGdnmbJhkZF(11);

  final int value;
  const ekoemYbVcl3c(this.value);
  static ekoemYbVcl3c? fromJson(dynamic pDseCoctI99cb) {
    if (pDseCoctI99cb is int) {
      return ekoemYbVcl3c.values.firstWhere(
        (pMAHHTbzrlqO) => pMAHHTbzrlqO.value == pDseCoctI99cb,
        orElse: () => ekoemYbVcl3c.evKKhCfFMP07,
      );
    }
    return null;
  }
}

class t1S1ChcMDi2db {
  final int? contactId;
  final tUj499bnpghkb? sendUser;
  final int? senderUid;
  final tuEmlkSeNid? content;
  final tRe7IDonZ5H? meta;
  final bool? showRewardInfo;
  final num? diamondPrice;
  final String? liveId;
  final int? createTime;
  final int? createTimeMs;
  final int? msgId;
  final ekoemYbVcl3c? msgType;
  final int? peerUid;
  final int? receiverUid;
  final int? updateTime;
  final int? updateTimeMs;

  const t1S1ChcMDi2db({
    this.contactId,
    this.sendUser,
    this.senderUid,
    this.content,
    this.meta,
    this.showRewardInfo,
    this.diamondPrice,
    this.liveId,
    this.createTime,
    this.createTimeMs,
    this.msgId,
    this.msgType,
    this.peerUid,
    this.receiverUid,
    this.updateTime,
    this.updateTimeMs,
  });

  factory t1S1ChcMDi2db.fromJson(Map<String, dynamic> pAkugrfEYZP) =>
      t1S1ChcMDi2db(
        contactId: pAkugrfEYZP[_obfStr(<int>[
          171,
          87,
          217,
          16,
          138,
          160,
          212,
          42,
          249,
          18,
          114,
          108
        ], <int>[
          145,
          208,
          227,
          114,
          166,
          179,
          64,
          3,
          16,
          81
        ], <int>[
          81,
          182,
          146,
          17,
          227,
          205,
          104,
          139,
          51,
          217,
          10,
          28,
          249,
          35,
          142,
          65
        ])] as int?,
        sendUser: pAkugrfEYZP[_obfStr(<int>[
                  2,
                  138,
                  7,
                  216,
                  94,
                  67,
                  88,
                  60,
                  44,
                  102,
                  115,
                  44
                ], <int>[
                  27,
                  200,
                  192,
                  243,
                  15,
                  120,
                  185,
                  136,
                  234
                ], <int>[
                  215,
                  215,
                  255,
                  62,
                  183,
                  214,
                  200,
                  211,
                  173,
                  130,
                  95,
                  1,
                  101,
                  75,
                  89,
                  251
                ])] ==
                null
            ? null
            : tUj499bnpghkb.fromJson(pAkugrfEYZP[_obfStr(<int>[
                124,
                69,
                27,
                143,
                34,
                57,
                187,
                82,
                86,
                55,
                183,
                227
              ], <int>[
                249,
                4,
                203,
                160,
                221,
                184,
                20,
                214,
                228
              ], <int>[
                177,
                137,
                249,
                250,
                88,
                144,
                80,
                249,
                57,
                33,
                161,
                41,
                9,
                222,
                247,
                10
              ])] as Map<String, dynamic>),
        senderUid: pAkugrfEYZP[_obfStr(<int>[
          120,
          36,
          209,
          71,
          206,
          235,
          233,
          14,
          136,
          132,
          185,
          134
        ], <int>[
          162,
          236,
          54,
          105,
          84,
          133,
          195,
          183,
          36,
          153
        ], <int>[
          61,
          100,
          116,
          216,
          252,
          209,
          119,
          109,
          206,
          60,
          92,
          190,
          62,
          248,
          143,
          238
        ])] as int?,
        content: pAkugrfEYZP[_obfStr(<int>[
                  27,
                  244,
                  197,
                  67,
                  59,
                  54,
                  161,
                  207,
                  73,
                  232,
                  221,
                  44
                ], <int>[
                  72,
                  49,
                  130,
                  164,
                  66,
                  53,
                  228
                ], <int>[
                  153,
                  234,
                  253,
                  53,
                  183,
                  176,
                  128,
                  13,
                  115,
                  111,
                  215,
                  139,
                  16,
                  169,
                  247,
                  212
                ])] ==
                null
            ? null
            : tuEmlkSeNid.fromJson(pAkugrfEYZP[_obfStr(<int>[
                189,
                166,
                238,
                161,
                222,
                134,
                94,
                215,
                250,
                9,
                107,
                31
              ], <int>[
                129,
                126,
                130,
                123,
                104,
                88,
                75
              ], <int>[
                127,
                247,
                168,
                252,
                1,
                28,
                47,
                204,
                211,
                129,
                191,
                212,
                212,
                78,
                220,
                116
              ])] as Map<String, dynamic>),
        meta: pAkugrfEYZP[_obfStr(<int>[
                  100,
                  201,
                  76,
                  28,
                  198,
                  97,
                  91,
                  253,
                  61,
                  120,
                  62,
                  205
                ], <int>[
                  247,
                  6,
                  51,
                  155
                ], <int>[
                  7,
                  115,
                  79,
                  199,
                  163,
                  204,
                  4,
                  37,
                  105,
                  224,
                  212,
                  211,
                  203,
                  143,
                  4,
                  244
                ])] ==
                null
            ? null
            : tRe7IDonZ5H.fromJson(pAkugrfEYZP[_obfStr(<int>[
                34,
                161,
                89,
                196,
                166,
                179,
                123,
                179,
                95,
                242,
                110,
                117
              ], <int>[
                9,
                207,
                231,
                34
              ], <int>[
                55,
                89,
                220,
                32,
                202,
                54,
                81,
                208,
                81,
                137,
                5,
                233,
                171,
                191,
                47,
                61
              ])] as Map<String, dynamic>),
        showRewardInfo: pAkugrfEYZP[_obfStr(<int>[
          75,
          133,
          40,
          133,
          55,
          10,
          43,
          39,
          222,
          79,
          136,
          143
        ], <int>[
          28,
          148,
          40,
          161,
          16,
          121,
          81,
          224,
          161,
          156,
          7,
          87,
          51,
          79,
          233,
          213
        ], <int>[
          216,
          132,
          22,
          221,
          27,
          8,
          228,
          94,
          250,
          181,
          153,
          22,
          13,
          165,
          224,
          44
        ])] as bool?,
        diamondPrice: pAkugrfEYZP[_obfStr(<int>[
          116,
          93,
          237,
          220,
          226,
          59,
          58,
          218,
          229,
          63,
          66,
          231
        ], <int>[
          185,
          202,
          47,
          59,
          27,
          60,
          47,
          102,
          12,
          142,
          5,
          220,
          26
        ], <int>[
          32,
          202,
          202,
          81,
          200,
          60,
          235,
          252,
          200,
          201,
          81,
          3,
          96,
          47,
          126,
          240
        ])] as num?,
        liveId: pAkugrfEYZP[_obfStr(<int>[
          39,
          7,
          107,
          182,
          243,
          228,
          166,
          175,
          222,
          198,
          32,
          20
        ], <int>[
          60,
          39,
          27,
          19,
          28,
          97,
          235
        ], <int>[
          80,
          155,
          115,
          187,
          137,
          8,
          15,
          162,
          129,
          233,
          243,
          88,
          246,
          95,
          132,
          153
        ])]
            ?.toString(),
        createTime: pAkugrfEYZP[_obfStr(<int>[
          102,
          187,
          19,
          174,
          126,
          65,
          64,
          80,
          184,
          172,
          43,
          145
        ], <int>[
          60,
          101,
          61,
          44,
          197,
          31,
          220,
          92,
          219,
          123,
          75
        ], <int>[
          32,
          7,
          61,
          159,
          224,
          198,
          31,
          90,
          228,
          224,
          254,
          35,
          59,
          0,
          185,
          48
        ])] as int?,
        createTimeMs: pAkugrfEYZP[_obfStr(<int>[
          188,
          187,
          73,
          155,
          93,
          110,
          199,
          224,
          217,
          103,
          134,
          144
        ], <int>[
          212,
          216,
          4,
          183,
          233,
          67,
          218,
          46,
          165,
          83,
          182,
          86,
          251,
          173
        ], <int>[
          172,
          84,
          225,
          31,
          160,
          247,
          242,
          241,
          8,
          254,
          17,
          196,
          107,
          249,
          11,
          40
        ])] as int?,
        msgId: pAkugrfEYZP[_obfStr(<int>[
          37,
          164,
          52,
          255,
          78,
          79,
          93,
          19,
          190,
          225,
          88,
          31
        ], <int>[
          177,
          89,
          90,
          40,
          198,
          249
        ], <int>[
          107,
          250,
          162,
          54,
          215,
          74,
          93,
          216,
          248,
          213,
          184,
          224,
          92,
          230,
          82,
          62
        ])] as int?,
        msgType: ekoemYbVcl3c.fromJson(pAkugrfEYZP[_obfStr(<int>[
          226,
          136,
          111,
          171,
          158,
          74,
          137,
          145,
          238,
          234,
          52,
          17
        ], <int>[
          78,
          220,
          72,
          53,
          148,
          30,
          111,
          101
        ], <int>[
          2,
          176,
          247,
          148,
          53,
          203,
          155,
          154,
          112,
          134,
          27,
          66,
          7,
          129,
          117,
          134
        ])]),
        peerUid: pAkugrfEYZP[_obfStr(<int>[
          229,
          227,
          167,
          100,
          51,
          112,
          153,
          30,
          146,
          52,
          51,
          179
        ], <int>[
          100,
          163,
          148,
          118,
          25,
          14,
          178,
          16
        ], <int>[
          203,
          146,
          174,
          250,
          149,
          151,
          212,
          176,
          206,
          16,
          75,
          89,
          24,
          203,
          194,
          186
        ])] as int?,
        receiverUid: pAkugrfEYZP[_obfStr(<int>[
          41,
          20,
          111,
          103,
          223,
          157,
          182,
          48,
          42,
          134,
          38,
          122
        ], <int>[
          78,
          78,
          187,
          129,
          24,
          255,
          127,
          99,
          205,
          182,
          251,
          43
        ], <int>[
          219,
          161,
          235,
          85,
          242,
          168,
          124,
          66,
          137,
          71,
          211,
          138,
          245,
          127,
          34,
          14
        ])] as int?,
        updateTime: pAkugrfEYZP[_obfStr(<int>[
          71,
          232,
          139,
          35,
          205,
          28,
          85,
          0,
          162,
          97,
          239,
          128
        ], <int>[
          122,
          88,
          244,
          66,
          102,
          2,
          150,
          155,
          210,
          212,
          165
        ], <int>[
          130,
          93,
          106,
          154,
          247,
          166,
          130,
          133,
          9,
          101,
          111,
          73,
          119,
          181,
          210,
          218
        ])] as int?,
        updateTimeMs: pAkugrfEYZP[_obfStr(<int>[
          250,
          39,
          96,
          4,
          54,
          112,
          30,
          20,
          186,
          193,
          156,
          215
        ], <int>[
          157,
          90,
          61,
          187,
          166,
          200,
          175,
          60,
          245,
          183,
          190,
          169,
          115,
          149
        ], <int>[
          95,
          205,
          228,
          152,
          134,
          221,
          196,
          169,
          204,
          78,
          2,
          91,
          164,
          165,
          116,
          202
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'contact_id': contactId,
        'send_user': sendUser?.toJson(),
        'sender_uid': senderUid,
        'content': content?.toJson(),
        'meta': meta?.toJson(),
        'show_reward_info': showRewardInfo,
        'diamond_price': diamondPrice,
        'live_id': liveId,
        'create_time': createTime,
        'create_time_ms': createTimeMs,
        'msg_id': msgId,
        'msg_type': msgType?.value,
        'peer_uid': peerUid,
        'receiver_uid': receiverUid,
        'update_time': updateTime,
        'update_time_ms': updateTimeMs,
      };
}

class tuEmlkSeNid {
  final tEAvlw8mBkQ? textContent;
  final tIh9fBsyiPs? imageContent;
  final tdRATYQ5yam? giftContent;
  final t6SgNuE8pNO? audioContent;
  final tHHmvabyHkieb? tipsContent;
  final t933GYbctb3z? cardContent;

  const tuEmlkSeNid({
    this.textContent,
    this.imageContent,
    this.giftContent,
    this.audioContent,
    this.tipsContent,
    this.cardContent,
  });

  factory tuEmlkSeNid.fromJson(Map<String, dynamic> pzl9Elc0MNEe) =>
      tuEmlkSeNid(
        textContent: pzl9Elc0MNEe[_obfStr(<int>[
                  155,
                  175,
                  10,
                  60,
                  97,
                  124,
                  163,
                  109,
                  186,
                  176,
                  14,
                  96
                ], <int>[
                  69,
                  204,
                  14,
                  159,
                  116,
                  90,
                  34,
                  45,
                  238,
                  138,
                  149,
                  61
                ], <int>[
                  93,
                  178,
                  123,
                  213,
                  109,
                  233,
                  253,
                  79,
                  198,
                  226,
                  146,
                  100,
                  32,
                  10,
                  4,
                  37
                ])] ==
                null
            ? null
            : tEAvlw8mBkQ.fromJson(pzl9Elc0MNEe[_obfStr(<int>[
                40,
                94,
                97,
                92,
                64,
                99,
                40,
                150,
                3,
                174,
                189,
                158
              ], <int>[
                219,
                107,
                149,
                91,
                93,
                125,
                41,
                98,
                210,
                121,
                143,
                194
              ], <int>[
                100,
                162,
                246,
                125,
                171,
                123,
                189,
                48,
                66,
                181,
                92,
                145,
                90,
                255,
                198,
                207
              ])] as Map<String, dynamic>),
        imageContent: pzl9Elc0MNEe[_obfStr(<int>[
                  116,
                  231,
                  124,
                  97,
                  72,
                  59,
                  173,
                  110,
                  123,
                  4,
                  83,
                  224
                ], <int>[
                  231,
                  52,
                  161,
                  90,
                  56,
                  179,
                  120,
                  97,
                  14,
                  74,
                  231,
                  233,
                  34
                ], <int>[
                  99,
                  238,
                  119,
                  176,
                  53,
                  53,
                  12,
                  18,
                  216,
                  249,
                  230,
                  52,
                  176,
                  32,
                  110,
                  171
                ])] ==
                null
            ? null
            : tIh9fBsyiPs.fromJson(pzl9Elc0MNEe[_obfStr(<int>[
                31,
                126,
                138,
                116,
                38,
                102,
                96,
                114,
                68,
                106,
                88,
                54
              ], <int>[
                193,
                51,
                254,
                32,
                161,
                94,
                99,
                113,
                128,
                8,
                200,
                5,
                78
              ], <int>[
                140,
                60,
                155,
                117,
                104,
                123,
                45,
                191,
                116,
                46,
                109,
                75,
                246,
                149,
                22,
                98
              ])] as Map<String, dynamic>),
        giftContent: pzl9Elc0MNEe[_obfStr(<int>[
                  62,
                  172,
                  20,
                  64,
                  94,
                  214,
                  152,
                  218,
                  106,
                  139,
                  180,
                  223
                ], <int>[
                  74,
                  67,
                  7,
                  6,
                  45,
                  43,
                  164,
                  53,
                  114,
                  62,
                  60,
                  31
                ], <int>[
                  137,
                  99,
                  27,
                  67,
                  231,
                  46,
                  156,
                  159,
                  111,
                  4,
                  188,
                  150,
                  39,
                  237,
                  15,
                  144
                ])] ==
                null
            ? null
            : tdRATYQ5yam.fromJson(pzl9Elc0MNEe[_obfStr(<int>[
                130,
                135,
                101,
                245,
                253,
                175,
                7,
                169,
                227,
                225,
                65,
                122
              ], <int>[
                172,
                35,
                60,
                225,
                59,
                200,
                91,
                91,
                213,
                58,
                234,
                162
              ], <int>[
                115,
                31,
                193,
                205,
                137,
                98,
                12,
                37,
                102,
                19,
                135,
                20,
                88,
                179,
                252,
                255
              ])] as Map<String, dynamic>),
        audioContent: pzl9Elc0MNEe[_obfStr(<int>[
                  107,
                  73,
                  150,
                  1,
                  253,
                  71,
                  134,
                  12,
                  214,
                  227,
                  185,
                  101
                ], <int>[
                  18,
                  16,
                  10,
                  166,
                  201,
                  82,
                  216,
                  97,
                  171,
                  190,
                  67,
                  44,
                  86
                ], <int>[
                  5,
                  65,
                  123,
                  79,
                  95,
                  114,
                  54,
                  51,
                  250,
                  170,
                  1,
                  32,
                  229,
                  3,
                  195,
                  33
                ])] ==
                null
            ? null
            : t6SgNuE8pNO.fromJson(pzl9Elc0MNEe[_obfStr(<int>[
                237,
                244,
                245,
                158,
                174,
                52,
                63,
                196,
                3,
                123,
                85,
                12
              ], <int>[
                173,
                198,
                238,
                68,
                156,
                162,
                101,
                73,
                236,
                251,
                166,
                248,
                160
              ], <int>[
                44,
                165,
                104,
                220,
                100,
                93,
                215,
                137,
                116,
                135,
                75,
                173,
                183,
                125,
                99,
                236
              ])] as Map<String, dynamic>),
        tipsContent: pzl9Elc0MNEe[_obfStr(<int>[
                  167,
                  129,
                  89,
                  48,
                  212,
                  114,
                  132,
                  116,
                  240,
                  205,
                  16,
                  105
                ], <int>[
                  32,
                  180,
                  151,
                  179,
                  218,
                  229,
                  170,
                  255,
                  229,
                  143,
                  54,
                  204
                ], <int>[
                  36,
                  108,
                  202,
                  41,
                  160,
                  96,
                  64,
                  18,
                  239,
                  222,
                  249,
                  247,
                  58,
                  31,
                  211,
                  63
                ])] ==
                null
            ? null
            : tHHmvabyHkieb.fromJson(pzl9Elc0MNEe[_obfStr(<int>[
                10,
                118,
                66,
                210,
                12,
                93,
                201,
                162,
                84,
                96,
                143,
                78
              ], <int>[
                12,
                19,
                231,
                118,
                132,
                12,
                129,
                116,
                185,
                211,
                125,
                50
              ], <int>[
                201,
                149,
                6,
                17,
                178,
                62,
                231,
                29,
                193,
                65,
                52,
                229,
                21,
                23,
                211,
                179
              ])] as Map<String, dynamic>),
        cardContent: pzl9Elc0MNEe[_obfStr(<int>[
                  101,
                  99,
                  46,
                  86,
                  145,
                  223,
                  90,
                  209,
                  43,
                  113,
                  144,
                  253
                ], <int>[
                  9,
                  7,
                  76,
                  15,
                  212,
                  11,
                  220,
                  72,
                  143,
                  1,
                  124,
                  240
                ], <int>[
                  239,
                  26,
                  9,
                  88,
                  248,
                  143,
                  126,
                  68,
                  241,
                  28,
                  161,
                  105,
                  162,
                  115,
                  200,
                  88
                ])] ==
                null
            ? null
            : t933GYbctb3z.fromJson(pzl9Elc0MNEe[_obfStr(<int>[
                73,
                25,
                44,
                166,
                167,
                211,
                115,
                94,
                233,
                143,
                105,
                141
              ], <int>[
                36,
                168,
                244,
                190,
                62,
                148,
                252,
                126,
                219,
                55,
                146,
                247
              ], <int>[
                26,
                64,
                79,
                106,
                192,
                21,
                46,
                52,
                79,
                216,
                204,
                78,
                218,
                23,
                223,
                76
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'text_content': textContent?.toJson(),
        'image_content': imageContent?.toJson(),
        'gift_content': giftContent?.toJson(),
        'audio_content': audioContent?.toJson(),
        'tips_content': tipsContent?.toJson(),
        'card_content': cardContent?.toJson(),
      };
}

class t933GYbctb3z {
  final bool? fromOpt;
  final int? imageHeight;
  final int? imageWidth;
  final String? imageUrl;
  final String? title;
  final String? link;
  final String? text;

  const t933GYbctb3z({
    this.fromOpt,
    this.imageHeight,
    this.imageWidth,
    this.imageUrl,
    this.title,
    this.link,
    this.text,
  });

  factory t933GYbctb3z.fromJson(Map<String, dynamic> poafdqb3AYuI) =>
      t933GYbctb3z(
        fromOpt: poafdqb3AYuI[_obfStr(<int>[
          113,
          101,
          23,
          102,
          109,
          244,
          100,
          189,
          191,
          169,
          128,
          171
        ], <int>[
          214,
          211,
          44,
          54,
          119,
          130,
          25,
          142
        ], <int>[
          16,
          218,
          201,
          223,
          103,
          60,
          251,
          239,
          84,
          128,
          199,
          169,
          171,
          101,
          104,
          169
        ])] as bool?,
        imageHeight: poafdqb3AYuI[_obfStr(<int>[
          72,
          206,
          114,
          105,
          235,
          137,
          239,
          168,
          68,
          221,
          105,
          121
        ], <int>[
          87,
          254,
          34,
          32,
          254,
          132,
          180,
          13,
          204,
          89,
          19,
          109
        ], <int>[
          132,
          229,
          159,
          220,
          216,
          13,
          208,
          143,
          167,
          76,
          163,
          170,
          3,
          88,
          90,
          253
        ])] as int?,
        imageWidth: poafdqb3AYuI[_obfStr(<int>[
          185,
          250,
          103,
          77,
          176,
          127,
          216,
          173,
          136,
          137,
          114,
          209
        ], <int>[
          190,
          62,
          147,
          197,
          70,
          150,
          90,
          108,
          99,
          161,
          32
        ], <int>[
          86,
          25,
          157,
          25,
          115,
          108,
          163,
          124,
          173,
          214,
          26,
          223,
          77,
          51,
          238,
          55
        ])] as int?,
        imageUrl: poafdqb3AYuI[_obfStr(<int>[
          61,
          192,
          89,
          80,
          80,
          7,
          234,
          168,
          112,
          49,
          196,
          146
        ], <int>[
          14,
          241,
          59,
          224,
          69,
          234,
          50,
          183,
          116
        ], <int>[
          40,
          143,
          235,
          16,
          16,
          165,
          183,
          3,
          191,
          124,
          78,
          49,
          14,
          168,
          10,
          164
        ])]
            ?.toString(),
        title: poafdqb3AYuI[_obfStr(<int>[
          154,
          149,
          252,
          248,
          125,
          187,
          132,
          236,
          164,
          169,
          81,
          19
        ], <int>[
          55,
          202,
          70,
          224,
          129
        ], <int>[
          214,
          79,
          74,
          129,
          0,
          129,
          249,
          166,
          36,
          13,
          29,
          255,
          99,
          1,
          104,
          41
        ])]
            ?.toString(),
        link: poafdqb3AYuI[_obfStr(<int>[
          39,
          88,
          63,
          115,
          119,
          32,
          179,
          159,
          179,
          243,
          246,
          205
        ], <int>[
          68,
          34,
          155,
          165
        ], <int>[
          186,
          211,
          200,
          126,
          189,
          243,
          69,
          49,
          182,
          220,
          245,
          63,
          220,
          164,
          50,
          32
        ])]
            ?.toString(),
        text: poafdqb3AYuI[_obfStr(<int>[
          12,
          68,
          57,
          67,
          213,
          189,
          155,
          53,
          200,
          4,
          32,
          219
        ], <int>[
          255,
          149,
          135,
          166
        ], <int>[
          193,
          108,
          93,
          15,
          71,
          174,
          123,
          168,
          213,
          103,
          235,
          33,
          230,
          80,
          254,
          170
        ])]
            ?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'from_opt': fromOpt,
        'image_height': imageHeight,
        'image_width': imageWidth,
        'image_url': imageUrl,
        'title': title,
        'link': link,
        'text': text,
      };
}

class tEAvlw8mBkQ {
  final String? content;
  final String? highlightContent;
  final List<t4H5ZvpEac5>? highlights;
  final List<String>? leading;

  const tEAvlw8mBkQ(
      {this.content, this.highlightContent, this.highlights, this.leading});

  factory tEAvlw8mBkQ.fromJson(Map<String, dynamic> pP0a3rb3OqsK) =>
      tEAvlw8mBkQ(
        content: pP0a3rb3OqsK[_obfStr(<int>[
          229,
          24,
          162,
          93,
          17,
          226,
          141,
          213,
          245,
          61,
          0,
          122
        ], <int>[
          160,
          68,
          185,
          216,
          55,
          73,
          14
        ], <int>[
          108,
          9,
          77,
          178,
          65,
          102,
          124,
          65,
          220,
          167,
          246,
          143,
          9,
          98,
          96,
          38
        ])]
            ?.toString(),
        highlightContent: pP0a3rb3OqsK[_obfStr(<int>[
          219,
          124,
          54,
          92,
          211,
          94,
          192,
          217,
          63,
          56,
          172,
          203
        ], <int>[
          72,
          245,
          49,
          164,
          238,
          112,
          147,
          21,
          238,
          106,
          62,
          112,
          191,
          59,
          181,
          27,
          18
        ], <int>[
          181,
          29,
          85,
          47,
          234,
          84,
          92,
          19,
          30,
          246,
          198,
          204,
          35,
          111,
          18,
          153
        ])]
            ?.toString(),
        highlights: (pP0a3rb3OqsK[_obfStr(<int>[
          213,
          224,
          53,
          189,
          66,
          105,
          55,
          122,
          56,
          16,
          212,
          131
        ], <int>[
          33,
          185,
          234,
          195,
          122,
          45,
          162,
          216,
          229,
          83
        ], <int>[
          27,
          21,
          216,
          3,
          44,
          0,
          232,
          104,
          21,
          43,
          195,
          109,
          92,
          214,
          160,
          11
        ])] as List?)
            ?.map((pA6AvVbMkm1) =>
                t4H5ZvpEac5.fromJson(pA6AvVbMkm1 as Map<String, dynamic>))
            .toList(),
        leading: (pP0a3rb3OqsK[_obfStr(<int>[
          148,
          158,
          166,
          127,
          194,
          3,
          123,
          183,
          131,
          159,
          96,
          192
        ], <int>[
          14,
          68,
          46,
          89,
          28,
          22,
          212
        ], <int>[
          163,
          100,
          225,
          73,
          52,
          222,
          251,
          145,
          184,
          16,
          141,
          48,
          110,
          220,
          190,
          227
        ])] as List?)
            ?.map((pPQLbdctuxYe) => pPQLbdctuxYe.toString())
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'content': content,
        'highlight_content': highlightContent,
        'highlights':
            highlights?.map((p8BF141ejv9) => p8BF141ejv9.toJson()).toList(),
        'leading': leading,
      };
}

class tIh9fBsyiPs {
  final String? url;
  final int? width;
  final int? height;

  const tIh9fBsyiPs({this.url, this.width, this.height});

  factory tIh9fBsyiPs.fromJson(Map<String, dynamic> pmkNxDb6YK65) =>
      tIh9fBsyiPs(
        url: pmkNxDb6YK65[_obfStr(<int>[
          10,
          98,
          137,
          135,
          154,
          237,
          207,
          155,
          118,
          38,
          232,
          71
        ], <int>[
          93,
          161,
          130
        ], <int>[
          158,
          84,
          229,
          77,
          45,
          111,
          207,
          198,
          248,
          60,
          155,
          78,
          156,
          148,
          80,
          252
        ])]
            ?.toString(),
        width: pmkNxDb6YK65[_obfStr(<int>[
          224,
          186,
          13,
          154,
          138,
          222,
          199,
          152,
          88,
          187,
          19,
          218
        ], <int>[
          192,
          84,
          157,
          32,
          78
        ], <int>[
          34,
          189,
          220,
          214,
          35,
          19,
          54,
          242,
          38,
          6,
          231,
          244,
          84,
          34,
          224,
          134
        ])] as int?,
        height: pmkNxDb6YK65[_obfStr(<int>[
          174,
          168,
          178,
          87,
          36,
          251,
          171,
          97,
          64,
          155,
          103,
          172
        ], <int>[
          231,
          17,
          16,
          184,
          233,
          113
        ], <int>[
          12,
          238,
          126,
          123,
          88,
          106,
          26,
          65,
          61,
          245,
          230,
          21,
          222,
          60,
          226,
          152
        ])] as int?,
      );

  Map<String, dynamic> toJson() =>
      {'url': url, 'width': width, 'height': height};
}

class t6SgNuE8pNO {
  final String? url;
  final int? duration;

  const t6SgNuE8pNO({this.url, this.duration});

  factory t6SgNuE8pNO.fromJson(Map<String, dynamic> pvO3ZAA53h2) => t6SgNuE8pNO(
      url: pvO3ZAA53h2[_obfStr(<int>[
        219,
        123,
        84,
        135,
        38,
        57,
        82,
        56,
        165,
        147,
        46,
        119
      ], <int>[
        189,
        30,
        3
      ], <int>[
        182,
        88,
        145,
        76,
        48,
        239,
        44,
        66,
        93,
        109,
        114,
        57,
        50,
        92,
        137,
        36
      ])]
          ?.toString(),
      duration: pvO3ZAA53h2[_obfStr(<int>[
        149,
        33,
        146,
        204,
        132,
        122,
        246,
        118,
        10,
        139,
        234,
        10
      ], <int>[
        113,
        120,
        39,
        117,
        130,
        131,
        209,
        246
      ], <int>[
        218,
        140,
        31,
        43,
        232,
        177,
        88,
        233,
        69,
        98,
        48,
        90,
        2,
        26,
        205,
        32
      ])] as int?);

  Map<String, dynamic> toJson() => {'url': url, 'duration': duration};
}

class tdRATYQ5yam {
  final int? sender;
  final int? receiver;
  final tKefOGbSX23A? giftNameI18N;
  final String? giftPic;
  final int? giftId;
  final int? num;
  final int? resId;
  final int? giftPrice;
  final int? giftGold;
  final int? giftPoint;
  final String? content;
  final dynamic highlights;

  const tdRATYQ5yam({
    this.sender,
    this.receiver,
    this.giftNameI18N,
    this.giftPic,
    this.giftId,
    this.num,
    this.resId,
    this.giftPrice,
    this.giftGold,
    this.giftPoint,
    this.content,
    this.highlights,
  });

  factory tdRATYQ5yam.fromJson(Map<String, dynamic> pzK22Xb8xwjhb) =>
      tdRATYQ5yam(
        sender: pzK22Xb8xwjhb[_obfStr(<int>[
          14,
          58,
          184,
          254,
          34,
          75,
          233,
          159,
          93,
          62,
          32,
          193
        ], <int>[
          183,
          71,
          252,
          237,
          8,
          248
        ], <int>[
          122,
          146,
          12,
          28,
          8,
          88,
          133,
          99,
          134,
          105,
          42,
          223,
          220,
          202,
          204,
          219
        ])] as int?,
        receiver: pzK22Xb8xwjhb[_obfStr(<int>[
          167,
          157,
          220,
          34,
          169,
          176,
          227,
          233,
          141,
          66,
          156,
          222
        ], <int>[
          75,
          47,
          6,
          97,
          187,
          183,
          93,
          115
        ], <int>[
          63,
          107,
          147,
          251,
          127,
          202,
          173,
          137,
          107,
          126,
          87,
          3,
          43,
          170,
          154,
          144
        ])] as int?,
        giftNameI18N: pzK22Xb8xwjhb[_obfStr(<int>[
                  52,
                  201,
                  105,
                  167,
                  145,
                  25,
                  139,
                  254,
                  14,
                  202,
                  37,
                  163
                ], <int>[
                  114,
                  61,
                  32,
                  84,
                  227,
                  71,
                  169,
                  50,
                  64,
                  145,
                  94,
                  109,
                  248,
                  182,
                  210
                ], <int>[
                  193,
                  43,
                  59,
                  18,
                  94,
                  50,
                  148,
                  2,
                  8,
                  63,
                  33,
                  7,
                  229,
                  224,
                  100,
                  78
                ])] ==
                null
            ? null
            : tKefOGbSX23A.fromJson(pzK22Xb8xwjhb[_obfStr(<int>[
                53,
                63,
                213,
                28,
                220,
                34,
                244,
                158,
                7,
                169,
                167,
                64
              ], <int>[
                233,
                205,
                142,
                251,
                209,
                157,
                166,
                212,
                248,
                93,
                220,
                49,
                146,
                39,
                192
              ], <int>[
                29,
                120,
                42,
                29,
                34,
                190,
                122,
                79,
                231,
                117,
                13,
                126,
                180,
                136,
                79,
                234
              ])] as Map<String, dynamic>),
        giftPic: pzK22Xb8xwjhb[_obfStr(<int>[
          179,
          107,
          60,
          199,
          151,
          78,
          18,
          69,
          76,
          201,
          213,
          62
        ], <int>[
          32,
          91,
          227,
          165,
          48,
          205,
          168,
          66
        ], <int>[
          77,
          68,
          62,
          124,
          39,
          74,
          32,
          249,
          194,
          202,
          154,
          96,
          63,
          226,
          75,
          65
        ])]
            ?.toString(),
        giftId: pzK22Xb8xwjhb[_obfStr(<int>[
          224,
          138,
          80,
          141,
          33,
          250,
          64,
          52,
          130,
          203,
          212,
          217
        ], <int>[
          183,
          213,
          195,
          148,
          252,
          97,
          93
        ], <int>[
          236,
          94,
          87,
          178,
          92,
          112,
          247,
          38,
          217,
          224,
          62,
          157,
          149,
          37,
          178,
          248
        ])] as int?,
        num: pzK22Xb8xwjhb[_obfStr(<int>[
          137,
          91,
          246,
          56,
          229,
          126,
          163,
          133,
          43,
          41,
          165,
          117
        ], <int>[
          223,
          70,
          237
        ], <int>[
          107,
          45,
          110,
          23,
          157,
          64,
          104,
          109,
          122,
          75,
          201,
          132,
          3,
          189,
          62,
          108
        ])] as int?,
        resId: pzK22Xb8xwjhb[_obfStr(<int>[
          116,
          48,
          113,
          57,
          114,
          180,
          17,
          214,
          147,
          197,
          129,
          157
        ], <int>[
          227,
          177,
          111,
          249,
          116,
          202
        ], <int>[
          228,
          233,
          240,
          1,
          183,
          164,
          158,
          207,
          98,
          81,
          216,
          48,
          114,
          224,
          255,
          155
        ])] as int?,
        giftPrice: pzK22Xb8xwjhb[_obfStr(<int>[
          168,
          77,
          123,
          146,
          102,
          182,
          38,
          1,
          139,
          113,
          63,
          234
        ], <int>[
          219,
          112,
          52,
          150,
          245,
          7,
          211,
          33,
          231,
          14
        ], <int>[
          7,
          56,
          123,
          106,
          87,
          34,
          77,
          218,
          210,
          251,
          39,
          41,
          201,
          105,
          64,
          204
        ])] as int?,
        giftGold: pzK22Xb8xwjhb[_obfStr(<int>[
          51,
          139,
          194,
          29,
          132,
          172,
          3,
          114,
          215,
          114,
          88,
          30
        ], <int>[
          146,
          41,
          244,
          110,
          237,
          147,
          217,
          175,
          216
        ], <int>[
          35,
          199,
          158,
          69,
          158,
          131,
          124,
          98,
          202,
          241,
          45,
          26,
          107,
          70,
          99,
          197
        ])] as int?,
        giftPoint: pzK22Xb8xwjhb[_obfStr(<int>[
          81,
          226,
          13,
          88,
          104,
          105,
          132,
          161,
          3,
          188,
          245,
          201
        ], <int>[
          180,
          104,
          7,
          67,
          213,
          19,
          166,
          77,
          11,
          84
        ], <int>[
          41,
          212,
          145,
          179,
          144,
          118,
          66,
          233,
          87,
          213,
          190,
          201,
          73,
          18,
          53,
          102
        ])] as int?,
        content: pzK22Xb8xwjhb[_obfStr(<int>[
          166,
          57,
          52,
          88,
          97,
          151,
          72,
          143,
          130,
          19,
          123,
          108
        ], <int>[
          161,
          29,
          108,
          178,
          7,
          44,
          147
        ], <int>[
          34,
          243,
          108,
          18,
          134,
          7,
          73,
          205,
          32,
          23,
          238,
          54,
          158,
          194,
          212,
          112
        ])]
            ?.toString(),
        highlights: pzK22Xb8xwjhb[_obfStr(<int>[
          204,
          238,
          139,
          65,
          132,
          60,
          124,
          120,
          77,
          211,
          158,
          120
        ], <int>[
          54,
          154,
          154,
          46,
          82,
          213,
          172,
          37,
          24,
          225
        ], <int>[
          211,
          131,
          107,
          72,
          10,
          5,
          80,
          35,
          149,
          179,
          188,
          208,
          93,
          86,
          243,
          185
        ])],
      );

  Map<String, dynamic> toJson() => {
        'sender': sender,
        'receiver': receiver,
        'gift_name_i18_n': giftNameI18N?.toJson(),
        'gift_pic': giftPic,
        'gift_id': giftId,
        'num': num,
        'res_id': resId,
        'gift_price': giftPrice,
        'gift_gold': giftGold,
        'gift_point': giftPoint,
        'content': content,
        'highlights': highlights,
      };
}

class tHHmvabyHkieb {
  final String? tips;
  final List<t4H5ZvpEac5>? highlights;
  const tHHmvabyHkieb({this.tips, this.highlights});

  factory tHHmvabyHkieb.fromJson(Map<String, dynamic> pjYF9T2DkUc) =>
      tHHmvabyHkieb(
        tips: pjYF9T2DkUc[_obfStr(<int>[
          72,
          144,
          162,
          58,
          206,
          142,
          47,
          27,
          100,
          38,
          8,
          241
        ], <int>[
          213,
          2,
          255,
          44
        ], <int>[
          58,
          209,
          71,
          72,
          36,
          117,
          220,
          131,
          108,
          200,
          112,
          221,
          124,
          2,
          45,
          231
        ])]
            ?.toString(),
        highlights: (pjYF9T2DkUc[_obfStr(<int>[
          155,
          103,
          174,
          233,
          66,
          94,
          57,
          118,
          27,
          70,
          10,
          203
        ], <int>[
          59,
          188,
          89,
          162,
          76,
          67,
          248,
          2,
          158,
          209
        ], <int>[
          123,
          153,
          230,
          147,
          216,
          6,
          125,
          82,
          195,
          2,
          189,
          119,
          3,
          114,
          203,
          103
        ])] as List?)
            ?.map((pRlRVCdpaji) =>
                t4H5ZvpEac5.fromJson(pRlRVCdpaji as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'tips': tips,
        'highlights':
            highlights?.map((pzrdtmcyv4wv) => pzrdtmcyv4wv.toJson()).toList(),
      };
}

class t5VZlntFQ1B {
  final String? links;
  final String? textColor;
  const t5VZlntFQ1B({this.links, this.textColor});

  factory t5VZlntFQ1B.fromJson(Map<String, dynamic> pqsVzHbXbdHeb) =>
      t5VZlntFQ1B(
          links: pqsVzHbXbdHeb[_obfStr(<int>[
            198,
            68,
            42,
            86,
            3,
            213,
            162,
            56,
            144,
            145,
            107,
            3
          ], <int>[
            156,
            111,
            144,
            34,
            36
          ], <int>[
            76,
            39,
            226,
            125,
            204,
            71,
            204,
            86,
            214,
            124,
            133,
            244,
            160,
            195,
            178,
            38
          ])]
              ?.toString(),
          textColor: pqsVzHbXbdHeb[_obfStr(<int>[
            251,
            2,
            95,
            73,
            178,
            212,
            77,
            53,
            66,
            53,
            238,
            194
          ], <int>[
            10,
            161,
            12,
            173,
            228,
            95,
            73,
            22,
            138
          ], <int>[
            222,
            229,
            161,
            121,
            154,
            167,
            234,
            80,
            252,
            134,
            105,
            97,
            26,
            189,
            180,
            11
          ])]
              ?.toString());

  Map<String, dynamic> toJson() => {'links': links, 'textColor': textColor};
}

class tAnfGmbm8GQ8 {
  final String? name; // 'router' | 'color'
  final t5VZlntFQ1B? param;
  const tAnfGmbm8GQ8({this.name, this.param});

  factory tAnfGmbm8GQ8.fromJson(Map<String, dynamic> pEPWkz7f3mcb) => tAnfGmbm8GQ8(
      name: pEPWkz7f3mcb[_obfStr(<int>[
        19,
        80,
        60,
        193,
        219,
        106,
        38,
        124,
        241,
        119,
        125,
        132
      ], <int>[
        73,
        9,
        229,
        48
      ], <int>[
        60,
        180,
        70,
        201,
        80,
        177,
        157,
        20,
        117,
        138,
        95,
        168,
        136,
        246,
        205,
        60
      ])]
          ?.toString(),
      param: pEPWkz7f3mcb[_obfStr(<int>[170, 81, 94, 192, 37, 62, 96, 93, 240, 142, 33, 42], <int>[116, 153, 72, 157, 243], <int>[112, 79, 230, 213, 131, 211, 3, 181, 118, 4, 32, 28, 172, 11, 90, 110])] == null
          ? null
          : t5VZlntFQ1B.fromJson(pEPWkz7f3mcb[_obfStr(<int>[
              175,
              147,
              129,
              60,
              238,
              216,
              131,
              90,
              195,
              250,
              126,
              138
            ], <int>[
              117,
              68,
              102,
              118,
              30
            ], <int>[
              153,
              91,
              141,
              30,
              51,
              46,
              172,
              87,
              52,
              51,
              197,
              68,
              81,
              233,
              250,
              116
            ])] as Map<String, dynamic>));

  Map<String, dynamic> toJson() => {'name': name, 'param': param?.toJson()};
}

class t4H5ZvpEac5 {
  final List<tAnfGmbm8GQ8>? actions;
  final List<tAnfGmbm8GQ8>? baseActions;
  // 支持二维数组或长度为2的一维数组
  final List<List<int>>? ranges;

  const t4H5ZvpEac5({this.actions, this.baseActions, this.ranges});

  factory t4H5ZvpEac5.fromJson(Map<String, dynamic> puPwl9gWdFeb) {
    List<List<int>>? parseRanges(dynamic p9LzFnWihpV) {
      if (p9LzFnWihpV is List) {
        if (p9LzFnWihpV.isEmpty) return <List<int>>[];
        if (p9LzFnWihpV.isNotEmpty && p9LzFnWihpV.first is List) {
          return p9LzFnWihpV
              .map((patuijcQwB7s) => (patuijcQwB7s as List)
                  .map((pMh4abd8a4c) => pMh4abd8a4c as int)
                  .toList())
              .toList();
        } else {
          final lQ1cPWbwnOLZ =
              p9LzFnWihpV.map((pfXYhCyrNBB) => pfXYhCyrNBB as int).toList();
          return [lQ1cPWbwnOLZ];
        }
      }
      return null;
    }

    return t4H5ZvpEac5(
      actions: (puPwl9gWdFeb[_obfStr(<int>[
        12,
        193,
        4,
        162,
        127,
        220,
        95,
        184,
        180,
        251,
        205,
        145
      ], <int>[
        106,
        121,
        162,
        177,
        226,
        169,
        178
      ], <int>[
        101,
        166,
        159,
        9,
        225,
        4,
        106,
        143,
        2,
        12,
        33,
        145,
        17,
        203,
        30,
        252
      ])] as List?)
          ?.map((pX0Wqvc3LD1K) =>
              tAnfGmbm8GQ8.fromJson(pX0Wqvc3LD1K as Map<String, dynamic>))
          .toList(),
      baseActions: (puPwl9gWdFeb[_obfStr(<int>[
        171,
        60,
        198,
        134,
        194,
        74,
        29,
        194,
        234,
        53,
        10,
        246
      ], <int>[
        159,
        157,
        97,
        160,
        143,
        239,
        76,
        33,
        64,
        241,
        164
      ], <int>[
        46,
        70,
        232,
        192,
        128,
        238,
        231,
        107,
        69,
        176,
        178,
        113,
        32,
        21,
        97,
        68
      ])] as List?)
          ?.map((pBcsSgcOV0Uv) =>
              tAnfGmbm8GQ8.fromJson(pBcsSgcOV0Uv as Map<String, dynamic>))
          .toList(),
      ranges: parseRanges(puPwl9gWdFeb[_obfStr(<int>[
        46,
        82,
        195,
        194,
        66,
        153,
        164,
        79,
        163,
        190,
        210,
        220
      ], <int>[
        47,
        142,
        249,
        143,
        138,
        133
      ], <int>[
        52,
        56,
        240,
        71,
        228,
        132,
        114,
        212,
        100,
        186,
        166,
        59,
        98,
        243,
        141,
        104
      ])]),
    );
  }

  Map<String, dynamic> toJson() => {
        'actions':
            actions?.map((prPvBAbj0CN1) => prPvBAbj0CN1.toJson()).toList(),
        'baseActions':
            baseActions?.map((pWJaikcCgS54) => pWJaikcCgS54.toJson()).toList(),
        'ranges': ranges,
      };
}

class tRe7IDonZ5H {
  final int? diamondPrice;
  final bool? showRewardInfo;
  final int? rewardReceiverUid;
  final String? liveId;

  const tRe7IDonZ5H(
      {this.diamondPrice,
      this.showRewardInfo,
      this.rewardReceiverUid,
      this.liveId});

  factory tRe7IDonZ5H.fromJson(Map<String, dynamic> przkRobm8CHb) =>
      tRe7IDonZ5H(
        diamondPrice: przkRobm8CHb[_obfStr(<int>[
          195,
          228,
          228,
          181,
          252,
          55,
          173,
          86,
          144,
          90,
          100,
          222
        ], <int>[
          135,
          3,
          140,
          122,
          212,
          102,
          135,
          153,
          207,
          150,
          93,
          71,
          184
        ], <int>[
          126,
          167,
          155,
          33,
          28,
          41,
          106,
          68,
          164,
          236,
          92,
          129,
          244,
          177,
          97,
          90
        ])] as int?,
        showRewardInfo: przkRobm8CHb[_obfStr(<int>[
          25,
          158,
          47,
          18,
          13,
          125,
          50,
          221,
          42,
          66,
          106,
          204
        ], <int>[
          209,
          202,
          103,
          33,
          85,
          234,
          237,
          218,
          15,
          228,
          26,
          25,
          12,
          46,
          171,
          137
        ], <int>[
          222,
          245,
          246,
          59,
          42,
          149,
          118,
          165,
          243,
          64,
          245,
          237,
          207,
          201,
          60,
          102
        ])] as bool?,
        rewardReceiverUid: przkRobm8CHb[_obfStr(<int>[
          164,
          223,
          247,
          247,
          213,
          86,
          163,
          158,
          51,
          22,
          202,
          38
        ], <int>[
          143,
          24,
          79,
          97,
          84,
          27,
          167,
          240,
          4,
          158,
          172,
          8,
          87,
          230,
          44,
          143,
          144,
          53,
          246
        ], <int>[
          69,
          26,
          207,
          87,
          197,
          18,
          27,
          43,
          200,
          47,
          105,
          205,
          221,
          6,
          238,
          250
        ])] as int?,
        liveId: przkRobm8CHb[_obfStr(<int>[
          153,
          121,
          158,
          172,
          211,
          69,
          154,
          218,
          229,
          153,
          69,
          25
        ], <int>[
          92,
          50,
          55,
          8,
          22,
          191,
          125
        ], <int>[
          157,
          82,
          123,
          243,
          17,
          55,
          151,
          153,
          207,
          42,
          161,
          113,
          75,
          193,
          85,
          129
        ])]
            ?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'diamond_price': diamondPrice,
        'show_reward_info': showRewardInfo,
        'reward_receiver_uid': rewardReceiverUid,
        'live_id': liveId,
      };
}

class tUj499bnpghkb {
  final dynamic headframe; // 结构不确定，保持动态
  final String? portrait;
  final int? uid;
  final String? nick;

  const tUj499bnpghkb({this.headframe, this.portrait, this.uid, this.nick});

  factory tUj499bnpghkb.fromJson(Map<String, dynamic> pmTDXncric6i) =>
      tUj499bnpghkb(
        headframe: pmTDXncric6i[_obfStr(<int>[
          233,
          21,
          20,
          28,
          110,
          65,
          1,
          36,
          91,
          75,
          168,
          1
        ], <int>[
          149,
          74,
          100,
          245,
          42,
          211,
          24,
          109,
          108
        ], <int>[
          243,
          198,
          149,
          26,
          158,
          18,
          57,
          181,
          235,
          178,
          76,
          159,
          215,
          196,
          221,
          100
        ])],
        portrait: pmTDXncric6i[_obfStr(<int>[
          101,
          159,
          29,
          226,
          208,
          148,
          111,
          236,
          225,
          150,
          175,
          78
        ], <int>[
          151,
          134,
          107,
          144,
          13,
          140,
          181,
          75
        ], <int>[
          140,
          199,
          50,
          210,
          75,
          230,
          159,
          142,
          70,
          29,
          31,
          217,
          136,
          211,
          106,
          209
        ])]
            ?.toString(),
        uid: pmTDXncric6i[_obfStr(<int>[
          253,
          242,
          89,
          96,
          25,
          117,
          153,
          71,
          136,
          93,
          141,
          176
        ], <int>[
          87,
          118,
          80
        ], <int>[
          144,
          236,
          185,
          22,
          99,
          143,
          185,
          35,
          253,
          241,
          213,
          136,
          69,
          38,
          184,
          224
        ])] as int?,
        nick: pmTDXncric6i[_obfStr(<int>[
          145,
          160,
          56,
          204,
          243,
          176,
          85,
          44,
          132,
          19,
          66,
          166
        ], <int>[
          59,
          20,
          182,
          154
        ], <int>[
          254,
          50,
          210,
          37,
          213,
          241,
          65,
          118,
          96,
          157,
          126,
          20,
          21,
          218,
          64,
          76
        ])]
            ?.toString(),
      );

  Map<String, dynamic> toJson() =>
      {'headframe': headframe, 'portrait': portrait, 'uid': uid, 'nick': nick};
}

class t2wJicbclzBy {
  final int? uid;
  final String? nick;
  final String? portrait;
  final dynamic headframe; // 结构不确定，保持动态

  const t2wJicbclzBy({this.uid, this.nick, this.portrait, this.headframe});

  factory t2wJicbclzBy.fromJson(Map<String, dynamic> pCFyTfbY7Zam) =>
      t2wJicbclzBy(
        uid: pCFyTfbY7Zam[_obfStr(<int>[
          242,
          179,
          72,
          207,
          97,
          3,
          194,
          152,
          121,
          121,
          28,
          175
        ], <int>[
          48,
          74,
          131
        ], <int>[
          155,
          181,
          39,
          179,
          88,
          206,
          85,
          0,
          146,
          58,
          56,
          121,
          215,
          224,
          70,
          47
        ])] as int?,
        nick: pCFyTfbY7Zam[_obfStr(<int>[
          129,
          212,
          150,
          88,
          128,
          195,
          213,
          207,
          37,
          75,
          193,
          3
        ], <int>[
          131,
          42,
          215,
          250
        ], <int>[
          150,
          133,
          88,
          87,
          186,
          66,
          217,
          134,
          231,
          78,
          99,
          74,
          34,
          30,
          8,
          254
        ])]
            ?.toString(),
        portrait: pCFyTfbY7Zam[_obfStr(<int>[
          232,
          102,
          245,
          49,
          167,
          110,
          233,
          247,
          125,
          133,
          14,
          242
        ], <int>[
          24,
          174,
          248,
          109,
          97,
          85,
          178,
          14
        ], <int>[
          31,
          46,
          3,
          160,
          63,
          172,
          11,
          125,
          34,
          7,
          64,
          175,
          178,
          34,
          38,
          84
        ])]
            ?.toString(),
        headframe: pCFyTfbY7Zam[_obfStr(<int>[
          211,
          107,
          62,
          149,
          26,
          209,
          217,
          118,
          22,
          168,
          43,
          119
        ], <int>[
          211,
          75,
          191,
          152,
          129,
          146,
          78,
          49,
          14
        ], <int>[
          220,
          100,
          207,
          77,
          70,
          39,
          233,
          70,
          23,
          0,
          217,
          226,
          1,
          228,
          210,
          221
        ])],
      );

  Map<String, dynamic> toJson() =>
      {'uid': uid, 'nick': nick, 'portrait': portrait, 'headframe': headframe};
}

/// 媒体类型
enum eCZnYbaEFxt {
  evN6fuecgmuNq(1),
  evqK3nmAt74z(2);

  final int value;
  const eCZnYbaEFxt(this.value);
  static eCZnYbaEFxt? fromJson(dynamic p3tWFrcNWnrk) {
    if (p3tWFrcNWnrk is int) {
      return p3tWFrcNWnrk == 2
          ? eCZnYbaEFxt.evqK3nmAt74z
          : eCZnYbaEFxt.evN6fuecgmuNq;
    }
    return null;
  }
}

/// 发送来源（与 TS 枚举一致）
enum eCFtDbcYZNjx {
  evaCbD6bjO9Pdb(0),
  ev2yAlZf8GU1(1),
  evuOcqRbUqmpg(2),
  ev17QoubjaK83(3),
  ev2shV4bkxqz0(4),
  ev8CqShbHMHPK(5),
  evQUzXYPWLs1(6);

  final int value;
  const eCFtDbcYZNjx(this.value);
  static eCFtDbcYZNjx? fromJson(dynamic pRKfe0xZGaW) => pRKfe0xZGaW is int
      ? eCFtDbcYZNjx.values.firstWhere(
          (pibA9pAG5uV) => pibA9pAG5uV.value == pRKfe0xZGaW,
          orElse: () => eCFtDbcYZNjx.evaCbD6bjO9Pdb,
        )
      : null;
}

/// 单聊下发 link_msg.tp
enum eHLtU5xm1TN {
  evOBAugc0Eupo('msg'),
  evw8v2iqlyje('msg_read');

  final String value;
  const eHLtU5xm1TN(this.value);
  static eHLtU5xm1TN? fromJson(dynamic p9W854buKkoj) => p9W854buKkoj is String
      ? eHLtU5xm1TN.values.firstWhere(
          (p9kOluCVbiH) => p9kOluCVbiH.value == p9W854buKkoj,
          orElse: () => eHLtU5xm1TN.evOBAugc0Eupo,
        )
      : null;
}

/// 长链下发 link_msg.tp
enum eIockncta08G {
  evgbRp9bkGaxkb('media.cancel'),
  evfOxJIbgRRJ3('media.call'),
  evJxTDrbU6dLU('media.answer'),
  ev38TLBze6P('media.hung-up'),
  evcJY3ub0OyfR('msg_1v1'),
  evoeQ9cuiC79('media.connected'),
  evSNoUccqQNyg('media.toast');

  final String value;
  const eIockncta08G(this.value);
  static eIockncta08G? fromJson(dynamic pg28sfUG0ZF) => pg28sfUG0ZF is String
      ? eIockncta08G.values.firstWhere(
          (pfMCjmughjjb) => pfMCjmughjjb.value == pg28sfUG0ZF,
          orElse: () => eIockncta08G.evSNoUccqQNyg,
        )
      : null;
}

// Socket 通用消息数据
class ts8asKsOLeD {
  final String? b;
  final int? dest;
  final String? liveid;
  final String? messageId;
  final dynamic ms;
  final String? awData;
  final int? uid;
  final int? userid;

  const ts8asKsOLeD({
    this.b,
    this.dest,
    this.liveid,
    this.messageId,
    this.ms,
    this.awData,
    this.uid,
    this.userid,
  });

  factory ts8asKsOLeD.fromJson(Map<String, dynamic> pv07EQbCQuO2) =>
      ts8asKsOLeD(
        b: pv07EQbCQuO2[_obfStr(<int>[
          244,
          11,
          95,
          33,
          45,
          61,
          28,
          135,
          102,
          238,
          254,
          82
        ], <int>[
          17
        ], <int>[
          254,
          216,
          197,
          60,
          116,
          176,
          166,
          53,
          60,
          14,
          30,
          43,
          228,
          32,
          49,
          204
        ])]
            ?.toString(),
        dest: pv07EQbCQuO2[_obfStr(<int>[
          122,
          73,
          175,
          3,
          50,
          221,
          51,
          154,
          5,
          146,
          237,
          245
        ], <int>[
          58,
          224,
          51,
          2
        ], <int>[
          169,
          134,
          123,
          92,
          52,
          194,
          187,
          171,
          252,
          167,
          244,
          40,
          1,
          92,
          18,
          97
        ])] as int?,
        liveid: pv07EQbCQuO2[_obfStr(<int>[
          120,
          157,
          66,
          16,
          156,
          102,
          145,
          66,
          103,
          33,
          28,
          247
        ], <int>[
          168,
          251,
          90,
          235,
          251,
          98
        ], <int>[
          39,
          216,
          126,
          4,
          1,
          175,
          100,
          82,
          254,
          32,
          88,
          4,
          245,
          245,
          184,
          90
        ])]
            ?.toString(),
        messageId: pv07EQbCQuO2[_obfStr(<int>[
          197,
          60,
          202,
          44,
          52,
          85,
          103,
          70,
          15,
          59,
          203,
          55
        ], <int>[
          111,
          42,
          221,
          46,
          40,
          227,
          9,
          23,
          141
        ], <int>[
          102,
          155,
          192,
          80,
          200,
          250,
          118,
          171,
          205,
          211,
          32,
          51,
          175,
          211,
          150,
          133
        ])]
            ?.toString(),
        ms: pv07EQbCQuO2[_obfStr(<int>[
          108,
          28,
          249,
          72,
          83,
          211,
          128,
          88,
          24,
          206,
          61,
          203
        ], <int>[
          105,
          241
        ], <int>[
          191,
          1,
          122,
          53,
          140,
          167,
          194,
          101,
          10,
          9,
          197,
          11,
          8,
          167,
          111,
          98
        ])],
        awData: pv07EQbCQuO2[_obfStr(<int>[
          4,
          139,
          105,
          48,
          29,
          152,
          252,
          226,
          247,
          52,
          75,
          30
        ], <int>[
          103,
          241,
          167,
          152,
          181,
          5
        ], <int>[
          44,
          193,
          207,
          34,
          58,
          111,
          192,
          214,
          122,
          101,
          110,
          240,
          230,
          92,
          219,
          195
        ])]
            ?.toString(),
        uid: pv07EQbCQuO2[_obfStr(<int>[
          215,
          5,
          91,
          28,
          124,
          13,
          185,
          106,
          236,
          88,
          168,
          110
        ], <int>[
          110,
          137,
          0
        ], <int>[
          207,
          221,
          216,
          31,
          249,
          255,
          186,
          130,
          190,
          243,
          176,
          29,
          83,
          26,
          62,
          91
        ])] as int?,
        userid: pv07EQbCQuO2[_obfStr(<int>[
          157,
          111,
          128,
          84,
          60,
          163,
          115,
          168,
          185,
          235,
          69,
          127
        ], <int>[
          47,
          92,
          69,
          65,
          80,
          9
        ], <int>[
          38,
          113,
          182,
          85,
          214,
          53,
          97,
          116,
          88,
          197,
          130,
          9,
          163,
          181,
          79,
          168
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'b': b,
        'dest': dest,
        'liveid': liveid,
        'messageId': messageId,
        'ms': ms,
        'awData': awData,
        'uid': uid,
        'userid': userid,
      };
}

class tSIn0jcxweV {
  final int? dest;
  final tCgBFfFf7oM? linkMsg;
  final String? liveId;
  final int? priority;

  const tSIn0jcxweV({this.dest, this.linkMsg, this.liveId, this.priority});

  factory tSIn0jcxweV.fromJson(Map<String, dynamic> pmlFFcc4ws4p) =>
      tSIn0jcxweV(
        dest: pmlFFcc4ws4p[_obfStr(<int>[
          194,
          79,
          182,
          67,
          175,
          4,
          179,
          216,
          41,
          192,
          204,
          24
        ], <int>[
          91,
          95,
          128,
          104
        ], <int>[
          16,
          194,
          70,
          85,
          134,
          217,
          43,
          71,
          201,
          64,
          213,
          222,
          242,
          68,
          218,
          89
        ])] as int?,
        linkMsg: pmlFFcc4ws4p[_obfStr(<int>[
                  63,
                  95,
                  139,
                  148,
                  196,
                  92,
                  52,
                  206,
                  199,
                  78,
                  219,
                  148
                ], <int>[
                  127,
                  71,
                  151,
                  89,
                  61,
                  123,
                  5,
                  140
                ], <int>[
                  171,
                  246,
                  109,
                  41,
                  130,
                  137,
                  195,
                  251,
                  90,
                  238,
                  54,
                  143,
                  142,
                  214,
                  182,
                  112
                ])] ==
                null
            ? null
            : tCgBFfFf7oM.fromJson(pmlFFcc4ws4p[_obfStr(<int>[
                128,
                28,
                167,
                188,
                213,
                43,
                56,
                4,
                178,
                103,
                242,
                5
              ], <int>[
                54,
                130,
                32,
                24,
                191,
                138,
                130,
                247
              ], <int>[
                1,
                5,
                175,
                70,
                87,
                2,
                101,
                80,
                103,
                23,
                122,
                31,
                63,
                196,
                39,
                133
              ])] as Map<String, dynamic>),
        liveId: pmlFFcc4ws4p[_obfStr(<int>[
          75,
          81,
          242,
          163,
          237,
          187,
          139,
          148,
          176,
          65,
          76,
          210
        ], <int>[
          248,
          79,
          181,
          66,
          77,
          124,
          48
        ], <int>[
          171,
          53,
          91,
          19,
          91,
          65,
          70,
          44,
          232,
          119,
          10,
          155,
          243,
          149,
          124,
          72
        ])]
            ?.toString(),
        priority: pmlFFcc4ws4p[_obfStr(<int>[
          170,
          85,
          30,
          122,
          160,
          50,
          50,
          200,
          79,
          46,
          182,
          104
        ], <int>[
          127,
          184,
          238,
          216,
          98,
          106,
          22,
          9
        ], <int>[
          74,
          182,
          91,
          127,
          28,
          29,
          80,
          179,
          207,
          206,
          72,
          1,
          84,
          140,
          33,
          60
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'link_msg': linkMsg?.toJson(),
        'live_id': liveId,
        'priority': priority,
      };
}

class tCgBFfFf7oM {
  final bool? accepte;
  final int? closer;
  final num? costUnit;
  final String? liveId;
  final eCZnYbaEFxt? mediaType; // 1 视频 2 音频
  final int? receiverUid;
  final int? senderUid;
  final int? toastType;
  final t1S1ChcMDi2db? info;
  final eHLtU5xm1TN? tp; // 'msg' | 'msg_read'

  const tCgBFfFf7oM({
    this.accepte,
    this.closer,
    this.costUnit,
    this.liveId,
    this.mediaType,
    this.receiverUid,
    this.senderUid,
    this.toastType,
    this.info,
    this.tp,
  });

  factory tCgBFfFf7oM.fromJson(Map<String, dynamic> poO2AqGLa8B) => tCgBFfFf7oM(
        accepte: poO2AqGLa8B[_obfStr(<int>[
          79,
          213,
          7,
          69,
          84,
          101,
          73,
          140,
          120,
          253,
          76,
          13
        ], <int>[
          115,
          164,
          207,
          23,
          250,
          155,
          35
        ], <int>[
          156,
          98,
          209,
          3,
          168,
          32,
          239,
          143,
          230,
          68,
          191,
          185,
          26,
          193,
          191,
          163
        ])] as bool?,
        closer: poO2AqGLa8B[_obfStr(<int>[
          64,
          171,
          161,
          19,
          227,
          57,
          147,
          130,
          88,
          183,
          153,
          136
        ], <int>[
          130,
          76,
          199,
          236,
          127,
          237
        ], <int>[
          147,
          9,
          236,
          81,
          68,
          226,
          160,
          90,
          46,
          71,
          169,
          67,
          138,
          211,
          252,
          78
        ])] as int?,
        costUnit: poO2AqGLa8B[_obfStr(<int>[
          253,
          186,
          132,
          156,
          222,
          189,
          68,
          140,
          4,
          46,
          70,
          109
        ], <int>[
          59,
          92,
          20,
          174,
          30,
          33,
          32,
          46,
          134
        ], <int>[
          45,
          241,
          208,
          149,
          21,
          175,
          73,
          144,
          37,
          224,
          2,
          194,
          198,
          57,
          14,
          14
        ])] as num?,
        liveId: poO2AqGLa8B[_obfStr(<int>[
          167,
          15,
          93,
          197,
          18,
          46,
          133,
          39,
          100,
          1,
          232,
          242
        ], <int>[
          140,
          252,
          32,
          48,
          64,
          30,
          35
        ], <int>[
          111,
          213,
          27,
          21,
          17,
          169,
          99,
          193,
          155,
          75,
          6,
          156,
          124,
          140,
          135,
          236
        ])]
            ?.toString(),
        mediaType: eCZnYbaEFxt.fromJson(poO2AqGLa8B[_obfStr(<int>[
          122,
          19,
          87,
          33,
          168,
          65,
          96,
          117,
          57,
          204,
          90,
          254
        ], <int>[
          248,
          15,
          90,
          132,
          86,
          230,
          69,
          94,
          46,
          198
        ], <int>[
          151,
          215,
          45,
          201,
          125,
          13,
          37,
          201,
          248,
          80,
          207,
          117,
          218,
          47,
          137,
          203
        ])]),
        receiverUid: poO2AqGLa8B[_obfStr(<int>[
          33,
          213,
          45,
          132,
          224,
          153,
          21,
          105,
          77,
          45,
          206,
          0
        ], <int>[
          172,
          133,
          12,
          240,
          180,
          242,
          62,
          123,
          229,
          226,
          101,
          8
        ], <int>[
          251,
          153,
          244,
          108,
          108,
          252,
          251,
          192,
          255,
          80,
          227,
          162,
          77,
          138,
          57,
          122
        ])] as int?,
        senderUid: poO2AqGLa8B[_obfStr(<int>[
          138,
          27,
          101,
          217,
          201,
          254,
          71,
          151,
          205,
          129,
          111,
          229
        ], <int>[
          46,
          181,
          118,
          208,
          122,
          239,
          197,
          219,
          230,
          178
        ], <int>[
          17,
          225,
          204,
          153,
          110,
          228,
          72,
          57,
          49,
          74,
          159,
          9,
          195,
          53,
          91,
          187
        ])] as int?,
        toastType: poO2AqGLa8B[_obfStr(<int>[
          47,
          31,
          46,
          63,
          113,
          31,
          148,
          190,
          21,
          121,
          145,
          117
        ], <int>[
          237,
          176,
          78,
          139,
          171,
          98,
          124,
          104,
          106,
          104
        ], <int>[
          124,
          62,
          72,
          67,
          252,
          44,
          201,
          124,
          86,
          110,
          100,
          106,
          94,
          81,
          10,
          230
        ])] as int?,
        info: poO2AqGLa8B[_obfStr(<int>[
                  216,
                  34,
                  170,
                  248,
                  212,
                  213,
                  254,
                  230,
                  199,
                  73,
                  211,
                  70
                ], <int>[
                  3,
                  205,
                  203,
                  214
                ], <int>[
                  60,
                  23,
                  1,
                  23,
                  105,
                  126,
                  159,
                  197,
                  194,
                  147,
                  82,
                  22,
                  180,
                  20,
                  168,
                  90
                ])] ==
                null
            ? null
            : t1S1ChcMDi2db.fromJson(poO2AqGLa8B[_obfStr(<int>[
                238,
                62,
                173,
                108,
                122,
                33,
                249,
                6,
                222,
                207,
                186,
                195
              ], <int>[
                52,
                10,
                44,
                152
              ], <int>[
                61,
                68,
                115,
                120,
                25,
                134,
                103,
                56,
                88,
                190,
                144,
                237,
                74,
                255,
                66,
                254
              ])] as Map<String, dynamic>),
        tp: eHLtU5xm1TN.fromJson(poO2AqGLa8B[_obfStr(<int>[
          110,
          190,
          170,
          39,
          0,
          4,
          43,
          236,
          74,
          214,
          80,
          6
        ], <int>[
          56,
          235
        ], <int>[
          145,
          129,
          71,
          64,
          215,
          191,
          236,
          149,
          114,
          200,
          45,
          167,
          46,
          192,
          225,
          90
        ])]),
      );

  Map<String, dynamic> toJson() => {
        'accepte': accepte,
        'closer': closer,
        'cost_unit': costUnit,
        'live_id': liveId,
        'media_type': mediaType?.value,
        'receiver_uid': receiverUid,
        'sender_uid': senderUid,
        'toast_type': toastType,
        'info': info?.toJson(),
        'tp': tp?.value,
      };
}

class t7dixhE6E0l {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tgZuV2bOsIvf? linkMsg;
  const t7dixhE6E0l({this.dest, this.priority, this.liveId, this.linkMsg});

  factory t7dixhE6E0l.fromJson(Map<String, dynamic> pdwOWpczItZ8) =>
      t7dixhE6E0l(
        dest: pdwOWpczItZ8[_obfStr(<int>[
          27,
          245,
          96,
          229,
          173,
          159,
          103,
          79,
          186,
          1,
          85,
          176
        ], <int>[
          123,
          23,
          51,
          196
        ], <int>[
          66,
          76,
          43,
          207,
          247,
          127,
          120,
          120,
          215,
          68,
          182,
          123,
          137,
          96,
          227,
          187
        ])] as int?,
        priority: pdwOWpczItZ8[_obfStr(<int>[
          139,
          223,
          153,
          161,
          200,
          109,
          3,
          33,
          2,
          5,
          180,
          174
        ], <int>[
          5,
          176,
          83,
          71,
          37,
          241,
          150,
          121
        ], <int>[
          61,
          34,
          166,
          51,
          200,
          130,
          138,
          239,
          30,
          7,
          149,
          107,
          26,
          131,
          175,
          199
        ])] as int?,
        liveId: pdwOWpczItZ8[_obfStr(<int>[
          112,
          251,
          161,
          153,
          156,
          235,
          31,
          147,
          216,
          108,
          126,
          66
        ], <int>[
          177,
          5,
          101,
          70,
          59,
          230,
          216
        ], <int>[
          174,
          195,
          56,
          157,
          28,
          14,
          199,
          135,
          29,
          231,
          110,
          122,
          58,
          183,
          222,
          234
        ])]
            ?.toString(),
        linkMsg: pdwOWpczItZ8[_obfStr(<int>[
                  197,
                  153,
                  202,
                  168,
                  85,
                  146,
                  91,
                  143,
                  45,
                  112,
                  145,
                  19
                ], <int>[
                  109,
                  78,
                  100,
                  189,
                  72,
                  98,
                  141,
                  188
                ], <int>[
                  40,
                  2,
                  96,
                  104,
                  78,
                  49,
                  2,
                  161,
                  242,
                  159,
                  92,
                  93,
                  113,
                  82,
                  114,
                  28
                ])] ==
                null
            ? null
            : tgZuV2bOsIvf.fromJson(pdwOWpczItZ8[_obfStr(<int>[
                145,
                54,
                111,
                40,
                84,
                117,
                199,
                186,
                159,
                180,
                105,
                168
              ], <int>[
                51,
                156,
                6,
                39,
                66,
                97,
                71,
                9
              ], <int>[
                122,
                115,
                28,
                219,
                223,
                126,
                169,
                153,
                201,
                201,
                235,
                1,
                73,
                124,
                246,
                194
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tgZuV2bOsIvf {
  final eIockncta08G? tp;
  final int? receiverUid;
  final int? senderUid;
  final String? liveId;
  final tZY4zxbZCu8p? liveInfo;
  final eCZnYbaEFxt? mediaType; // 1:视频, 2:语音
  final bool? accepted;
  final num? costUnit;
  final int? closer;
  final int? toastType;
  final tKefOGbSX23A? sysTipsI18n;
  final tKefOGbSX23A? toastContentI18n;
  final tuEmlkSeNid? content;
  final tUj499bnpghkb? sendUser;

  const tgZuV2bOsIvf({
    this.tp,
    this.receiverUid,
    this.senderUid,
    this.liveId,
    this.liveInfo,
    this.mediaType,
    this.accepted,
    this.costUnit,
    this.closer,
    this.toastType,
    this.sysTipsI18n,
    this.toastContentI18n,
    this.content,
    this.sendUser,
  });

  factory tgZuV2bOsIvf.fromJson(Map<String, dynamic> pAgg387iwOm) =>
      tgZuV2bOsIvf(
        tp: eIockncta08G.fromJson(pAgg387iwOm[_obfStr(<int>[
          216,
          37,
          155,
          177,
          164,
          113,
          18,
          96,
          174,
          127,
          64,
          41
        ], <int>[
          179,
          94
        ], <int>[
          149,
          181,
          23,
          136,
          50,
          255,
          68,
          116,
          232,
          156,
          125,
          208,
          251,
          81,
          240,
          111
        ])]),
        receiverUid: pAgg387iwOm[_obfStr(<int>[
          141,
          69,
          133,
          129,
          193,
          156,
          6,
          206,
          194,
          150,
          185,
          80
        ], <int>[
          106,
          36,
          46,
          9,
          195,
          3,
          39,
          74,
          184,
          230,
          250,
          77
        ], <int>[
          64,
          20,
          162,
          188,
          87,
          22,
          110,
          246,
          12,
          113,
          82,
          95,
          146,
          14,
          151,
          221
        ])] as int?,
        senderUid: pAgg387iwOm[_obfStr(<int>[
          235,
          184,
          195,
          239,
          52,
          4,
          160,
          188,
          59,
          122,
          75,
          208
        ], <int>[
          187,
          121,
          8,
          173,
          211,
          165,
          63,
          61,
          218,
          66
        ], <int>[
          94,
          25,
          244,
          167,
          137,
          127,
          71,
          98,
          249,
          241,
          233,
          79,
          207,
          232,
          124,
          80
        ])] as int?,
        liveId: pAgg387iwOm[_obfStr(<int>[
          220,
          71,
          9,
          208,
          107,
          22,
          91,
          231,
          164,
          92,
          203,
          148
        ], <int>[
          155,
          177,
          74,
          14,
          148,
          142,
          229
        ], <int>[
          149,
          119,
          152,
          45,
          9,
          192,
          245,
          15,
          156,
          194,
          172,
          134,
          2,
          202,
          212,
          146
        ])]
            ?.toString(),
        liveInfo: pAgg387iwOm[_obfStr(<int>[
                  190,
                  96,
                  59,
                  159,
                  231,
                  202,
                  112,
                  136,
                  43,
                  209,
                  67,
                  9
                ], <int>[
                  45,
                  184,
                  182,
                  139,
                  49,
                  144,
                  170,
                  46,
                  224
                ], <int>[
                  64,
                  217,
                  111,
                  37,
                  187,
                  171,
                  239,
                  238,
                  86,
                  99,
                  207,
                  9,
                  101,
                  66,
                  23,
                  76
                ])] ==
                null
            ? null
            : tZY4zxbZCu8p.fromJson(pAgg387iwOm[_obfStr(<int>[
                113,
                115,
                153,
                55,
                84,
                235,
                66,
                38,
                75,
                1,
                167,
                91
              ], <int>[
                139,
                233,
                102,
                236,
                243,
                198,
                253,
                28,
                99
              ], <int>[
                19,
                120,
                54,
                77,
                14,
                164,
                200,
                252,
                222,
                250,
                237,
                211,
                226,
                203,
                239,
                144
              ])] as Map<String, dynamic>),
        mediaType: eCZnYbaEFxt.fromJson(pAgg387iwOm[_obfStr(<int>[
          22,
          195,
          241,
          245,
          217,
          80,
          156,
          84,
          173,
          78,
          29,
          136
        ], <int>[
          248,
          248,
          131,
          228,
          20,
          189,
          125,
          29,
          167,
          76
        ], <int>[
          99,
          174,
          197,
          171,
          16,
          218,
          69,
          37,
          119,
          198,
          192,
          244,
          32,
          4,
          244,
          14
        ])]),
        accepted: pAgg387iwOm[_obfStr(<int>[
          28,
          90,
          196,
          14,
          29,
          169,
          200,
          77,
          251,
          185,
          193,
          208
        ], <int>[
          153,
          209,
          67,
          181,
          170,
          29,
          84,
          246
        ], <int>[
          170,
          196,
          211,
          105,
          113,
          89,
          146,
          25,
          36,
          237,
          5,
          142,
          77,
          200,
          117,
          42
        ])] as bool?,
        costUnit: pAgg387iwOm[_obfStr(<int>[
          110,
          150,
          239,
          107,
          144,
          23,
          134,
          182,
          10,
          73,
          191,
          142
        ], <int>[
          34,
          108,
          31,
          32,
          174,
          78,
          132,
          84,
          181
        ], <int>[
          82,
          113,
          45,
          66,
          241,
          70,
          93,
          140,
          179,
          254,
          194,
          59,
          188,
          144,
          116,
          242
        ])] as num?,
        closer: pAgg387iwOm[_obfStr(<int>[
          241,
          32,
          196,
          141,
          237,
          160,
          126,
          15,
          69,
          151,
          227,
          168
        ], <int>[
          240,
          160,
          185,
          91,
          145,
          2
        ], <int>[
          152,
          236,
          202,
          7,
          181,
          193,
          164,
          175,
          240,
          150,
          42,
          186,
          144,
          10,
          142,
          127
        ])] as int?,
        toastType: pAgg387iwOm[_obfStr(<int>[
          29,
          89,
          95,
          60,
          151,
          62,
          7,
          138,
          69,
          110,
          139,
          125
        ], <int>[
          170,
          101,
          237,
          42,
          215,
          42,
          37,
          88,
          49,
          100
        ], <int>[
          216,
          153,
          101,
          251,
          185,
          87,
          75,
          100,
          238,
          212,
          30,
          136,
          49,
          124,
          88,
          117
        ])] as int?,
        sysTipsI18n: pAgg387iwOm[_obfStr(<int>[
                  184,
                  130,
                  13,
                  213,
                  55,
                  233,
                  134,
                  89,
                  217,
                  219,
                  130,
                  149
                ], <int>[
                  86,
                  109,
                  89,
                  212,
                  26,
                  113,
                  59,
                  69,
                  178,
                  55,
                  118,
                  198,
                  98
                ], <int>[
                  220,
                  57,
                  252,
                  163,
                  159,
                  28,
                  209,
                  187,
                  92,
                  52,
                  137,
                  238,
                  35,
                  29,
                  178,
                  100
                ])] ==
                null
            ? null
            : tKefOGbSX23A.fromJson(pAgg387iwOm[_obfStr(<int>[
                171,
                193,
                13,
                228,
                106,
                66,
                61,
                178,
                79,
                85,
                0,
                133
              ], <int>[
                159,
                18,
                82,
                60,
                61,
                132,
                8,
                239,
                40,
                82,
                220,
                43,
                199
              ], <int>[
                224,
                147,
                174,
                91,
                238,
                242,
                13,
                10,
                132,
                58,
                49,
                243,
                159,
                153,
                188,
                190
              ])] as Map<String, dynamic>),
        toastContentI18n: pAgg387iwOm[_obfStr(<int>[
                  29,
                  22,
                  78,
                  189,
                  185,
                  122,
                  168,
                  207,
                  94,
                  148,
                  34,
                  157
                ], <int>[
                  137,
                  251,
                  100,
                  27,
                  42,
                  210,
                  249,
                  8,
                  109,
                  180,
                  210,
                  207,
                  76,
                  193,
                  224,
                  8,
                  71,
                  82
                ], <int>[
                  7,
                  49,
                  28,
                  220,
                  52,
                  27,
                  100,
                  36,
                  2,
                  215,
                  3,
                  148,
                  46,
                  122,
                  171,
                  248
                ])] ==
                null
            ? null
            : tKefOGbSX23A.fromJson(pAgg387iwOm[_obfStr(<int>[
                105,
                101,
                36,
                194,
                185,
                32,
                1,
                79,
                21,
                4,
                1,
                210
              ], <int>[
                179,
                153,
                248,
                126,
                146,
                32,
                50,
                27,
                105,
                192,
                161,
                149,
                157,
                182,
                159,
                26,
                199,
                222
              ], <int>[
                29,
                124,
                191,
                126,
                80,
                141,
                170,
                29,
                112,
                203,
                203,
                7,
                227,
                110,
                71,
                194
              ])] as Map<String, dynamic>),
        content: pAgg387iwOm[_obfStr(<int>[
                  200,
                  126,
                  235,
                  143,
                  175,
                  19,
                  199,
                  57,
                  76,
                  47,
                  132,
                  129
                ], <int>[
                  154,
                  132,
                  7,
                  36,
                  147,
                  200,
                  149
                ], <int>[
                  140,
                  230,
                  253,
                  16,
                  147,
                  212,
                  206,
                  18,
                  58,
                  125,
                  84,
                  54,
                  250,
                  14,
                  192,
                  251
                ])] ==
                null
            ? null
            : tuEmlkSeNid.fromJson(pAgg387iwOm[_obfStr(<int>[
                105,
                134,
                211,
                238,
                124,
                255,
                140,
                7,
                75,
                97,
                178,
                49
              ], <int>[
                253,
                55,
                145,
                49,
                58,
                190,
                75
              ], <int>[
                4,
                237,
                188,
                185,
                244,
                25,
                151,
                166,
                150,
                152,
                2,
                98,
                135,
                181,
                174,
                112
              ])] as Map<String, dynamic>),
        sendUser: pAgg387iwOm[_obfStr(<int>[
                  120,
                  60,
                  40,
                  116,
                  203,
                  93,
                  255,
                  183,
                  61,
                  150,
                  140,
                  187
                ], <int>[
                  127,
                  102,
                  65,
                  106,
                  244,
                  190,
                  235,
                  227,
                  74
                ], <int>[
                  79,
                  200,
                  132,
                  177,
                  149,
                  69,
                  33,
                  42,
                  27,
                  23,
                  119,
                  21,
                  89,
                  36,
                  234,
                  255
                ])] ==
                null
            ? null
            : tUj499bnpghkb.fromJson(pAgg387iwOm[_obfStr(<int>[
                201,
                101,
                38,
                16,
                103,
                53,
                252,
                129,
                5,
                43,
                165,
                191
              ], <int>[
                192,
                190,
                153,
                54,
                53,
                92,
                56,
                86,
                183
              ], <int>[
                27,
                218,
                179,
                196,
                98,
                168,
                184,
                80,
                68,
                43,
                236,
                32,
                245,
                2,
                137,
                50
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'tp': tp?.value,
        'receiver_uid': receiverUid,
        'sender_uid': senderUid,
        'live_id': liveId,
        'live_info': liveInfo?.toJson(),
        'media_type': mediaType?.value,
        'accepted': accepted,
        'cost_unit': costUnit,
        'closer': closer,
        'toast_type': toastType,
        'sys_tips_i18n': sysTipsI18n?.toJson(),
        'toast_content_i18n': toastContentI18n?.toJson(),
        'content': content?.toJson(),
        'send_user': sendUser?.toJson(),
      };
}

class tZY4zxbZCu8p {
  final String? appName;
  final int? owner;
  final String? roomId;
  final int? roomStatus;
  final List<tYjWHSbp8lMt>? stream;
  const tZY4zxbZCu8p(
      {this.appName, this.owner, this.roomId, this.roomStatus, this.stream});

  factory tZY4zxbZCu8p.fromJson(Map<String, dynamic> pmLGpzh1hSr) =>
      tZY4zxbZCu8p(
        appName: pmLGpzh1hSr[_obfStr(<int>[
          180,
          251,
          139,
          36,
          154,
          191,
          195,
          40,
          48,
          247,
          186,
          170
        ], <int>[
          82,
          66,
          84,
          224,
          68,
          219,
          9,
          190
        ], <int>[
          232,
          117,
          99,
          204,
          225,
          65,
          179,
          63,
          31,
          171,
          219,
          119,
          44,
          125,
          72,
          204
        ])]
            ?.toString(),
        owner: pmLGpzh1hSr[_obfStr(<int>[
          86,
          16,
          50,
          65,
          111,
          227,
          142,
          35,
          87,
          173,
          194,
          144
        ], <int>[
          70,
          109,
          230,
          133,
          44
        ], <int>[
          78,
          65,
          163,
          195,
          60,
          128,
          74,
          3,
          58,
          113,
          137,
          47,
          107,
          25,
          194,
          188
        ])] as int?,
        roomId: pmLGpzh1hSr[_obfStr(<int>[
          203,
          168,
          105,
          74,
          10,
          140,
          101,
          252,
          13,
          190,
          126,
          132
        ], <int>[
          131,
          27,
          200,
          133,
          239,
          64,
          184
        ], <int>[
          220,
          176,
          1,
          36,
          254,
          169,
          109,
          104,
          93,
          122,
          76,
          48,
          41,
          232,
          54,
          20
        ])]
            ?.toString(),
        roomStatus: pmLGpzh1hSr[_obfStr(<int>[
          251,
          239,
          60,
          147,
          0,
          58,
          164,
          171,
          56,
          206,
          0,
          182
        ], <int>[
          41,
          106,
          199,
          248,
          196,
          194,
          51,
          104,
          219,
          95,
          181
        ], <int>[
          143,
          53,
          38,
          62,
          71,
          36,
          182,
          132,
          182,
          60,
          55,
          32,
          80,
          234,
          218,
          103
        ])] as int?,
        stream: (pmLGpzh1hSr[_obfStr(<int>[
          184,
          48,
          154,
          155,
          207,
          155,
          215,
          65,
          181,
          72,
          166,
          73
        ], <int>[
          254,
          213,
          73,
          238,
          22,
          56
        ], <int>[
          29,
          24,
          32,
          160,
          77,
          102,
          141,
          110,
          121,
          204,
          129,
          109,
          12,
          15,
          174,
          211
        ])] as List?)
            ?.map((pRJQKUwWXJQ) =>
                tYjWHSbp8lMt.fromJson(pRJQKUwWXJQ as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'app_name': appName,
        'owner': owner,
        'room_id': roomId,
        'room_status': roomStatus,
        'stream':
            stream?.map((pwgaXJbmMHvdb) => pwgaXJbmMHvdb.toJson()).toList(),
      };
}

class tYjWHSbp8lMt {
  final String? streamId;
  final int? uid;
  const tYjWHSbp8lMt({this.streamId, this.uid});

  factory tYjWHSbp8lMt.fromJson(Map<String, dynamic> pOYObcb36rQF) =>
      tYjWHSbp8lMt(
          streamId: pOYObcb36rQF[_obfStr(<int>[
            193,
            45,
            37,
            152,
            172,
            67,
            124,
            13,
            214,
            134,
            137,
            1
          ], <int>[
            188,
            38,
            94,
            223,
            106,
            54,
            245,
            107,
            166
          ], <int>[
            106,
            77,
            173,
            107,
            202,
            39,
            14,
            177,
            181,
            232,
            246,
            254,
            234,
            96,
            94,
            146
          ])]
              ?.toString(),
          uid: pOYObcb36rQF[_obfStr(<int>[
            83,
            117,
            225,
            129,
            143,
            128,
            175,
            23,
            108,
            98,
            241,
            150
          ], <int>[
            98,
            162,
            183
          ], <int>[
            233,
            73,
            143,
            217,
            200,
            47,
            212,
            20,
            247,
            163,
            89,
            248,
            11,
            219,
            85,
            144
          ])] as int?);

  Map<String, dynamic> toJson() => {'stream_id': streamId, 'uid': uid};
}

class tm6F3MbSNbXt {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tHPvacbTmNpG? linkMsg;

  const tm6F3MbSNbXt({this.dest, this.priority, this.liveId, this.linkMsg});

  factory tm6F3MbSNbXt.fromJson(Map<String, dynamic> pEjQ5lcDhTeR) =>
      tm6F3MbSNbXt(
        dest: pEjQ5lcDhTeR[_obfStr(<int>[
          208,
          222,
          35,
          128,
          18,
          187,
          11,
          123,
          137,
          117,
          95,
          103
        ], <int>[
          214,
          133,
          87,
          10
        ], <int>[
          155,
          53,
          14,
          202,
          76,
          163,
          136,
          7,
          40,
          239,
          155,
          225,
          182,
          195,
          94,
          84
        ])] as int?,
        priority: pEjQ5lcDhTeR[_obfStr(<int>[
          43,
          77,
          57,
          22,
          51,
          169,
          198,
          163,
          76,
          33,
          101,
          220
        ], <int>[
          117,
          238,
          191,
          29,
          109,
          205,
          233,
          160
        ], <int>[
          187,
          79,
          126,
          147,
          237,
          116,
          155,
          29,
          128,
          140,
          115,
          41,
          222,
          253,
          209,
          54
        ])] as int?,
        liveId: pEjQ5lcDhTeR[_obfStr(<int>[
          220,
          183,
          136,
          59,
          204,
          218,
          145,
          212,
          103,
          125,
          125,
          9
        ], <int>[
          130,
          79,
          68,
          159,
          10,
          148,
          250
        ], <int>[
          224,
          16,
          140,
          154,
          2,
          164,
          192,
          208,
          187,
          24,
          215,
          86,
          247,
          154,
          177,
          123
        ])]
            ?.toString(),
        linkMsg: pEjQ5lcDhTeR[_obfStr(<int>[
                  225,
                  189,
                  142,
                  198,
                  51,
                  167,
                  102,
                  82,
                  176,
                  116,
                  17,
                  124
                ], <int>[
                  17,
                  26,
                  95,
                  213,
                  62,
                  152,
                  55,
                  24
                ], <int>[
                  80,
                  215,
                  208,
                  24,
                  38,
                  138,
                  188,
                  123,
                  17,
                  225,
                  137,
                  167,
                  11,
                  131,
                  73,
                  28
                ])] ==
                null
            ? null
            : tHPvacbTmNpG.fromJson(pEjQ5lcDhTeR[_obfStr(<int>[
                112,
                228,
                251,
                146,
                153,
                122,
                144,
                195,
                233,
                36,
                217,
                219
              ], <int>[
                44,
                137,
                181,
                247,
                143,
                31,
                43,
                51
              ], <int>[
                14,
                121,
                7,
                234,
                75,
                18,
                116,
                1,
                43,
                2,
                109,
                238,
                217,
                17,
                204,
                88
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tHPvacbTmNpG {
  final String? tp; // 'gold_coin_update'
  final int? uid;
  const tHPvacbTmNpG({this.tp, this.uid});

  factory tHPvacbTmNpG.fromJson(Map<String, dynamic> pNsClQOfy2f) =>
      tHPvacbTmNpG(
          tp: pNsClQOfy2f[_obfStr(<int>[
            189,
            160,
            86,
            103,
            102,
            222,
            91,
            104,
            181,
            190,
            127,
            210
          ], <int>[
            192,
            31
          ], <int>[
            100,
            23,
            0,
            212,
            87,
            56,
            247,
            111,
            231,
            78,
            55,
            39,
            188,
            135,
            154,
            240
          ])]
              ?.toString(),
          uid: pNsClQOfy2f[_obfStr(<int>[
            24,
            111,
            116,
            39,
            151,
            87,
            105,
            38,
            244,
            111,
            69,
            254
          ], <int>[
            211,
            28,
            88
          ], <int>[
            68,
            147,
            30,
            83,
            57,
            167,
            32,
            72,
            229,
            241,
            1,
            160,
            170,
            144,
            112,
            73
          ])] as int?);

  Map<String, dynamic> toJson() => {'tp': tp, 'uid': uid};
}

class tWhPKxbTE0g6 {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tf0ycjDICZ7? linkMsg;

  const tWhPKxbTE0g6({this.dest, this.priority, this.liveId, this.linkMsg});

  factory tWhPKxbTE0g6.fromJson(Map<String, dynamic> pofHR84rwFq) =>
      tWhPKxbTE0g6(
        dest: pofHR84rwFq[_obfStr(<int>[
          14,
          160,
          206,
          115,
          209,
          192,
          95,
          46,
          7,
          183,
          179,
          71
        ], <int>[
          122,
          57,
          169,
          223
        ], <int>[
          68,
          206,
          97,
          119,
          128,
          129,
          75,
          141,
          20,
          244,
          202,
          176,
          74,
          81,
          108,
          121
        ])] as int?,
        priority: pofHR84rwFq[_obfStr(<int>[
          162,
          149,
          119,
          222,
          189,
          157,
          133,
          192,
          124,
          122,
          253,
          76
        ], <int>[
          161,
          191,
          99,
          110,
          171,
          132,
          10,
          217
        ], <int>[
          86,
          86,
          141,
          135,
          223,
          93,
          134,
          38,
          93,
          203,
          18,
          190,
          177,
          163,
          166,
          109
        ])] as int?,
        liveId: pofHR84rwFq[_obfStr(<int>[
          128,
          78,
          210,
          242,
          209,
          121,
          37,
          9,
          157,
          255,
          15,
          75
        ], <int>[
          9,
          45,
          144,
          104,
          122,
          85,
          81
        ], <int>[
          216,
          213,
          85,
          134,
          79,
          121,
          202,
          115,
          240,
          136,
          73,
          71,
          99,
          38,
          71,
          47
        ])]
            ?.toString(),
        linkMsg: pofHR84rwFq[_obfStr(<int>[
                  173,
                  170,
                  217,
                  94,
                  4,
                  181,
                  200,
                  90,
                  197,
                  225,
                  205,
                  187
                ], <int>[
                  216,
                  10,
                  223,
                  61,
                  57,
                  36,
                  80,
                  187
                ], <int>[
                  187,
                  249,
                  84,
                  108,
                  8,
                  211,
                  34,
                  67,
                  28,
                  38,
                  96,
                  211,
                  127,
                  194,
                  85,
                  207
                ])] ==
                null
            ? null
            : tf0ycjDICZ7.fromJson(pofHR84rwFq[_obfStr(<int>[
                233,
                168,
                98,
                22,
                235,
                240,
                82,
                28,
                200,
                232,
                137,
                243
              ], <int>[
                20,
                85,
                48,
                250,
                147,
                94,
                46,
                244
              ], <int>[
                236,
                230,
                165,
                53,
                250,
                123,
                132,
                139,
                149,
                242,
                200,
                17,
                79,
                9,
                27,
                74
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tf0ycjDICZ7 {
  final String? tp; // 'send_wishlist_gift_pop'
  final tEEVTWbL8dOib? giftInfo;
  const tf0ycjDICZ7({this.tp, this.giftInfo});

  factory tf0ycjDICZ7.fromJson(Map<String, dynamic> p6h78dcjnhGo) =>
      tf0ycjDICZ7(
        tp: p6h78dcjnhGo[_obfStr(<int>[
          67,
          159,
          143,
          214,
          11,
          64,
          221,
          41,
          213,
          108,
          152,
          108
        ], <int>[
          183,
          177
        ], <int>[
          168,
          35,
          50,
          20,
          143,
          241,
          16,
          201,
          118,
          225,
          208,
          75,
          48,
          33,
          239,
          120
        ])]
            ?.toString(),
        giftInfo: p6h78dcjnhGo[_obfStr(<int>[
                  51,
                  179,
                  21,
                  34,
                  117,
                  163,
                  18,
                  109,
                  63,
                  87,
                  188,
                  160
                ], <int>[
                  15,
                  104,
                  55,
                  97,
                  255,
                  99,
                  32,
                  241,
                  119
                ], <int>[
                  254,
                  224,
                  171,
                  172,
                  29,
                  197,
                  57,
                  57,
                  57,
                  244,
                  115,
                  49,
                  233,
                  22,
                  105,
                  132
                ])] ==
                null
            ? null
            : tEEVTWbL8dOib.fromJson(p6h78dcjnhGo[_obfStr(<int>[
                202,
                251,
                34,
                5,
                124,
                209,
                214,
                203,
                249,
                41,
                154,
                179
              ], <int>[
                58,
                80,
                83,
                203,
                60,
                64,
                30,
                121,
                23
              ], <int>[
                149,
                181,
                177,
                198,
                79,
                213,
                3,
                54,
                255,
                207,
                21,
                165,
                116,
                35,
                215,
                30
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {'tp': tp, 'gift_info': giftInfo?.toJson()};
}

class tEEVTWbL8dOib {
  final int? busiType;
  final int? giftAttr;
  final String? giftPic;
  final int? giftType;
  final tKefOGbSX23A? giftName;
  final int? iconId;
  final int? id;
  final num? price;
  final int? resId;
  final int? status;
  final List<dynamic>? vipConf;

  const tEEVTWbL8dOib({
    this.busiType,
    this.giftAttr,
    this.giftPic,
    this.giftType,
    this.giftName,
    this.iconId,
    this.id,
    this.price,
    this.resId,
    this.status,
    this.vipConf,
  });

  factory tEEVTWbL8dOib.fromJson(Map<String, dynamic> pVyNC3vEeihb) =>
      tEEVTWbL8dOib(
        busiType: pVyNC3vEeihb[_obfStr(<int>[
          192,
          38,
          214,
          145,
          70,
          24,
          238,
          201,
          4,
          93,
          241,
          43
        ], <int>[
          17,
          27,
          81,
          247,
          110,
          143,
          151,
          193,
          145
        ], <int>[
          234,
          23,
          30,
          66,
          156,
          106,
          190,
          63,
          138,
          239,
          50,
          11,
          223,
          69,
          145,
          200
        ])] as int?,
        giftAttr: pVyNC3vEeihb[_obfStr(<int>[
          186,
          66,
          115,
          41,
          137,
          120,
          251,
          204,
          182,
          53,
          96,
          228
        ], <int>[
          208,
          103,
          183,
          155,
          153,
          212,
          187,
          174,
          171
        ], <int>[
          107,
          221,
          249,
          116,
          97,
          187,
          105,
          195,
          181,
          37,
          247,
          44,
          178,
          17,
          137,
          72
        ])] as int?,
        giftPic: pVyNC3vEeihb[_obfStr(<int>[
          202,
          154,
          124,
          19,
          185,
          25,
          198,
          25,
          157,
          141,
          72,
          86
        ], <int>[
          26,
          104,
          134,
          235,
          242,
          15,
          165,
          126
        ], <int>[
          162,
          3,
          136,
          129,
          179,
          252,
          87,
          35,
          137,
          163,
          148,
          128,
          43,
          19,
          167,
          0
        ])]
            ?.toString(),
        giftType: pVyNC3vEeihb[_obfStr(<int>[
          142,
          125,
          189,
          159,
          145,
          126,
          208,
          97,
          100,
          231,
          154,
          130
        ], <int>[
          123,
          31,
          141,
          49,
          123,
          144,
          52,
          10,
          144
        ], <int>[
          255,
          151,
          79,
          241,
          91,
          226,
          165,
          84,
          196,
          154,
          228,
          201,
          153,
          20,
          157,
          46
        ])] as int?,
        giftName: pVyNC3vEeihb[_obfStr(<int>[173, 198, 4, 62, 99, 107, 103, 18, 210, 248, 26, 212], <int>[64, 185, 45, 38, 211, 74, 9, 124, 65], <int>[181, 155, 32, 173, 79, 207, 220, 59, 34, 208, 197, 210, 63, 134, 72, 159])] == null
            ? null
            : tKefOGbSX23A.fromJson((pVyNC3vEeihb[_obfStr(<int>[
                14,
                248,
                177,
                230,
                197,
                189,
                99,
                198,
                6,
                204,
                63,
                92
              ], <int>[
                21,
                211,
                60,
                200,
                139,
                33,
                179,
                86,
                123
              ], <int>[
                24,
                14,
                35,
                215,
                84,
                117,
                249,
                212,
                5,
                209,
                215,
                206,
                86,
                61,
                35,
                105
              ])] as Map<String, dynamic>)[_obfStr(
                <int>[161, 218, 212, 69, 55, 5, 150, 9, 15, 29, 236, 8],
                <int>[76, 148, 67, 205, 228, 251, 254, 189, 43],
                <int>[36, 15, 26, 42, 243, 206, 208, 209, 204, 235, 99, 0, 248, 137, 192, 86])] as Map<String, dynamic>),
        iconId: pVyNC3vEeihb[_obfStr(<int>[
          79,
          162,
          67,
          51,
          64,
          230,
          23,
          72,
          112,
          161,
          39,
          90
        ], <int>[
          218,
          55,
          15,
          54,
          144,
          8,
          72
        ], <int>[
          40,
          243,
          17,
          144,
          128,
          247,
          138,
          169,
          21,
          182,
          106,
          166,
          25,
          253,
          228,
          27
        ])] as int?,
        id: pVyNC3vEeihb[_obfStr(<int>[
          248,
          255,
          82,
          71,
          86,
          174,
          188,
          167,
          66,
          236,
          112,
          161
        ], <int>[
          92,
          26
        ], <int>[
          87,
          41,
          176,
          48,
          169,
          189,
          253,
          44,
          182,
          201,
          182,
          255,
          0,
          65,
          33,
          77
        ])] as int?,
        price: pVyNC3vEeihb[_obfStr(<int>[
          17,
          108,
          217,
          131,
          76,
          10,
          3,
          153,
          140,
          203,
          212,
          134
        ], <int>[
          249,
          7,
          16,
          73,
          50
        ], <int>[
          108,
          132,
          247,
          148,
          251,
          153,
          86,
          14,
          165,
          126,
          0,
          198,
          86,
          245,
          83,
          138
        ])] as num?,
        resId: pVyNC3vEeihb[_obfStr(<int>[
          10,
          223,
          162,
          237,
          86,
          195,
          240,
          216,
          111,
          7,
          191,
          143
        ], <int>[
          229,
          132,
          229,
          152,
          240,
          181
        ], <int>[
          183,
          185,
          119,
          0,
          106,
          123,
          232,
          43,
          246,
          186,
          37,
          117,
          189,
          205,
          52,
          29
        ])] as int?,
        status: pVyNC3vEeihb[_obfStr(<int>[
          107,
          83,
          66,
          201,
          177,
          93,
          128,
          159,
          96,
          191,
          29,
          169
        ], <int>[
          143,
          33,
          235,
          104,
          55,
          47
        ], <int>[
          31,
          56,
          20,
          143,
          112,
          120,
          54,
          108,
          46,
          242,
          160,
          193,
          185,
          14,
          117,
          2
        ])] as int?,
        vipConf: (pVyNC3vEeihb[_obfStr(<int>[
          34,
          152,
          107,
          22,
          219,
          244,
          129,
          229,
          87,
          138,
          174,
          234
        ], <int>[
          186,
          178,
          37,
          166,
          160,
          199,
          41,
          165
        ], <int>[
          133,
          106,
          102,
          145,
          238,
          124,
          196,
          148,
          143,
          118,
          105,
          243,
          40,
          194,
          123,
          87
        ])] as List?)
            ?.toList(),
      );

  Map<String, dynamic> toJson() => {
        'busi_type': busiType,
        'gift_attr': giftAttr,
        'gift_pic': giftPic,
        'gift_type': giftType,
        'i18n_conf': {
          if (giftName != null) 'gift_name': giftName!.toJson(),
        },
        'icon_id': iconId,
        'id': id,
        'price': price,
        'res_id': resId,
        'status': status,
        'vip_conf': vipConf,
      };
}
