// IM 相关数据模型（由 TS 接口转为 Dart）
// 说明：字段尽量与后端返回保持一致，均为可选，便于兼容

import 'user_models.dart';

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

// 获取快捷语返回数据
class ttcFAB7ILAf {
  // 其它动态键值：任意 key -> 文本数组
  final Map<String, List<String>> entries;
  final List<String>? hiText;
  final List<String>? enText;
  final List<String>? arText;

  const ttcFAB7ILAf({
    required this.entries,
    this.hiText,
    this.enText,
    this.arText,
  });

  factory ttcFAB7ILAf.fromJson(Map<String, dynamic> pPFP980JdJ3) {
    final lHsYNfbpekbJ = <String, List<String>>{};
    for (final e in pPFP980JdJ3.entries) {
      final l4JgzccKj6co = e.value;
      if (l4JgzccKj6co is List) {
        lHsYNfbpekbJ[e.key] =
            l4JgzccKj6co.map((phT40X7BE7C) => phT40X7BE7C.toString()).toList();
      }
    }
    return ttcFAB7ILAf(
      entries: lHsYNfbpekbJ,
      hiText: (pPFP980JdJ3[_obfStr(<int>[
        211,
        54,
        208,
        159,
        63,
        126,
        6,
        79,
        66,
        131,
        113,
        138
      ], <int>[
        31,
        255,
        17,
        219,
        68,
        69,
        15
      ], <int>[
        63,
        0,
        252,
        69,
        197,
        83,
        103,
        100,
        150,
        211,
        143,
        39,
        151,
        193,
        93,
        170
      ])] as List?)
          ?.map((ptArxFFnmKt) => ptArxFFnmKt.toString())
          .toList(),
      enText: (pPFP980JdJ3[_obfStr(<int>[
        181,
        35,
        60,
        151,
        3,
        240,
        193,
        43,
        243,
        175,
        210,
        26
      ], <int>[
        17,
        189,
        13,
        101,
        159,
        108,
        193
      ], <int>[
        106,
        111,
        108,
        243,
        132,
        86,
        10,
        20,
        127,
        144,
        211,
        24,
        168,
        106,
        106,
        86
      ])] as List?)
          ?.map((pF04WObaLQ8t) => pF04WObaLQ8t.toString())
          .toList(),
      arText: (pPFP980JdJ3[_obfStr(<int>[
        68,
        202,
        34,
        209,
        17,
        197,
        102,
        238,
        139,
        161,
        107,
        76
      ], <int>[
        59,
        154,
        23,
        195,
        225,
        234,
        255
      ], <int>[
        185,
        80,
        223,
        100,
        122,
        161,
        159,
        133,
        88,
        3,
        235,
        29,
        122,
        147,
        136,
        50
      ])] as List?)
          ?.map((p3WDescA6sDU) => p3WDescA6sDU.toString())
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

class td9UwjcYluAg {
  final int? num;
  const td9UwjcYluAg({this.num});

  factory td9UwjcYluAg.fromJson(Map<String, dynamic> pRC1YabmG6DE) =>
      td9UwjcYluAg(
          num: pRC1YabmG6DE[_obfStr(<int>[
        225,
        13,
        105,
        34,
        51,
        196,
        191,
        99,
        109,
        236,
        162,
        203
      ], <int>[
        152,
        127,
        142
      ], <int>[
        234,
        217,
        20,
        63,
        74,
        197,
        14,
        32,
        169,
        236,
        143,
        194,
        92,
        18,
        45,
        2
      ])] as int?);

  Map<String, dynamic> toJson() => {'num': num};
}

// 会话是否有更多（1 有更多 0 没有更多）
enum eY4BCgc2rOt7 {
  evy40yOavLtu(1),
  evbAm7AbR8jbm(0);

  final int value;
  const eY4BCgc2rOt7(this.value);

  static eY4BCgc2rOt7? fromJson(dynamic pJAAhNb6ufTl) {
    if (pJAAhNb6ufTl is int) {
      return pJAAhNb6ufTl == 1
          ? eY4BCgc2rOt7.evy40yOavLtu
          : eY4BCgc2rOt7.evbAm7AbR8jbm;
    }
    return null;
  }
}

class tAOuWXqCiidb {
  final List<tifTAebaoQDP>? contacts;
  final eY4BCgc2rOt7? hasMore;
  final int? nextBusType;
  final int? nextVersionId;

  const tAOuWXqCiidb({
    this.contacts,
    this.hasMore,
    this.nextBusType,
    this.nextVersionId,
  });

  factory tAOuWXqCiidb.fromJson(Map<String, dynamic> pJfRCwbcbSBr) =>
      tAOuWXqCiidb(
        contacts: (pJfRCwbcbSBr[_obfStr(<int>[
          53,
          216,
          90,
          194,
          114,
          113,
          6,
          215,
          5,
          193,
          183,
          227
        ], <int>[
          240,
          209,
          30,
          80,
          219,
          212,
          244,
          243
        ], <int>[
          149,
          100,
          249,
          185,
          39,
          123,
          223,
          25,
          55,
          189,
          209,
          196,
          233,
          89,
          236,
          204
        ])] as List?)
            ?.map((p5f8vhbqdPpu) =>
                tifTAebaoQDP.fromJson(p5f8vhbqdPpu as Map<String, dynamic>))
            .toList(),
        hasMore: eY4BCgc2rOt7.fromJson(pJfRCwbcbSBr[_obfStr(<int>[
          36,
          145,
          143,
          139,
          211,
          20,
          174,
          254,
          67,
          209,
          213,
          143
        ], <int>[
          148,
          234,
          61,
          185,
          36,
          3,
          214,
          60
        ], <int>[
          200,
          168,
          10,
          225,
          188,
          55,
          9,
          184,
          13,
          152,
          109,
          107,
          148,
          218,
          226,
          3
        ])]),
        nextBusType: pJfRCwbcbSBr[_obfStr(<int>[
          201,
          140,
          137,
          202,
          191,
          243,
          235,
          136,
          5,
          99,
          72,
          183
        ], <int>[
          117,
          94,
          234,
          244,
          125,
          217,
          249,
          69,
          72,
          208,
          85,
          29,
          53
        ], <int>[
          142,
          238,
          18,
          255,
          60,
          149,
          238,
          228,
          70,
          29,
          104,
          147,
          105,
          149,
          110,
          217
        ])] as int?,
        nextVersionId: pJfRCwbcbSBr[_obfStr(<int>[
          88,
          49,
          235,
          170,
          53,
          35,
          3,
          199,
          249,
          245,
          43,
          9
        ], <int>[
          47,
          174,
          173,
          175,
          94,
          32,
          188,
          88,
          189,
          207,
          228,
          176,
          131,
          17,
          81
        ], <int>[
          25,
          107,
          253,
          189,
          61,
          148,
          4,
          233,
          13,
          121,
          124,
          108,
          74,
          251,
          181,
          153
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'contacts':
            contacts?.map((pf1ympb7DNL1) => pf1ympb7DNL1.toJson()).toList(),
        'has_more': hasMore?.value,
        'next_bus_type': nextBusType,
        'next_version_id': nextVersionId,
      };
}

class tYUPuRNTHcX {
  final List<t8yqNAbBXR3d>? list;
  final int? hasMore; // 1 有更多 0 没有更多
  final int? nextVersionId;

  const tYUPuRNTHcX({this.list, this.hasMore, this.nextVersionId});

  factory tYUPuRNTHcX.fromJson(Map<String, dynamic> pBV4iscP3B8L) =>
      tYUPuRNTHcX(
        list: (pBV4iscP3B8L[_obfStr(<int>[
          151,
          137,
          120,
          144,
          216,
          234,
          149,
          215,
          208,
          188,
          58,
          73
        ], <int>[
          230,
          82,
          167,
          116
        ], <int>[
          156,
          231,
          101,
          136,
          154,
          238,
          121,
          135,
          135,
          97,
          215,
          234,
          140,
          176,
          199,
          234
        ])] as List?)
            ?.map((pvyCbF7YfJP) =>
                t8yqNAbBXR3d.fromJson(pvyCbF7YfJP as Map<String, dynamic>))
            .toList(),
        hasMore: pBV4iscP3B8L[_obfStr(<int>[
          167,
          75,
          114,
          34,
          251,
          175,
          205,
          192,
          234,
          235,
          34,
          225
        ], <int>[
          150,
          33,
          236,
          178,
          17,
          18,
          183,
          138
        ], <int>[
          140,
          156,
          51,
          0,
          203,
          87,
          179,
          197,
          236,
          204,
          215,
          64,
          170,
          45,
          210,
          155
        ])] as int?,
        nextVersionId: pBV4iscP3B8L[_obfStr(<int>[
          177,
          188,
          19,
          52,
          208,
          194,
          132,
          100,
          71,
          225,
          167,
          38
        ], <int>[
          222,
          25,
          64,
          40,
          62,
          54,
          19,
          113,
          210,
          252,
          98,
          41,
          163,
          105,
          228
        ], <int>[
          134,
          46,
          104,
          56,
          112,
          77,
          167,
          115,
          132,
          185,
          205,
          217,
          148,
          18,
          198,
          182
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'list': list?.map((pczYgDbwGKae) => pczYgDbwGKae.toJson()).toList(),
        'has_more': hasMore,
        'next_version_id': nextVersionId,
      };
}

// 1 单聊 2 群聊
enum e9oUvebPyCPS {
  evjHSbGbbztRV(1),
  evQQvNncCBCoC(2);

  final int value;
  const e9oUvebPyCPS(this.value);

  static e9oUvebPyCPS? fromJson(dynamic pOoL1lssBj3) {
    if (pOoL1lssBj3 is int) {
      return pOoL1lssBj3 == 2
          ? e9oUvebPyCPS.evQQvNncCBCoC
          : e9oUvebPyCPS.evjHSbGbbztRV;
    }
    return null;
  }
}

class tifTAebaoQDP {
  final int? contactId;
  final e9oUvebPyCPS? contactType;
  final int? contactBusType;
  final tbj00vx4grR? peerUser;
  final int? versionId;
  final int? updateTime;
  final int? updateTimeMs;
  final t8yqNAbBXR3d? lastMsg;
  final int? unreadGiftCount;
  final int? unreadCount;
  final String? unreadContent;
  final bool? isOfficial;

  const tifTAebaoQDP({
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

  factory tifTAebaoQDP.fromJson(Map<String, dynamic> pmyL1hbTb2Sh) =>
      tifTAebaoQDP(
        contactId: pmyL1hbTb2Sh[_obfStr(<int>[
          51,
          209,
          32,
          232,
          80,
          1,
          139,
          106,
          255,
          175,
          140,
          40
        ], <int>[
          45,
          221,
          240,
          222,
          179,
          128,
          219,
          115,
          225,
          151
        ], <int>[
          98,
          253,
          90,
          235,
          106,
          137,
          28,
          104,
          100,
          243,
          228,
          204,
          99,
          94,
          194,
          3
        ])] as int?,
        contactType: e9oUvebPyCPS.fromJson(pmyL1hbTb2Sh[_obfStr(<int>[
          23,
          187,
          152,
          207,
          127,
          138,
          3,
          27,
          118,
          230,
          92,
          142
        ], <int>[
          230,
          121,
          33,
          156,
          211,
          105,
          174,
          172,
          193,
          192,
          112,
          48
        ], <int>[
          38,
          114,
          178,
          249,
          217,
          176,
          23,
          33,
          76,
          184,
          14,
          206,
          75,
          156,
          140,
          98
        ])]),
        contactBusType: pmyL1hbTb2Sh[_obfStr(<int>[
          146,
          122,
          153,
          184,
          130,
          156,
          158,
          192,
          228,
          79,
          169,
          48
        ], <int>[
          254,
          185,
          194,
          55,
          215,
          97,
          99,
          146,
          131,
          165,
          46,
          31,
          118,
          153,
          103,
          33
        ], <int>[
          99,
          119,
          66,
          68,
          215,
          116,
          153,
          74,
          73,
          57,
          53,
          32,
          100,
          221,
          231,
          15
        ])] as int?,
        peerUser: pmyL1hbTb2Sh[_obfStr(<int>[
                  171,
                  244,
                  102,
                  151,
                  198,
                  140,
                  98,
                  108,
                  117,
                  194,
                  171,
                  53
                ], <int>[
                  92,
                  144,
                  214,
                  91,
                  219,
                  141,
                  161,
                  212,
                  242
                ], <int>[
                  240,
                  51,
                  251,
                  252,
                  161,
                  115,
                  231,
                  234,
                  97,
                  169,
                  59,
                  98,
                  35,
                  78,
                  154,
                  33
                ])] ==
                null
            ? null
            : tbj00vx4grR.fromJson(pmyL1hbTb2Sh[_obfStr(<int>[
                253,
                205,
                14,
                134,
                228,
                254,
                82,
                117,
                248,
                114,
                242,
                80
              ], <int>[
                5,
                198,
                26,
                158,
                13,
                199,
                159,
                131,
                91
              ], <int>[
                161,
                121,
                245,
                53,
                57,
                36,
                108,
                8,
                236,
                159,
                113,
                228,
                51,
                176,
                56,
                161
              ])] as Map<String, dynamic>),
        versionId: pmyL1hbTb2Sh[_obfStr(<int>[
          99,
          15,
          40,
          141,
          68,
          25,
          138,
          30,
          225,
          199,
          30,
          39
        ], <int>[
          82,
          159,
          244,
          137,
          204,
          22,
          188,
          144,
          137,
          186
        ], <int>[
          148,
          226,
          107,
          230,
          144,
          83,
          103,
          170,
          70,
          37,
          152,
          235,
          236,
          171,
          97,
          101
        ])] as int?,
        updateTime: pmyL1hbTb2Sh[_obfStr(<int>[
          213,
          216,
          130,
          39,
          255,
          59,
          213,
          114,
          236,
          89,
          225,
          128
        ], <int>[
          229,
          232,
          152,
          194,
          242,
          163,
          125,
          15,
          50,
          87,
          164
        ], <int>[
          163,
          238,
          65,
          68,
          22,
          157,
          193,
          132,
          228,
          47,
          59,
          57,
          128,
          129,
          172,
          10
        ])] as int?,
        updateTimeMs: pmyL1hbTb2Sh[_obfStr(<int>[
          75,
          226,
          232,
          156,
          216,
          50,
          151,
          170,
          118,
          217,
          55,
          46
        ], <int>[
          40,
          17,
          86,
          102,
          82,
          102,
          136,
          147,
          172,
          90,
          162,
          248,
          125,
          233
        ], <int>[
          128,
          196,
          21,
          13,
          170,
          207,
          153,
          202,
          254,
          207,
          9,
          194,
          124,
          223,
          95,
          57
        ])] as int?,
        lastMsg: pmyL1hbTb2Sh[_obfStr(<int>[
                  220,
                  93,
                  144,
                  46,
                  51,
                  193,
                  152,
                  140,
                  132,
                  208,
                  165,
                  0
                ], <int>[
                  160,
                  143,
                  216,
                  69,
                  200,
                  68,
                  232,
                  63
                ], <int>[
                  87,
                  244,
                  141,
                  164,
                  141,
                  223,
                  27,
                  169,
                  171,
                  57,
                  100,
                  97,
                  43,
                  87,
                  173,
                  115
                ])] ==
                null
            ? null
            : t8yqNAbBXR3d.fromJson(pmyL1hbTb2Sh[_obfStr(<int>[
                60,
                36,
                238,
                140,
                123,
                182,
                191,
                19,
                143,
                233,
                66,
                51
              ], <int>[
                79,
                186,
                232,
                204,
                53,
                19,
                204,
                48
              ], <int>[
                173,
                89,
                162,
                32,
                55,
                27,
                247,
                215,
                196,
                71,
                24,
                206,
                70,
                211,
                134,
                165
              ])] as Map<String, dynamic>),
        unreadGiftCount: pmyL1hbTb2Sh[_obfStr(<int>[
          200,
          242,
          130,
          54,
          221,
          8,
          95,
          180,
          116,
          51,
          88,
          7
        ], <int>[
          228,
          148,
          131,
          4,
          46,
          90,
          194,
          241,
          179,
          181,
          29,
          244,
          21,
          206,
          65,
          231,
          219
        ], <int>[
          181,
          235,
          235,
          30,
          7,
          76,
          71,
          42,
          100,
          21,
          92,
          61,
          103,
          119,
          244,
          97
        ])] as int?,
        unreadCount: pmyL1hbTb2Sh[_obfStr(<int>[
          127,
          224,
          150,
          94,
          51,
          59,
          68,
          108,
          159,
          200,
          159,
          99
        ], <int>[
          165,
          74,
          71,
          62,
          64,
          252,
          188,
          137,
          131,
          169,
          29,
          245
        ], <int>[
          184,
          246,
          132,
          157,
          151,
          6,
          137,
          51,
          22,
          69,
          125,
          146,
          139,
          126,
          97,
          225
        ])] as int?,
        unreadContent: pmyL1hbTb2Sh[_obfStr(<int>[
          137,
          197,
          46,
          148,
          247,
          23,
          229,
          36,
          233,
          198,
          156,
          218
        ], <int>[
          140,
          217,
          198,
          143,
          208,
          48,
          96,
          69,
          37,
          180,
          88,
          44,
          148,
          175
        ], <int>[
          111,
          48,
          95,
          178,
          220,
          212,
          244,
          202,
          76,
          23,
          43,
          230,
          152,
          16,
          134,
          99
        ])]
            ?.toString(),
        isOfficial: pmyL1hbTb2Sh[_obfStr(<int>[
          64,
          173,
          56,
          93,
          107,
          10,
          209,
          89,
          237,
          239,
          38,
          84
        ], <int>[
          205,
          249,
          30,
          63,
          36,
          101,
          203,
          2,
          221,
          153,
          40
        ], <int>[
          44,
          109,
          105,
          74,
          194,
          65,
          68,
          203,
          182,
          77,
          139,
          50,
          58,
          193,
          26,
          46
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
enum emwHeocMLsbk {
  evuw9uV3MKFc(1),
  eveR3gcbPt6y2(2),
  evd1oMbgpEMh(3),
  evqTCeU692nq(4),
  evvAJsabNyGM4(5),
  evehj6Lqo2Kj(6),
  evYkxKybzDvxc(7),
  evmECdvcUSEh2(8),
  evGRme5bVNMN0(9),
  evANkhscKHpfM(10),
  evielSqbC4QB1(11);

  final int value;
  const emwHeocMLsbk(this.value);
  static emwHeocMLsbk? fromJson(dynamic p0ORVqbx9tjC) {
    if (p0ORVqbx9tjC is int) {
      return emwHeocMLsbk.values.firstWhere(
        (pn9pi6bA8SYx) => pn9pi6bA8SYx.value == p0ORVqbx9tjC,
        orElse: () => emwHeocMLsbk.evuw9uV3MKFc,
      );
    }
    return null;
  }
}

class t8yqNAbBXR3d {
  final int? contactId;
  final tA0uIrcPgRrib? sendUser;
  final int? senderUid;
  final tpD0Q76zkUK? content;
  final tnoZN2mrFdu? meta;
  final bool? showRewardInfo;
  final num? diamondPrice;
  final String? liveId;
  final int? createTime;
  final int? createTimeMs;
  final int? msgId;
  final emwHeocMLsbk? msgType;
  final int? peerUid;
  final int? receiverUid;
  final int? updateTime;
  final int? updateTimeMs;

  const t8yqNAbBXR3d({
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

  factory t8yqNAbBXR3d.fromJson(Map<String, dynamic> pOjEJJiSwXd) =>
      t8yqNAbBXR3d(
        contactId: pOjEJJiSwXd[_obfStr(<int>[
          183,
          205,
          192,
          144,
          37,
          37,
          109,
          112,
          84,
          32,
          229,
          35
        ], <int>[
          43,
          75,
          241,
          180,
          84,
          187,
          24,
          167,
          59,
          226
        ], <int>[
          145,
          98,
          13,
          178,
          240,
          88,
          6,
          153,
          203,
          125,
          142,
          189,
          191,
          113,
          254,
          187
        ])] as int?,
        sendUser: pOjEJJiSwXd[_obfStr(<int>[
                  253,
                  21,
                  119,
                  199,
                  63,
                  128,
                  54,
                  161,
                  193,
                  231,
                  234,
                  252
                ], <int>[
                  99,
                  16,
                  180,
                  131,
                  13,
                  118,
                  68,
                  118,
                  53
                ], <int>[
                  232,
                  183,
                  126,
                  111,
                  247,
                  123,
                  151,
                  179,
                  223,
                  252,
                  105,
                  84,
                  51,
                  118,
                  113,
                  76
                ])] ==
                null
            ? null
            : tA0uIrcPgRrib.fromJson(pOjEJJiSwXd[_obfStr(<int>[
                106,
                48,
                23,
                240,
                172,
                241,
                235,
                119,
                170,
                161,
                50,
                247
              ], <int>[
                238,
                65,
                174,
                75,
                82,
                199,
                145,
                45,
                99
              ], <int>[
                97,
                12,
                215,
                18,
                144,
                223,
                73,
                44,
                22,
                115,
                103,
                65,
                138,
                203,
                234,
                54
              ])] as Map<String, dynamic>),
        senderUid: pOjEJJiSwXd[_obfStr(<int>[
          78,
          130,
          140,
          77,
          6,
          236,
          78,
          161,
          150,
          15,
          16,
          102
        ], <int>[
          117,
          220,
          44,
          181,
          72,
          72,
          96,
          16,
          75,
          213
        ], <int>[
          93,
          204,
          242,
          224,
          114,
          182,
          94,
          180,
          227,
          151,
          86,
          96,
          233,
          231,
          122,
          131
        ])] as int?,
        content: pOjEJJiSwXd[_obfStr(<int>[
                  184,
                  24,
                  137,
                  32,
                  223,
                  59,
                  165,
                  180,
                  65,
                  154,
                  254,
                  117
                ], <int>[
                  114,
                  155,
                  121,
                  253,
                  113,
                  244,
                  40
                ], <int>[
                  227,
                  16,
                  40,
                  128,
                  215,
                  24,
                  230,
                  123,
                  144,
                  12,
                  53,
                  68,
                  114,
                  155,
                  34,
                  73
                ])] ==
                null
            ? null
            : tpD0Q76zkUK.fromJson(pOjEJJiSwXd[_obfStr(<int>[
                244,
                205,
                183,
                171,
                95,
                42,
                139,
                73,
                169,
                11,
                95,
                214
              ], <int>[
                93,
                134,
                24,
                18,
                43,
                233,
                217
              ], <int>[
                226,
                78,
                153,
                53,
                112,
                70,
                196,
                156,
                176,
                82,
                160,
                69,
                79,
                136,
                36,
                128
              ])] as Map<String, dynamic>),
        meta: pOjEJJiSwXd[_obfStr(<int>[
                  142,
                  143,
                  113,
                  43,
                  254,
                  146,
                  103,
                  153,
                  79,
                  231,
                  218,
                  210
                ], <int>[
                  245,
                  220,
                  145,
                  211
                ], <int>[
                  221,
                  136,
                  225,
                  42,
                  90,
                  18,
                  59,
                  94,
                  167,
                  177,
                  146,
                  226,
                  28,
                  93,
                  64,
                  137
                ])] ==
                null
            ? null
            : tnoZN2mrFdu.fromJson(pOjEJJiSwXd[_obfStr(<int>[
                51,
                165,
                175,
                44,
                231,
                254,
                230,
                80,
                240,
                201,
                187,
                249
              ], <int>[
                190,
                220,
                96,
                170
              ], <int>[
                52,
                220,
                223,
                28,
                39,
                93,
                157,
                99,
                2,
                35,
                56,
                117,
                224,
                164,
                149,
                21
              ])] as Map<String, dynamic>),
        showRewardInfo: pOjEJJiSwXd[_obfStr(<int>[
          158,
          88,
          196,
          102,
          246,
          193,
          6,
          192,
          30,
          147,
          26,
          67
        ], <int>[
          95,
          70,
          115,
          236,
          113,
          64,
          56,
          42,
          61,
          221,
          137,
          172,
          156,
          88,
          19,
          50
        ], <int>[
          44,
          242,
          116,
          45,
          206,
          156,
          45,
          198,
          191,
          236,
          145,
          49,
          251,
          36,
          235,
          43
        ])] as bool?,
        diamondPrice: pOjEJJiSwXd[_obfStr(<int>[
          235,
          30,
          135,
          192,
          146,
          254,
          94,
          24,
          2,
          238,
          80,
          197
        ], <int>[
          71,
          122,
          175,
          38,
          208,
          107,
          115,
          222,
          17,
          55,
          108,
          237,
          43
        ], <int>[
          6,
          55,
          41,
          31,
          29,
          138,
          54,
          71,
          143,
          151,
          45,
          91,
          57,
          246,
          237,
          110
        ])] as num?,
        liveId: pOjEJJiSwXd[_obfStr(<int>[
          63,
          208,
          91,
          8,
          39,
          13,
          159,
          95,
          71,
          213,
          194,
          131
        ], <int>[
          127,
          76,
          247,
          110,
          186,
          85,
          210
        ], <int>[
          174,
          43,
          48,
          76,
          75,
          237,
          246,
          66,
          25,
          48,
          43,
          67,
          142,
          136,
          127,
          105
        ])]
            ?.toString(),
        createTime: pOjEJJiSwXd[_obfStr(<int>[
          99,
          7,
          40,
          191,
          77,
          14,
          170,
          230,
          212,
          76,
          55,
          184
        ], <int>[
          207,
          179,
          139,
          100,
          204,
          174,
          198,
          65,
          151,
          80,
          58
        ], <int>[
          142,
          68,
          153,
          100,
          50,
          175,
          248,
          187,
          179,
          18,
          83,
          244,
          211,
          229,
          194,
          89
        ])] as int?,
        createTimeMs: pOjEJJiSwXd[_obfStr(<int>[
          47,
          164,
          57,
          140,
          194,
          28,
          249,
          111,
          250,
          177,
          96,
          66
        ], <int>[
          198,
          222,
          15,
          115,
          117,
          174,
          179,
          209,
          106,
          229,
          74,
          242,
          135,
          229
        ], <int>[
          222,
          64,
          77,
          110,
          41,
          25,
          24,
          104,
          139,
          1,
          101,
          23,
          89,
          104,
          149,
          162
        ])] as int?,
        msgId: pOjEJJiSwXd[_obfStr(<int>[
          176,
          164,
          55,
          126,
          69,
          32,
          246,
          114,
          39,
          136,
          218,
          78
        ], <int>[
          97,
          147,
          9,
          7,
          22,
          208
        ], <int>[
          204,
          68,
          150,
          168,
          64,
          243,
          219,
          117,
          46,
          188,
          239,
          62,
          236,
          187,
          222,
          244
        ])] as int?,
        msgType: emwHeocMLsbk.fromJson(pOjEJJiSwXd[_obfStr(<int>[
          193,
          92,
          219,
          9,
          11,
          248,
          226,
          101,
          182,
          148,
          65,
          239
        ], <int>[
          153,
          193,
          137,
          6,
          51,
          199,
          22,
          233
        ], <int>[
          173,
          133,
          242,
          5,
          6,
          181,
          183,
          6,
          181,
          64,
          116,
          243,
          193,
          116,
          42,
          252
        ])]),
        peerUid: pOjEJJiSwXd[_obfStr(<int>[
          154,
          26,
          31,
          171,
          207,
          212,
          92,
          114,
          248,
          161,
          229,
          39
        ], <int>[
          12,
          148,
          213,
          137,
          137,
          33,
          146,
          91
        ], <int>[
          184,
          54,
          123,
          235,
          162,
          192,
          0,
          164,
          190,
          107,
          132,
          91,
          180,
          114,
          173,
          58
        ])] as int?,
        receiverUid: pOjEJJiSwXd[_obfStr(<int>[
          58,
          63,
          38,
          163,
          132,
          26,
          66,
          93,
          162,
          181,
          28,
          9
        ], <int>[
          172,
          116,
          91,
          182,
          113,
          210,
          101,
          84,
          120,
          228,
          47,
          144
        ], <int>[
          61,
          187,
          229,
          139,
          123,
          71,
          50,
          85,
          13,
          221,
          13,
          24,
          7,
          242,
          156,
          127
        ])] as int?,
        updateTime: pOjEJJiSwXd[_obfStr(<int>[
          221,
          49,
          190,
          189,
          180,
          12,
          192,
          248,
          80,
          240,
          105,
          198
        ], <int>[
          173,
          217,
          34,
          59,
          85,
          194,
          157,
          144,
          175,
          205,
          36
        ], <int>[
          122,
          179,
          109,
          27,
          5,
          21,
          240,
          147,
          171,
          50,
          254,
          240,
          59,
          97,
          91,
          39
        ])] as int?,
        updateTimeMs: pOjEJJiSwXd[_obfStr(<int>[
          236,
          173,
          212,
          254,
          120,
          179,
          205,
          13,
          212,
          5,
          92,
          92
        ], <int>[
          162,
          251,
          75,
          85,
          251,
          39,
          23,
          150,
          95,
          6,
          160,
          218,
          32,
          157
        ], <int>[
          197,
          84,
          244,
          89,
          214,
          95,
          214,
          168,
          181,
          72,
          73,
          197,
          65,
          97,
          179,
          95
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

class tpD0Q76zkUK {
  final typQb2mKSaA? textContent;
  final tOWSpTO4bp8? imageContent;
  final tSNgb33RBiab? giftContent;
  final topStdbOOIDp? audioContent;
  final tgnOrabZ27Gq? tipsContent;
  final twLs1rbXpItF? cardContent;

  const tpD0Q76zkUK({
    this.textContent,
    this.imageContent,
    this.giftContent,
    this.audioContent,
    this.tipsContent,
    this.cardContent,
  });

  factory tpD0Q76zkUK.fromJson(Map<String, dynamic> pRzG2HbxVqSs) =>
      tpD0Q76zkUK(
        textContent: pRzG2HbxVqSs[_obfStr(<int>[
                  46,
                  114,
                  134,
                  120,
                  153,
                  233,
                  100,
                  119,
                  1,
                  176,
                  247,
                  27
                ], <int>[
                  134,
                  190,
                  184,
                  136,
                  163,
                  89,
                  179,
                  190,
                  108,
                  247,
                  28,
                  184
                ], <int>[
                  97,
                  48,
                  69,
                  158,
                  54,
                  38,
                  117,
                  116,
                  35,
                  118,
                  8,
                  142,
                  99,
                  72,
                  102,
                  215
                ])] ==
                null
            ? null
            : typQb2mKSaA.fromJson(pRzG2HbxVqSs[_obfStr(<int>[
                152,
                21,
                136,
                220,
                217,
                117,
                241,
                177,
                104,
                44,
                165,
                122
              ], <int>[
                117,
                247,
                105,
                3,
                117,
                54,
                85,
                210,
                29,
                204,
                235,
                27
              ], <int>[
                39,
                247,
                234,
                133,
                8,
                139,
                98,
                78,
                229,
                104,
                162,
                112,
                100,
                229,
                68,
                244
              ])] as Map<String, dynamic>),
        imageContent: pRzG2HbxVqSs[_obfStr(<int>[
                  249,
                  66,
                  62,
                  134,
                  234,
                  207,
                  115,
                  242,
                  145,
                  238,
                  55,
                  74
                ], <int>[
                  168,
                  239,
                  5,
                  29,
                  173,
                  29,
                  71,
                  83,
                  201,
                  154,
                  173,
                  1,
                  55
                ], <int>[
                  204,
                  21,
                  234,
                  15,
                  73,
                  186,
                  32,
                  34,
                  201,
                  104,
                  97,
                  164,
                  249,
                  206,
                  141,
                  127
                ])] ==
                null
            ? null
            : tOWSpTO4bp8.fromJson(pRzG2HbxVqSs[_obfStr(<int>[
                15,
                32,
                247,
                64,
                99,
                192,
                246,
                43,
                3,
                77,
                176,
                4
              ], <int>[
                153,
                121,
                17,
                43,
                163,
                28,
                252,
                40,
                76,
                151,
                231,
                52,
                114
              ], <int>[
                148,
                192,
                184,
                241,
                173,
                126,
                131,
                245,
                163,
                110,
                197,
                25,
                135,
                245,
                161,
                232
              ])] as Map<String, dynamic>),
        giftContent: pRzG2HbxVqSs[_obfStr(<int>[
                  151,
                  78,
                  175,
                  83,
                  95,
                  52,
                  105,
                  150,
                  174,
                  99,
                  129,
                  209
                ], <int>[
                  83,
                  190,
                  147,
                  153,
                  91,
                  212,
                  132,
                  237,
                  104,
                  64,
                  47,
                  27
                ], <int>[
                  25,
                  53,
                  67,
                  244,
                  153,
                  104,
                  250,
                  252,
                  243,
                  173,
                  41,
                  210,
                  121,
                  221,
                  244,
                  189
                ])] ==
                null
            ? null
            : tSNgb33RBiab.fromJson(pRzG2HbxVqSs[_obfStr(<int>[
                61,
                85,
                114,
                126,
                243,
                196,
                245,
                77,
                0,
                207,
                218,
                60
              ], <int>[
                46,
                235,
                116,
                196,
                111,
                84,
                15,
                58,
                154,
                150,
                136,
                146
              ], <int>[
                193,
                15,
                113,
                122,
                215,
                152,
                65,
                55,
                82,
                206,
                61,
                198,
                146,
                159,
                197,
                42
              ])] as Map<String, dynamic>),
        audioContent: pRzG2HbxVqSs[_obfStr(<int>[
                  220,
                  47,
                  66,
                  39,
                  91,
                  0,
                  105,
                  11,
                  126,
                  120,
                  204,
                  178
                ], <int>[
                  111,
                  22,
                  5,
                  195,
                  172,
                  62,
                  205,
                  99,
                  184,
                  102,
                  229,
                  1,
                  67
                ], <int>[
                  85,
                  94,
                  245,
                  39,
                  170,
                  120,
                  180,
                  227,
                  87,
                  48,
                  142,
                  214,
                  68,
                  239,
                  240,
                  37
                ])] ==
                null
            ? null
            : topStdbOOIDp.fromJson(pRzG2HbxVqSs[_obfStr(<int>[
                128,
                215,
                108,
                5,
                89,
                218,
                71,
                85,
                38,
                122,
                75,
                226
              ], <int>[
                94,
                89,
                47,
                105,
                246,
                255,
                165,
                100,
                219,
                215,
                172,
                111,
                64
              ], <int>[
                114,
                192,
                221,
                92,
                57,
                91,
                171,
                164,
                95,
                144,
                52,
                9,
                223,
                148,
                83,
                74
              ])] as Map<String, dynamic>),
        tipsContent: pRzG2HbxVqSs[_obfStr(<int>[
                  125,
                  7,
                  202,
                  140,
                  95,
                  151,
                  54,
                  2,
                  239,
                  97,
                  38,
                  226
                ], <int>[
                  22,
                  237,
                  126,
                  192,
                  194,
                  180,
                  41,
                  255,
                  31,
                  84,
                  149,
                  216
                ], <int>[
                  208,
                  4,
                  135,
                  152,
                  28,
                  21,
                  69,
                  76,
                  248,
                  218,
                  125,
                  132,
                  183,
                  208,
                  108,
                  184
                ])] ==
                null
            ? null
            : tgnOrabZ27Gq.fromJson(pRzG2HbxVqSs[_obfStr(<int>[
                99,
                208,
                39,
                5,
                162,
                129,
                230,
                26,
                50,
                202,
                47,
                106
              ], <int>[
                6,
                248,
                24,
                200,
                182,
                231,
                98,
                44,
                38,
                250,
                87,
                39
              ], <int>[
                201,
                124,
                187,
                247,
                205,
                139,
                249,
                42,
                41,
                71,
                198,
                153,
                53,
                136,
                140,
                90
              ])] as Map<String, dynamic>),
        cardContent: pRzG2HbxVqSs[_obfStr(<int>[
                  50,
                  92,
                  43,
                  133,
                  44,
                  120,
                  12,
                  239,
                  81,
                  119,
                  197,
                  29
                ], <int>[
                  74,
                  19,
                  38,
                  204,
                  21,
                  125,
                  235,
                  177,
                  54,
                  116,
                  217,
                  169
                ], <int>[
                  245,
                  205,
                  199,
                  154,
                  117,
                  142,
                  4,
                  148,
                  156,
                  149,
                  231,
                  96,
                  235,
                  85,
                  135,
                  149
                ])] ==
                null
            ? null
            : twLs1rbXpItF.fromJson(pRzG2HbxVqSs[_obfStr(<int>[
                169,
                215,
                250,
                192,
                158,
                26,
                173,
                236,
                224,
                104,
                234,
                131
              ], <int>[
                126,
                179,
                144,
                119,
                52,
                217,
                77,
                109,
                215,
                212,
                51,
                5
              ], <int>[
                202,
                100,
                167,
                200,
                96,
                202,
                237,
                155,
                156,
                247,
                163,
                87,
                243,
                97,
                125,
                57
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

class twLs1rbXpItF {
  final bool? fromOpt;
  final int? imageHeight;
  final int? imageWidth;
  final String? imageUrl;
  final String? title;
  final String? link;
  final String? text;

  const twLs1rbXpItF({
    this.fromOpt,
    this.imageHeight,
    this.imageWidth,
    this.imageUrl,
    this.title,
    this.link,
    this.text,
  });

  factory twLs1rbXpItF.fromJson(Map<String, dynamic> pOPtJmb9FVYcb) =>
      twLs1rbXpItF(
        fromOpt: pOPtJmb9FVYcb[_obfStr(<int>[
          87,
          64,
          69,
          164,
          52,
          205,
          174,
          110,
          136,
          191,
          237,
          176
        ], <int>[
          197,
          92,
          252,
          234,
          148,
          20,
          175,
          165
        ], <int>[
          230,
          228,
          213,
          182,
          151,
          4,
          132,
          254,
          54,
          8,
          154,
          41,
          4,
          67,
          31,
          162
        ])] as bool?,
        imageHeight: pOPtJmb9FVYcb[_obfStr(<int>[
          138,
          221,
          203,
          204,
          239,
          157,
          102,
          226,
          118,
          67,
          55,
          222
        ], <int>[
          230,
          244,
          251,
          75,
          6,
          6,
          33,
          11,
          180,
          194,
          55,
          164
        ], <int>[
          176,
          138,
          169,
          235,
          133,
          52,
          111,
          70,
          59,
          166,
          2,
          206,
          225,
          105,
          222,
          202
        ])] as int?,
        imageWidth: pOPtJmb9FVYcb[_obfStr(<int>[
          63,
          60,
          169,
          36,
          138,
          85,
          123,
          120,
          42,
          35,
          37,
          226
        ], <int>[
          233,
          2,
          177,
          140,
          162,
          205,
          143,
          3,
          25,
          183,
          119
        ], <int>[
          112,
          9,
          176,
          102,
          180,
          232,
          56,
          78,
          205,
          131,
          207,
          121,
          255,
          204,
          2,
          91
        ])] as int?,
        imageUrl: pOPtJmb9FVYcb[_obfStr(<int>[
          54,
          245,
          147,
          140,
          72,
          209,
          1,
          199,
          158,
          69,
          74,
          15
        ], <int>[
          6,
          183,
          176,
          52,
          157,
          128,
          176,
          224,
          41
        ], <int>[
          114,
          28,
          157,
          125,
          53,
          200,
          191,
          249,
          204,
          162,
          31,
          246,
          139,
          212,
          225,
          13
        ])]
            ?.toString(),
        title: pOPtJmb9FVYcb[_obfStr(<int>[
          152,
          5,
          3,
          170,
          63,
          55,
          102,
          26,
          0,
          181,
          112,
          169
        ], <int>[
          103,
          143,
          0,
          213,
          84
        ], <int>[
          172,
          240,
          91,
          68,
          200,
          64,
          86,
          102,
          182,
          158,
          140,
          161,
          183,
          29,
          25,
          94
        ])]
            ?.toString(),
        link: pOPtJmb9FVYcb[_obfStr(<int>[
          119,
          157,
          185,
          40,
          111,
          139,
          52,
          52,
          61,
          248,
          4,
          97
        ], <int>[
          50,
          245,
          117,
          120
        ], <int>[
          188,
          85,
          37,
          47,
          249,
          27,
          24,
          85,
          177,
          141,
          59,
          24,
          73,
          39,
          174,
          15
        ])]
            ?.toString(),
        text: pOPtJmb9FVYcb[_obfStr(<int>[
          75,
          19,
          3,
          87,
          139,
          149,
          87,
          193,
          152,
          219,
          134,
          21
        ], <int>[
          155,
          239,
          22,
          160
        ], <int>[
          143,
          104,
          236,
          148,
          80,
          227,
          154,
          195,
          211,
          157,
          41,
          188,
          0,
          51,
          94,
          240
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

class typQb2mKSaA {
  final String? content;
  final String? highlightContent;
  final List<t7mYQyq830K>? highlights;
  final List<String>? leading;

  const typQb2mKSaA(
      {this.content, this.highlightContent, this.highlights, this.leading});

  factory typQb2mKSaA.fromJson(Map<String, dynamic> pSZjvPb4BdfS) =>
      typQb2mKSaA(
        content: pSZjvPb4BdfS[_obfStr(<int>[
          55,
          138,
          214,
          129,
          9,
          199,
          33,
          196,
          100,
          97,
          72,
          153
        ], <int>[
          229,
          227,
          185,
          249,
          182,
          247,
          223
        ], <int>[
          105,
          205,
          216,
          121,
          138,
          73,
          170,
          77,
          175,
          209,
          39,
          165,
          193,
          207,
          21,
          38
        ])]
            ?.toString(),
        highlightContent: pSZjvPb4BdfS[_obfStr(<int>[
          150,
          111,
          157,
          232,
          202,
          152,
          64,
          57,
          217,
          152,
          43,
          252
        ], <int>[
          197,
          82,
          150,
          121,
          91,
          231,
          134,
          240,
          208,
          46,
          227,
          129,
          18,
          39,
          86,
          62,
          19
        ], <int>[
          124,
          93,
          198,
          5,
          105,
          120,
          5,
          127,
          58,
          99,
          133,
          132,
          23,
          197,
          132,
          228
        ])]
            ?.toString(),
        highlights: (pSZjvPb4BdfS[_obfStr(<int>[
          107,
          111,
          50,
          180,
          35,
          198,
          94,
          136,
          61,
          76,
          32,
          185
        ], <int>[
          200,
          49,
          102,
          61,
          90,
          67,
          25,
          153,
          232,
          130
        ], <int>[
          107,
          201,
          30,
          9,
          203,
          46,
          75,
          192,
          78,
          98,
          83,
          66,
          166,
          9,
          196,
          113
        ])] as List?)
            ?.map((pVhyc0CmuIB) =>
                t7mYQyq830K.fromJson(pVhyc0CmuIB as Map<String, dynamic>))
            .toList(),
        leading: (pSZjvPb4BdfS[_obfStr(<int>[
          4,
          61,
          148,
          199,
          81,
          98,
          140,
          228,
          0,
          0,
          210,
          37
        ], <int>[
          108,
          7,
          172,
          152,
          29,
          39,
          226
        ], <int>[
          2,
          36,
          76,
          36,
          243,
          98,
          211,
          72,
          0,
          185,
          210,
          17,
          2,
          116,
          208,
          67
        ])] as List?)
            ?.map((p6NCrobYbdjO) => p6NCrobYbdjO.toString())
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'content': content,
        'highlight_content': highlightContent,
        'highlights':
            highlights?.map((pX8LPuWWzUx) => pX8LPuWWzUx.toJson()).toList(),
        'leading': leading,
      };
}

class tOWSpTO4bp8 {
  final String? url;
  final int? width;
  final int? height;

  const tOWSpTO4bp8({this.url, this.width, this.height});

  factory tOWSpTO4bp8.fromJson(Map<String, dynamic> plVW1ecvZkMb) =>
      tOWSpTO4bp8(
        url: plVW1ecvZkMb[_obfStr(<int>[
          47,
          150,
          21,
          142,
          62,
          101,
          137,
          38,
          45,
          203,
          179,
          253
        ], <int>[
          232,
          148,
          195
        ], <int>[
          150,
          26,
          225,
          141,
          73,
          60,
          188,
          77,
          118,
          73,
          169,
          36,
          61,
          171,
          241,
          248
        ])]
            ?.toString(),
        width: plVW1ecvZkMb[_obfStr(<int>[
          182,
          227,
          253,
          213,
          239,
          89,
          62,
          209,
          102,
          100,
          225,
          14
        ], <int>[
          199,
          52,
          88,
          184,
          204
        ], <int>[
          249,
          2,
          24,
          143,
          177,
          109,
          167,
          39,
          199,
          96,
          167,
          1,
          214,
          179,
          236,
          51
        ])] as int?,
        height: plVW1ecvZkMb[_obfStr(<int>[
          138,
          93,
          86,
          170,
          58,
          7,
          175,
          172,
          249,
          33,
          81,
          50
        ], <int>[
          73,
          237,
          123,
          141,
          217,
          16
        ], <int>[
          49,
          2,
          220,
          94,
          191,
          24,
          57,
          51,
          1,
          63,
          252,
          236,
          120,
          237,
          245,
          194
        ])] as int?,
      );

  Map<String, dynamic> toJson() =>
      {'url': url, 'width': width, 'height': height};
}

class topStdbOOIDp {
  final String? url;
  final int? duration;

  const topStdbOOIDp({this.url, this.duration});

  factory topStdbOOIDp.fromJson(Map<String, dynamic> pJonIXs8zfkb) =>
      topStdbOOIDp(
          url: pJonIXs8zfkb[_obfStr(<int>[
            110,
            104,
            13,
            161,
            238,
            89,
            6,
            81,
            125,
            195,
            62,
            103
          ], <int>[
            55,
            175,
            106
          ], <int>[
            80,
            13,
            191,
            227,
            221,
            58,
            11,
            87,
            187,
            123,
            123,
            68,
            94,
            101,
            231,
            247
          ])]
              ?.toString(),
          duration: pJonIXs8zfkb[_obfStr(<int>[
            61,
            48,
            175,
            158,
            124,
            227,
            68,
            121,
            183,
            145,
            42,
            190
          ], <int>[
            58,
            54,
            185,
            55,
            32,
            207,
            186,
            116
          ], <int>[
            184,
            112,
            154,
            96,
            115,
            172,
            30,
            183,
            105,
            49,
            156,
            222,
            37,
            168,
            65,
            30
          ])] as int?);

  Map<String, dynamic> toJson() => {'url': url, 'duration': duration};
}

class tSNgb33RBiab {
  final int? sender;
  final int? receiver;
  final tjNblob83n0k? giftNameI18N;
  final String? giftPic;
  final int? giftId;
  final int? num;
  final int? resId;
  final int? giftPrice;
  final int? giftGold;
  final int? giftPoint;
  final String? content;
  final dynamic highlights;

  const tSNgb33RBiab({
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

  factory tSNgb33RBiab.fromJson(Map<String, dynamic> pEPpkwbzPUXgb) =>
      tSNgb33RBiab(
        sender: pEPpkwbzPUXgb[_obfStr(<int>[
          118,
          213,
          185,
          126,
          38,
          129,
          32,
          245,
          36,
          149,
          142,
          190
        ], <int>[
          167,
          9,
          252,
          143,
          98,
          14
        ], <int>[
          126,
          165,
          31,
          98,
          149,
          56,
          221,
          128,
          239,
          50,
          45,
          195,
          168,
          218,
          183,
          139
        ])] as int?,
        receiver: pEPpkwbzPUXgb[_obfStr(<int>[
          145,
          35,
          49,
          211,
          108,
          193,
          94,
          142,
          228,
          98,
          210,
          204
        ], <int>[
          64,
          177,
          146,
          91,
          236,
          244,
          148,
          223
        ], <int>[
          230,
          33,
          13,
          42,
          251,
          142,
          114,
          139,
          145,
          18,
          49,
          189,
          220,
          162,
          85,
          231
        ])] as int?,
        giftNameI18N: pEPpkwbzPUXgb[_obfStr(<int>[
                  88,
                  137,
                  251,
                  205,
                  252,
                  36,
                  171,
                  45,
                  132,
                  123,
                  186,
                  163
                ], <int>[
                  248,
                  35,
                  47,
                  251,
                  168,
                  201,
                  202,
                  195,
                  142,
                  22,
                  60,
                  146,
                  220,
                  54,
                  253
                ], <int>[
                  49,
                  81,
                  53,
                  109,
                  182,
                  124,
                  74,
                  111,
                  49,
                  115,
                  72,
                  11,
                  184,
                  10,
                  134,
                  148
                ])] ==
                null
            ? null
            : tjNblob83n0k.fromJson(pEPpkwbzPUXgb[_obfStr(<int>[
                35,
                38,
                177,
                119,
                144,
                203,
                226,
                127,
                38,
                151,
                240,
                247
              ], <int>[
                115,
                49,
                216,
                73,
                250,
                11,
                255,
                213,
                37,
                169,
                35,
                207,
                120,
                185,
                244
              ], <int>[
                186,
                115,
                253,
                247,
                189,
                69,
                130,
                178,
                175,
                254,
                230,
                231,
                240,
                180,
                22,
                180
              ])] as Map<String, dynamic>),
        giftPic: pEPpkwbzPUXgb[_obfStr(<int>[
          206,
          38,
          171,
          209,
          230,
          177,
          138,
          139,
          171,
          251,
          131,
          215
        ], <int>[
          52,
          210,
          104,
          229,
          94,
          111,
          50,
          142
        ], <int>[
          223,
          44,
          239,
          158,
          39,
          172,
          248,
          117,
          128,
          228,
          169,
          49,
          140,
          216,
          190,
          211
        ])]
            ?.toString(),
        giftId: pEPpkwbzPUXgb[_obfStr(<int>[
          131,
          141,
          72,
          178,
          206,
          143,
          182,
          44,
          200,
          51,
          75,
          10
        ], <int>[
          192,
          48,
          144,
          40,
          25,
          246,
          214
        ], <int>[
          242,
          212,
          94,
          75,
          31,
          30,
          245,
          131,
          222,
          146,
          131,
          186,
          14,
          112,
          8,
          167
        ])] as int?,
        num: pEPpkwbzPUXgb[_obfStr(<int>[
          160,
          209,
          87,
          219,
          107,
          119,
          127,
          133,
          183,
          21,
          132,
          17
        ], <int>[
          187,
          191,
          244
        ], <int>[
          249,
          233,
          55,
          103,
          19,
          172,
          147,
          126,
          2,
          5,
          178,
          103,
          105,
          17,
          123,
          146
        ])] as int?,
        resId: pEPpkwbzPUXgb[_obfStr(<int>[
          15,
          186,
          193,
          25,
          149,
          123,
          211,
          183,
          14,
          2,
          194,
          151
        ], <int>[
          195,
          59,
          94,
          246,
          1,
          10
        ], <int>[
          105,
          19,
          161,
          88,
          246,
          226,
          55,
          97,
          103,
          44,
          178,
          177,
          115,
          66,
          12,
          140
        ])] as int?,
        giftPrice: pEPpkwbzPUXgb[_obfStr(<int>[
          235,
          26,
          96,
          216,
          93,
          61,
          28,
          173,
          135,
          241,
          108,
          203
        ], <int>[
          211,
          251,
          144,
          173,
          2,
          240,
          53,
          67,
          121,
          190
        ], <int>[
          247,
          170,
          30,
          89,
          80,
          4,
          146,
          9,
          101,
          81,
          110,
          196,
          12,
          101,
          186,
          238
        ])] as int?,
        giftGold: pEPpkwbzPUXgb[_obfStr(<int>[
          23,
          123,
          199,
          203,
          100,
          137,
          131,
          186,
          143,
          207,
          1,
          246
        ], <int>[
          51,
          61,
          6,
          9,
          116,
          252,
          5,
          16,
          113
        ], <int>[
          179,
          134,
          88,
          250,
          145,
          177,
          122,
          184,
          174,
          191,
          244,
          21,
          223,
          250,
          179,
          201
        ])] as int?,
        giftPoint: pEPpkwbzPUXgb[_obfStr(<int>[
          36,
          183,
          86,
          28,
          121,
          231,
          160,
          30,
          233,
          167,
          161,
          35
        ], <int>[
          116,
          37,
          114,
          133,
          243,
          93,
          58,
          42,
          102,
          81
        ], <int>[
          174,
          36,
          79,
          130,
          188,
          193,
          65,
          125,
          39,
          224,
          40,
          139,
          95,
          56,
          57,
          209
        ])] as int?,
        content: pEPpkwbzPUXgb[_obfStr(<int>[
          141,
          66,
          124,
          106,
          239,
          217,
          103,
          122,
          115,
          53,
          220,
          11
        ], <int>[
          60,
          203,
          149,
          34,
          112,
          130,
          65
        ], <int>[
          106,
          167,
          153,
          112,
          191,
          105,
          184,
          188,
          13,
          183,
          60,
          134,
          103,
          72,
          24,
          120
        ])]
            ?.toString(),
        highlights: pEPpkwbzPUXgb[_obfStr(<int>[
          237,
          80,
          204,
          176,
          252,
          184,
          79,
          139,
          241,
          196,
          176,
          136
        ], <int>[
          179,
          38,
          155,
          26,
          225,
          212,
          92,
          36,
          157,
          142
        ], <int>[
          154,
          48,
          43,
          77,
          150,
          96,
          253,
          207,
          11,
          157,
          89,
          181,
          211,
          57,
          217,
          114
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

class tgnOrabZ27Gq {
  final String? tips;
  final List<t7mYQyq830K>? highlights;
  const tgnOrabZ27Gq({this.tips, this.highlights});

  factory tgnOrabZ27Gq.fromJson(Map<String, dynamic> pwuFiq2NyA6) =>
      tgnOrabZ27Gq(
        tips: pwuFiq2NyA6[_obfStr(<int>[
          0,
          216,
          211,
          137,
          233,
          217,
          231,
          163,
          94,
          208,
          63,
          164
        ], <int>[
          161,
          51,
          9,
          70
        ], <int>[
          59,
          34,
          235,
          55,
          218,
          102,
          157,
          70,
          114,
          200,
          86,
          21,
          112,
          220,
          56,
          92
        ])]
            ?.toString(),
        highlights: (pwuFiq2NyA6[_obfStr(<int>[
          111,
          165,
          73,
          178,
          198,
          143,
          92,
          163,
          156,
          108,
          94,
          22
        ], <int>[
          168,
          119,
          22,
          201,
          137,
          187,
          69,
          143,
          84,
          39
        ], <int>[
          201,
          14,
          87,
          83,
          164,
          69,
          90,
          189,
          141,
          252,
          106,
          17,
          83,
          75,
          228,
          146
        ])] as List?)
            ?.map((pFWNDsXV7uT) =>
                t7mYQyq830K.fromJson(pFWNDsXV7uT as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'tips': tips,
        'highlights':
            highlights?.map((pkRnqKb6eXoI) => pkRnqKb6eXoI.toJson()).toList(),
      };
}

class tGISZ7di75ib {
  final String? links;
  final String? textColor;
  const tGISZ7di75ib({this.links, this.textColor});

  factory tGISZ7di75ib.fromJson(Map<String, dynamic> p6slppcW0zvi) =>
      tGISZ7di75ib(
          links: p6slppcW0zvi[_obfStr(<int>[
            200,
            191,
            126,
            186,
            128,
            235,
            77,
            143,
            65,
            151,
            137,
            13
          ], <int>[
            73,
            10,
            177,
            249,
            12
          ], <int>[
            7,
            73,
            194,
            240,
            84,
            89,
            5,
            92,
            143,
            235,
            231,
            68,
            254,
            9,
            241,
            49
          ])]
              ?.toString(),
          textColor: p6slppcW0zvi[_obfStr(<int>[
            251,
            141,
            215,
            56,
            125,
            19,
            71,
            233,
            113,
            158,
            64,
            240
          ], <int>[
            103,
            141,
            122,
            96,
            143,
            235,
            209,
            192,
            236
          ], <int>[
            194,
            149,
            22,
            155,
            0,
            102,
            93,
            34,
            30,
            117,
            32,
            220,
            208,
            253,
            232,
            47
          ])]
              ?.toString());

  Map<String, dynamic> toJson() => {'links': links, 'textColor': textColor};
}

class tqO5C1bMgw1m {
  final String? name; // 'router' | 'color'
  final tGISZ7di75ib? param;
  const tqO5C1bMgw1m({this.name, this.param});

  factory tqO5C1bMgw1m.fromJson(Map<String, dynamic> pJcSoP4M7Se) => tqO5C1bMgw1m(
      name: pJcSoP4M7Se[_obfStr(<int>[
        79,
        84,
        143,
        224,
        53,
        235,
        119,
        39,
        187,
        57,
        79,
        240
      ], <int>[
        68,
        50,
        35,
        246
      ], <int>[
        220,
        71,
        106,
        217,
        75,
        250,
        183,
        139,
        170,
        186,
        63,
        146,
        66,
        228,
        58,
        212
      ])]
          ?.toString(),
      param: pJcSoP4M7Se[_obfStr(<int>[226, 214, 19, 97, 71, 226, 38, 64, 66, 134, 48, 62], <int>[57, 201, 72, 244, 51], <int>[121, 217, 255, 77, 101, 42, 32, 237, 187, 125, 9, 58, 70, 118, 111, 105])] == null
          ? null
          : tGISZ7di75ib.fromJson(pJcSoP4M7Se[_obfStr(<int>[
              29,
              235,
              113,
              99,
              237,
              155,
              194,
              166,
              155,
              43,
              47,
              142
            ], <int>[
              88,
              178,
              23,
              180,
              145
            ], <int>[
              91,
              44,
              75,
              233,
              193,
              99,
              66,
              241,
              64,
              240,
              214,
              150,
              124,
              115,
              175,
              241
            ])] as Map<String, dynamic>));

  Map<String, dynamic> toJson() => {'name': name, 'param': param?.toJson()};
}

class t7mYQyq830K {
  final List<tqO5C1bMgw1m>? actions;
  final List<tqO5C1bMgw1m>? baseActions;
  // 支持二维数组或长度为2的一维数组
  final List<List<int>>? ranges;

  const t7mYQyq830K({this.actions, this.baseActions, this.ranges});

  factory t7mYQyq830K.fromJson(Map<String, dynamic> pndqhtyTlO9) {
    List<List<int>>? parseRanges(dynamic p6fdP1SnKsZ) {
      if (p6fdP1SnKsZ is List) {
        if (p6fdP1SnKsZ.isEmpty) return <List<int>>[];
        if (p6fdP1SnKsZ.isNotEmpty && p6fdP1SnKsZ.first is List) {
          return p6fdP1SnKsZ
              .map((pfhG9ZbpTCkW) => (pfhG9ZbpTCkW as List)
                  .map((pEX03ebQb0cd) => pEX03ebQb0cd as int)
                  .toList())
              .toList();
        } else {
          final l1XjzjcqHRoi =
              p6fdP1SnKsZ.map((puKXgSbyAzV) => puKXgSbyAzV as int).toList();
          return [l1XjzjcqHRoi];
        }
      }
      return null;
    }

    return t7mYQyq830K(
      actions: (pndqhtyTlO9[_obfStr(<int>[
        5,
        117,
        96,
        104,
        212,
        140,
        45,
        214,
        21,
        98,
        175,
        118
      ], <int>[
        137,
        18,
        55,
        174,
        62,
        61,
        80
      ], <int>[
        155,
        80,
        213,
        100,
        182,
        39,
        185,
        150,
        187,
        97,
        90,
        76,
        63,
        32,
        224,
        214
      ])] as List?)
          ?.map((pfTvDDbEUH8l) =>
              tqO5C1bMgw1m.fromJson(pfTvDDbEUH8l as Map<String, dynamic>))
          .toList(),
      baseActions: (pndqhtyTlO9[_obfStr(<int>[
        55,
        139,
        146,
        58,
        222,
        55,
        39,
        43,
        165,
        35,
        206,
        245
      ], <int>[
        1,
        57,
        251,
        59,
        234,
        183,
        166,
        139,
        208,
        9,
        5
      ], <int>[
        102,
        93,
        46,
        112,
        125,
        9,
        102,
        126,
        11,
        14,
        162,
        45,
        189,
        247,
        93,
        190
      ])] as List?)
          ?.map((piGM7RbDxP6ab) =>
              tqO5C1bMgw1m.fromJson(piGM7RbDxP6ab as Map<String, dynamic>))
          .toList(),
      ranges: parseRanges(pndqhtyTlO9[_obfStr(<int>[
        49,
        9,
        239,
        108,
        99,
        4,
        163,
        201,
        130,
        3,
        92,
        167
      ], <int>[
        78,
        26,
        188,
        133,
        191,
        104
      ], <int>[
        234,
        119,
        168,
        10,
        23,
        171,
        160,
        128,
        190,
        172,
        18,
        194,
        85,
        2,
        135,
        175
      ])]),
    );
  }

  Map<String, dynamic> toJson() => {
        'actions':
            actions?.map((puOvlrbQ7F1r) => puOvlrbQ7F1r.toJson()).toList(),
        'baseActions':
            baseActions?.map((pasVQoczpezp) => pasVQoczpezp.toJson()).toList(),
        'ranges': ranges,
      };
}

class tnoZN2mrFdu {
  final int? diamondPrice;
  final bool? showRewardInfo;
  final int? rewardReceiverUid;
  final String? liveId;

  const tnoZN2mrFdu(
      {this.diamondPrice,
      this.showRewardInfo,
      this.rewardReceiverUid,
      this.liveId});

  factory tnoZN2mrFdu.fromJson(Map<String, dynamic> p1fDaYbkE6Abb) =>
      tnoZN2mrFdu(
        diamondPrice: p1fDaYbkE6Abb[_obfStr(<int>[
          146,
          183,
          79,
          26,
          79,
          166,
          233,
          187,
          74,
          177,
          227,
          43
        ], <int>[
          188,
          90,
          111,
          20,
          219,
          55,
          242,
          144,
          219,
          90,
          220,
          224,
          219
        ], <int>[
          190,
          57,
          222,
          249,
          108,
          110,
          82,
          4,
          135,
          123,
          210,
          218,
          131,
          211,
          62,
          174
        ])] as int?,
        showRewardInfo: p1fDaYbkE6Abb[_obfStr(<int>[
          98,
          139,
          39,
          147,
          11,
          251,
          199,
          187,
          35,
          22,
          102,
          61
        ], <int>[
          78,
          18,
          238,
          63,
          158,
          59,
          178,
          110,
          68,
          85,
          6,
          139,
          186,
          28,
          86,
          144
        ], <int>[
          246,
          4,
          114,
          20,
          187,
          29,
          232,
          138,
          43,
          187,
          244,
          112,
          180,
          217,
          52,
          153
        ])] as bool?,
        rewardReceiverUid: p1fDaYbkE6Abb[_obfStr(<int>[
          115,
          89,
          42,
          157,
          249,
          98,
          68,
          154,
          38,
          19,
          33,
          1
        ], <int>[
          191,
          180,
          200,
          165,
          82,
          33,
          233,
          117,
          95,
          21,
          166,
          243,
          95,
          60,
          180,
          177,
          239,
          68,
          178
        ], <int>[
          7,
          82,
          145,
          153,
          44,
          140,
          126,
          57,
          153,
          207,
          43,
          31,
          7,
          159,
          1,
          212
        ])] as int?,
        liveId: p1fDaYbkE6Abb[_obfStr(<int>[
          38,
          178,
          147,
          99,
          76,
          13,
          41,
          171,
          195,
          78,
          91,
          196
        ], <int>[
          56,
          110,
          230,
          57,
          156,
          230,
          179
        ], <int>[
          8,
          90,
          81,
          216,
          124,
          177,
          191,
          198,
          228,
          28,
          206,
          152,
          214,
          70,
          150,
          23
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

class tA0uIrcPgRrib {
  final dynamic headframe; // 结构不确定，保持动态
  final String? portrait;
  final int? uid;
  final String? nick;

  const tA0uIrcPgRrib({this.headframe, this.portrait, this.uid, this.nick});

  factory tA0uIrcPgRrib.fromJson(Map<String, dynamic> pVWcNYbxQhh1) =>
      tA0uIrcPgRrib(
        headframe: pVWcNYbxQhh1[_obfStr(<int>[
          43,
          60,
          66,
          25,
          154,
          187,
          10,
          234,
          57,
          4,
          191,
          159
        ], <int>[
          26,
          81,
          8,
          52,
          84,
          58,
          193,
          11,
          19
        ], <int>[
          181,
          128,
          52,
          89,
          75,
          111,
          39,
          107,
          249,
          56,
          201,
          215,
          164,
          138,
          218,
          252
        ])],
        portrait: pVWcNYbxQhh1[_obfStr(<int>[
          213,
          201,
          202,
          235,
          7,
          130,
          37,
          235,
          59,
          230,
          137,
          223
        ], <int>[
          72,
          255,
          222,
          163,
          229,
          112,
          137,
          159
        ], <int>[
          52,
          50,
          192,
          13,
          132,
          170,
          13,
          63,
          139,
          117,
          165,
          158,
          36,
          88,
          9,
          32
        ])]
            ?.toString(),
        uid: pVWcNYbxQhh1[_obfStr(<int>[
          74,
          101,
          43,
          65,
          66,
          200,
          162,
          185,
          224,
          121,
          163,
          152
        ], <int>[
          49,
          109,
          184
        ], <int>[
          197,
          6,
          213,
          9,
          206,
          27,
          158,
          253,
          130,
          182,
          206,
          149,
          232,
          176,
          11,
          119
        ])] as int?,
        nick: pVWcNYbxQhh1[_obfStr(<int>[
          34,
          67,
          254,
          114,
          165,
          15,
          126,
          202,
          119,
          250,
          103,
          78
        ], <int>[
          252,
          105,
          84,
          130
        ], <int>[
          4,
          64,
          192,
          132,
          27,
          105,
          70,
          57,
          186,
          71,
          124,
          11,
          179,
          18,
          178,
          57
        ])]
            ?.toString(),
      );

  Map<String, dynamic> toJson() =>
      {'headframe': headframe, 'portrait': portrait, 'uid': uid, 'nick': nick};
}

class tbj00vx4grR {
  final int? uid;
  final String? nick;
  final String? portrait;
  final dynamic headframe; // 结构不确定，保持动态

  const tbj00vx4grR({this.uid, this.nick, this.portrait, this.headframe});

  factory tbj00vx4grR.fromJson(Map<String, dynamic> pXwtoZ3EAvY) => tbj00vx4grR(
        uid: pXwtoZ3EAvY[_obfStr(<int>[
          170,
          89,
          172,
          67,
          52,
          32,
          80,
          148,
          129,
          142,
          18,
          7
        ], <int>[
          158,
          27,
          93
        ], <int>[
          67,
          145,
          208,
          10,
          134,
          70,
          79,
          161,
          119,
          50,
          169,
          25,
          73,
          158,
          160,
          211
        ])] as int?,
        nick: pXwtoZ3EAvY[_obfStr(<int>[
          115,
          122,
          124,
          192,
          242,
          116,
          192,
          57,
          21,
          96,
          194,
          77
        ], <int>[
          8,
          254,
          166,
          209
        ], <int>[
          116,
          39,
          167,
          245,
          222,
          251,
          159,
          76,
          87,
          123,
          186,
          22,
          233,
          42,
          136,
          196
        ])]
            ?.toString(),
        portrait: pXwtoZ3EAvY[_obfStr(<int>[
          209,
          15,
          209,
          110,
          113,
          91,
          62,
          237,
          166,
          58,
          225,
          199
        ], <int>[
          162,
          25,
          247,
          247,
          108,
          21,
          157,
          8
        ], <int>[
          236,
          190,
          165,
          47,
          147,
          9,
          53,
          249,
          227,
          20,
          240,
          73,
          235,
          39,
          128,
          5
        ])]
            ?.toString(),
        headframe: pXwtoZ3EAvY[_obfStr(<int>[
          67,
          2,
          80,
          24,
          210,
          80,
          200,
          51,
          118,
          167,
          71,
          149
        ], <int>[
          95,
          176,
          244,
          222,
          153,
          203,
          221,
          220,
          240
        ], <int>[
          246,
          109,
          176,
          16,
          57,
          157,
          92,
          111,
          19,
          71,
          157,
          102,
          41,
          74,
          254,
          37
        ])],
      );

  Map<String, dynamic> toJson() =>
      {'uid': uid, 'nick': nick, 'portrait': portrait, 'headframe': headframe};
}

/// 媒体类型
enum eu3OXsYXP8f {
  evHecU1bVPg7c(1),
  evenkSC30nmt(2);

  final int value;
  const eu3OXsYXP8f(this.value);
  static eu3OXsYXP8f? fromJson(dynamic pVGIosbjR3As) {
    if (pVGIosbjR3As is int) {
      return pVGIosbjR3As == 2
          ? eu3OXsYXP8f.evenkSC30nmt
          : eu3OXsYXP8f.evHecU1bVPg7c;
    }
    return null;
  }
}

/// 发送来源（与 TS 枚举一致）
enum eWR8BGbbkXBfb {
  evz0j4lcivU0I(0),
  ev6klubbGnLJkb(1),
  evsbgdqc0Dqlf(2),
  evCt3KxbhrN8gb(3),
  evvU1hubjISb3(4),
  evj8rEwuceCeb(5),
  evXWXKEz3yar(6);

  final int value;
  const eWR8BGbbkXBfb(this.value);
  static eWR8BGbbkXBfb? fromJson(dynamic pwltoxrQh1E) => pwltoxrQh1E is int
      ? eWR8BGbbkXBfb.values.firstWhere(
          (pdJUEIfcpG7) => pdJUEIfcpG7.value == pwltoxrQh1E,
          orElse: () => eWR8BGbbkXBfb.evz0j4lcivU0I,
        )
      : null;
}

/// 单聊下发 link_msg.tp
enum en1XHjb7TOjQ {
  evR5MxobrusVdb('msg'),
  evl5jZSuEDv3('msg_read');

  final String value;
  const en1XHjb7TOjQ(this.value);
  static en1XHjb7TOjQ? fromJson(dynamic pJg27DbFiYyu) => pJg27DbFiYyu is String
      ? en1XHjb7TOjQ.values.firstWhere(
          (pdPZftHowqP) => pdPZftHowqP.value == pJg27DbFiYyu,
          orElse: () => en1XHjb7TOjQ.evR5MxobrusVdb,
        )
      : null;
}

/// 长链下发 link_msg.tp
enum eBrGExbYjfvhb {
  eveqb5UbvdnYz('media.cancel'),
  evIFcsFbVpr70('media.call'),
  ev483ZqcRKzM5('media.answer'),
  evjX9Msg8YJfb('media.hung-up'),
  evP4jRob68mBq('msg_1v1'),
  ev7PPJWIVFEy('media.connected'),
  evPwPPGbzOk2z('media.toast');

  final String value;
  const eBrGExbYjfvhb(this.value);
  static eBrGExbYjfvhb? fromJson(dynamic pIBWYDCd99z) => pIBWYDCd99z is String
      ? eBrGExbYjfvhb.values.firstWhere(
          (ppjMRKnphll) => ppjMRKnphll.value == pIBWYDCd99z,
          orElse: () => eBrGExbYjfvhb.evPwPPGbzOk2z,
        )
      : null;
}

// Socket 通用消息数据
class tvMr8AsOr7s {
  final String? b;
  final int? dest;
  final String? liveid;
  final String? messageId;
  final dynamic ms;
  final String? awData;
  final int? uid;
  final int? userid;

  const tvMr8AsOr7s({
    this.b,
    this.dest,
    this.liveid,
    this.messageId,
    this.ms,
    this.awData,
    this.uid,
    this.userid,
  });

  factory tvMr8AsOr7s.fromJson(Map<String, dynamic> p0uwp8b0pLe4) =>
      tvMr8AsOr7s(
        b: p0uwp8b0pLe4[_obfStr(<int>[
          127,
          2,
          50,
          182,
          8,
          152,
          8,
          155,
          101,
          150,
          221,
          189
        ], <int>[
          23
        ], <int>[
          184,
          231,
          27,
          95,
          223,
          114,
          23,
          238,
          243,
          6,
          201,
          124,
          94,
          215,
          126,
          211
        ])]
            ?.toString(),
        dest: p0uwp8b0pLe4[_obfStr(<int>[
          236,
          19,
          53,
          0,
          94,
          44,
          64,
          239,
          66,
          73,
          81,
          208
        ], <int>[
          214,
          118,
          193,
          72
        ], <int>[
          35,
          136,
          4,
          76,
          251,
          223,
          142,
          7,
          237,
          174,
          7,
          60,
          198,
          21,
          221,
          187
        ])] as int?,
        liveid: p0uwp8b0pLe4[_obfStr(<int>[
          213,
          31,
          22,
          156,
          57,
          38,
          94,
          254,
          222,
          188,
          132,
          104
        ], <int>[
          189,
          16,
          118,
          132,
          160,
          99
        ], <int>[
          140,
          152,
          133,
          5,
          129,
          221,
          226,
          43,
          159,
          134,
          41,
          225,
          96,
          80,
          168,
          30
        ])]
            ?.toString(),
        messageId: p0uwp8b0pLe4[_obfStr(<int>[
          127,
          159,
          101,
          26,
          159,
          101,
          56,
          57,
          230,
          23,
          51,
          39
        ], <int>[
          4,
          21,
          243,
          208,
          74,
          95,
          61,
          5,
          47
        ], <int>[
          242,
          52,
          169,
          11,
          164,
          173,
          229,
          140,
          14,
          185,
          203,
          204,
          19,
          69,
          56,
          219
        ])]
            ?.toString(),
        ms: p0uwp8b0pLe4[_obfStr(<int>[
          220,
          185,
          79,
          19,
          12,
          206,
          111,
          120,
          30,
          147,
          252,
          168
        ], <int>[
          70,
          219
        ], <int>[
          28,
          116,
          208,
          27,
          164,
          59,
          75,
          244,
          149,
          208,
          101,
          65,
          227,
          103,
          52,
          242
        ])],
        awData: p0uwp8b0pLe4[_obfStr(<int>[
          216,
          122,
          60,
          235,
          99,
          199,
          104,
          179,
          120,
          222,
          221,
          65
        ], <int>[
          1,
          195,
          246,
          255,
          17,
          229
        ], <int>[
          19,
          190,
          24,
          109,
          242,
          16,
          48,
          226,
          217,
          152,
          225,
          5,
          30,
          115,
          49,
          228
        ])]
            ?.toString(),
        uid: p0uwp8b0pLe4[_obfStr(<int>[
          165,
          97,
          174,
          43,
          232,
          234,
          1,
          25,
          51,
          111,
          133,
          0
        ], <int>[
          47,
          113,
          194
        ], <int>[
          83,
          135,
          236,
          22,
          255,
          51,
          240,
          238,
          239,
          117,
          94,
          230,
          28,
          160,
          153,
          72
        ])] as int?,
        userid: p0uwp8b0pLe4[_obfStr(<int>[
          28,
          252,
          83,
          248,
          242,
          94,
          52,
          147,
          246,
          56,
          213,
          123
        ], <int>[
          95,
          218,
          78,
          190,
          189,
          177
        ], <int>[
          189,
          73,
          240,
          12,
          11,
          151,
          223,
          182,
          18,
          184,
          187,
          65,
          75,
          105,
          65,
          254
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

class tdPRdCbYRexP {
  final int? dest;
  final to5emCQtVXD? linkMsg;
  final String? liveId;
  final int? priority;

  const tdPRdCbYRexP({this.dest, this.linkMsg, this.liveId, this.priority});

  factory tdPRdCbYRexP.fromJson(Map<String, dynamic> p7ajEKbAX8KD) =>
      tdPRdCbYRexP(
        dest: p7ajEKbAX8KD[_obfStr(<int>[
          169,
          8,
          236,
          177,
          39,
          51,
          151,
          69,
          34,
          134,
          245,
          27
        ], <int>[
          228,
          81,
          173,
          149
        ], <int>[
          165,
          226,
          68,
          189,
          152,
          128,
          222,
          238,
          41,
          202,
          60,
          201,
          101,
          251,
          53,
          196
        ])] as int?,
        linkMsg: p7ajEKbAX8KD[_obfStr(<int>[
                  87,
                  50,
                  181,
                  174,
                  105,
                  67,
                  73,
                  212,
                  198,
                  163,
                  217,
                  231
                ], <int>[
                  230,
                  59,
                  102,
                  53,
                  157,
                  116,
                  172,
                  103
                ], <int>[
                  106,
                  17,
                  28,
                  140,
                  95,
                  146,
                  112,
                  59,
                  71,
                  16,
                  111,
                  245,
                  21,
                  140,
                  80,
                  194
                ])] ==
                null
            ? null
            : to5emCQtVXD.fromJson(p7ajEKbAX8KD[_obfStr(<int>[
                65,
                33,
                51,
                234,
                178,
                56,
                124,
                4,
                96,
                97,
                148,
                33
              ], <int>[
                53,
                76,
                128,
                16,
                62,
                143,
                20,
                74
              ], <int>[
                65,
                219,
                43,
                130,
                72,
                231,
                135,
                228,
                247,
                32,
                222,
                205,
                206,
                238,
                55,
                20
              ])] as Map<String, dynamic>),
        liveId: p7ajEKbAX8KD[_obfStr(<int>[
          7,
          180,
          45,
          88,
          85,
          164,
          210,
          245,
          80,
          5,
          114,
          12
        ], <int>[
          57,
          238,
          16,
          241,
          131,
          65,
          45
        ], <int>[
          21,
          49,
          66,
          123,
          172,
          234,
          121,
          52,
          231,
          216,
          89,
          177,
          21,
          183,
          239,
          20
        ])]
            ?.toString(),
        priority: p7ajEKbAX8KD[_obfStr(<int>[
          170,
          68,
          243,
          223,
          43,
          73,
          161,
          163,
          170,
          163,
          175,
          150
        ], <int>[
          10,
          188,
          72,
          212,
          203,
          88,
          79,
          10
        ], <int>[
          78,
          109,
          43,
          204,
          225,
          66,
          189,
          185,
          220,
          87,
          216,
          205,
          224,
          104,
          162,
          206
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'link_msg': linkMsg?.toJson(),
        'live_id': liveId,
        'priority': priority,
      };
}

class to5emCQtVXD {
  final bool? accepte;
  final int? closer;
  final num? costUnit;
  final String? liveId;
  final eu3OXsYXP8f? mediaType; // 1 视频 2 音频
  final int? receiverUid;
  final int? senderUid;
  final int? toastType;
  final t8yqNAbBXR3d? info;
  final en1XHjb7TOjQ? tp; // 'msg' | 'msg_read'

  const to5emCQtVXD({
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

  factory to5emCQtVXD.fromJson(Map<String, dynamic> phUxUfWpdDt) => to5emCQtVXD(
        accepte: phUxUfWpdDt[_obfStr(<int>[
          33,
          190,
          185,
          49,
          107,
          131,
          179,
          43,
          233,
          245,
          159,
          154
        ], <int>[
          109,
          0,
          187,
          226,
          64,
          163,
          198
        ], <int>[
          142,
          141,
          162,
          111,
          209,
          103,
          239,
          83,
          185,
          153,
          38,
          27,
          144,
          126,
          92,
          5
        ])] as bool?,
        closer: phUxUfWpdDt[_obfStr(<int>[
          227,
          17,
          228,
          8,
          27,
          140,
          235,
          16,
          41,
          173,
          96,
          32
        ], <int>[
          234,
          148,
          166,
          63,
          177,
          21
        ], <int>[
          202,
          92,
          98,
          180,
          230,
          16,
          212,
          211,
          127,
          56,
          215,
          55,
          78,
          180,
          199,
          39
        ])] as int?,
        costUnit: phUxUfWpdDt[_obfStr(<int>[
          91,
          240,
          215,
          233,
          97,
          66,
          105,
          75,
          82,
          162,
          12,
          30
        ], <int>[
          140,
          84,
          176,
          181,
          223,
          34,
          34,
          239,
          45
        ], <int>[
          181,
          200,
          237,
          155,
          185,
          65,
          254,
          140,
          236,
          216,
          8,
          31,
          74,
          192,
          94,
          70
        ])] as num?,
        liveId: phUxUfWpdDt[_obfStr(<int>[
          182,
          141,
          52,
          188,
          164,
          190,
          212,
          241,
          220,
          183,
          115,
          159
        ], <int>[
          86,
          252,
          150,
          38,
          248,
          145,
          49
        ], <int>[
          73,
          74,
          121,
          242,
          84,
          24,
          188,
          115,
          56,
          183,
          15,
          19,
          138,
          9,
          127,
          174
        ])]
            ?.toString(),
        mediaType: eu3OXsYXP8f.fromJson(phUxUfWpdDt[_obfStr(<int>[
          81,
          197,
          179,
          16,
          104,
          80,
          215,
          85,
          240,
          65,
          26,
          123
        ], <int>[
          83,
          68,
          227,
          55,
          191,
          186,
          182,
          157,
          122,
          204
        ], <int>[
          190,
          222,
          24,
          163,
          229,
          121,
          26,
          70,
          77,
          187,
          146,
          220,
          11,
          109,
          187,
          17
        ])]),
        receiverUid: phUxUfWpdDt[_obfStr(<int>[
          174,
          52,
          80,
          210,
          94,
          185,
          92,
          73,
          12,
          236,
          240,
          190
        ], <int>[
          199,
          232,
          53,
          133,
          24,
          46,
          76,
          168,
          165,
          12,
          26,
          133
        ], <int>[
          35,
          36,
          192,
          173,
          89,
          232,
          219,
          143,
          82,
          180,
          154,
          201,
          155,
          177,
          168,
          79
        ])] as int?,
        senderUid: phUxUfWpdDt[_obfStr(<int>[
          138,
          240,
          123,
          23,
          141,
          27,
          171,
          14,
          117,
          243,
          178,
          182
        ], <int>[
          184,
          129,
          117,
          193,
          49,
          23,
          49,
          230,
          44,
          194
        ], <int>[
          69,
          120,
          168,
          41,
          247,
          34,
          3,
          63,
          230,
          189,
          234,
          131,
          16,
          94,
          204,
          0
        ])] as int?,
        toastType: phUxUfWpdDt[_obfStr(<int>[
          254,
          143,
          149,
          155,
          68,
          191,
          213,
          96,
          181,
          114,
          213,
          209
        ], <int>[
          74,
          238,
          160,
          191,
          76,
          97,
          85,
          194,
          194,
          240
        ], <int>[
          111,
          39,
          147,
          92,
          233,
          227,
          142,
          204,
          78,
          70,
          77,
          242,
          122,
          2,
          25,
          108
        ])] as int?,
        info: phUxUfWpdDt[_obfStr(<int>[
                  21,
                  161,
                  159,
                  244,
                  68,
                  15,
                  208,
                  69,
                  72,
                  154,
                  234,
                  82
                ], <int>[
                  13,
                  149,
                  191,
                  69
                ], <int>[
                  30,
                  186,
                  11,
                  255,
                  94,
                  7,
                  174,
                  94,
                  134,
                  182,
                  95,
                  150,
                  67,
                  32,
                  7,
                  178
                ])] ==
                null
            ? null
            : t8yqNAbBXR3d.fromJson(phUxUfWpdDt[_obfStr(<int>[
                43,
                74,
                245,
                1,
                103,
                189,
                121,
                226,
                223,
                201,
                122,
                16
              ], <int>[
                254,
                72,
                218,
                254
              ], <int>[
                61,
                236,
                153,
                60,
                150,
                35,
                110,
                81,
                216,
                31,
                4,
                44,
                39,
                232,
                132,
                215
              ])] as Map<String, dynamic>),
        tp: en1XHjb7TOjQ.fromJson(phUxUfWpdDt[_obfStr(<int>[
          230,
          21,
          195,
          207,
          117,
          49,
          255,
          190,
          213,
          133,
          141,
          177
        ], <int>[
          8,
          214
        ], <int>[
          86,
          204,
          34,
          83,
          87,
          164,
          136,
          253,
          19,
          64,
          191,
          28,
          36,
          238,
          63,
          238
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

class t6IbBeOUy3O {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tEWj4lbhtM2gb? linkMsg;
  const t6IbBeOUy3O({this.dest, this.priority, this.liveId, this.linkMsg});

  factory t6IbBeOUy3O.fromJson(Map<String, dynamic> p8QdEbccqJjP) =>
      t6IbBeOUy3O(
        dest: p8QdEbccqJjP[_obfStr(<int>[
          73,
          208,
          27,
          44,
          140,
          198,
          70,
          75,
          110,
          169,
          47,
          58
        ], <int>[
          193,
          70,
          6,
          174
        ], <int>[
          135,
          101,
          14,
          117,
          14,
          246,
          223,
          185,
          124,
          249,
          152,
          183,
          30,
          50,
          224,
          92
        ])] as int?,
        priority: p8QdEbccqJjP[_obfStr(<int>[
          214,
          240,
          96,
          165,
          220,
          21,
          168,
          89,
          75,
          60,
          220,
          203
        ], <int>[
          189,
          187,
          100,
          156,
          167,
          143,
          125,
          93
        ], <int>[
          184,
          149,
          114,
          92,
          188,
          221,
          146,
          22,
          124,
          191,
          74,
          104,
          64,
          169,
          196,
          176
        ])] as int?,
        liveId: p8QdEbccqJjP[_obfStr(<int>[
          245,
          2,
          153,
          46,
          151,
          162,
          2,
          200,
          235,
          118,
          19,
          117
        ], <int>[
          2,
          37,
          40,
          238,
          203,
          211,
          65
        ], <int>[
          198,
          108,
          31,
          129,
          36,
          62,
          219,
          21,
          63,
          188,
          124,
          216,
          110,
          175,
          44,
          99
        ])]
            ?.toString(),
        linkMsg: p8QdEbccqJjP[_obfStr(<int>[
                  201,
                  67,
                  95,
                  44,
                  250,
                  35,
                  44,
                  135,
                  187,
                  230,
                  20,
                  240
                ], <int>[
                  147,
                  245,
                  247,
                  219,
                  240,
                  171,
                  249,
                  210
                ], <int>[
                  142,
                  134,
                  151,
                  194,
                  21,
                  210,
                  93,
                  109,
                  44,
                  216,
                  153,
                  248,
                  15,
                  195,
                  71,
                  164
                ])] ==
                null
            ? null
            : tEWj4lbhtM2gb.fromJson(p8QdEbccqJjP[_obfStr(<int>[
                218,
                58,
                154,
                29,
                65,
                143,
                212,
                56,
                234,
                223,
                140,
                103
              ], <int>[
                176,
                169,
                225,
                142,
                116,
                108,
                226,
                153
              ], <int>[
                196,
                39,
                193,
                255,
                128,
                67,
                118,
                34,
                191,
                71,
                160,
                227,
                106,
                61,
                101,
                254
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tEWj4lbhtM2gb {
  final eBrGExbYjfvhb? tp;
  final int? receiverUid;
  final int? senderUid;
  final String? liveId;
  final tHVtwhcMow09? liveInfo;
  final eu3OXsYXP8f? mediaType; // 1:视频, 2:语音
  final bool? accepted;
  final num? costUnit;
  final int? closer;
  final int? toastType;
  final tjNblob83n0k? sysTipsI18n;
  final tjNblob83n0k? toastContentI18n;
  final tpD0Q76zkUK? content;
  final tA0uIrcPgRrib? sendUser;

  const tEWj4lbhtM2gb({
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

  factory tEWj4lbhtM2gb.fromJson(Map<String, dynamic> pcpeB91Gn9w) =>
      tEWj4lbhtM2gb(
        tp: eBrGExbYjfvhb.fromJson(pcpeB91Gn9w[_obfStr(<int>[
          29,
          15,
          119,
          219,
          192,
          38,
          193,
          242,
          93,
          236,
          174,
          45
        ], <int>[
          134,
          41
        ], <int>[
          213,
          20,
          152,
          118,
          239,
          140,
          61,
          121,
          141,
          99,
          242,
          63,
          20,
          35,
          16,
          74
        ])]),
        receiverUid: pcpeB91Gn9w[_obfStr(<int>[
          181,
          109,
          146,
          64,
          241,
          196,
          214,
          7,
          26,
          197,
          228,
          246
        ], <int>[
          107,
          1,
          196,
          57,
          0,
          42,
          13,
          217,
          119,
          176,
          171,
          69
        ], <int>[
          143,
          69,
          12,
          213,
          152,
          3,
          0,
          210,
          43,
          138,
          126,
          226,
          42,
          179,
          140,
          20
        ])] as int?,
        senderUid: pcpeB91Gn9w[_obfStr(<int>[
          222,
          183,
          77,
          249,
          21,
          69,
          126,
          9,
          152,
          179,
          110,
          25
        ], <int>[
          6,
          176,
          207,
          201,
          16,
          2,
          48,
          163,
          12,
          111
        ], <int>[
          79,
          85,
          86,
          149,
          140,
          233,
          74,
          229,
          232,
          183,
          74,
          40,
          161,
          20,
          9,
          239
        ])] as int?,
        liveId: pcpeB91Gn9w[_obfStr(<int>[
          244,
          152,
          237,
          236,
          231,
          137,
          1,
          209,
          93,
          1,
          75,
          161
        ], <int>[
          69,
          55,
          174,
          237,
          218,
          222,
          35
        ], <int>[
          106,
          70,
          165,
          44,
          59,
          67,
          129,
          27,
          188,
          147,
          34,
          24,
          255,
          175,
          32,
          0
        ])]
            ?.toString(),
        liveInfo: pcpeB91Gn9w[_obfStr(<int>[
                  29,
                  171,
                  26,
                  128,
                  162,
                  48,
                  46,
                  212,
                  116,
                  50,
                  223,
                  30
                ], <int>[
                  158,
                  21,
                  69,
                  59,
                  148,
                  88,
                  157,
                  222,
                  14
                ], <int>[
                  12,
                  85,
                  245,
                  43,
                  68,
                  98,
                  138,
                  15,
                  16,
                  170,
                  83,
                  73,
                  94,
                  107,
                  191,
                  109
                ])] ==
                null
            ? null
            : tHVtwhcMow09.fromJson(pcpeB91Gn9w[_obfStr(<int>[
                23,
                151,
                84,
                165,
                96,
                66,
                240,
                5,
                53,
                65,
                228,
                232
              ], <int>[
                130,
                61,
                3,
                218,
                160,
                0,
                59,
                114,
                95
              ], <int>[
                115,
                35,
                183,
                205,
                127,
                204,
                169,
                112,
                207,
                94,
                242,
                81,
                122,
                1,
                27,
                180
              ])] as Map<String, dynamic>),
        mediaType: eu3OXsYXP8f.fromJson(pcpeB91Gn9w[_obfStr(<int>[
          122,
          133,
          183,
          194,
          154,
          132,
          37,
          31,
          222,
          179,
          254,
          206
        ], <int>[
          133,
          70,
          36,
          201,
          64,
          138,
          155,
          168,
          197,
          141
        ], <int>[
          30,
          248,
          54,
          187,
          77,
          209,
          197,
          6,
          216,
          188,
          253,
          115,
          156,
          65,
          86,
          112
        ])]),
        accepted: pcpeB91Gn9w[_obfStr(<int>[
          215,
          151,
          11,
          20,
          127,
          6,
          157,
          50,
          129,
          198,
          39,
          92
        ], <int>[
          216,
          154,
          157,
          164,
          193,
          169,
          105,
          207
        ], <int>[
          171,
          149,
          5,
          151,
          224,
          64,
          159,
          57,
          228,
          240,
          192,
          149,
          48,
          59,
          137,
          16
        ])] as bool?,
        costUnit: pcpeB91Gn9w[_obfStr(<int>[
          135,
          153,
          75,
          247,
          116,
          118,
          70,
          7,
          33,
          98,
          5,
          93
        ], <int>[
          208,
          103,
          128,
          13,
          175,
          38,
          198,
          179,
          41
        ], <int>[
          210,
          188,
          117,
          95,
          223,
          111,
          199,
          232,
          206,
          65,
          73,
          153,
          167,
          41,
          98,
          112
        ])] as num?,
        closer: pcpeB91Gn9w[_obfStr(<int>[
          126,
          6,
          165,
          166,
          146,
          37,
          123,
          73,
          48,
          95,
          116,
          56
        ], <int>[
          6,
          249,
          150,
          55,
          176,
          54
        ], <int>[
          192,
          56,
          219,
          96,
          12,
          43,
          140,
          250,
          129,
          29,
          103,
          2,
          147,
          63,
          46,
          107
        ])] as int?,
        toastType: pcpeB91Gn9w[_obfStr(<int>[
          109,
          60,
          29,
          26,
          77,
          216,
          149,
          246,
          139,
          124,
          165,
          222
        ], <int>[
          209,
          221,
          167,
          194,
          26,
          195,
          82,
          48,
          193,
          76
        ], <int>[
          172,
          145,
          196,
          248,
          16,
          116,
          90,
          6,
          117,
          114,
          179,
          75,
          10,
          127,
          54,
          212
        ])] as int?,
        sysTipsI18n: pcpeB91Gn9w[_obfStr(<int>[
                  25,
                  170,
                  139,
                  180,
                  157,
                  172,
                  222,
                  208,
                  217,
                  161,
                  49,
                  190
                ], <int>[
                  226,
                  131,
                  117,
                  135,
                  48,
                  123,
                  56,
                  167,
                  165,
                  101,
                  79,
                  84,
                  20
                ], <int>[
                  52,
                  131,
                  103,
                  229,
                  87,
                  104,
                  75,
                  21,
                  209,
                  222,
                  232,
                  78,
                  11,
                  253,
                  252,
                  109
                ])] ==
                null
            ? null
            : tjNblob83n0k.fromJson(pcpeB91Gn9w[_obfStr(<int>[
                41,
                91,
                100,
                126,
                136,
                80,
                79,
                212,
                254,
                5,
                229,
                186
              ], <int>[
                164,
                56,
                169,
                162,
                109,
                219,
                80,
                112,
                60,
                83,
                201,
                116,
                89
              ], <int>[
                190,
                4,
                62,
                101,
                193,
                195,
                230,
                231,
                121,
                36,
                79,
                42,
                201,
                3,
                167,
                104
              ])] as Map<String, dynamic>),
        toastContentI18n: pcpeB91Gn9w[_obfStr(<int>[
                  111,
                  217,
                  149,
                  104,
                  193,
                  78,
                  169,
                  21,
                  97,
                  112,
                  132,
                  66
                ], <int>[
                  249,
                  180,
                  35,
                  108,
                  69,
                  117,
                  49,
                  149,
                  87,
                  82,
                  205,
                  79,
                  4,
                  84,
                  205,
                  219,
                  252,
                  130
                ], <int>[
                  220,
                  163,
                  122,
                  52,
                  224,
                  245,
                  118,
                  19,
                  206,
                  167,
                  210,
                  39,
                  236,
                  229,
                  132,
                  201
                ])] ==
                null
            ? null
            : tjNblob83n0k.fromJson(pcpeB91Gn9w[_obfStr(<int>[
                128,
                157,
                29,
                185,
                26,
                187,
                235,
                161,
                164,
                68,
                233,
                253
              ], <int>[
                105,
                229,
                12,
                219,
                130,
                159,
                205,
                20,
                188,
                199,
                19,
                110,
                68,
                66,
                240,
                240,
                240,
                27
              ], <int>[
                205,
                199,
                124,
                157,
                94,
                15,
                111,
                136,
                221,
                152,
                42,
                159,
                30,
                157,
                216,
                40
              ])] as Map<String, dynamic>),
        content: pcpeB91Gn9w[_obfStr(<int>[
                  209,
                  66,
                  101,
                  87,
                  215,
                  150,
                  10,
                  174,
                  212,
                  174,
                  84,
                  194
                ], <int>[
                  219,
                  135,
                  248,
                  10,
                  225,
                  70,
                  169
                ], <int>[
                  197,
                  192,
                  85,
                  49,
                  127,
                  32,
                  33,
                  216,
                  47,
                  134,
                  53,
                  239,
                  104,
                  246,
                  225,
                  128
                ])] ==
                null
            ? null
            : tpD0Q76zkUK.fromJson(pcpeB91Gn9w[_obfStr(<int>[
                159,
                129,
                19,
                217,
                247,
                55,
                65,
                173,
                234,
                99,
                245,
                27
              ], <int>[
                86,
                69,
                89,
                87,
                250,
                244,
                46
              ], <int>[
                52,
                96,
                193,
                142,
                150,
                139,
                206,
                166,
                115,
                1,
                156,
                86,
                56,
                98,
                229,
                13
              ])] as Map<String, dynamic>),
        sendUser: pcpeB91Gn9w[_obfStr(<int>[
                  40,
                  213,
                  17,
                  77,
                  77,
                  67,
                  61,
                  223,
                  63,
                  40,
                  175,
                  196
                ], <int>[
                  210,
                  155,
                  215,
                  224,
                  215,
                  8,
                  231,
                  123,
                  77
                ], <int>[
                  170,
                  195,
                  228,
                  143,
                  216,
                  20,
                  59,
                  19,
                  83,
                  124,
                  86,
                  169,
                  28,
                  217,
                  105,
                  85
                ])] ==
                null
            ? null
            : tA0uIrcPgRrib.fromJson(pcpeB91Gn9w[_obfStr(<int>[
                30,
                127,
                45,
                134,
                64,
                106,
                15,
                166,
                255,
                153,
                212,
                180
              ], <int>[
                190,
                46,
                195,
                217,
                58,
                100,
                144,
                236,
                137
              ], <int>[
                124,
                159,
                198,
                200,
                173,
                57,
                22,
                13,
                166,
                251,
                99,
                43,
                136,
                37,
                248,
                66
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

class tHVtwhcMow09 {
  final String? appName;
  final int? owner;
  final String? roomId;
  final int? roomStatus;
  final List<tIqDqacyDHXib>? stream;
  const tHVtwhcMow09(
      {this.appName, this.owner, this.roomId, this.roomStatus, this.stream});

  factory tHVtwhcMow09.fromJson(Map<String, dynamic> pQxJC5iMHFb) =>
      tHVtwhcMow09(
        appName: pQxJC5iMHFb[_obfStr(<int>[
          27,
          252,
          184,
          122,
          95,
          111,
          187,
          116,
          129,
          136,
          80,
          48
        ], <int>[
          164,
          207,
          181,
          114,
          249,
          21,
          241,
          225
        ], <int>[
          31,
          161,
          234,
          121,
          108,
          169,
          128,
          101,
          216,
          40,
          120,
          74,
          146,
          133,
          142,
          114
        ])]
            ?.toString(),
        owner: pQxJC5iMHFb[_obfStr(<int>[
          98,
          147,
          76,
          62,
          205,
          51,
          136,
          192,
          247,
          166,
          232,
          113
        ], <int>[
          23,
          44,
          8,
          221,
          2
        ], <int>[
          10,
          38,
          135,
          165,
          181,
          33,
          218,
          248,
          123,
          128,
          178,
          92,
          12,
          37,
          197,
          1
        ])] as int?,
        roomId: pQxJC5iMHFb[_obfStr(<int>[
          205,
          64,
          50,
          164,
          217,
          153,
          155,
          214,
          56,
          136,
          200,
          73
        ], <int>[
          31,
          131,
          181,
          160,
          56,
          192,
          47
        ], <int>[
          130,
          2,
          100,
          246,
          231,
          251,
          70,
          46,
          35,
          183,
          13,
          73,
          170,
          197,
          60,
          116
        ])]
            ?.toString(),
        roomStatus: pQxJC5iMHFb[_obfStr(<int>[
          83,
          227,
          158,
          12,
          153,
          51,
          66,
          205,
          201,
          125,
          23,
          236
        ], <int>[
          98,
          109,
          140,
          239,
          68,
          202,
          25,
          220,
          146,
          137,
          35
        ], <int>[
          68,
          84,
          2,
          105,
          216,
          81,
          77,
          39,
          12,
          23,
          126,
          211,
          45,
          232,
          76,
          56
        ])] as int?,
        stream: (pQxJC5iMHFb[_obfStr(<int>[
          177,
          253,
          91,
          22,
          148,
          163,
          161,
          222,
          191,
          46,
          206,
          169
        ], <int>[
          188,
          22,
          17,
          186,
          0,
          61
        ], <int>[
          255,
          184,
          162,
          48,
          60,
          81,
          169,
          201,
          237,
          120,
          145,
          194,
          105,
          234,
          7,
          104
        ])] as List?)
            ?.map((pKSlChb0UnMS) =>
                tIqDqacyDHXib.fromJson(pKSlChb0UnMS as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'app_name': appName,
        'owner': owner,
        'room_id': roomId,
        'room_status': roomStatus,
        'stream': stream?.map((pvNEgJbJjiPZ) => pvNEgJbJjiPZ.toJson()).toList(),
      };
}

class tIqDqacyDHXib {
  final String? streamId;
  final int? uid;
  const tIqDqacyDHXib({this.streamId, this.uid});

  factory tIqDqacyDHXib.fromJson(
          Map<String, dynamic> pzKFY4JoiwU) =>
      tIqDqacyDHXib(
          streamId:
              pzKFY4JoiwU[
                      _obfStr(<int>[
            215,
            197,
            213,
            183,
            139,
            255,
            175,
            196,
            97,
            202,
            238,
            67
          ], <int>[
            230,
            232,
            228,
            253,
            161,
            188,
            7,
            115,
            94
          ], <int>[
            51,
            104,
            29,
            83,
            240,
            157,
            12,
            5,
            82,
            31,
            84,
            170,
            190,
            179,
            245,
            73
          ])]
                  ?.toString(),
          uid: pzKFY4JoiwU[_obfStr(<int>[
            52,
            229,
            154,
            13,
            84,
            12,
            203,
            210,
            44,
            100,
            17,
            219
          ], <int>[
            38,
            90,
            37
          ], <int>[
            134,
            184,
            94,
            127,
            77,
            194,
            40,
            253,
            145,
            157,
            163,
            220,
            254,
            208,
            31,
            200
          ])] as int?);

  Map<String, dynamic> toJson() => {'stream_id': streamId, 'uid': uid};
}

class tCthAAbhXYVdb {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tT6yvNF0bpgb? linkMsg;

  const tCthAAbhXYVdb({this.dest, this.priority, this.liveId, this.linkMsg});

  factory tCthAAbhXYVdb.fromJson(Map<String, dynamic> pM85LRbyCcDx) =>
      tCthAAbhXYVdb(
        dest: pM85LRbyCcDx[_obfStr(<int>[
          85,
          67,
          244,
          147,
          2,
          215,
          2,
          240,
          237,
          188,
          212,
          242
        ], <int>[
          65,
          204,
          79,
          245
        ], <int>[
          145,
          253,
          227,
          113,
          64,
          243,
          255,
          57,
          106,
          183,
          87,
          128,
          110,
          86,
          243,
          18
        ])] as int?,
        priority: pM85LRbyCcDx[_obfStr(<int>[
          111,
          18,
          81,
          44,
          172,
          211,
          130,
          114,
          101,
          207,
          72,
          191
        ], <int>[
          99,
          104,
          254,
          233,
          195,
          180,
          76,
          15
        ], <int>[
          162,
          172,
          253,
          134,
          135,
          124,
          68,
          91,
          208,
          148,
          254,
          28,
          158,
          41,
          167,
          46
        ])] as int?,
        liveId: pM85LRbyCcDx[_obfStr(<int>[
          196,
          141,
          205,
          207,
          72,
          159,
          102,
          141,
          183,
          53,
          207,
          137
        ], <int>[
          62,
          180,
          6,
          90,
          65,
          224,
          22
        ], <int>[
          48,
          249,
          46,
          215,
          68,
          167,
          231,
          84,
          228,
          60,
          44,
          232,
          1,
          187,
          249,
          216
        ])]
            ?.toString(),
        linkMsg: pM85LRbyCcDx[_obfStr(<int>[
                  225,
                  74,
                  1,
                  44,
                  109,
                  214,
                  173,
                  209,
                  228,
                  63,
                  51,
                  144
                ], <int>[
                  209,
                  83,
                  155,
                  251,
                  10,
                  213,
                  70,
                  240
                ], <int>[
                  179,
                  107,
                  81,
                  177,
                  145,
                  13,
                  188,
                  41,
                  85,
                  20,
                  184,
                  229,
                  206,
                  32,
                  141,
                  179
                ])] ==
                null
            ? null
            : tT6yvNF0bpgb.fromJson(pM85LRbyCcDx[_obfStr(<int>[
                109,
                233,
                143,
                69,
                185,
                134,
                247,
                45,
                72,
                60,
                153,
                218
              ], <int>[
                78,
                64,
                80,
                138,
                37,
                132,
                247,
                48
              ], <int>[
                147,
                39,
                66,
                218,
                65,
                226,
                211,
                238,
                87,
                201,
                215,
                141,
                36,
                66,
                57,
                98
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tT6yvNF0bpgb {
  final String? tp; // 'gold_coin_update'
  final int? uid;
  const tT6yvNF0bpgb({this.tp, this.uid});

  factory tT6yvNF0bpgb.fromJson(Map<String, dynamic> pglDf2XmdWv) =>
      tT6yvNF0bpgb(
          tp: pglDf2XmdWv[_obfStr(<int>[
            1,
            253,
            251,
            160,
            22,
            27,
            53,
            180,
            179,
            175,
            11,
            212
          ], <int>[
            64,
            56
          ], <int>[
            235,
            108,
            23,
            212,
            103,
            16,
            101,
            254,
            201,
            29,
            152,
            187,
            240,
            24,
            111,
            171
          ])]
              ?.toString(),
          uid: pglDf2XmdWv[_obfStr(<int>[
            131,
            23,
            217,
            37,
            148,
            137,
            16,
            9,
            0,
            27,
            21,
            68
          ], <int>[
            187,
            37,
            241
          ], <int>[
            210,
            37,
            30,
            91,
            19,
            163,
            99,
            117,
            3,
            171,
            55,
            157,
            231,
            16,
            194,
            182
          ])] as int?);

  Map<String, dynamic> toJson() => {'tp': tp, 'uid': uid};
}

class txxYwQbvnpJj {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tOdHlga9TF1? linkMsg;

  const txxYwQbvnpJj({this.dest, this.priority, this.liveId, this.linkMsg});

  factory txxYwQbvnpJj.fromJson(Map<String, dynamic> pQKXc1EyKHjb) =>
      txxYwQbvnpJj(
        dest: pQKXc1EyKHjb[_obfStr(<int>[
          127,
          14,
          4,
          125,
          56,
          207,
          240,
          238,
          243,
          225,
          71,
          249
        ], <int>[
          164,
          108,
          33,
          132
        ], <int>[
          27,
          167,
          205,
          137,
          79,
          51,
          3,
          247,
          70,
          226,
          208,
          15,
          191,
          235,
          63,
          25
        ])] as int?,
        priority: pQKXc1EyKHjb[_obfStr(<int>[
          16,
          153,
          129,
          6,
          160,
          240,
          216,
          147,
          224,
          145,
          82,
          105
        ], <int>[
          59,
          8,
          181,
          20,
          240,
          185,
          21,
          208
        ], <int>[
          204,
          56,
          4,
          12,
          116,
          118,
          77,
          231,
          124,
          110,
          82,
          200,
          248,
          209,
          238,
          215
        ])] as int?,
        liveId: pQKXc1EyKHjb[_obfStr(<int>[
          156,
          80,
          241,
          203,
          55,
          244,
          45,
          184,
          74,
          124,
          1,
          179
        ], <int>[
          218,
          237,
          160,
          169,
          2,
          49,
          20
        ], <int>[
          218,
          102,
          109,
          76,
          3,
          4,
          99,
          133,
          134,
          130,
          48,
          66,
          210,
          78,
          100,
          189
        ])]
            ?.toString(),
        linkMsg: pQKXc1EyKHjb[_obfStr(<int>[
                  168,
                  147,
                  156,
                  153,
                  210,
                  54,
                  7,
                  127,
                  150,
                  192,
                  3,
                  235
                ], <int>[
                  145,
                  113,
                  56,
                  139,
                  157,
                  55,
                  10,
                  12
                ], <int>[
                  125,
                  12,
                  10,
                  203,
                  157,
                  98,
                  141,
                  215,
                  154,
                  226,
                  157,
                  15,
                  23,
                  117,
                  190,
                  27
                ])] ==
                null
            ? null
            : tOdHlga9TF1.fromJson(pQKXc1EyKHjb[_obfStr(<int>[
                0,
                230,
                120,
                198,
                24,
                144,
                95,
                106,
                162,
                245,
                164,
                241
              ], <int>[
                164,
                115,
                117,
                148,
                169,
                153,
                159,
                73
              ], <int>[
                49,
                191,
                222,
                203,
                222,
                146,
                61,
                173,
                25,
                131,
                109,
                131,
                209,
                214,
                232,
                160
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tOdHlga9TF1 {
  final String? tp; // 'send_wishlist_gift_pop'
  final tKGLxybBtUcR? giftInfo;
  const tOdHlga9TF1({this.tp, this.giftInfo});

  factory tOdHlga9TF1.fromJson(Map<String, dynamic> pHATiCbZyLAZ) =>
      tOdHlga9TF1(
        tp: pHATiCbZyLAZ[_obfStr(<int>[
          85,
          52,
          245,
          212,
          2,
          252,
          240,
          203,
          225,
          75,
          232,
          70
        ], <int>[
          161,
          247
        ], <int>[
          16,
          80,
          17,
          14,
          148,
          251,
          240,
          83,
          228,
          250,
          6,
          53,
          206,
          14,
          30,
          239
        ])]
            ?.toString(),
        giftInfo: pHATiCbZyLAZ[_obfStr(<int>[
                  211,
                  181,
                  192,
                  55,
                  104,
                  240,
                  15,
                  48,
                  197,
                  250,
                  29,
                  169
                ], <int>[
                  168,
                  239,
                  18,
                  123,
                  4,
                  50,
                  241,
                  141,
                  51
                ], <int>[
                  209,
                  21,
                  112,
                  238,
                  137,
                  254,
                  27,
                  211,
                  120,
                  164,
                  7,
                  111,
                  161,
                  144,
                  157,
                  100
                ])] ==
                null
            ? null
            : tKGLxybBtUcR.fromJson(pHATiCbZyLAZ[_obfStr(<int>[
                233,
                10,
                41,
                228,
                3,
                64,
                161,
                9,
                109,
                167,
                225,
                100
              ], <int>[
                213,
                117,
                6,
                122,
                145,
                65,
                124,
                161,
                195
              ], <int>[
                166,
                218,
                86,
                69,
                38,
                123,
                82,
                224,
                239,
                119,
                57,
                151,
                8,
                91,
                29,
                159
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {'tp': tp, 'gift_info': giftInfo?.toJson()};
}

class tKGLxybBtUcR {
  final int? busiType;
  final int? giftAttr;
  final String? giftPic;
  final int? giftType;
  final tjNblob83n0k? giftName;
  final int? iconId;
  final int? id;
  final num? price;
  final int? resId;
  final int? status;
  final List<dynamic>? vipConf;

  const tKGLxybBtUcR({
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

  factory tKGLxybBtUcR.fromJson(Map<String, dynamic> pS3vYL95ZDab) =>
      tKGLxybBtUcR(
        busiType: pS3vYL95ZDab[_obfStr(<int>[
          138,
          210,
          73,
          152,
          55,
          142,
          180,
          119,
          41,
          29,
          182,
          50
        ], <int>[
          200,
          244,
          128,
          14,
          227,
          47,
          141,
          233,
          184
        ], <int>[
          61,
          185,
          150,
          195,
          68,
          181,
          178,
          38,
          94,
          135,
          120,
          54,
          181,
          69,
          57,
          70
        ])] as int?,
        giftAttr: pS3vYL95ZDab[_obfStr(<int>[
          225,
          202,
          133,
          226,
          138,
          2,
          170,
          113,
          172,
          105,
          68,
          103
        ], <int>[
          245,
          139,
          33,
          55,
          134,
          26,
          217,
          156,
          43
        ], <int>[
          47,
          16,
          43,
          131,
          76,
          1,
          88,
          194,
          232,
          176,
          8,
          96,
          120,
          169,
          157,
          206
        ])] as int?,
        giftPic: pS3vYL95ZDab[_obfStr(<int>[
          181,
          1,
          152,
          84,
          166,
          113,
          183,
          38,
          149,
          230,
          206,
          139
        ], <int>[
          25,
          71,
          205,
          252,
          146,
          213,
          29,
          221
        ], <int>[
          187,
          247,
          224,
          177,
          188,
          230,
          35,
          171,
          123,
          235,
          16,
          119,
          56,
          146,
          246,
          40
        ])]
            ?.toString(),
        giftType: pS3vYL95ZDab[_obfStr(<int>[
          167,
          33,
          110,
          76,
          210,
          147,
          75,
          17,
          221,
          160,
          216,
          97
        ], <int>[
          123,
          228,
          144,
          241,
          185,
          94,
          104,
          246,
          103
        ], <int>[
          105,
          103,
          108,
          129,
          64,
          132,
          47,
          112,
          179,
          160,
          92,
          68,
          188,
          60,
          246,
          211
        ])] as int?,
        giftName: pS3vYL95ZDab[_obfStr(<int>[94, 26, 54, 171, 86, 113, 230, 217, 201, 223, 207, 232], <int>[233, 100, 18, 192, 75, 227, 235, 178, 123], <int>[17, 218, 78, 186, 207, 169, 170, 74, 0, 156, 44, 176, 24, 153, 168, 119])] == null
            ? null
            : tjNblob83n0k.fromJson((pS3vYL95ZDab[_obfStr(<int>[
                203,
                176,
                45,
                220,
                59,
                8,
                173,
                105,
                113,
                112,
                63,
                141
              ], <int>[
                69,
                88,
                208,
                64,
                176,
                68,
                5,
                149,
                70
              ], <int>[
                243,
                242,
                109,
                173,
                47,
                233,
                184,
                187,
                83,
                97,
                149,
                205,
                193,
                219,
                198,
                121
              ])] as Map<String, dynamic>)[_obfStr(
                <int>[49, 7, 107, 8, 167, 2, 115, 33, 128, 126, 17, 149],
                <int>[85, 54, 66, 189, 188, 0, 138, 25, 147],
                <int>[67, 49, 139, 101, 178, 190, 20, 155, 246, 23, 217, 5, 136, 91, 153, 142])] as Map<String, dynamic>),
        iconId: pS3vYL95ZDab[_obfStr(<int>[
          108,
          55,
          34,
          59,
          215,
          74,
          114,
          246,
          234,
          39,
          45,
          67
        ], <int>[
          11,
          154,
          145,
          67,
          201,
          236,
          47
        ], <int>[
          49,
          230,
          186,
          68,
          226,
          42,
          84,
          102,
          125,
          33,
          243,
          89,
          134,
          54,
          190,
          95
        ])] as int?,
        id: pS3vYL95ZDab[_obfStr(<int>[
          240,
          198,
          120,
          113,
          176,
          94,
          0,
          208,
          254,
          200,
          8,
          185
        ], <int>[
          192,
          147
        ], <int>[
          94,
          206,
          172,
          181,
          40,
          207,
          220,
          50,
          234,
          167,
          95,
          93,
          35,
          213,
          158,
          121
        ])] as int?,
        price: pS3vYL95ZDab[_obfStr(<int>[
          212,
          40,
          207,
          201,
          165,
          54,
          175,
          81,
          7,
          98,
          79,
          236
        ], <int>[
          139,
          176,
          249,
          2,
          175
        ], <int>[
          221,
          221,
          249,
          54,
          33,
          21,
          203,
          249,
          242,
          133,
          172,
          226,
          91,
          26,
          9,
          46
        ])] as num?,
        resId: pS3vYL95ZDab[_obfStr(<int>[
          3,
          150,
          42,
          190,
          47,
          21,
          99,
          49,
          29,
          158,
          43,
          133
        ], <int>[
          157,
          182,
          252,
          199,
          40,
          187
        ], <int>[
          84,
          231,
          149,
          87,
          75,
          112,
          73,
          11,
          143,
          241,
          13,
          178,
          177,
          139,
          99,
          54
        ])] as int?,
        status: pS3vYL95ZDab[_obfStr(<int>[
          215,
          236,
          185,
          4,
          104,
          9,
          248,
          81,
          22,
          9,
          152,
          109
        ], <int>[
          62,
          12,
          75,
          4,
          79,
          138
        ], <int>[
          228,
          139,
          212,
          33,
          65,
          214,
          190,
          236,
          247,
          210,
          188,
          251,
          216,
          185,
          90,
          182
        ])] as int?,
        vipConf: (pS3vYL95ZDab[_obfStr(<int>[
          171,
          165,
          170,
          57,
          136,
          90,
          175,
          221,
          60,
          57,
          147,
          172
        ], <int>[
          143,
          70,
          35,
          172,
          111,
          37,
          157,
          38
        ], <int>[
          145,
          80,
          131,
          56,
          81,
          158,
          249,
          53,
          78,
          171,
          170,
          46,
          233,
          73,
          46,
          78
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
