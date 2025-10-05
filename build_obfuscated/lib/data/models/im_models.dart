// IM 相关数据模型（由 TS 接口转为 Dart）
// 说明：字段尽量与后端返回保持一致，均为可选，便于兼容

import 'user_models.dart';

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

// 获取快捷语返回数据
class tJ8p4fbzeANd {
  // 其它动态键值：任意 key -> 文本数组
  final Map<String, List<String>> entries;
  final List<String>? hiText;
  final List<String>? enText;
  final List<String>? arText;

  const tJ8p4fbzeANd({
    required this.entries,
    this.hiText,
    this.enText,
    this.arText,
  });

  factory tJ8p4fbzeANd.fromJson(Map<String, dynamic> pF6zHRQezKp) {
    final lRs0L6NrX9W = <String, List<String>>{};
    for (final e in pF6zHRQezKp.entries) {
      final lDwLTMb0ViyV = e.value;
      if (lDwLTMb0ViyV is List) {
        lRs0L6NrX9W[e.key] =
            lDwLTMb0ViyV.map((prd1cI3HKJR) => prd1cI3HKJR.toString()).toList();
      }
    }
    return tJ8p4fbzeANd(
      entries: lRs0L6NrX9W,
      hiText: (pF6zHRQezKp[_obfStr(<int>[
        89,
        174,
        219,
        113,
        80,
        116,
        165,
        195,
        61,
        248,
        249,
        161
      ], <int>[
        102,
        157,
        49,
        153,
        30,
        0,
        176
      ], <int>[
        230,
        240,
        56,
        250,
        180,
        217,
        235,
        181,
        193,
        57,
        126,
        32,
        146,
        80,
        175,
        95
      ])] as List?)
          ?.map((piQYknWhKtw) => piQYknWhKtw.toString())
          .toList(),
      enText: (pF6zHRQezKp[_obfStr(<int>[
        132,
        196,
        91,
        197,
        79,
        105,
        102,
        190,
        31,
        152,
        165,
        216
      ], <int>[
        38,
        23,
        24,
        130,
        88,
        217,
        45
      ], <int>[
        16,
        146,
        128,
        76,
        210,
        189,
        130,
        166,
        105,
        95,
        212,
        111,
        129,
        130,
        9,
        74
      ])] as List?)
          ?.map((p47sEDbEIpIN) => p47sEDbEIpIN.toString())
          .toList(),
      arText: (pF6zHRQezKp[_obfStr(<int>[
        65,
        14,
        156,
        95,
        198,
        231,
        67,
        81,
        217,
        4,
        147,
        46
      ], <int>[
        49,
        240,
        125,
        248,
        172,
        94,
        138
      ], <int>[
        54,
        67,
        238,
        197,
        110,
        41,
        71,
        118,
        146,
        240,
        255,
        92,
        195,
        57,
        19,
        85
      ])] as List?)
          ?.map((pQU0woc6dnZ3) => pQU0woc6dnZ3.toString())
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

class tiwDg3b0N6Kz {
  final int? num;
  const tiwDg3b0N6Kz({this.num});

  factory tiwDg3b0N6Kz.fromJson(Map<String, dynamic> pM02RXygscI) =>
      tiwDg3b0N6Kz(
          num: pM02RXygscI[_obfStr(<int>[
        142,
        238,
        7,
        18,
        221,
        218,
        40,
        160,
        119,
        187,
        240,
        136
      ], <int>[
        180,
        19,
        13
      ], <int>[
        186,
        230,
        147,
        72,
        202,
        84,
        34,
        99,
        123,
        224,
        129,
        86,
        199,
        116,
        235,
        61
      ])] as int?);

  Map<String, dynamic> toJson() => {'num': num};
}

// 会话是否有更多（1 有更多 0 没有更多）
enum eyC4plbGSMZo {
  evORH2T2uMEh(1),
  evJtqWObGiWcY(0);

  final int value;
  const eyC4plbGSMZo(this.value);

  static eyC4plbGSMZo? fromJson(dynamic py6t2JbsJOFY) {
    if (py6t2JbsJOFY is int) {
      return py6t2JbsJOFY == 1
          ? eyC4plbGSMZo.evORH2T2uMEh
          : eyC4plbGSMZo.evJtqWObGiWcY;
    }
    return null;
  }
}

class tbKv9pFBCfJ {
  final List<tpl5Qdb40LOb>? contacts;
  final eyC4plbGSMZo? hasMore;
  final int? nextBusType;
  final int? nextVersionId;

  const tbKv9pFBCfJ({
    this.contacts,
    this.hasMore,
    this.nextBusType,
    this.nextVersionId,
  });

  factory tbKv9pFBCfJ.fromJson(Map<String, dynamic> pd7SaMbkAv9t) =>
      tbKv9pFBCfJ(
        contacts: (pd7SaMbkAv9t[_obfStr(<int>[
          121,
          163,
          99,
          137,
          142,
          168,
          60,
          253,
          110,
          122,
          134,
          39
        ], <int>[
          239,
          102,
          142,
          151,
          234,
          85,
          104,
          14
        ], <int>[
          1,
          83,
          31,
          151,
          156,
          238,
          92,
          92,
          254,
          130,
          237,
          8,
          70,
          123,
          0,
          191
        ])] as List?)
            ?.map((poIR9rMzUgJ) =>
                tpl5Qdb40LOb.fromJson(poIR9rMzUgJ as Map<String, dynamic>))
            .toList(),
        hasMore: eyC4plbGSMZo.fromJson(pd7SaMbkAv9t[_obfStr(<int>[
          207,
          194,
          181,
          65,
          217,
          36,
          39,
          157,
          114,
          144,
          228,
          134
        ], <int>[
          31,
          148,
          12,
          132,
          168,
          193,
          143,
          71
        ], <int>[
          135,
          160,
          16,
          31,
          26,
          60,
          218,
          200,
          106,
          66,
          58,
          94,
          98,
          112,
          8,
          39
        ])]),
        nextBusType: pd7SaMbkAv9t[_obfStr(<int>[
          41,
          112,
          54,
          147,
          13,
          51,
          61,
          107,
          188,
          242,
          84,
          239
        ], <int>[
          125,
          143,
          215,
          179,
          194,
          247,
          145,
          55,
          95,
          232,
          140,
          120,
          71
        ], <int>[
          110,
          3,
          120,
          10,
          37,
          246,
          110,
          47,
          119,
          236,
          13,
          65,
          112,
          19,
          46,
          122
        ])] as int?,
        nextVersionId: pd7SaMbkAv9t[_obfStr(<int>[
          104,
          84,
          84,
          249,
          249,
          227,
          115,
          115,
          129,
          184,
          234,
          133
        ], <int>[
          151,
          201,
          18,
          254,
          221,
          138,
          25,
          50,
          103,
          255,
          161,
          3,
          84,
          39,
          4
        ], <int>[
          121,
          106,
          68,
          66,
          151,
          34,
          11,
          194,
          221,
          149,
          19,
          202,
          180,
          55,
          168,
          55
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'contacts':
            contacts?.map((pFtQeIbsz21f) => pFtQeIbsz21f.toJson()).toList(),
        'has_more': hasMore?.value,
        'next_bus_type': nextBusType,
        'next_version_id': nextVersionId,
      };
}

class tIkLCqQs9aK {
  final List<t53aMXbuB4sB>? list;
  final int? hasMore; // 1 有更多 0 没有更多
  final int? nextVersionId;

  const tIkLCqQs9aK({this.list, this.hasMore, this.nextVersionId});

  factory tIkLCqQs9aK.fromJson(Map<String, dynamic> ppZdqSb7S7Mhb) =>
      tIkLCqQs9aK(
        list: (ppZdqSb7S7Mhb[_obfStr(<int>[
          81,
          15,
          53,
          145,
          19,
          153,
          255,
          139,
          51,
          174,
          92,
          232
        ], <int>[
          83,
          224,
          225,
          142
        ], <int>[
          252,
          119,
          112,
          172,
          10,
          20,
          63,
          24,
          74,
          154,
          224,
          82,
          181,
          179,
          87,
          62
        ])] as List?)
            ?.map((phVkvrd0jAX) =>
                t53aMXbuB4sB.fromJson(phVkvrd0jAX as Map<String, dynamic>))
            .toList(),
        hasMore: ppZdqSb7S7Mhb[_obfStr(<int>[
          150,
          4,
          227,
          52,
          53,
          37,
          172,
          197,
          30,
          90,
          181,
          28
        ], <int>[
          204,
          5,
          182,
          28,
          206,
          12,
          100,
          151
        ], <int>[
          234,
          100,
          210,
          31,
          99,
          43,
          11,
          146,
          51,
          222,
          147,
          101,
          96,
          203,
          114,
          0
        ])] as int?,
        nextVersionId: ppZdqSb7S7Mhb[_obfStr(<int>[
          146,
          148,
          68,
          148,
          165,
          84,
          130,
          255,
          166,
          37,
          213,
          113
        ], <int>[
          54,
          54,
          182,
          79,
          180,
          113,
          246,
          22,
          221,
          67,
          10,
          211,
          88,
          191,
          128
        ], <int>[
          104,
          17,
          103,
          38,
          62,
          36,
          141,
          221,
          172,
          70,
          126,
          115,
          35,
          156,
          55,
          14
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'list': list?.map((pFFlSYbJhpMK) => pFFlSYbJhpMK.toJson()).toList(),
        'has_more': hasMore,
        'next_version_id': nextVersionId,
      };
}

// 1 单聊 2 群聊
enum e4byhSNdH3bb {
  evSgxr3bythhbb(1),
  evcoQzPbLrz08(2);

  final int value;
  const e4byhSNdH3bb(this.value);

  static e4byhSNdH3bb? fromJson(dynamic pOfoNNtoOtj) {
    if (pOfoNNtoOtj is int) {
      return pOfoNNtoOtj == 2
          ? e4byhSNdH3bb.evcoQzPbLrz08
          : e4byhSNdH3bb.evSgxr3bythhbb;
    }
    return null;
  }
}

class tpl5Qdb40LOb {
  final int? contactId;
  final e4byhSNdH3bb? contactType;
  final int? contactBusType;
  final tQBluibFwzIi? peerUser;
  final int? versionId;
  final int? updateTime;
  final int? updateTimeMs;
  final t53aMXbuB4sB? lastMsg;
  final int? unreadGiftCount;
  final int? unreadCount;
  final String? unreadContent;
  final bool? isOfficial;

  const tpl5Qdb40LOb({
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

  factory tpl5Qdb40LOb.fromJson(Map<String, dynamic> pGGNHeLdgwK) =>
      tpl5Qdb40LOb(
        contactId: pGGNHeLdgwK[_obfStr(<int>[
          163,
          252,
          133,
          203,
          107,
          7,
          4,
          137,
          150,
          86,
          178,
          49
        ], <int>[
          182,
          213,
          171,
          190,
          83,
          54,
          43,
          124,
          43,
          131
        ], <int>[
          132,
          138,
          54,
          19,
          243,
          3,
          99,
          164,
          4,
          173,
          57,
          106,
          207,
          50,
          112,
          221
        ])] as int?,
        contactType: e4byhSNdH3bb.fromJson(pGGNHeLdgwK[_obfStr(<int>[
          7,
          211,
          197,
          163,
          240,
          104,
          122,
          106,
          157,
          31,
          70,
          135
        ], <int>[
          9,
          175,
          243,
          38,
          93,
          19,
          17,
          206,
          89,
          187,
          52,
          87
        ], <int>[
          220,
          131,
          43,
          135,
          248,
          218,
          49,
          26,
          254,
          226,
          22,
          3,
          212,
          117,
          247,
          209
        ])]),
        contactBusType: pGGNHeLdgwK[_obfStr(<int>[
          71,
          65,
          172,
          163,
          206,
          161,
          113,
          173,
          25,
          172,
          10,
          33
        ], <int>[
          6,
          142,
          106,
          2,
          246,
          170,
          245,
          82,
          218,
          72,
          74,
          219,
          41,
          174,
          173,
          120
        ], <int>[
          90,
          253,
          14,
          248,
          117,
          220,
          13,
          144,
          95,
          224,
          226,
          182,
          25,
          190,
          243,
          210
        ])] as int?,
        peerUser: pGGNHeLdgwK[_obfStr(<int>[
                  250,
                  119,
                  222,
                  60,
                  225,
                  9,
                  40,
                  132,
                  134,
                  219,
                  97,
                  29
                ], <int>[
                  153,
                  41,
                  184,
                  62,
                  12,
                  240,
                  153,
                  204,
                  217
                ], <int>[
                  182,
                  226,
                  28,
                  59,
                  229,
                  114,
                  140,
                  73,
                  53,
                  19,
                  190,
                  16,
                  211,
                  84,
                  232,
                  254
                ])] ==
                null
            ? null
            : tQBluibFwzIi.fromJson(pGGNHeLdgwK[_obfStr(<int>[
                246,
                242,
                241,
                61,
                173,
                173,
                223,
                170,
                54,
                194,
                90,
                8
              ], <int>[
                182,
                135,
                245,
                243,
                3,
                106,
                16,
                252,
                239
              ], <int>[
                185,
                204,
                60,
                95,
                42,
                140,
                10,
                176,
                176,
                71,
                247,
                136,
                109,
                106,
                243,
                65
              ])] as Map<String, dynamic>),
        versionId: pGGNHeLdgwK[_obfStr(<int>[
          95,
          128,
          53,
          116,
          125,
          87,
          73,
          223,
          118,
          251,
          5,
          112
        ], <int>[
          3,
          166,
          151,
          187,
          100,
          7,
          163,
          101,
          227,
          215
        ], <int>[
          118,
          23,
          11,
          159,
          227,
          172,
          220,
          37,
          238,
          20,
          125,
          237,
          146,
          219,
          119,
          194
        ])] as int?,
        updateTime: pGGNHeLdgwK[_obfStr(<int>[
          136,
          113,
          117,
          71,
          151,
          128,
          138,
          92,
          191,
          175,
          130,
          79
        ], <int>[
          25,
          64,
          97,
          205,
          111,
          75,
          230,
          71,
          130,
          178,
          61
        ], <int>[
          242,
          235,
          54,
          50,
          236,
          151,
          105,
          69,
          42,
          191,
          147,
          67,
          6,
          207,
          159,
          73
        ])] as int?,
        updateTimeMs: pGGNHeLdgwK[_obfStr(<int>[
          105,
          177,
          117,
          56,
          147,
          200,
          67,
          222,
          40,
          217,
          66,
          50
        ], <int>[
          191,
          210,
          98,
          95,
          90,
          3,
          71,
          76,
          170,
          115,
          157,
          108,
          187,
          184
        ], <int>[
          84,
          176,
          175,
          236,
          31,
          253,
          137,
          151,
          189,
          112,
          189,
          202,
          196,
          13,
          75,
          241
        ])] as int?,
        lastMsg: pGGNHeLdgwK[_obfStr(<int>[
                  6,
                  7,
                  245,
                  123,
                  48,
                  138,
                  176,
                  6,
                  126,
                  244,
                  16,
                  147
                ], <int>[
                  11,
                  40,
                  253,
                  161,
                  29,
                  17,
                  187,
                  109
                ], <int>[
                  151,
                  195,
                  41,
                  10,
                  24,
                  101,
                  40,
                  157,
                  131,
                  195,
                  22,
                  12,
                  195,
                  221,
                  75,
                  64
                ])] ==
                null
            ? null
            : t53aMXbuB4sB.fromJson(pGGNHeLdgwK[_obfStr(<int>[
                9,
                28,
                77,
                88,
                167,
                96,
                179,
                137,
                9,
                111,
                225,
                68
              ], <int>[
                23,
                125,
                86,
                28,
                208,
                19,
                50,
                64
              ], <int>[
                181,
                191,
                67,
                230,
                117,
                49,
                30,
                103,
                22,
                83,
                149,
                113,
                28,
                182,
                92,
                210
              ])] as Map<String, dynamic>),
        unreadGiftCount: pGGNHeLdgwK[_obfStr(<int>[
          67,
          140,
          180,
          44,
          84,
          185,
          78,
          179,
          5,
          43,
          75,
          38
        ], <int>[
          133,
          121,
          209,
          232,
          122,
          174,
          252,
          152,
          124,
          94,
          74,
          229,
          72,
          10,
          157,
          3,
          5
        ], <int>[
          39,
          144,
          84,
          171,
          161,
          72,
          2,
          114,
          154,
          251,
          12,
          130,
          59,
          61,
          85,
          178
        ])] as int?,
        unreadCount: pGGNHeLdgwK[_obfStr(<int>[
          202,
          157,
          31,
          65,
          218,
          76,
          66,
          161,
          78,
          221,
          86,
          156
        ], <int>[
          21,
          226,
          157,
          147,
          125,
          0,
          125,
          82,
          79,
          14,
          223,
          212
        ], <int>[
          151,
          175,
          112,
          2,
          225,
          205,
          149,
          199,
          250,
          185,
          205,
          169,
          96,
          153,
          86,
          141
        ])] as int?,
        unreadContent: pGGNHeLdgwK[_obfStr(<int>[
          48,
          243,
          25,
          20,
          26,
          229,
          131,
          144,
          19,
          140,
          93,
          3
        ], <int>[
          248,
          204,
          202,
          3,
          93,
          69,
          215,
          19,
          70,
          153,
          85,
          252,
          217,
          197
        ], <int>[
          80,
          60,
          138,
          1,
          150,
          66,
          155,
          7,
          78,
          148,
          106,
          104,
          44,
          168,
          113,
          24
        ])]
            ?.toString(),
        isOfficial: pGGNHeLdgwK[_obfStr(<int>[
          144,
          43,
          180,
          146,
          193,
          195,
          167,
          154,
          83,
          250,
          110,
          202
        ], <int>[
          118,
          104,
          106,
          10,
          23,
          197,
          153,
          216,
          204,
          32,
          226
        ], <int>[
          178,
          77,
          208,
          114,
          78,
          15,
          146,
          155,
          143,
          133,
          136,
          59,
          197,
          183,
          101,
          217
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
enum eHVOmobNktJb {
  evL8aiBUok4P(1),
  ev2htaSnPrWz(2),
  ev25P5RbKBTp(3),
  evlxGk1vcrmx(4),
  ev5OQMkbwpADx(5),
  evmvUB9YheWb(6),
  evGAMgdc40cjh(7),
  evAJeTYbnjm51(8),
  evw14F6bBUWJL(9),
  evcUEchcMcBL(10),
  ev7D6ROb7qZSI(11);

  final int value;
  const eHVOmobNktJb(this.value);
  static eHVOmobNktJb? fromJson(dynamic ppkJ5fcV71GB) {
    if (ppkJ5fcV71GB is int) {
      return eHVOmobNktJb.values.firstWhere(
        (p5eqRnbl8Cb5) => p5eqRnbl8Cb5.value == ppkJ5fcV71GB,
        orElse: () => eHVOmobNktJb.evL8aiBUok4P,
      );
    }
    return null;
  }
}

class t53aMXbuB4sB {
  final int? contactId;
  final t0HPLkcTE0zn? sendUser;
  final int? senderUid;
  final tNjb0FRNHaR? content;
  final tl1uZfbt5MDW? meta;
  final bool? showRewardInfo;
  final num? diamondPrice;
  final String? liveId;
  final int? createTime;
  final int? createTimeMs;
  final int? msgId;
  final eHVOmobNktJb? msgType;
  final int? peerUid;
  final int? receiverUid;
  final int? updateTime;
  final int? updateTimeMs;

  const t53aMXbuB4sB({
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

  factory t53aMXbuB4sB.fromJson(Map<String, dynamic> pqcT0n9TG2s) =>
      t53aMXbuB4sB(
        contactId: pqcT0n9TG2s[_obfStr(<int>[
          27,
          74,
          103,
          190,
          66,
          110,
          193,
          244,
          12,
          65,
          159,
          254
        ], <int>[
          135,
          227,
          199,
          181,
          214,
          38,
          82,
          252,
          112,
          251
        ], <int>[
          201,
          41,
          67,
          244,
          51,
          84,
          138,
          209,
          182,
          117,
          4,
          253,
          239,
          69,
          159,
          133
        ])] as int?,
        sendUser: pqcT0n9TG2s[_obfStr(<int>[
                  138,
                  247,
                  130,
                  254,
                  121,
                  231,
                  75,
                  43,
                  164,
                  142,
                  36,
                  35
                ], <int>[
                  120,
                  225,
                  248,
                  134,
                  54,
                  133,
                  184,
                  17,
                  240
                ], <int>[
                  172,
                  173,
                  82,
                  223,
                  223,
                  147,
                  105,
                  130,
                  155,
                  73,
                  243,
                  92,
                  29,
                  153,
                  95,
                  91
                ])] ==
                null
            ? null
            : t0HPLkcTE0zn.fromJson(pqcT0n9TG2s[_obfStr(<int>[
                56,
                231,
                121,
                154,
                138,
                172,
                19,
                232,
                146,
                198,
                81,
                16
              ], <int>[
                144,
                175,
                15,
                136,
                130,
                50,
                228,
                120,
                255
              ], <int>[
                211,
                102,
                106,
                144,
                92,
                29,
                2,
                32,
                122,
                218,
                179,
                13,
                153,
                92,
                66,
                56
              ])] as Map<String, dynamic>),
        senderUid: pqcT0n9TG2s[_obfStr(<int>[
          231,
          58,
          89,
          113,
          211,
          190,
          63,
          223,
          93,
          187,
          176,
          37
        ], <int>[
          211,
          217,
          142,
          244,
          76,
          253,
          50,
          171,
          73,
          19
        ], <int>[
          120,
          85,
          114,
          124,
          104,
          111,
          118,
          120,
          201,
          253,
          7,
          52,
          113,
          249,
          146,
          169
        ])] as int?,
        content: pqcT0n9TG2s[_obfStr(<int>[
                  251,
                  101,
                  60,
                  184,
                  8,
                  211,
                  137,
                  135,
                  20,
                  45,
                  16,
                  78
                ], <int>[
                  71,
                  159,
                  77,
                  173,
                  135,
                  65,
                  40
                ], <int>[
                  207,
                  200,
                  63,
                  65,
                  218,
                  84,
                  229,
                  37,
                  255,
                  91,
                  86,
                  121,
                  45,
                  56,
                  101,
                  208
                ])] ==
                null
            ? null
            : tNjb0FRNHaR.fromJson(pqcT0n9TG2s[_obfStr(<int>[
                18,
                62,
                37,
                224,
                26,
                65,
                182,
                39,
                69,
                159,
                217,
                40
              ], <int>[
                14,
                243,
                183,
                200,
                159,
                22,
                128
              ], <int>[
                161,
                135,
                24,
                209,
                239,
                3,
                182,
                44,
                227,
                84,
                11,
                61,
                43,
                148,
                196,
                222
              ])] as Map<String, dynamic>),
        meta: pqcT0n9TG2s[_obfStr(<int>[
                  78,
                  127,
                  121,
                  63,
                  122,
                  67,
                  177,
                  90,
                  56,
                  219,
                  127,
                  91
                ], <int>[
                  221,
                  39,
                  239,
                  251
                ], <int>[
                  14,
                  115,
                  223,
                  177,
                  9,
                  43,
                  122,
                  173,
                  86,
                  100,
                  204,
                  50,
                  239,
                  33,
                  224,
                  131
                ])] ==
                null
            ? null
            : tl1uZfbt5MDW.fromJson(pqcT0n9TG2s[_obfStr(<int>[
                138,
                28,
                191,
                213,
                54,
                47,
                163,
                170,
                96,
                23,
                139,
                210
              ], <int>[
                102,
                80,
                219,
                62
              ], <int>[
                187,
                163,
                173,
                148,
                161,
                178,
                187,
                252,
                45,
                150,
                177,
                69,
                40,
                121,
                248,
                107
              ])] as Map<String, dynamic>),
        showRewardInfo: pqcT0n9TG2s[_obfStr(<int>[
          69,
          215,
          81,
          100,
          54,
          174,
          15,
          183,
          5,
          67,
          74,
          179
        ], <int>[
          222,
          28,
          244,
          182,
          168,
          33,
          113,
          139,
          145,
          132,
          170,
          6,
          183,
          53,
          1,
          114
        ], <int>[
          6,
          21,
          191,
          115,
          214,
          197,
          95,
          56,
          192,
          70,
          236,
          237,
          226,
          199,
          239,
          121
        ])] as bool?,
        diamondPrice: pqcT0n9TG2s[_obfStr(<int>[
          33,
          26,
          194,
          220,
          70,
          91,
          30,
          119,
          4,
          13,
          188,
          133
        ], <int>[
          27,
          55,
          223,
          186,
          218,
          131,
          215,
          241,
          33,
          111,
          31,
          207,
          176
        ], <int>[
          212,
          126,
          196,
          40,
          135,
          11,
          224,
          163,
          219,
          45,
          181,
          255,
          67,
          4,
          230,
          233
        ])] as num?,
        liveId: pqcT0n9TG2s[_obfStr(<int>[
          180,
          73,
          57,
          242,
          55,
          125,
          54,
          75,
          105,
          10,
          95,
          204
        ], <int>[
          5,
          100,
          68,
          21,
          24,
          142,
          129
        ], <int>[
          43,
          26,
          29,
          242,
          60,
          109,
          31,
          54,
          112,
          49,
          81,
          174,
          187,
          66,
          70,
          11
        ])]
            ?.toString(),
        createTime: pqcT0n9TG2s[_obfStr(<int>[
          80,
          254,
          5,
          253,
          120,
          113,
          34,
          84,
          160,
          169,
          56,
          249
        ], <int>[
          2,
          169,
          175,
          208,
          26,
          208,
          242,
          138,
          233,
          182,
          39
        ], <int>[
          58,
          88,
          108,
          165,
          91,
          96,
          169,
          133,
          137,
          6,
          211,
          57,
          253,
          94,
          102,
          187
        ])] as int?,
        createTimeMs: pqcT0n9TG2s[_obfStr(<int>[
          128,
          34,
          213,
          105,
          220,
          255,
          51,
          53,
          134,
          131,
          4,
          83
        ], <int>[
          223,
          38,
          234,
          67,
          181,
          246,
          181,
          36,
          220,
          198,
          40,
          8,
          75,
          135
        ], <int>[
          223,
          65,
          111,
          175,
          33,
          25,
          88,
          207,
          120,
          15,
          84,
          83,
          119,
          205,
          156,
          94
        ])] as int?,
        msgId: pqcT0n9TG2s[_obfStr(<int>[
          63,
          52,
          202,
          19,
          140,
          113,
          184,
          94,
          122,
          196,
          13,
          126
        ], <int>[
          225,
          13,
          6,
          155,
          185,
          154
        ], <int>[
          56,
          58,
          102,
          177,
          225,
          82,
          139,
          12,
          72,
          25,
          53,
          134,
          196,
          19,
          162,
          115
        ])] as int?,
        msgType: eHVOmobNktJb.fromJson(pqcT0n9TG2s[_obfStr(<int>[
          63,
          138,
          14,
          158,
          3,
          213,
          108,
          241,
          130,
          193,
          56,
          171
        ], <int>[
          168,
          115,
          140,
          159,
          64,
          71,
          200,
          172
        ], <int>[
          230,
          70,
          161,
          209,
          230,
          40,
          205,
          178,
          18,
          76,
          27,
          115,
          215,
          75,
          3,
          66
        ])]),
        peerUid: pqcT0n9TG2s[_obfStr(<int>[
          81,
          215,
          209,
          34,
          119,
          75,
          157,
          37,
          157,
          179,
          246,
          0
        ], <int>[
          253,
          229,
          14,
          4,
          178,
          156,
          61,
          74
        ], <int>[
          14,
          110,
          235,
          133,
          132,
          107,
          101,
          228,
          135,
          181,
          241,
          140,
          26,
          120,
          215,
          61
        ])] as int?,
        receiverUid: pqcT0n9TG2s[_obfStr(<int>[
          150,
          113,
          56,
          197,
          239,
          58,
          51,
          32,
          166,
          81,
          58,
          196
        ], <int>[
          183,
          116,
          49,
          46,
          32,
          222,
          38,
          227,
          94,
          160,
          13,
          191
        ], <int>[
          251,
          158,
          44,
          172,
          199,
          184,
          87,
          123,
          197,
          153,
          235,
          116,
          32,
          34,
          134,
          176
        ])] as int?,
        updateTime: pqcT0n9TG2s[_obfStr(<int>[
          197,
          85,
          185,
          197,
          215,
          155,
          163,
          232,
          238,
          59,
          58,
          68
        ], <int>[
          133,
          103,
          87,
          91,
          57,
          37,
          217,
          208,
          43,
          90,
          34
        ], <int>[
          27,
          169,
          66,
          18,
          156,
          162,
          109,
          4,
          235,
          133,
          219,
          80,
          121,
          204,
          97,
          127
        ])] as int?,
        updateTimeMs: pqcT0n9TG2s[_obfStr(<int>[
          35,
          95,
          221,
          27,
          133,
          52,
          15,
          67,
          156,
          71,
          10,
          189
        ], <int>[
          121,
          171,
          140,
          159,
          55,
          79,
          218,
          189,
          59,
          93,
          116,
          203,
          154,
          152
        ], <int>[
          199,
          154,
          188,
          197,
          116,
          35,
          85,
          23,
          155,
          200,
          121,
          209,
          223,
          183,
          201,
          150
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

class tNjb0FRNHaR {
  final tsjWQWKoJyU? textContent;
  final tNFftpdUMQ8? imageContent;
  final t9ZzSJcn3FR? giftContent;
  final t7VJHhb2WhXeb? audioContent;
  final tSKhZdcoV2i? tipsContent;
  final t5ryfmc53O1? cardContent;

  const tNjb0FRNHaR({
    this.textContent,
    this.imageContent,
    this.giftContent,
    this.audioContent,
    this.tipsContent,
    this.cardContent,
  });

  factory tNjb0FRNHaR.fromJson(Map<String, dynamic> pFtjUzbPNpM8) =>
      tNjb0FRNHaR(
        textContent: pFtjUzbPNpM8[_obfStr(<int>[
                  181,
                  143,
                  78,
                  178,
                  230,
                  60,
                  59,
                  70,
                  187,
                  225,
                  69,
                  88
                ], <int>[
                  188,
                  87,
                  255,
                  62,
                  125,
                  163,
                  124,
                  42,
                  112,
                  132,
                  81,
                  47
                ], <int>[
                  174,
                  214,
                  78,
                  45,
                  132,
                  29,
                  186,
                  55,
                  108,
                  249,
                  246,
                  117,
                  159,
                  18,
                  142,
                  216
                ])] ==
                null
            ? null
            : tsjWQWKoJyU.fromJson(pFtjUzbPNpM8[_obfStr(<int>[
                63,
                236,
                91,
                106,
                168,
                120,
                158,
                2,
                35,
                10,
                212,
                220
              ], <int>[
                10,
                119,
                52,
                51,
                123,
                117,
                248,
                198,
                32,
                208,
                31,
                16
              ], <int>[
                88,
                72,
                43,
                216,
                1,
                183,
                229,
                76,
                185,
                47,
                14,
                34,
                85,
                209,
                199,
                231
              ])] as Map<String, dynamic>),
        imageContent: pFtjUzbPNpM8[_obfStr(<int>[
                  25,
                  135,
                  50,
                  99,
                  149,
                  71,
                  30,
                  255,
                  69,
                  146,
                  31,
                  136
                ], <int>[
                  181,
                  93,
                  83,
                  99,
                  33,
                  99,
                  68,
                  127,
                  114,
                  198,
                  107,
                  241,
                  213
                ], <int>[
                  187,
                  176,
                  87,
                  73,
                  32,
                  117,
                  2,
                  150,
                  252,
                  101,
                  59,
                  19,
                  125,
                  196,
                  176,
                  168
                ])] ==
                null
            ? null
            : tNFftpdUMQ8.fromJson(pFtjUzbPNpM8[_obfStr(<int>[
                216,
                174,
                43,
                82,
                244,
                185,
                161,
                36,
                220,
                169,
                27,
                182
              ], <int>[
                76,
                175,
                242,
                113,
                167,
                110,
                186,
                248,
                122,
                27,
                146,
                249,
                153
              ], <int>[
                11,
                87,
                82,
                241,
                16,
                18,
                47,
                93,
                210,
                24,
                171,
                105,
                127,
                18,
                24,
                67
              ])] as Map<String, dynamic>),
        giftContent: pFtjUzbPNpM8[_obfStr(<int>[
                  222,
                  130,
                  227,
                  111,
                  65,
                  246,
                  197,
                  192,
                  222,
                  3,
                  115,
                  37
                ], <int>[
                  53,
                  138,
                  100,
                  213,
                  153,
                  101,
                  72,
                  57,
                  220,
                  94,
                  243,
                  65
                ], <int>[
                  56,
                  247,
                  79,
                  31,
                  89,
                  93,
                  111,
                  113,
                  198,
                  72,
                  30,
                  134,
                  224,
                  251,
                  168,
                  254
                ])] ==
                null
            ? null
            : t9ZzSJcn3FR.fromJson(pFtjUzbPNpM8[_obfStr(<int>[
                208,
                5,
                143,
                49,
                82,
                182,
                110,
                1,
                183,
                254,
                141,
                166
              ], <int>[
                159,
                51,
                123,
                244,
                45,
                155,
                72,
                55,
                200,
                161,
                59,
                220
              ], <int>[
                81,
                55,
                249,
                21,
                68,
                212,
                212,
                175,
                138,
                224,
                28,
                110,
                133,
                56,
                34,
                179
              ])] as Map<String, dynamic>),
        audioContent: pFtjUzbPNpM8[_obfStr(<int>[
                  224,
                  84,
                  140,
                  151,
                  41,
                  242,
                  101,
                  229,
                  81,
                  14,
                  237,
                  71
                ], <int>[
                  185,
                  3,
                  121,
                  25,
                  48,
                  222,
                  196,
                  15,
                  200,
                  6,
                  3,
                  87,
                  239
                ], <int>[
                  213,
                  236,
                  128,
                  242,
                  170,
                  101,
                  7,
                  96,
                  151,
                  168,
                  143,
                  148,
                  74,
                  42,
                  168,
                  154
                ])] ==
                null
            ? null
            : t7VJHhb2WhXeb.fromJson(pFtjUzbPNpM8[_obfStr(<int>[
                201,
                69,
                33,
                92,
                24,
                242,
                136,
                86,
                24,
                104,
                117,
                190
              ], <int>[
                207,
                225,
                216,
                31,
                153,
                25,
                253,
                112,
                127,
                20,
                110,
                66,
                16
              ], <int>[
                193,
                108,
                56,
                55,
                20,
                75,
                100,
                52,
                122,
                246,
                86,
                94,
                138,
                150,
                74,
                226
              ])] as Map<String, dynamic>),
        tipsContent: pFtjUzbPNpM8[_obfStr(<int>[
                  216,
                  111,
                  204,
                  114,
                  114,
                  115,
                  121,
                  235,
                  59,
                  173,
                  46,
                  20
                ], <int>[
                  11,
                  8,
                  56,
                  139,
                  201,
                  20,
                  145,
                  123,
                  132,
                  5,
                  201,
                  195
                ], <int>[
                  195,
                  88,
                  24,
                  66,
                  19,
                  15,
                  61,
                  5,
                  238,
                  187,
                  245,
                  21,
                  114,
                  27,
                  228,
                  87
                ])] ==
                null
            ? null
            : tSKhZdcoV2i.fromJson(pFtjUzbPNpM8[_obfStr(<int>[
                28,
                161,
                55,
                234,
                108,
                64,
                149,
                87,
                26,
                122,
                251,
                185
              ], <int>[
                166,
                120,
                241,
                41,
                70,
                212,
                47,
                74,
                244,
                121,
                85,
                209
              ], <int>[
                161,
                131,
                44,
                90,
                250,
                243,
                101,
                231,
                239,
                146,
                212,
                41,
                232,
                215,
                212,
                143
              ])] as Map<String, dynamic>),
        cardContent: pFtjUzbPNpM8[_obfStr(<int>[
                  164,
                  193,
                  111,
                  161,
                  143,
                  211,
                  182,
                  16,
                  13,
                  241,
                  65,
                  243
                ], <int>[
                  166,
                  250,
                  200,
                  201,
                  123,
                  60,
                  30,
                  145,
                  54,
                  147,
                  228,
                  43
                ], <int>[
                  120,
                  25,
                  7,
                  62,
                  18,
                  64,
                  69,
                  110,
                  101,
                  35,
                  173,
                  186,
                  72,
                  105,
                  127,
                  22
                ])] ==
                null
            ? null
            : t5ryfmc53O1.fromJson(pFtjUzbPNpM8[_obfStr(<int>[
                92,
                202,
                43,
                120,
                142,
                153,
                204,
                30,
                31,
                239,
                35,
                9
              ], <int>[
                116,
                165,
                24,
                97,
                179,
                6,
                89,
                202,
                211,
                197,
                63,
                104
              ], <int>[
                164,
                95,
                104,
                64,
                84,
                196,
                97,
                236,
                182,
                120,
                236,
                249,
                198,
                102,
                198,
                192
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

class t5ryfmc53O1 {
  final bool? fromOpt;
  final int? imageHeight;
  final int? imageWidth;
  final String? imageUrl;
  final String? title;
  final String? link;
  final String? text;

  const t5ryfmc53O1({
    this.fromOpt,
    this.imageHeight,
    this.imageWidth,
    this.imageUrl,
    this.title,
    this.link,
    this.text,
  });

  factory t5ryfmc53O1.fromJson(Map<String, dynamic> pU0y62b04Rn6) =>
      t5ryfmc53O1(
        fromOpt: pU0y62b04Rn6[_obfStr(<int>[
          175,
          155,
          172,
          60,
          210,
          211,
          210,
          29,
          86,
          111,
          159,
          168
        ], <int>[
          148,
          95,
          140,
          115,
          71,
          147,
          136,
          22
        ], <int>[
          113,
          100,
          236,
          240,
          103,
          172,
          26,
          44,
          79,
          163,
          242,
          102,
          183,
          179,
          251,
          189
        ])] as bool?,
        imageHeight: pU0y62b04Rn6[_obfStr(<int>[
          185,
          83,
          213,
          225,
          63,
          73,
          199,
          136,
          35,
          207,
          255,
          155
        ], <int>[
          161,
          168,
          246,
          12,
          215,
          40,
          100,
          156,
          37,
          185,
          201,
          33
        ], <int>[
          192,
          28,
          187,
          169,
          68,
          39,
          114,
          226,
          54,
          226,
          89,
          64,
          59,
          135,
          91,
          179
        ])] as int?,
        imageWidth: pU0y62b04Rn6[_obfStr(<int>[
          18,
          209,
          158,
          215,
          255,
          20,
          141,
          214,
          3,
          9,
          194,
          97
        ], <int>[
          247,
          171,
          26,
          34,
          98,
          218,
          182,
          25,
          193,
          116,
          36
        ], <int>[
          211,
          45,
          120,
          29,
          169,
          14,
          124,
          4,
          210,
          10,
          56,
          115,
          193,
          104,
          58,
          17
        ])] as int?,
        imageUrl: pU0y62b04Rn6[_obfStr(<int>[
          175,
          255,
          114,
          43,
          190,
          99,
          217,
          252,
          70,
          226,
          101,
          188
        ], <int>[
          75,
          188,
          199,
          123,
          194,
          117,
          130,
          14,
          131
        ], <int>[
          2,
          34,
          7,
          166,
          46,
          33,
          85,
          238,
          242,
          146,
          16,
          201,
          224,
          99,
          157,
          71
        ])]
            ?.toString(),
        title: pU0y62b04Rn6[_obfStr(<int>[
          32,
          16,
          127,
          26,
          70,
          18,
          87,
          87,
          197,
          153,
          189,
          38
        ], <int>[
          158,
          134,
          195,
          132,
          235
        ], <int>[
          112,
          7,
          151,
          113,
          4,
          63,
          206,
          48,
          174,
          114,
          133,
          223,
          6,
          222,
          116,
          250
        ])]
            ?.toString(),
        link: pU0y62b04Rn6[_obfStr(<int>[
          148,
          89,
          142,
          172,
          126,
          51,
          101,
          44,
          127,
          214,
          112,
          146
        ], <int>[
          120,
          55,
          115,
          134
        ], <int>[
          232,
          85,
          93,
          118,
          95,
          40,
          33,
          129,
          19,
          60,
          224,
          168,
          8,
          236,
          118,
          180
        ])]
            ?.toString(),
        text: pU0y62b04Rn6[_obfStr(<int>[
          215,
          42,
          253,
          233,
          88,
          77,
          225,
          234,
          238,
          142,
          184,
          234
        ], <int>[
          61,
          250,
          11,
          6
        ], <int>[
          122,
          236,
          56,
          58,
          146,
          57,
          75,
          195,
          175,
          214,
          112,
          9,
          199,
          248,
          30,
          80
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

class tsjWQWKoJyU {
  final String? content;
  final String? highlightContent;
  final List<tgBSUEZe51Q>? highlights;
  final List<String>? leading;

  const tsjWQWKoJyU(
      {this.content, this.highlightContent, this.highlights, this.leading});

  factory tsjWQWKoJyU.fromJson(Map<String, dynamic> poOCOGbi2on3) =>
      tsjWQWKoJyU(
        content: poOCOGbi2on3[_obfStr(<int>[
          25,
          192,
          251,
          96,
          22,
          76,
          157,
          65,
          33,
          144,
          254,
          212
        ], <int>[
          197,
          143,
          6,
          92,
          76,
          232,
          16
        ], <int>[
          189,
          250,
          79,
          241,
          109,
          121,
          254,
          104,
          222,
          43,
          201,
          88,
          85,
          217,
          173,
          133
        ])]
            ?.toString(),
        highlightContent: poOCOGbi2on3[_obfStr(<int>[
          231,
          24,
          127,
          70,
          247,
          89,
          70,
          106,
          146,
          60,
          130,
          90
        ], <int>[
          86,
          82,
          193,
          171,
          186,
          240,
          97,
          213,
          105,
          237,
          153,
          61,
          49,
          66,
          255,
          118,
          196
        ], <int>[
          218,
          238,
          33,
          16,
          18,
          17,
          225,
          220,
          112,
          135,
          195,
          255,
          247,
          142,
          240,
          12
        ])]
            ?.toString(),
        highlights: (poOCOGbi2on3[_obfStr(<int>[
          6,
          193,
          80,
          176,
          180,
          183,
          191,
          28,
          164,
          136,
          7,
          24
        ], <int>[
          201,
          141,
          130,
          110,
          137,
          205,
          163,
          106,
          202,
          56
        ], <int>[
          244,
          144,
          240,
          242,
          18,
          70,
          153,
          223,
          43,
          22,
          150,
          37,
          233,
          193,
          226,
          235
        ])] as List?)
            ?.map((pH9WFDIGTtgb) =>
                tgBSUEZe51Q.fromJson(pH9WFDIGTtgb as Map<String, dynamic>))
            .toList(),
        leading: (poOCOGbi2on3[_obfStr(<int>[
          46,
          242,
          182,
          98,
          52,
          134,
          114,
          184,
          9,
          156,
          127,
          31
        ], <int>[
          72,
          33,
          110,
          235,
          47,
          94,
          153
        ], <int>[
          160,
          102,
          250,
          161,
          149,
          22,
          161,
          183,
          97,
          198,
          61,
          188,
          15,
          30,
          238,
          144
        ])] as List?)
            ?.map((pmvPJacX8O2K) => pmvPJacX8O2K.toString())
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'content': content,
        'highlight_content': highlightContent,
        'highlights':
            highlights?.map((ppx39PRJXax) => ppx39PRJXax.toJson()).toList(),
        'leading': leading,
      };
}

class tNFftpdUMQ8 {
  final String? url;
  final int? width;
  final int? height;

  const tNFftpdUMQ8({this.url, this.width, this.height});

  factory tNFftpdUMQ8.fromJson(Map<String, dynamic> pUuyywbue5EI) =>
      tNFftpdUMQ8(
        url: pUuyywbue5EI[_obfStr(<int>[
          199,
          68,
          205,
          35,
          87,
          147,
          106,
          234,
          207,
          13,
          232,
          61
        ], <int>[
          16,
          199,
          242
        ], <int>[
          176,
          72,
          92,
          120,
          254,
          180,
          150,
          72,
          81,
          225,
          67,
          245,
          193,
          225,
          107,
          227
        ])]
            ?.toString(),
        width: pUuyywbue5EI[_obfStr(<int>[
          136,
          29,
          108,
          213,
          61,
          215,
          172,
          191,
          30,
          237,
          40,
          25
        ], <int>[
          39,
          153,
          99,
          143,
          87
        ], <int>[
          75,
          62,
          193,
          6,
          132,
          43,
          41,
          138,
          202,
          135,
          241,
          120,
          44,
          197,
          154,
          107
        ])] as int?,
        height: pUuyywbue5EI[_obfStr(<int>[
          13,
          114,
          219,
          66,
          117,
          111,
          161,
          5,
          41,
          66,
          98,
          159
        ], <int>[
          209,
          125,
          72,
          154,
          218,
          79
        ], <int>[
          93,
          73,
          89,
          74,
          177,
          179,
          78,
          212,
          219,
          179,
          198,
          115,
          141,
          128,
          212,
          170
        ])] as int?,
      );

  Map<String, dynamic> toJson() =>
      {'url': url, 'width': width, 'height': height};
}

class t7VJHhb2WhXeb {
  final String? url;
  final int? duration;

  const t7VJHhb2WhXeb({this.url, this.duration});

  factory t7VJHhb2WhXeb.fromJson(Map<String, dynamic> pJd5Qib6olJe) =>
      t7VJHhb2WhXeb(
          url: pJd5Qib6olJe[_obfStr(<int>[
            166,
            142,
            44,
            82,
            129,
            172,
            206,
            21,
            202,
            106,
            81,
            205
          ], <int>[
            223,
            148,
            89
          ], <int>[
            131,
            255,
            100,
            177,
            253,
            183,
            194,
            133,
            162,
            189,
            53,
            255,
            131,
            102,
            113,
            246
          ])]
              ?.toString(),
          duration: pJd5Qib6olJe[_obfStr(<int>[
            207,
            51,
            247,
            2,
            173,
            187,
            49,
            38,
            23,
            33,
            134,
            223
          ], <int>[
            122,
            203,
            196,
            63,
            64,
            233,
            141,
            22
          ], <int>[
            138,
            96,
            231,
            35,
            196,
            32,
            141,
            113,
            200,
            169,
            114,
            189,
            209,
            42,
            121,
            2
          ])] as int?);

  Map<String, dynamic> toJson() => {'url': url, 'duration': duration};
}

class t9ZzSJcn3FR {
  final int? sender;
  final int? receiver;
  final tN5owvbTzbe7? giftNameI18N;
  final String? giftPic;
  final int? giftId;
  final int? num;
  final int? resId;
  final int? giftPrice;
  final int? giftGold;
  final int? giftPoint;
  final String? content;
  final dynamic highlights;

  const t9ZzSJcn3FR({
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

  factory t9ZzSJcn3FR.fromJson(Map<String, dynamic> p6LDmHbeGe3Y) =>
      t9ZzSJcn3FR(
        sender: p6LDmHbeGe3Y[_obfStr(<int>[
          40,
          82,
          15,
          221,
          162,
          62,
          72,
          234,
          101,
          0,
          148,
          33
        ], <int>[
          115,
          89,
          2,
          55,
          164,
          105
        ], <int>[
          125,
          168,
          48,
          111,
          192,
          116,
          239,
          182,
          230,
          32,
          8,
          187,
          125,
          152,
          21,
          159
        ])] as int?,
        receiver: p6LDmHbeGe3Y[_obfStr(<int>[
          228,
          151,
          209,
          185,
          173,
          64,
          20,
          204,
          242,
          200,
          56,
          0
        ], <int>[
          82,
          189,
          33,
          17,
          10,
          235,
          86,
          149
        ], <int>[
          12,
          111,
          239,
          201,
          247,
          254,
          195,
          146,
          14,
          247,
          19,
          138,
          155,
          2,
          184,
          18
        ])] as int?,
        giftNameI18N: p6LDmHbeGe3Y[_obfStr(<int>[
                  74,
                  173,
                  15,
                  200,
                  98,
                  99,
                  157,
                  178,
                  8,
                  58,
                  104,
                  173
                ], <int>[
                  196,
                  227,
                  32,
                  204,
                  20,
                  161,
                  85,
                  117,
                  144,
                  26,
                  147,
                  196,
                  8,
                  19,
                  5
                ], <int>[
                  78,
                  247,
                  155,
                  198,
                  31,
                  49,
                  97,
                  171,
                  248,
                  99,
                  12,
                  108,
                  72,
                  185,
                  135,
                  140
                ])] ==
                null
            ? null
            : tN5owvbTzbe7.fromJson(p6LDmHbeGe3Y[_obfStr(<int>[
                57,
                171,
                196,
                133,
                218,
                70,
                79,
                123,
                67,
                219,
                195,
                180
              ], <int>[
                21,
                60,
                160,
                45,
                152,
                182,
                207,
                232,
                141,
                106,
                26,
                125,
                29,
                105,
                235
              ], <int>[
                143,
                10,
                65,
                220,
                228,
                92,
                129,
                50,
                217,
                192,
                48,
                52,
                28,
                26,
                222,
                140
              ])] as Map<String, dynamic>),
        giftPic: p6LDmHbeGe3Y[_obfStr(<int>[
          64,
          223,
          4,
          125,
          184,
          122,
          230,
          111,
          66,
          144,
          134,
          37
        ], <int>[
          30,
          150,
          12,
          14,
          162,
          200,
          154,
          47
        ], <int>[
          35,
          113,
          247,
          76,
          118,
          135,
          127,
          126,
          105,
          123,
          32,
          57,
          23,
          140,
          163,
          193
        ])]
            ?.toString(),
        giftId: p6LDmHbeGe3Y[_obfStr(<int>[
          183,
          80,
          41,
          101,
          193,
          183,
          37,
          87,
          114,
          107,
          80,
          129
        ], <int>[
          17,
          191,
          227,
          206,
          47,
          218,
          75
        ], <int>[
          245,
          145,
          67,
          150,
          93,
          168,
          147,
          140,
          232,
          56,
          60,
          88,
          249,
          126,
          115,
          201
        ])] as int?,
        num: p6LDmHbeGe3Y[_obfStr(<int>[
          189,
          40,
          205,
          150,
          9,
          4,
          206,
          118,
          35,
          203,
          250,
          54
        ], <int>[
          157,
          119,
          241
        ], <int>[
          159,
          96,
          86,
          212,
          112,
          13,
          5,
          244,
          150,
          179,
          40,
          101,
          97,
          2,
          111,
          7
        ])] as int?,
        resId: p6LDmHbeGe3Y[_obfStr(<int>[
          207,
          124,
          246,
          137,
          169,
          157,
          33,
          230,
          112,
          221,
          10,
          237
        ], <int>[
          198,
          214,
          162,
          88,
          41,
          178
        ], <int>[
          194,
          3,
          45,
          34,
          165,
          131,
          253,
          169,
          112,
          145,
          118,
          81,
          206,
          70,
          30,
          189
        ])] as int?,
        giftPrice: p6LDmHbeGe3Y[_obfStr(<int>[
          140,
          181,
          191,
          178,
          47,
          230,
          174,
          45,
          44,
          239,
          245,
          105
        ], <int>[
          60,
          7,
          149,
          22,
          209,
          73,
          100,
          253,
          20,
          193
        ], <int>[
          46,
          31,
          84,
          99,
          64,
          80,
          109,
          203,
          111,
          155,
          250,
          129,
          118,
          89,
          126,
          145
        ])] as int?,
        giftGold: p6LDmHbeGe3Y[_obfStr(<int>[
          25,
          3,
          153,
          119,
          37,
          149,
          159,
          146,
          109,
          61,
          207,
          39
        ], <int>[
          112,
          59,
          25,
          233,
          168,
          150,
          143,
          34,
          237
        ], <int>[
          42,
          140,
          77,
          190,
          73,
          249,
          211,
          218,
          145,
          196,
          83,
          171,
          20,
          229,
          48,
          36
        ])] as int?,
        giftPoint: p6LDmHbeGe3Y[_obfStr(<int>[
          190,
          209,
          160,
          40,
          227,
          31,
          82,
          102,
          26,
          9,
          235,
          115
        ], <int>[
          165,
          90,
          194,
          31,
          204,
          15,
          252,
          161,
          129,
          247
        ], <int>[
          168,
          167,
          2,
          195,
          167,
          133,
          238,
          35,
          137,
          187,
          229,
          85,
          211,
          213,
          190,
          51
        ])] as int?,
        content: p6LDmHbeGe3Y[_obfStr(<int>[
          239,
          96,
          244,
          134,
          143,
          234,
          153,
          175,
          118,
          109,
          34,
          98
        ], <int>[
          97,
          73,
          198,
          145,
          179,
          121,
          13
        ], <int>[
          136,
          155,
          139,
          144,
          97,
          63,
          49,
          21,
          202,
          127,
          211,
          239,
          234,
          185,
          175,
          38
        ])]
            ?.toString(),
        highlights: p6LDmHbeGe3Y[_obfStr(<int>[
          188,
          36,
          83,
          19,
          176,
          61,
          174,
          205,
          99,
          152,
          38,
          241
        ], <int>[
          39,
          35,
          129,
          10,
          163,
          112,
          33,
          75,
          131,
          104
        ], <int>[
          190,
          226,
          69,
          113,
          27,
          234,
          253,
          133,
          8,
          246,
          108,
          37,
          208,
          32,
          153,
          28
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

class tSKhZdcoV2i {
  final String? tips;
  final List<tgBSUEZe51Q>? highlights;
  const tSKhZdcoV2i({this.tips, this.highlights});

  factory tSKhZdcoV2i.fromJson(Map<String, dynamic> p0f5Npj9m6j) => tSKhZdcoV2i(
        tips: p0f5Npj9m6j[_obfStr(<int>[
          250,
          232,
          213,
          110,
          223,
          228,
          51,
          227,
          188,
          171,
          148,
          105
        ], <int>[
          165,
          202,
          141,
          225
        ], <int>[
          80,
          155,
          96,
          233,
          17,
          7,
          141,
          154,
          183,
          187,
          8,
          65,
          196,
          128,
          232,
          104
        ])]
            ?.toString(),
        highlights: (p0f5Npj9m6j[_obfStr(<int>[
          130,
          146,
          253,
          77,
          156,
          183,
          114,
          126,
          46,
          217,
          127,
          58
        ], <int>[
          27,
          9,
          120,
          144,
          73,
          116,
          116,
          132,
          94,
          233
        ], <int>[
          110,
          6,
          47,
          93,
          109,
          163,
          161,
          214,
          72,
          24,
          134,
          178,
          93,
          175,
          15,
          240
        ])] as List?)
            ?.map((p9ha5kHnQgQ) =>
                tgBSUEZe51Q.fromJson(p9ha5kHnQgQ as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'tips': tips,
        'highlights':
            highlights?.map((pkTt8tceeT4j) => pkTt8tceeT4j.toJson()).toList(),
      };
}

class tcbbs4mFAME {
  final String? links;
  final String? textColor;
  const tcbbs4mFAME({this.links, this.textColor});

  factory tcbbs4mFAME.fromJson(Map<String, dynamic> pFjpzBb3Z6Ss) =>
      tcbbs4mFAME(
          links: pFjpzBb3Z6Ss[_obfStr(<int>[
            78,
            101,
            140,
            191,
            115,
            229,
            22,
            24,
            28,
            90,
            161,
            2
          ], <int>[
            201,
            65,
            120,
            186,
            112
          ], <int>[
            17,
            213,
            5,
            232,
            107,
            153,
            182,
            242,
            96,
            96,
            208,
            136,
            228,
            231,
            201,
            188
          ])]
              ?.toString(),
          textColor: pFjpzBb3Z6Ss[_obfStr(<int>[
            6,
            91,
            179,
            252,
            95,
            180,
            174,
            95,
            176,
            212,
            134,
            231
          ], <int>[
            247,
            252,
            44,
            141,
            160,
            56,
            7,
            101,
            192
          ], <int>[
            15,
            157,
            150,
            60,
            239,
            198,
            8,
            162,
            103,
            46,
            51,
            65,
            158,
            231,
            135,
            125
          ])]
              ?.toString());

  Map<String, dynamic> toJson() => {'links': links, 'textColor': textColor};
}

class trvygHb1xssbb {
  final String? name; // 'router' | 'color'
  final tcbbs4mFAME? param;
  const trvygHb1xssbb({this.name, this.param});

  factory trvygHb1xssbb.fromJson(Map<String, dynamic> pI6Gt6DPft7) => trvygHb1xssbb(
      name: pI6Gt6DPft7[_obfStr(<int>[
        150,
        230,
        133,
        3,
        67,
        65,
        29,
        255,
        93,
        109,
        133,
        46
      ], <int>[
        133,
        209,
        27,
        7
      ], <int>[
        36,
        32,
        157,
        20,
        153,
        152,
        37,
        113,
        131,
        31,
        172,
        11,
        121,
        226,
        237,
        139
      ])]
          ?.toString(),
      param:
          pI6Gt6DPft7[_obfStr(<int>[69, 132, 219, 138, 217, 241, 65, 36, 29, 227, 61, 102], <int>[32, 152, 74, 12, 148], <int>[6, 48, 120, 107, 158, 62, 136, 248, 195, 196, 57, 55, 106, 83, 156, 138])] == null
              ? null
              : tcbbs4mFAME.fromJson(pI6Gt6DPft7[_obfStr(<int>[
                  132,
                  163,
                  118,
                  0,
                  252,
                  14,
                  3,
                  27,
                  209,
                  222,
                  198,
                  233
                ], <int>[
                  24,
                  182,
                  74,
                  9,
                  232
                ], <int>[
                  42,
                  220,
                  34,
                  233,
                  157,
                  181,
                  80,
                  241,
                  170,
                  1,
                  170,
                  234,
                  147,
                  185,
                  13,
                  19
                ])] as Map<String, dynamic>));

  Map<String, dynamic> toJson() => {'name': name, 'param': param?.toJson()};
}

class tgBSUEZe51Q {
  final List<trvygHb1xssbb>? actions;
  final List<trvygHb1xssbb>? baseActions;
  // 支持二维数组或长度为2的一维数组
  final List<List<int>>? ranges;

  const tgBSUEZe51Q({this.actions, this.baseActions, this.ranges});

  factory tgBSUEZe51Q.fromJson(Map<String, dynamic> p4cVGgbhRAAgb) {
    List<List<int>>? parseRanges(dynamic pid8muTgkkC) {
      if (pid8muTgkkC is List) {
        if (pid8muTgkkC.isEmpty) return <List<int>>[];
        if (pid8muTgkkC.isNotEmpty && pid8muTgkkC.first is List) {
          return pid8muTgkkC
              .map((p3IoLrbdsWeh) => (p3IoLrbdsWeh as List)
                  .map((pYG0PfSuQrkb) => pYG0PfSuQrkb as int)
                  .toList())
              .toList();
        } else {
          final lDErs3bi0oAm =
              pid8muTgkkC.map((pUmkjLir0Bv) => pUmkjLir0Bv as int).toList();
          return [lDErs3bi0oAm];
        }
      }
      return null;
    }

    return tgBSUEZe51Q(
      actions: (p4cVGgbhRAAgb[_obfStr(<int>[
        251,
        9,
        221,
        41,
        204,
        179,
        139,
        22,
        121,
        108,
        196,
        120
      ], <int>[
        235,
        223,
        51,
        199,
        27,
        199,
        6
      ], <int>[
        94,
        181,
        204,
        112,
        195,
        224,
        45,
        254,
        37,
        71,
        7,
        191,
        150,
        51,
        13,
        187
      ])] as List?)
          ?.map((pZtXAacoAw64) =>
              trvygHb1xssbb.fromJson(pZtXAacoAw64 as Map<String, dynamic>))
          .toList(),
      baseActions: (p4cVGgbhRAAgb[_obfStr(<int>[
        65,
        9,
        174,
        191,
        4,
        50,
        107,
        42,
        151,
        37,
        32,
        228
      ], <int>[
        248,
        10,
        29,
        88,
        123,
        2,
        231,
        146,
        97,
        84,
        152
      ], <int>[
        250,
        222,
        82,
        153,
        162,
        139,
        119,
        192,
        11,
        220,
        86,
        25,
        72,
        225,
        57,
        108
      ])] as List?)
          ?.map((pxKOLecKrQZY) =>
              trvygHb1xssbb.fromJson(pxKOLecKrQZY as Map<String, dynamic>))
          .toList(),
      ranges: parseRanges(p4cVGgbhRAAgb[_obfStr(<int>[
        67,
        144,
        102,
        1,
        254,
        64,
        107,
        187,
        194,
        137,
        247,
        16
      ], <int>[
        79,
        138,
        191,
        4,
        41,
        86
      ], <int>[
        167,
        75,
        46,
        78,
        249,
        62,
        121,
        186,
        167,
        244,
        13,
        36,
        89,
        240,
        219,
        85
      ])]),
    );
  }

  Map<String, dynamic> toJson() => {
        'actions':
            actions?.map((pPUt7lbay7Al) => pPUt7lbay7Al.toJson()).toList(),
        'baseActions':
            baseActions?.map((ptiI9rbD543n) => ptiI9rbD543n.toJson()).toList(),
        'ranges': ranges,
      };
}

class tl1uZfbt5MDW {
  final int? diamondPrice;
  final bool? showRewardInfo;
  final int? rewardReceiverUid;
  final String? liveId;

  const tl1uZfbt5MDW(
      {this.diamondPrice,
      this.showRewardInfo,
      this.rewardReceiverUid,
      this.liveId});

  factory tl1uZfbt5MDW.fromJson(Map<String, dynamic> pSFW1Cb88cAS) =>
      tl1uZfbt5MDW(
        diamondPrice: pSFW1Cb88cAS[_obfStr(<int>[
          255,
          217,
          99,
          228,
          70,
          67,
          239,
          43,
          227,
          36,
          164,
          133
        ], <int>[
          156,
          71,
          33,
          233,
          191,
          149,
          225,
          30,
          134,
          174,
          80,
          240,
          86
        ], <int>[
          115,
          200,
          182,
          115,
          11,
          156,
          193,
          250,
          32,
          214,
          60,
          156,
          122,
          185,
          104,
          17
        ])] as int?,
        showRewardInfo: pSFW1Cb88cAS[_obfStr(<int>[
          193,
          15,
          164,
          4,
          2,
          136,
          156,
          102,
          175,
          81,
          159,
          226
        ], <int>[
          60,
          134,
          38,
          224,
          4,
          168,
          100,
          99,
          69,
          198,
          218,
          118,
          6,
          132,
          60,
          228
        ], <int>[
          171,
          120,
          140,
          141,
          177,
          196,
          68,
          227,
          84,
          129,
          111,
          63,
          174,
          89,
          97,
          207
        ])] as bool?,
        rewardReceiverUid: pSFW1Cb88cAS[_obfStr(<int>[
          26,
          74,
          137,
          25,
          240,
          145,
          69,
          50,
          143,
          131,
          164,
          14
        ], <int>[
          9,
          35,
          132,
          38,
          79,
          33,
          93,
          18,
          230,
          105,
          236,
          240,
          5,
          181,
          175,
          222,
          146,
          185,
          6
        ], <int>[
          230,
          149,
          24,
          140,
          189,
          245,
          102,
          73,
          186,
          6,
          109,
          248,
          237,
          99,
          47,
          1
        ])] as int?,
        liveId: pSFW1Cb88cAS[_obfStr(<int>[
          43,
          174,
          212,
          118,
          188,
          52,
          111,
          52,
          216,
          228,
          103,
          235
        ], <int>[
          78,
          74,
          172,
          179,
          79,
          125,
          44
        ], <int>[
          22,
          245,
          140,
          122,
          230,
          94,
          149,
          251,
          184,
          20,
          192,
          39,
          6,
          228,
          18,
          11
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

class t0HPLkcTE0zn {
  final dynamic headframe; // 结构不确定，保持动态
  final String? portrait;
  final int? uid;
  final String? nick;

  const t0HPLkcTE0zn({this.headframe, this.portrait, this.uid, this.nick});

  factory t0HPLkcTE0zn.fromJson(Map<String, dynamic> pitjTZbbrREkb) =>
      t0HPLkcTE0zn(
        headframe: pitjTZbbrREkb[_obfStr(<int>[
          93,
          111,
          79,
          122,
          63,
          222,
          133,
          219,
          93,
          211,
          72,
          3
        ], <int>[
          60,
          116,
          64,
          237,
          140,
          18,
          158,
          119,
          30
        ], <int>[
          135,
          190,
          150,
          1,
          79,
          247,
          103,
          168,
          238,
          246,
          90,
          98,
          222,
          168,
          217,
          160
        ])],
        portrait: pitjTZbbrREkb[_obfStr(<int>[
          196,
          237,
          31,
          83,
          75,
          30,
          150,
          90,
          84,
          76,
          139,
          65
        ], <int>[
          232,
          141,
          56,
          198,
          187,
          107,
          115,
          144
        ], <int>[
          162,
          247,
          166,
          242,
          188,
          173,
          111,
          9,
          247,
          19,
          101,
          211,
          91,
          62,
          37,
          224
        ])]
            ?.toString(),
        uid: pitjTZbbrREkb[_obfStr(<int>[
          88,
          69,
          152,
          225,
          200,
          86,
          239,
          185,
          186,
          247,
          64,
          82
        ], <int>[
          111,
          93,
          48
        ], <int>[
          169,
          130,
          121,
          183,
          160,
          187,
          91,
          237,
          180,
          148,
          16,
          95,
          161,
          43,
          34,
          174
        ])] as int?,
        nick: pitjTZbbrREkb[_obfStr(<int>[
          116,
          36,
          127,
          124,
          117,
          117,
          151,
          64,
          75,
          172,
          183,
          144
        ], <int>[
          137,
          161,
          149,
          229
        ], <int>[
          32,
          108,
          255,
          197,
          101,
          212,
          185,
          87,
          77,
          248,
          20,
          144,
          74,
          147,
          3,
          117
        ])]
            ?.toString(),
      );

  Map<String, dynamic> toJson() =>
      {'headframe': headframe, 'portrait': portrait, 'uid': uid, 'nick': nick};
}

class tQBluibFwzIi {
  final int? uid;
  final String? nick;
  final String? portrait;
  final dynamic headframe; // 结构不确定，保持动态

  const tQBluibFwzIi({this.uid, this.nick, this.portrait, this.headframe});

  factory tQBluibFwzIi.fromJson(Map<String, dynamic> pyQPrlU5Ny) =>
      tQBluibFwzIi(
        uid: pyQPrlU5Ny[_obfStr(<int>[
          224,
          187,
          131,
          144,
          117,
          237,
          183,
          104,
          151,
          110,
          66,
          144
        ], <int>[
          231,
          239,
          48
        ], <int>[
          34,
          239,
          231,
          68,
          226,
          25,
          141,
          49,
          102,
          155,
          56,
          202,
          74,
          30,
          46,
          253
        ])] as int?,
        nick: pyQPrlU5Ny[_obfStr(<int>[
          181,
          88,
          162,
          166,
          40,
          193,
          137,
          31,
          47,
          44,
          195,
          26
        ], <int>[
          35,
          127,
          92,
          133
        ], <int>[
          144,
          200,
          81,
          246,
          149,
          224,
          247,
          180,
          118,
          53,
          220,
          140,
          53,
          188,
          80,
          173
        ])]
            ?.toString(),
        portrait: pyQPrlU5Ny[_obfStr(<int>[
          69,
          26,
          55,
          75,
          110,
          76,
          167,
          171,
          147,
          177,
          45,
          24
        ], <int>[
          198,
          168,
          203,
          129,
          6,
          61,
          150,
          57
        ], <int>[
          223,
          61,
          47,
          47,
          150,
          167,
          244,
          141,
          152,
          79,
          5,
          32,
          195,
          84,
          188,
          66
        ])]
            ?.toString(),
        headframe: pyQPrlU5Ny[_obfStr(<int>[
          95,
          199,
          193,
          122,
          125,
          246,
          34,
          247,
          92,
          14,
          144,
          235
        ], <int>[
          102,
          54,
          30,
          21,
          60,
          14,
          190,
          107,
          16
        ], <int>[
          217,
          228,
          101,
          171,
          204,
          95,
          24,
          73,
          253,
          82,
          70,
          57,
          30,
          201,
          155,
          158
        ])],
      );

  Map<String, dynamic> toJson() =>
      {'uid': uid, 'nick': nick, 'portrait': portrait, 'headframe': headframe};
}

/// 媒体类型
enum eFPhPu8EGhdb {
  ev0TrpsbJb53g(1),
  evAo2SabLbq8c(2);

  final int value;
  const eFPhPu8EGhdb(this.value);
  static eFPhPu8EGhdb? fromJson(dynamic pD9O5QbcRCA) {
    if (pD9O5QbcRCA is int) {
      return pD9O5QbcRCA == 2
          ? eFPhPu8EGhdb.evAo2SabLbq8c
          : eFPhPu8EGhdb.ev0TrpsbJb53g;
    }
    return null;
  }
}

/// 发送来源（与 TS 枚举一致）
enum eLfqohcvMNZj {
  eviSRPFbECK5c(0),
  evZy8jqDx3S5(1),
  evVJmEWbSxPZe(2),
  ev1jfNLbWGtk1(3),
  ev9qNj1bRNckab(4),
  evJfwAfqlHnkb(5),
  evU8vRcyYLEb(6);

  final int value;
  const eLfqohcvMNZj(this.value);
  static eLfqohcvMNZj? fromJson(dynamic p9ofjt2z05X) => p9ofjt2z05X is int
      ? eLfqohcvMNZj.values.firstWhere(
          (pEnpRm1Ntndb) => pEnpRm1Ntndb.value == p9ofjt2z05X,
          orElse: () => eLfqohcvMNZj.eviSRPFbECK5c,
        )
      : null;
}

/// 单聊下发 link_msg.tp
enum edpbjo9vXfL {
  evMnJQUbZ2e3q('msg'),
  ev1UmqzFPrThb('msg_read');

  final String value;
  const edpbjo9vXfL(this.value);
  static edpbjo9vXfL? fromJson(dynamic pKwdG1b9BNfw) => pKwdG1b9BNfw is String
      ? edpbjo9vXfL.values.firstWhere(
          (p9jNNhbYJ0rcb) => p9jNNhbYJ0rcb.value == pKwdG1b9BNfw,
          orElse: () => edpbjo9vXfL.evMnJQUbZ2e3q,
        )
      : null;
}

/// 长链下发 link_msg.tp
enum ejXX2CbF7Ik6 {
  evPQpbGb7iNKK('media.cancel'),
  evf2IhobuP8A2('media.call'),
  eviGWT4bQKtlfb('media.answer'),
  ev550768DTaP('media.hung-up'),
  evYMipEb69hMfb('msg_1v1'),
  evG3SfHcOjpgb('media.connected'),
  evYYH6hccJlrt('media.toast');

  final String value;
  const ejXX2CbF7Ik6(this.value);
  static ejXX2CbF7Ik6? fromJson(dynamic pXndBJpCive) => pXndBJpCive is String
      ? ejXX2CbF7Ik6.values.firstWhere(
          (pNesyckWZCO) => pNesyckWZCO.value == pXndBJpCive,
          orElse: () => ejXX2CbF7Ik6.evYYH6hccJlrt,
        )
      : null;
}

// Socket 通用消息数据
class tHHylRwXlQk {
  final String? b;
  final int? dest;
  final String? liveid;
  final String? messageId;
  final dynamic ms;
  final String? awData;
  final int? uid;
  final int? userid;

  const tHHylRwXlQk({
    this.b,
    this.dest,
    this.liveid,
    this.messageId,
    this.ms,
    this.awData,
    this.uid,
    this.userid,
  });

  factory tHHylRwXlQk.fromJson(Map<String, dynamic> p5rw48bn2GNf) =>
      tHHylRwXlQk(
        b: p5rw48bn2GNf[_obfStr(<int>[
          168,
          41,
          4,
          24,
          160,
          86,
          61,
          120,
          107,
          138,
          37,
          130
        ], <int>[
          35
        ], <int>[
          129,
          36,
          215,
          242,
          10,
          100,
          90,
          218,
          128,
          251,
          213,
          34,
          57,
          99,
          237,
          119
        ])]
            ?.toString(),
        dest: p5rw48bn2GNf[_obfStr(<int>[
          223,
          124,
          109,
          23,
          241,
          173,
          241,
          168,
          198,
          159,
          43,
          6
        ], <int>[
          151,
          0,
          139,
          6
        ], <int>[
          57,
          139,
          133,
          105,
          76,
          223,
          28,
          68,
          119,
          120,
          181,
          134,
          57,
          170,
          117,
          26
        ])] as int?,
        liveid: p5rw48bn2GNf[_obfStr(<int>[
          132,
          173,
          196,
          63,
          55,
          196,
          225,
          183,
          166,
          16,
          97,
          234
        ], <int>[
          14,
          41,
          196,
          123,
          38,
          41
        ], <int>[
          157,
          201,
          214,
          237,
          160,
          238,
          138,
          141,
          101,
          192,
          181,
          208,
          18,
          116,
          151,
          89
        ])]
            ?.toString(),
        messageId: p5rw48bn2GNf[_obfStr(<int>[
          191,
          126,
          226,
          217,
          113,
          130,
          31,
          66,
          64,
          54,
          67,
          3
        ], <int>[
          78,
          34,
          227,
          2,
          213,
          209,
          31,
          51,
          63
        ], <int>[
          236,
          196,
          169,
          145,
          113,
          131,
          217,
          201,
          31,
          46,
          226,
          175,
          2,
          114,
          143,
          44
        ])]
            ?.toString(),
        ms: p5rw48bn2GNf[_obfStr(<int>[
          146,
          194,
          241,
          211,
          198,
          183,
          109,
          49,
          90,
          78,
          210,
          25
        ], <int>[
          129,
          133
        ], <int>[
          103,
          182,
          205,
          113,
          163,
          150,
          178,
          169,
          53,
          94,
          168,
          109,
          22,
          250,
          246,
          61
        ])],
        awData: p5rw48bn2GNf[_obfStr(<int>[
          244,
          90,
          209,
          71,
          32,
          108,
          228,
          130,
          190,
          137,
          249,
          54
        ], <int>[
          5,
          152,
          82,
          250,
          25,
          245
        ], <int>[
          90,
          181,
          207,
          78,
          107,
          168,
          56,
          33,
          128,
          109,
          118,
          205,
          61,
          245,
          240,
          130
        ])]
            ?.toString(),
        uid: p5rw48bn2GNf[_obfStr(<int>[
          83,
          248,
          186,
          111,
          235,
          231,
          1,
          153,
          119,
          142,
          142,
          175
        ], <int>[
          194,
          105,
          115
        ], <int>[
          60,
          227,
          214,
          62,
          101,
          18,
          51,
          74,
          71,
          86,
          79,
          222,
          189,
          81,
          103,
          124
        ])] as int?,
        userid: p5rw48bn2GNf[_obfStr(<int>[
          157,
          185,
          105,
          190,
          231,
          39,
          72,
          64,
          156,
          174,
          132,
          174
        ], <int>[
          58,
          63,
          43,
          93,
          117,
          109
        ], <int>[
          163,
          20,
          188,
          254,
          179,
          60,
          109,
          59,
          160,
          111,
          216,
          211,
          177,
          75,
          210,
          94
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

class t5ZEXAbFPixf {
  final int? dest;
  final t08NLPlttr8? linkMsg;
  final String? liveId;
  final int? priority;

  const t5ZEXAbFPixf({this.dest, this.linkMsg, this.liveId, this.priority});

  factory t5ZEXAbFPixf.fromJson(Map<String, dynamic> pM35mYbai8C9) =>
      t5ZEXAbFPixf(
        dest: pM35mYbai8C9[_obfStr(<int>[
          118,
          73,
          148,
          16,
          175,
          176,
          133,
          189,
          204,
          25,
          94,
          170
        ], <int>[
          24,
          67,
          254,
          53
        ], <int>[
          173,
          210,
          5,
          78,
          102,
          226,
          186,
          128,
          123,
          242,
          247,
          22,
          226,
          93,
          33,
          32
        ])] as int?,
        linkMsg: pM35mYbai8C9[_obfStr(<int>[
                  42,
                  62,
                  115,
                  140,
                  56,
                  121,
                  48,
                  123,
                  231,
                  148,
                  132,
                  249
                ], <int>[
                  67,
                  110,
                  238,
                  45,
                  167,
                  201,
                  115,
                  22
                ], <int>[
                  220,
                  205,
                  95,
                  210,
                  88,
                  124,
                  1,
                  5,
                  172,
                  27,
                  184,
                  239,
                  220,
                  110,
                  45,
                  227
                ])] ==
                null
            ? null
            : t08NLPlttr8.fromJson(pM35mYbai8C9[_obfStr(<int>[
                19,
                154,
                211,
                17,
                20,
                87,
                227,
                65,
                139,
                89,
                73,
                92
              ], <int>[
                41,
                137,
                89,
                203,
                43,
                219,
                94,
                51
              ], <int>[
                149,
                19,
                41,
                232,
                111,
                201,
                137,
                209,
                196,
                197,
                193,
                74,
                250,
                61,
                6,
                133
              ])] as Map<String, dynamic>),
        liveId: pM35mYbai8C9[_obfStr(<int>[
          193,
          48,
          78,
          189,
          194,
          141,
          105,
          156,
          22,
          58,
          78,
          113
        ], <int>[
          9,
          127,
          213,
          157,
          216,
          140,
          35
        ], <int>[
          137,
          87,
          35,
          101,
          134,
          230,
          175,
          196,
          96,
          113,
          86,
          49,
          115,
          149,
          151,
          33
        ])]
            ?.toString(),
        priority: pM35mYbai8C9[_obfStr(<int>[
          183,
          176,
          44,
          2,
          126,
          208,
          187,
          65,
          134,
          152,
          185,
          179
        ], <int>[
          77,
          91,
          12,
          92,
          63,
          165,
          54,
          31
        ], <int>[
          93,
          90,
          14,
          101,
          97,
          88,
          174,
          58,
          51,
          59,
          234,
          121,
          57,
          247,
          50,
          245
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'link_msg': linkMsg?.toJson(),
        'live_id': liveId,
        'priority': priority,
      };
}

class t08NLPlttr8 {
  final bool? accepte;
  final int? closer;
  final num? costUnit;
  final String? liveId;
  final eFPhPu8EGhdb? mediaType; // 1 视频 2 音频
  final int? receiverUid;
  final int? senderUid;
  final int? toastType;
  final t53aMXbuB4sB? info;
  final edpbjo9vXfL? tp; // 'msg' | 'msg_read'

  const t08NLPlttr8({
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

  factory t08NLPlttr8.fromJson(Map<String, dynamic> pUxi99GvjPr) => t08NLPlttr8(
        accepte: pUxi99GvjPr[_obfStr(<int>[
          49,
          200,
          30,
          164,
          176,
          204,
          170,
          100,
          113,
          84,
          79,
          164
        ], <int>[
          71,
          73,
          27,
          161,
          128,
          86,
          168
        ], <int>[
          131,
          99,
          0,
          234,
          229,
          137,
          179,
          142,
          36,
          181,
          220,
          155,
          40,
          27,
          47,
          181
        ])] as bool?,
        closer: pUxi99GvjPr[_obfStr(<int>[
          235,
          8,
          232,
          142,
          51,
          79,
          11,
          62,
          166,
          197,
          142,
          162
        ], <int>[
          155,
          250,
          120,
          243,
          156,
          25
        ], <int>[
          147,
          240,
          203,
          209,
          242,
          48,
          252,
          199,
          41,
          199,
          221,
          216,
          21,
          96,
          247,
          82
        ])] as int?,
        costUnit: pUxi99GvjPr[_obfStr(<int>[
          211,
          3,
          29,
          99,
          93,
          172,
          22,
          118,
          33,
          26,
          59,
          125
        ], <int>[
          73,
          218,
          143,
          139,
          229,
          42,
          37,
          159,
          46
        ], <int>[
          21,
          102,
          190,
          172,
          225,
          131,
          181,
          34,
          163,
          146,
          71,
          137,
          251,
          75,
          143,
          148
        ])] as num?,
        liveId: pUxi99GvjPr[_obfStr(<int>[
          134,
          22,
          11,
          190,
          176,
          178,
          48,
          3,
          101,
          226,
          176,
          190
        ], <int>[
          36,
          153,
          78,
          241,
          104,
          166,
          166
        ], <int>[
          45,
          60,
          97,
          98,
          188,
          134,
          0,
          29,
          50,
          66,
          145,
          14,
          144,
          107,
          93,
          250
        ])]
            ?.toString(),
        mediaType: eFPhPu8EGhdb.fromJson(pUxi99GvjPr[_obfStr(<int>[
          169,
          13,
          213,
          159,
          188,
          206,
          148,
          18,
          164,
          203,
          106,
          235
        ], <int>[
          120,
          221,
          143,
          236,
          7,
          193,
          73,
          131,
          68,
          173
        ], <int>[
          2,
          101,
          45,
          177,
          92,
          44,
          11,
          119,
          239,
          20,
          147,
          47,
          18,
          61,
          177,
          176
        ])]),
        receiverUid: pUxi99GvjPr[_obfStr(<int>[
          45,
          237,
          157,
          18,
          227,
          180,
          1,
          61,
          135,
          0,
          160,
          73
        ], <int>[
          221,
          236,
          193,
          78,
          166,
          24,
          175,
          24,
          74,
          31,
          238,
          212
        ], <int>[
          225,
          243,
          220,
          113,
          154,
          180,
          209,
          247,
          34,
          129,
          18,
          235,
          190,
          250,
          168,
          187
        ])] as int?,
        senderUid: pUxi99GvjPr[_obfStr(<int>[
          221,
          18,
          185,
          7,
          150,
          129,
          44,
          31,
          89,
          201,
          20,
          249
        ], <int>[
          215,
          59,
          114,
          239,
          172,
          53,
          37,
          63,
          176,
          46
        ], <int>[
          180,
          191,
          86,
          71,
          43,
          21,
          166,
          222,
          175,
          2,
          234,
          42,
          40,
          162,
          167,
          47
        ])] as int?,
        toastType: pUxi99GvjPr[_obfStr(<int>[
          77,
          183,
          249,
          76,
          69,
          13,
          115,
          230,
          159,
          237,
          203,
          131
        ], <int>[
          237,
          183,
          253,
          237,
          130,
          143,
          100,
          101,
          4,
          247
        ], <int>[
          13,
          40,
          49,
          244,
          215,
          179,
          86,
          196,
          153,
          235,
          118,
          112,
          39,
          140,
          235,
          66
        ])] as int?,
        info: pUxi99GvjPr[_obfStr(<int>[
                  191,
                  208,
                  96,
                  112,
                  179,
                  112,
                  242,
                  89,
                  204,
                  50,
                  199,
                  61
                ], <int>[
                  243,
                  169,
                  228,
                  173
                ], <int>[
                  210,
                  222,
                  79,
                  231,
                  122,
                  129,
                  163,
                  94,
                  53,
                  40,
                  178,
                  190,
                  214,
                  253,
                  214,
                  4
                ])] ==
                null
            ? null
            : t53aMXbuB4sB.fromJson(pUxi99GvjPr[_obfStr(<int>[
                130,
                154,
                190,
                186,
                31,
                110,
                250,
                106,
                186,
                182,
                207,
                62
              ], <int>[
                205,
                197,
                180,
                156
              ], <int>[
                39,
                119,
                36,
                103,
                145,
                157,
                237,
                45,
                191,
                221,
                139,
                92,
                140,
                218,
                209,
                139
              ])] as Map<String, dynamic>),
        tp: edpbjo9vXfL.fromJson(pUxi99GvjPr[_obfStr(<int>[
          45,
          237,
          226,
          31,
          4,
          94,
          93,
          108,
          238,
          45,
          65,
          94
        ], <int>[
          191,
          192
        ], <int>[
          181,
          135,
          206,
          141,
          167,
          198,
          135,
          105,
          37,
          77,
          213,
          145,
          73,
          196,
          220,
          169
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

class t1aIbUPUdkI {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tAycnnco0AHkb? linkMsg;
  const t1aIbUPUdkI({this.dest, this.priority, this.liveId, this.linkMsg});

  factory t1aIbUPUdkI.fromJson(Map<String, dynamic> pQiKZnczZ1Pw) =>
      t1aIbUPUdkI(
        dest: pQiKZnczZ1Pw[_obfStr(<int>[
          84,
          178,
          156,
          77,
          144,
          149,
          15,
          137,
          30,
          214,
          200,
          25
        ], <int>[
          204,
          185,
          239,
          203
        ], <int>[
          104,
          59,
          212,
          58,
          13,
          218,
          241,
          162,
          206,
          190,
          160,
          152,
          7,
          190,
          232,
          204
        ])] as int?,
        priority: pQiKZnczZ1Pw[_obfStr(<int>[
          54,
          49,
          200,
          104,
          159,
          124,
          119,
          40,
          209,
          68,
          122,
          245
        ], <int>[
          40,
          25,
          232,
          161,
          71,
          193,
          48,
          108
        ], <int>[
          61,
          236,
          226,
          193,
          244,
          67,
          159,
          53,
          114,
          2,
          130,
          139,
          254,
          223,
          120,
          74
        ])] as int?,
        liveId: pQiKZnczZ1Pw[_obfStr(<int>[
          166,
          103,
          250,
          156,
          105,
          72,
          27,
          54,
          36,
          134,
          125,
          175
        ], <int>[
          203,
          202,
          179,
          163,
          97,
          156,
          214
        ], <int>[
          47,
          39,
          74,
          243,
          215,
          37,
          186,
          208,
          107,
          57,
          155,
          237,
          44,
          198,
          238,
          107
        ])]
            ?.toString(),
        linkMsg: pQiKZnczZ1Pw[_obfStr(<int>[
                  202,
                  4,
                  204,
                  94,
                  108,
                  48,
                  112,
                  23,
                  48,
                  53,
                  238,
                  98
                ], <int>[
                  153,
                  0,
                  173,
                  131,
                  86,
                  153,
                  125,
                  234
                ], <int>[
                  224,
                  36,
                  184,
                  65,
                  173,
                  217,
                  196,
                  232,
                  40,
                  111,
                  176,
                  125,
                  123,
                  239,
                  169,
                  69
                ])] ==
                null
            ? null
            : tAycnnco0AHkb.fromJson(pQiKZnczZ1Pw[_obfStr(<int>[
                11,
                149,
                91,
                157,
                119,
                36,
                68,
                211,
                170,
                123,
                69,
                104
              ], <int>[
                214,
                156,
                55,
                32,
                10,
                110,
                195,
                210
              ], <int>[
                160,
                175,
                6,
                48,
                0,
                242,
                8,
                134,
                2,
                78,
                103,
                157,
                15,
                121,
                195,
                203
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tAycnnco0AHkb {
  final ejXX2CbF7Ik6? tp;
  final int? receiverUid;
  final int? senderUid;
  final String? liveId;
  final tYo0B8bNeby2? liveInfo;
  final eFPhPu8EGhdb? mediaType; // 1:视频, 2:语音
  final bool? accepted;
  final num? costUnit;
  final int? closer;
  final int? toastType;
  final tN5owvbTzbe7? sysTipsI18n;
  final tN5owvbTzbe7? toastContentI18n;
  final tNjb0FRNHaR? content;
  final t0HPLkcTE0zn? sendUser;

  const tAycnnco0AHkb({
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

  factory tAycnnco0AHkb.fromJson(Map<String, dynamic> pHfXvtlmDD5) =>
      tAycnnco0AHkb(
        tp: ejXX2CbF7Ik6.fromJson(pHfXvtlmDD5[_obfStr(<int>[
          181,
          139,
          248,
          172,
          81,
          37,
          3,
          25,
          201,
          101,
          112,
          43
        ], <int>[
          18,
          239
        ], <int>[
          207,
          172,
          196,
          16,
          65,
          171,
          202,
          183,
          46,
          215,
          110,
          201,
          161,
          12,
          179,
          125
        ])]),
        receiverUid: pHfXvtlmDD5[_obfStr(<int>[
          6,
          199,
          61,
          232,
          168,
          147,
          186,
          90,
          189,
          149,
          18,
          0
        ], <int>[
          118,
          191,
          91,
          35,
          122,
          20,
          226,
          0,
          176,
          0,
          70,
          7
        ], <int>[
          50,
          84,
          216,
          89,
          21,
          144,
          76,
          150,
          12,
          163,
          219,
          139,
          112,
          38,
          98,
          12
        ])] as int?,
        senderUid: pHfXvtlmDD5[_obfStr(<int>[
          4,
          215,
          125,
          52,
          173,
          43,
          8,
          222,
          85,
          200,
          193,
          216
        ], <int>[
          218,
          30,
          186,
          101,
          91,
          205,
          202,
          59,
          127,
          217
        ], <int>[
          99,
          225,
          253,
          193,
          211,
          153,
          54,
          147,
          121,
          229,
          218,
          248,
          194,
          207,
          141,
          161
        ])] as int?,
        liveId: pHfXvtlmDD5[_obfStr(<int>[
          179,
          4,
          222,
          8,
          188,
          134,
          51,
          184,
          255,
          149,
          246,
          155
        ], <int>[
          25,
          248,
          71,
          156,
          88,
          230,
          36
        ], <int>[
          31,
          16,
          35,
          39,
          69,
          175,
          77,
          244,
          124,
          193,
          23,
          98,
          128,
          255,
          138,
          161
        ])]
            ?.toString(),
        liveInfo: pHfXvtlmDD5[_obfStr(<int>[
                  23,
                  16,
                  84,
                  206,
                  170,
                  105,
                  106,
                  84,
                  241,
                  121,
                  85,
                  235
                ], <int>[
                  165,
                  204,
                  52,
                  123,
                  194,
                  211,
                  128,
                  5,
                  120
                ], <int>[
                  214,
                  71,
                  225,
                  159,
                  156,
                  107,
                  148,
                  99,
                  240,
                  140,
                  55,
                  204,
                  178,
                  131,
                  121,
                  5
                ])] ==
                null
            ? null
            : tYo0B8bNeby2.fromJson(pHfXvtlmDD5[_obfStr(<int>[
                179,
                183,
                16,
                255,
                170,
                3,
                111,
                114,
                178,
                140,
                218,
                26
              ], <int>[
                102,
                64,
                19,
                73,
                236,
                167,
                143,
                62,
                69
              ], <int>[
                187,
                25,
                60,
                250,
                46,
                12,
                250,
                165,
                97,
                123,
                29,
                146,
                130,
                14,
                254,
                21
              ])] as Map<String, dynamic>),
        mediaType: eFPhPu8EGhdb.fromJson(pHfXvtlmDD5[_obfStr(<int>[
          108,
          114,
          2,
          204,
          138,
          210,
          66,
          40,
          29,
          33,
          181,
          36
        ], <int>[
          191,
          80,
          52,
          134,
          175,
          201,
          248,
          155,
          201,
          124
        ], <int>[
          247,
          55,
          128,
          212,
          208,
          58,
          164,
          199,
          228,
          113,
          95,
          90,
          87,
          238,
          121,
          86
        ])]),
        accepted: pHfXvtlmDD5[_obfStr(<int>[
          176,
          179,
          245,
          194,
          96,
          254,
          154,
          43,
          224,
          219,
          250,
          79
        ], <int>[
          214,
          99,
          212,
          74,
          58,
          193,
          164,
          52
        ], <int>[
          42,
          184,
          55,
          161,
          27,
          176,
          164,
          30,
          147,
          161,
          71,
          206,
          13,
          188,
          21,
          125
        ])] as bool?,
        costUnit: pHfXvtlmDD5[_obfStr(<int>[
          9,
          231,
          214,
          212,
          236,
          239,
          176,
          244,
          185,
          60,
          61,
          84
        ], <int>[
          181,
          216,
          233,
          88,
          155,
          200,
          172,
          164,
          7
        ], <int>[
          160,
          19,
          3,
          123,
          234,
          17,
          231,
          141,
          163,
          244,
          176,
          57,
          132,
          200,
          125,
          224
        ])] as num?,
        closer: pHfXvtlmDD5[_obfStr(<int>[
          115,
          221,
          78,
          15,
          127,
          67,
          169,
          197,
          206,
          44,
          168,
          210
        ], <int>[
          43,
          91,
          129,
          79,
          83,
          118
        ], <int>[
          84,
          194,
          107,
          139,
          7,
          180,
          186,
          123,
          234,
          2,
          108,
          38,
          10,
          118,
          172,
          106
        ])] as int?,
        toastType: pHfXvtlmDD5[_obfStr(<int>[
          120,
          9,
          205,
          19,
          33,
          119,
          1,
          210,
          88,
          32,
          225,
          218
        ], <int>[
          183,
          144,
          209,
          236,
          171,
          60,
          217,
          23,
          76,
          198
        ], <int>[
          10,
          145,
          61,
          31,
          62,
          172,
          3,
          2,
          249,
          167,
          158,
          173,
          121,
          217,
          3,
          183
        ])] as int?,
        sysTipsI18n: pHfXvtlmDD5[_obfStr(<int>[
                  205,
                  192,
                  24,
                  99,
                  98,
                  192,
                  11,
                  138,
                  95,
                  135,
                  166,
                  26
                ], <int>[
                  4,
                  224,
                  232,
                  182,
                  1,
                  159,
                  129,
                  218,
                  183,
                  79,
                  12,
                  123,
                  91
                ], <int>[
                  100,
                  162,
                  187,
                  20,
                  53,
                  44,
                  73,
                  35,
                  214,
                  157,
                  30,
                  134,
                  175,
                  68,
                  56,
                  251
                ])] ==
                null
            ? null
            : tN5owvbTzbe7.fromJson(pHfXvtlmDD5[_obfStr(<int>[
                59,
                208,
                194,
                51,
                248,
                117,
                13,
                75,
                149,
                217,
                74,
                12
              ], <int>[
                222,
                27,
                129,
                67,
                95,
                214,
                201,
                124,
                69,
                92,
                37,
                34,
                155
              ], <int>[
                160,
                65,
                219,
                14,
                3,
                227,
                7,
                229,
                98,
                129,
                172,
                49,
                62,
                103,
                160,
                145
              ])] as Map<String, dynamic>),
        toastContentI18n: pHfXvtlmDD5[_obfStr(<int>[
                  210,
                  107,
                  156,
                  209,
                  19,
                  219,
                  79,
                  78,
                  207,
                  80,
                  187,
                  217
                ], <int>[
                  212,
                  170,
                  114,
                  45,
                  43,
                  14,
                  93,
                  130,
                  81,
                  32,
                  8,
                  99,
                  241,
                  41,
                  27,
                  251,
                  13,
                  18
                ], <int>[
                  252,
                  197,
                  178,
                  15,
                  13,
                  103,
                  61,
                  217,
                  120,
                  156,
                  150,
                  222,
                  60,
                  255,
                  215,
                  205
                ])] ==
                null
            ? null
            : tN5owvbTzbe7.fromJson(pHfXvtlmDD5[_obfStr(<int>[
                36,
                121,
                31,
                123,
                169,
                168,
                11,
                70,
                76,
                35,
                195,
                149
              ], <int>[
                102,
                224,
                47,
                216,
                116,
                253,
                11,
                116,
                239,
                67,
                180,
                131,
                153,
                10,
                247,
                75,
                178,
                0
              ], <int>[
                212,
                175,
                152,
                252,
                3,
                111,
                115,
                91,
                44,
                252,
                244,
                119,
                129,
                126,
                126,
                130
              ])] as Map<String, dynamic>),
        content: pHfXvtlmDD5[_obfStr(<int>[
                  112,
                  117,
                  245,
                  98,
                  238,
                  56,
                  165,
                  100,
                  4,
                  172,
                  241,
                  70
                ], <int>[
                  86,
                  249,
                  37,
                  209,
                  222,
                  167,
                  64
                ], <int>[
                  151,
                  183,
                  40,
                  135,
                  136,
                  29,
                  250,
                  60,
                  109,
                  127,
                  74,
                  137,
                  164,
                  86,
                  84,
                  44
                ])] ==
                null
            ? null
            : tNjb0FRNHaR.fromJson(pHfXvtlmDD5[_obfStr(<int>[
                27,
                47,
                252,
                14,
                116,
                59,
                243,
                50,
                89,
                126,
                119,
                55
              ], <int>[
                218,
                78,
                124,
                80,
                116,
                125,
                126
              ], <int>[
                63,
                212,
                72,
                138,
                19,
                226,
                29,
                45,
                18,
                58,
                78,
                158,
                45,
                109,
                168,
                70
              ])] as Map<String, dynamic>),
        sendUser: pHfXvtlmDD5[_obfStr(<int>[
                  142,
                  206,
                  201,
                  138,
                  135,
                  79,
                  51,
                  108,
                  56,
                  25,
                  84,
                  148
                ], <int>[
                  108,
                  91,
                  33,
                  83,
                  32,
                  114,
                  242,
                  101,
                  177
                ], <int>[
                  100,
                  72,
                  124,
                  157,
                  253,
                  2,
                  8,
                  51,
                  202,
                  234,
                  198,
                  220,
                  232,
                  115,
                  45,
                  95
                ])] ==
                null
            ? null
            : t0HPLkcTE0zn.fromJson(pHfXvtlmDD5[_obfStr(<int>[
                170,
                197,
                227,
                164,
                172,
                54,
                226,
                93,
                254,
                238,
                137,
                158
              ], <int>[
                32,
                45,
                191,
                116,
                41,
                89,
                73,
                147,
                3
              ], <int>[
                241,
                100,
                120,
                55,
                4,
                140,
                156,
                157,
                40,
                129,
                134,
                140,
                149,
                39,
                213,
                144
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

class tYo0B8bNeby2 {
  final String? appName;
  final int? owner;
  final String? roomId;
  final int? roomStatus;
  final List<t9tO62btMURM>? stream;
  const tYo0B8bNeby2(
      {this.appName, this.owner, this.roomId, this.roomStatus, this.stream});

  factory tYo0B8bNeby2.fromJson(Map<String, dynamic> pzHTf0tEMldb) =>
      tYo0B8bNeby2(
        appName: pzHTf0tEMldb[_obfStr(<int>[
          234,
          75,
          244,
          244,
          195,
          238,
          125,
          79,
          78,
          250,
          11,
          67
        ], <int>[
          101,
          120,
          168,
          113,
          188,
          66,
          155,
          100
        ], <int>[
          79,
          126,
          46,
          8,
          57,
          148,
          239,
          131,
          11,
          155,
          43,
          139,
          144,
          164,
          92,
          43
        ])]
            ?.toString(),
        owner: pzHTf0tEMldb[_obfStr(<int>[
          173,
          1,
          111,
          245,
          43,
          58,
          227,
          121,
          238,
          46,
          245,
          32
        ], <int>[
          145,
          148,
          147,
          88,
          31
        ], <int>[
          186,
          249,
          53,
          147,
          234,
          83,
          142,
          21,
          88,
          208,
          236,
          211,
          59,
          248,
          33,
          65
        ])] as int?,
        roomId: pzHTf0tEMldb[_obfStr(<int>[
          213,
          21,
          135,
          89,
          30,
          125,
          176,
          244,
          219,
          32,
          234,
          88
        ], <int>[
          166,
          86,
          25,
          14,
          44,
          218,
          80
        ], <int>[
          86,
          30,
          242,
          89,
          54,
          195,
          22,
          205,
          8,
          161,
          148,
          106,
          254,
          226,
          167,
          119
        ])]
            ?.toString(),
        roomStatus: pzHTf0tEMldb[_obfStr(<int>[
          233,
          178,
          10,
          127,
          17,
          237,
          60,
          137,
          34,
          15,
          49,
          214
        ], <int>[
          194,
          43,
          20,
          184,
          64,
          118,
          50,
          221,
          22,
          131,
          239
        ], <int>[
          89,
          110,
          214,
          37,
          198,
          232,
          234,
          5,
          227,
          61,
          231,
          229,
          68,
          109,
          251,
          109
        ])] as int?,
        stream: (pzHTf0tEMldb[_obfStr(<int>[
          140,
          157,
          230,
          41,
          14,
          236,
          206,
          161,
          232,
          85,
          197,
          154
        ], <int>[
          34,
          113,
          117,
          130,
          33,
          121
        ], <int>[
          233,
          86,
          255,
          135,
          210,
          4,
          68,
          33,
          57,
          158,
          212,
          108,
          229,
          249,
          154,
          193
        ])] as List?)
            ?.map((ptlJgOekts1) =>
                t9tO62btMURM.fromJson(ptlJgOekts1 as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'app_name': appName,
        'owner': owner,
        'room_id': roomId,
        'room_status': roomStatus,
        'stream': stream?.map((px5i2rcYLKR6) => px5i2rcYLKR6.toJson()).toList(),
      };
}

class t9tO62btMURM {
  final String? streamId;
  final int? uid;
  const t9tO62btMURM({this.streamId, this.uid});

  factory t9tO62btMURM.fromJson(Map<String, dynamic> pqBXHAwNWW0) =>
      t9tO62btMURM(
          streamId: pqBXHAwNWW0[_obfStr(<int>[
            137,
            244,
            56,
            139,
            178,
            13,
            59,
            5,
            131,
            164,
            143,
            200
          ], <int>[
            175,
            219,
            170,
            140,
            250,
            110,
            23,
            115,
            137
          ], <int>[
            99,
            209,
            61,
            144,
            132,
            20,
            223,
            183,
            168,
            180,
            173,
            83,
            24,
            32,
            85,
            4
          ])]
              ?.toString(),
          uid: pqBXHAwNWW0[_obfStr(<int>[
            156,
            84,
            85,
            45,
            77,
            15,
            137,
            111,
            47,
            128,
            246,
            71
          ], <int>[
            202,
            176,
            187
          ], <int>[
            101,
            94,
            163,
            119,
            162,
            241,
            166,
            215,
            122,
            17,
            199,
            43,
            149,
            98,
            135,
            136
          ])] as int?);

  Map<String, dynamic> toJson() => {'stream_id': streamId, 'uid': uid};
}

class tYiJ3qcmYcr3 {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tew5oebtvnsH? linkMsg;

  const tYiJ3qcmYcr3({this.dest, this.priority, this.liveId, this.linkMsg});

  factory tYiJ3qcmYcr3.fromJson(Map<String, dynamic> p1pB0EbAv4sL) =>
      tYiJ3qcmYcr3(
        dest: p1pB0EbAv4sL[_obfStr(<int>[
          142,
          78,
          42,
          32,
          156,
          2,
          180,
          241,
          214,
          6,
          58,
          235
        ], <int>[
          152,
          91,
          53,
          235
        ], <int>[
          167,
          192,
          43,
          230,
          145,
          69,
          166,
          56,
          244,
          44,
          209,
          66,
          240,
          20,
          89,
          114
        ])] as int?,
        priority: p1pB0EbAv4sL[_obfStr(<int>[
          47,
          93,
          175,
          23,
          76,
          74,
          159,
          50,
          210,
          216,
          218,
          128
        ], <int>[
          103,
          123,
          122,
          28,
          184,
          21,
          42,
          146
        ], <int>[
          94,
          99,
          119,
          208,
          116,
          252,
          50,
          22,
          254,
          10,
          96,
          250,
          194,
          247,
          114,
          169
        ])] as int?,
        liveId: p1pB0EbAv4sL[_obfStr(<int>[
          207,
          61,
          85,
          135,
          162,
          117,
          51,
          233,
          225,
          81,
          66,
          171
        ], <int>[
          135,
          97,
          250,
          27,
          176,
          23,
          227
        ], <int>[
          47,
          48,
          73,
          89,
          33,
          228,
          176,
          191,
          151,
          32,
          212,
          233,
          189,
          8,
          94,
          134
        ])]
            ?.toString(),
        linkMsg: p1pB0EbAv4sL[_obfStr(<int>[
                  207,
                  10,
                  53,
                  18,
                  153,
                  61,
                  83,
                  170,
                  242,
                  162,
                  232,
                  164
                ], <int>[
                  70,
                  64,
                  52,
                  166,
                  72,
                  77,
                  95,
                  155
                ], <int>[
                  250,
                  89,
                  90,
                  165,
                  249,
                  240,
                  72,
                  161,
                  60,
                  142,
                  153,
                  50,
                  71,
                  48,
                  226,
                  79
                ])] ==
                null
            ? null
            : tew5oebtvnsH.fromJson(p1pB0EbAv4sL[_obfStr(<int>[
                8,
                70,
                227,
                239,
                246,
                31,
                131,
                13,
                131,
                69,
                23,
                133
              ], <int>[
                85,
                136,
                224,
                152,
                81,
                77,
                115,
                244
              ], <int>[
                243,
                208,
                82,
                71,
                200,
                55,
                102,
                147,
                212,
                43,
                139,
                189,
                86,
                135,
                14,
                7
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tew5oebtvnsH {
  final String? tp; // 'gold_coin_update'
  final int? uid;
  const tew5oebtvnsH({this.tp, this.uid});

  factory tew5oebtvnsH.fromJson(Map<String, dynamic> pxrBtTmNVFm) =>
      tew5oebtvnsH(
          tp: pxrBtTmNVFm[_obfStr(<int>[
            161,
            43,
            210,
            85,
            128,
            14,
            112,
            117,
            23,
            183,
            56,
            152
          ], <int>[
            103,
            34
          ], <int>[
            183,
            218,
            10,
            195,
            165,
            143,
            139,
            207,
            88,
            54,
            32,
            216,
            228,
            248,
            10,
            168
          ])]
              ?.toString(),
          uid: pxrBtTmNVFm[_obfStr(<int>[
            17,
            220,
            147,
            210,
            132,
            213,
            44,
            166,
            247,
            54,
            9,
            151
          ], <int>[
            157,
            85,
            22
          ], <int>[
            53,
            154,
            66,
            78,
            223,
            201,
            145,
            48,
            202,
            245,
            200,
            119,
            244,
            43,
            207,
            25
          ])] as int?);

  Map<String, dynamic> toJson() => {'tp': tp, 'uid': uid};
}

class tPCnk2bC7Sdeb {
  final int? dest;
  final int? priority;
  final String? liveId;
  final t8ypDqPcMvC? linkMsg;

  const tPCnk2bC7Sdeb({this.dest, this.priority, this.liveId, this.linkMsg});

  factory tPCnk2bC7Sdeb.fromJson(Map<String, dynamic> pXD9QTzhklN) =>
      tPCnk2bC7Sdeb(
        dest: pXD9QTzhklN[_obfStr(<int>[
          206,
          238,
          35,
          42,
          227,
          246,
          117,
          74,
          82,
          169,
          211,
          15
        ], <int>[
          18,
          14,
          217,
          103
        ], <int>[
          143,
          21,
          157,
          21,
          65,
          39,
          52,
          154,
          48,
          17,
          25,
          223,
          4,
          66,
          141,
          200
        ])] as int?,
        priority: pXD9QTzhklN[_obfStr(<int>[
          61,
          210,
          4,
          96,
          36,
          27,
          32,
          69,
          216,
          139,
          162,
          226
        ], <int>[
          191,
          100,
          192,
          2,
          140,
          107,
          189,
          252
        ], <int>[
          209,
          6,
          245,
          22,
          96,
          66,
          57,
          148,
          178,
          150,
          213,
          110,
          57,
          68,
          232,
          204
        ])] as int?,
        liveId: pXD9QTzhklN[_obfStr(<int>[
          227,
          203,
          246,
          213,
          85,
          33,
          36,
          64,
          77,
          177,
          9,
          170
        ], <int>[
          216,
          18,
          164,
          42,
          45,
          163,
          14
        ], <int>[
          186,
          136,
          227,
          153,
          10,
          116,
          120,
          228,
          251,
          81,
          24,
          156,
          234,
          215,
          83,
          102
        ])]
            ?.toString(),
        linkMsg: pXD9QTzhklN[_obfStr(<int>[
                  143,
                  11,
                  186,
                  131,
                  111,
                  113,
                  20,
                  233,
                  141,
                  109,
                  48,
                  142
                ], <int>[
                  232,
                  139,
                  134,
                  245,
                  142,
                  158,
                  193,
                  0
                ], <int>[
                  140,
                  86,
                  49,
                  38,
                  26,
                  248,
                  51,
                  197,
                  182,
                  12,
                  176,
                  108,
                  211,
                  83,
                  232,
                  202
                ])] ==
                null
            ? null
            : t8ypDqPcMvC.fromJson(pXD9QTzhklN[_obfStr(<int>[
                71,
                230,
                87,
                150,
                233,
                59,
                117,
                123,
                61,
                125,
                102,
                40
              ], <int>[
                164,
                38,
                12,
                58,
                105,
                209,
                174,
                207
              ], <int>[
                118,
                115,
                59,
                50,
                68,
                5,
                208,
                249,
                189,
                135,
                215,
                92,
                54,
                17,
                177,
                206
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class t8ypDqPcMvC {
  final String? tp; // 'send_wishlist_gift_pop'
  final tNDK7gcx00ZM? giftInfo;
  const t8ypDqPcMvC({this.tp, this.giftInfo});

  factory t8ypDqPcMvC.fromJson(Map<String, dynamic> pOdOqUbe4Irw) =>
      t8ypDqPcMvC(
        tp: pOdOqUbe4Irw[_obfStr(<int>[
          129,
          215,
          171,
          244,
          38,
          111,
          19,
          218,
          39,
          179,
          111,
          251
        ], <int>[
          35,
          86
        ], <int>[
          242,
          45,
          17,
          155,
          251,
          244,
          34,
          248,
          81,
          201,
          248,
          138,
          59,
          242,
          129,
          89
        ])]
            ?.toString(),
        giftInfo: pOdOqUbe4Irw[_obfStr(<int>[
                  36,
                  119,
                  1,
                  148,
                  213,
                  52,
                  174,
                  237,
                  86,
                  172,
                  107,
                  23
                ], <int>[
                  8,
                  34,
                  143,
                  242,
                  234,
                  142,
                  224,
                  121,
                  17
                ], <int>[
                  246,
                  152,
                  69,
                  190,
                  253,
                  213,
                  30,
                  242,
                  157,
                  47,
                  85,
                  252,
                  35,
                  204,
                  90,
                  224
                ])] ==
                null
            ? null
            : tNDK7gcx00ZM.fromJson(pOdOqUbe4Irw[_obfStr(<int>[
                168,
                53,
                111,
                200,
                66,
                65,
                10,
                144,
                202,
                170,
                76,
                91
              ], <int>[
                184,
                200,
                253,
                215,
                11,
                191,
                8,
                61,
                184
              ], <int>[
                113,
                150,
                0,
                161,
                141,
                126,
                45,
                206,
                21,
                127,
                85,
                63,
                68,
                229,
                208,
                126
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {'tp': tp, 'gift_info': giftInfo?.toJson()};
}

class tNDK7gcx00ZM {
  final int? busiType;
  final int? giftAttr;
  final String? giftPic;
  final int? giftType;
  final tN5owvbTzbe7? giftName;
  final int? iconId;
  final int? id;
  final num? price;
  final int? resId;
  final int? status;
  final List<dynamic>? vipConf;

  const tNDK7gcx00ZM({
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

  factory tNDK7gcx00ZM.fromJson(Map<String, dynamic> pWMbmq9fLbp) =>
      tNDK7gcx00ZM(
        busiType: pWMbmq9fLbp[_obfStr(<int>[
          139,
          127,
          7,
          198,
          68,
          131,
          70,
          88,
          183,
          249,
          156,
          82
        ], <int>[
          216,
          107,
          93,
          29,
          149,
          209,
          71,
          208,
          166
        ], <int>[
          161,
          129,
          161,
          171,
          147,
          9,
          71,
          117,
          234,
          153,
          189,
          229,
          205,
          105,
          59,
          148
        ])] as int?,
        giftAttr: pWMbmq9fLbp[_obfStr(<int>[
          204,
          46,
          146,
          179,
          166,
          137,
          114,
          220,
          26,
          89,
          172,
          5
        ], <int>[
          174,
          188,
          135,
          29,
          68,
          68,
          8,
          21,
          21
        ], <int>[
          218,
          165,
          244,
          14,
          183,
          59,
          134,
          94,
          91,
          99,
          20,
          136,
          78,
          5,
          11,
          0
        ])] as int?,
        giftPic: pWMbmq9fLbp[_obfStr(<int>[
          254,
          193,
          73,
          27,
          214,
          75,
          242,
          222,
          252,
          236,
          194,
          72
        ], <int>[
          98,
          75,
          245,
          185,
          67,
          60,
          7,
          17
        ], <int>[
          231,
          160,
          132,
          28,
          63,
          77,
          33,
          122,
          16,
          32,
          64,
          87,
          134,
          243,
          45,
          96
        ])]
            ?.toString(),
        giftType: pWMbmq9fLbp[_obfStr(<int>[
          116,
          169,
          2,
          246,
          232,
          8,
          228,
          167,
          128,
          250,
          250,
          20
        ], <int>[
          76,
          196,
          133,
          17,
          119,
          49,
          9,
          214,
          3
        ], <int>[
          210,
          200,
          162,
          167,
          91,
          179,
          66,
          66,
          228,
          36,
          11,
          107,
          35,
          227,
          223,
          51
        ])] as int?,
        giftName: pWMbmq9fLbp[_obfStr(<int>[55, 66, 115, 172, 73, 87, 180, 121, 191, 219, 215, 252], <int>[58, 61, 235, 78, 209, 67, 130, 163, 224], <int>[214, 34, 204, 197, 114, 225, 76, 60, 162, 46, 102, 12, 137, 139, 248, 201])] == null
            ? null
            : tN5owvbTzbe7.fromJson((pWMbmq9fLbp[_obfStr(<int>[
                6,
                131,
                0,
                97,
                1,
                116,
                37,
                48,
                104,
                108,
                209,
                177
              ], <int>[
                150,
                234,
                19,
                5,
                167,
                28,
                110,
                22,
                56
              ], <int>[
                252,
                98,
                48,
                39,
                65,
                220,
                173,
                44,
                191,
                110,
                161,
                170,
                134,
                70,
                117,
                183
              ])] as Map<String, dynamic>)[_obfStr(
                <int>[207, 155, 217, 210, 76, 213, 18, 20, 87, 152, 89, 73],
                <int>[54, 216, 5, 201, 21, 162, 92, 144, 232],
                <int>[232, 86, 42, 61, 236, 237, 50, 42, 219, 36, 9, 250, 83, 142, 67, 87])] as Map<String, dynamic>),
        iconId: pWMbmq9fLbp[_obfStr(<int>[
          27,
          141,
          89,
          48,
          245,
          235,
          232,
          100,
          27,
          245,
          16,
          180
        ], <int>[
          101,
          158,
          90,
          152,
          123,
          202,
          152
        ], <int>[
          142,
          74,
          163,
          174,
          15,
          126,
          52,
          31,
          151,
          78,
          187,
          3,
          152,
          47,
          61,
          103
        ])] as int?,
        id: pWMbmq9fLbp[_obfStr(<int>[
          110,
          12,
          226,
          153,
          188,
          171,
          87,
          234,
          181,
          108,
          173,
          203
        ], <int>[
          80,
          214
        ], <int>[
          44,
          36,
          231,
          94,
          95,
          123,
          228,
          154,
          26,
          93,
          209,
          106,
          156,
          145,
          206,
          186
        ])] as int?,
        price: pWMbmq9fLbp[_obfStr(<int>[
          249,
          55,
          179,
          228,
          141,
          202,
          233,
          243,
          22,
          174,
          99,
          87
        ], <int>[
          217,
          91,
          167,
          220,
          54
        ], <int>[
          161,
          189,
          189,
          218,
          148,
          77,
          207,
          44,
          105,
          3,
          194,
          27,
          62,
          179,
          53,
          247
        ])] as num?,
        resId: pWMbmq9fLbp[_obfStr(<int>[
          153,
          194,
          48,
          168,
          119,
          38,
          18,
          48,
          136,
          221,
          124,
          129
        ], <int>[
          31,
          196,
          39,
          47,
          113,
          150
        ], <int>[
          238,
          238,
          182,
          57,
          9,
          139,
          71,
          85,
          201,
          255,
          64,
          70,
          223,
          162,
          75,
          72
        ])] as int?,
        status: pWMbmq9fLbp[_obfStr(<int>[
          68,
          38,
          112,
          168,
          24,
          13,
          2,
          110,
          208,
          70,
          230,
          26
        ], <int>[
          167,
          46,
          57,
          110,
          97,
          250
        ], <int>[
          119,
          55,
          189,
          37,
          193,
          29,
          163,
          238,
          10,
          84,
          165,
          165,
          207,
          80,
          133,
          24
        ])] as int?,
        vipConf: (pWMbmq9fLbp[_obfStr(<int>[
          230,
          155,
          221,
          118,
          18,
          36,
          164,
          187,
          43,
          205,
          67,
          115
        ], <int>[
          205,
          56,
          165,
          143,
          44,
          217,
          136,
          176
        ], <int>[
          87,
          150,
          113,
          190,
          21,
          182,
          27,
          155,
          5,
          242,
          214,
          62,
          161,
          40,
          180,
          250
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
