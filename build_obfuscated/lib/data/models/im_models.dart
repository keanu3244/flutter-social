// IM 相关数据模型（由 TS 接口转为 Dart）
// 说明：字段尽量与后端返回保持一致，均为可选，便于兼容

import 'user_models.dart';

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

// 获取快捷语返回数据
class tKvJlHFlQL7 {
  // 其它动态键值：任意 key -> 文本数组
  final Map<String, List<String>> entries;
  final List<String>? hiText;
  final List<String>? enText;
  final List<String>? arText;

  const tKvJlHFlQL7({
    required this.entries,
    this.hiText,
    this.enText,
    this.arText,
  });

  factory tKvJlHFlQL7.fromJson(Map<String, dynamic> puYWWPLMUBT) {
    final lNYP4VFy2NI = <String, List<String>>{};
    for (final e in puYWWPLMUBT.entries) {
      final ln5Vccc9ClrG = e.value;
      if (ln5Vccc9ClrG is List) {
        lNYP4VFy2NI[e.key] =
            ln5Vccc9ClrG.map((p81jjvScKmp) => p81jjvScKmp.toString()).toList();
      }
    }
    return tKvJlHFlQL7(
      entries: lNYP4VFy2NI,
      hiText: (puYWWPLMUBT[_obfStr(<int>[
        152,
        46,
        155,
        20,
        16,
        73,
        248,
        114,
        230,
        14,
        178,
        25
      ], <int>[
        121,
        78,
        63,
        48,
        221,
        57,
        27
      ], <int>[
        199,
        34,
        26,
        95,
        84,
        146,
        40,
        8,
        6,
        173,
        46,
        93,
        110,
        231,
        14,
        161
      ])] as List?)
          ?.map((pzHjhZDd0FG) => pzHjhZDd0FG.toString())
          .toList(),
      enText: (puYWWPLMUBT[_obfStr(<int>[
        141,
        16,
        109,
        142,
        134,
        186,
        103,
        232,
        91,
        80,
        95,
        177
      ], <int>[
        103,
        93,
        251,
        144,
        181,
        214,
        55
      ], <int>[
        90,
        78,
        16,
        144,
        107,
        165,
        182,
        45,
        231,
        159,
        30,
        32,
        162,
        106,
        232,
        88
      ])] as List?)
          ?.map((pd7nZZbsAYms) => pd7nZZbsAYms.toString())
          .toList(),
      arText: (puYWWPLMUBT[_obfStr(<int>[
        154,
        203,
        105,
        63,
        102,
        171,
        51,
        173,
        146,
        182,
        172,
        141
      ], <int>[
        213,
        123,
        225,
        89,
        129,
        218,
        153
      ], <int>[
        246,
        168,
        11,
        53,
        54,
        70,
        65,
        128,
        54,
        192,
        190,
        115,
        124,
        143,
        98,
        37
      ])] as List?)
          ?.map((pZnuanbFs6K2) => pZnuanbFs6K2.toString())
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

class tgjjYzbkenbC {
  final int? num;
  const tgjjYzbkenbC({this.num});

  factory tgjjYzbkenbC.fromJson(Map<String, dynamic> pjkYOiUDuAbb) =>
      tgjjYzbkenbC(
          num: pjkYOiUDuAbb[_obfStr(<int>[
        215,
        8,
        215,
        8,
        55,
        221,
        248,
        86,
        21,
        79,
        74,
        193
      ], <int>[
        158,
        1,
        189
      ], <int>[
        57,
        113,
        29,
        215,
        71,
        71,
        233,
        222,
        130,
        143,
        153,
        35,
        21,
        129,
        236,
        34
      ])] as int?);

  Map<String, dynamic> toJson() => {'num': num};
}

// 会话是否有更多（1 有更多 0 没有更多）
enum eIzqXtcLMho5 {
  evQIk2fb8ViIr(1),
  eviAEhtcjQpAz(0);

  final int value;
  const eIzqXtcLMho5(this.value);

  static eIzqXtcLMho5? fromJson(dynamic pNif6HbpDBgK) {
    if (pNif6HbpDBgK is int) {
      return pNif6HbpDBgK == 1
          ? eIzqXtcLMho5.evQIk2fb8ViIr
          : eIzqXtcLMho5.eviAEhtcjQpAz;
    }
    return null;
  }
}

class tyn20WeTBkjb {
  final List<tDFXIgbRSL27>? contacts;
  final eIzqXtcLMho5? hasMore;
  final int? nextBusType;
  final int? nextVersionId;

  const tyn20WeTBkjb({
    this.contacts,
    this.hasMore,
    this.nextBusType,
    this.nextVersionId,
  });

  factory tyn20WeTBkjb.fromJson(Map<String, dynamic> pqJpDkctGetD) =>
      tyn20WeTBkjb(
        contacts: (pqJpDkctGetD[_obfStr(<int>[
          243,
          96,
          43,
          183,
          28,
          222,
          174,
          208,
          18,
          22,
          81,
          161
        ], <int>[
          220,
          33,
          157,
          59,
          46,
          70,
          54,
          20
        ], <int>[
          116,
          164,
          251,
          128,
          235,
          107,
          247,
          73,
          138,
          169,
          121,
          121,
          159,
          244,
          182,
          37
        ])] as List?)
            ?.map((p2jSRT5RBI1) =>
                tDFXIgbRSL27.fromJson(p2jSRT5RBI1 as Map<String, dynamic>))
            .toList(),
        hasMore: eIzqXtcLMho5.fromJson(pqJpDkctGetD[_obfStr(<int>[
          198,
          179,
          1,
          159,
          211,
          239,
          105,
          143,
          248,
          185,
          90,
          215
        ], <int>[
          251,
          127,
          191,
          106,
          174,
          173,
          155,
          141
        ], <int>[
          159,
          121,
          202,
          9,
          199,
          191,
          42,
          10,
          48,
          88,
          102,
          95,
          101,
          55,
          4,
          115
        ])]),
        nextBusType: pqJpDkctGetD[_obfStr(<int>[
          6,
          240,
          93,
          214,
          86,
          228,
          250,
          239,
          240,
          3,
          65,
          12
        ], <int>[
          100,
          57,
          12,
          105,
          123,
          121,
          97,
          162,
          75,
          179,
          166,
          20,
          7
        ], <int>[
          223,
          48,
          94,
          67,
          171,
          88,
          218,
          243,
          85,
          236,
          123,
          218,
          158,
          80,
          181,
          184
        ])] as int?,
        nextVersionId: pqJpDkctGetD[_obfStr(<int>[
          76,
          253,
          220,
          139,
          13,
          234,
          92,
          63,
          176,
          192,
          194,
          86
        ], <int>[
          3,
          39,
          136,
          95,
          111,
          240,
          13,
          186,
          150,
          149,
          94,
          199,
          227,
          189,
          89
        ], <int>[
          67,
          173,
          192,
          102,
          97,
          177,
          145,
          49,
          151,
          165,
          54,
          57,
          254,
          253,
          1,
          137
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'contacts':
            contacts?.map((pYUAJBbXPpIl) => pYUAJBbXPpIl.toJson()).toList(),
        'has_more': hasMore?.value,
        'next_bus_type': nextBusType,
        'next_version_id': nextVersionId,
      };
}

class ti8PQzxoZchb {
  final List<tzCnFmcD1pVR>? list;
  final int? hasMore; // 1 有更多 0 没有更多
  final int? nextVersionId;

  const ti8PQzxoZchb({this.list, this.hasMore, this.nextVersionId});

  factory ti8PQzxoZchb.fromJson(Map<String, dynamic> pnwjsrczHw1cb) =>
      ti8PQzxoZchb(
        list: (pnwjsrczHw1cb[_obfStr(<int>[
          92,
          225,
          10,
          143,
          254,
          25,
          63,
          252,
          98,
          123,
          147,
          17
        ], <int>[
          47,
          241,
          146,
          230
        ], <int>[
          146,
          106,
          21,
          62,
          229,
          83,
          243,
          233,
          249,
          198,
          77,
          89,
          31,
          96,
          104,
          233
        ])] as List?)
            ?.map((p2cWu3BbbSk) =>
                tzCnFmcD1pVR.fromJson(p2cWu3BbbSk as Map<String, dynamic>))
            .toList(),
        hasMore: pnwjsrczHw1cb[_obfStr(<int>[
          3,
          102,
          227,
          223,
          29,
          73,
          182,
          54,
          70,
          167,
          216,
          20
        ], <int>[
          76,
          192,
          147,
          103,
          0,
          125,
          78,
          102
        ], <int>[
          134,
          222,
          190,
          123,
          22,
          167,
          6,
          148,
          99,
          69,
          20,
          207,
          178,
          133,
          212,
          181
        ])] as int?,
        nextVersionId: pnwjsrczHw1cb[_obfStr(<int>[
          20,
          46,
          217,
          198,
          150,
          8,
          187,
          238,
          108,
          165,
          96,
          113
        ], <int>[
          109,
          49,
          6,
          225,
          178,
          207,
          113,
          127,
          171,
          72,
          227,
          151,
          23,
          152,
          80
        ], <int>[
          75,
          202,
          224,
          101,
          115,
          250,
          211,
          47,
          40,
          129,
          104,
          254,
          74,
          62,
          52,
          34
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'list': list?.map((p7xqCocFiiQy) => p7xqCocFiiQy.toJson()).toList(),
        'has_more': hasMore,
        'next_version_id': nextVersionId,
      };
}

// 1 单聊 2 群聊
enum e7pdG6nqlPz {
  evrzBI0bdLacbb(1),
  evTXXiqb75eop(2);

  final int value;
  const e7pdG6nqlPz(this.value);

  static e7pdG6nqlPz? fromJson(dynamic p0sC62qyAhK) {
    if (p0sC62qyAhK is int) {
      return p0sC62qyAhK == 2
          ? e7pdG6nqlPz.evTXXiqb75eop
          : e7pdG6nqlPz.evrzBI0bdLacbb;
    }
    return null;
  }
}

class tDFXIgbRSL27 {
  final int? contactId;
  final e7pdG6nqlPz? contactType;
  final int? contactBusType;
  final tIGBGl355j8? peerUser;
  final int? versionId;
  final int? updateTime;
  final int? updateTimeMs;
  final tzCnFmcD1pVR? lastMsg;
  final int? unreadGiftCount;
  final int? unreadCount;
  final String? unreadContent;
  final bool? isOfficial;

  const tDFXIgbRSL27({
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

  factory tDFXIgbRSL27.fromJson(Map<String, dynamic> pSrBQibDnKWq) =>
      tDFXIgbRSL27(
        contactId: pSrBQibDnKWq[_obfStr(<int>[
          213,
          154,
          202,
          41,
          21,
          231,
          7,
          31,
          9,
          65,
          24,
          122
        ], <int>[
          184,
          206,
          193,
          35,
          41,
          187,
          123,
          42,
          194,
          137
        ], <int>[
          223,
          171,
          215,
          135,
          88,
          55,
          34,
          121,
          99,
          115,
          22,
          14,
          140,
          220,
          17,
          13
        ])] as int?,
        contactType: e7pdG6nqlPz.fromJson(pSrBQibDnKWq[_obfStr(<int>[
          57,
          26,
          118,
          57,
          181,
          119,
          201,
          81,
          106,
          113,
          174,
          205
        ], <int>[
          197,
          57,
          62,
          92,
          84,
          116,
          52,
          70,
          210,
          159,
          158,
          200
        ], <int>[
          113,
          207,
          231,
          99,
          189,
          49,
          146,
          99,
          71,
          52,
          10,
          36,
          207,
          116,
          197,
          137
        ])]),
        contactBusType: pSrBQibDnKWq[_obfStr(<int>[
          58,
          22,
          243,
          65,
          110,
          197,
          151,
          46,
          87,
          37,
          78,
          221
        ], <int>[
          255,
          187,
          28,
          77,
          136,
          196,
          252,
          170,
          104,
          188,
          153,
          242,
          77,
          39,
          23,
          9
        ], <int>[
          38,
          188,
          132,
          109,
          209,
          112,
          189,
          152,
          46,
          202,
          224,
          9,
          218,
          51,
          212,
          17
        ])] as int?,
        peerUser: pSrBQibDnKWq[_obfStr(<int>[
                  85,
                  238,
                  239,
                  118,
                  92,
                  190,
                  21,
                  63,
                  51,
                  142,
                  158,
                  205
                ], <int>[
                  17,
                  210,
                  198,
                  112,
                  82,
                  125,
                  15,
                  55,
                  251
                ], <int>[
                  15,
                  32,
                  237,
                  53,
                  23,
                  243,
                  226,
                  129,
                  128,
                  192,
                  213,
                  97,
                  231,
                  224,
                  42,
                  13
                ])] ==
                null
            ? null
            : tIGBGl355j8.fromJson(pSrBQibDnKWq[_obfStr(<int>[
                241,
                187,
                81,
                74,
                165,
                13,
                38,
                80,
                76,
                20,
                101,
                31
              ], <int>[
                175,
                247,
                240,
                70,
                99,
                145,
                193,
                91,
                51
              ], <int>[
                194,
                0,
                166,
                173,
                190,
                35,
                16,
                182,
                23,
                195,
                164,
                26,
                112,
                157,
                225,
                196
              ])] as Map<String, dynamic>),
        versionId: pSrBQibDnKWq[_obfStr(<int>[
          5,
          161,
          254,
          128,
          123,
          247,
          96,
          132,
          140,
          114,
          255,
          30
        ], <int>[
          220,
          212,
          166,
          249,
          242,
          57,
          178,
          192,
          232,
          199
        ], <int>[
          111,
          115,
          19,
          141,
          45,
          199,
          7,
          143,
          30,
          39,
          215,
          241,
          14,
          136,
          117,
          47
        ])] as int?,
        updateTime: pSrBQibDnKWq[_obfStr(<int>[
          43,
          96,
          223,
          65,
          211,
          201,
          219,
          141,
          124,
          50,
          139,
          45
        ], <int>[
          219,
          225,
          154,
          12,
          185,
          7,
          118,
          92,
          88,
          207,
          255
        ], <int>[
          253,
          247,
          82,
          114,
          40,
          181,
          44,
          163,
          6,
          134,
          228,
          237,
          77,
          166,
          254,
          111
        ])] as int?,
        updateTimeMs: pSrBQibDnKWq[_obfStr(<int>[
          132,
          179,
          16,
          32,
          253,
          146,
          181,
          180,
          245,
          225,
          248,
          34
        ], <int>[
          123,
          140,
          53,
          107,
          143,
          172,
          171,
          134,
          187,
          29,
          44,
          91,
          197,
          213
        ], <int>[
          34,
          100,
          27,
          240,
          40,
          29,
          117,
          87,
          242,
          155,
          123,
          81,
          90,
          255,
          152,
          0
        ])] as int?,
        lastMsg: pSrBQibDnKWq[_obfStr(<int>[
                  233,
                  229,
                  221,
                  99,
                  43,
                  204,
                  95,
                  42,
                  128,
                  216,
                  177,
                  254
                ], <int>[
                  210,
                  144,
                  30,
                  70,
                  240,
                  113,
                  93,
                  209
                ], <int>[
                  183,
                  95,
                  127,
                  187,
                  186,
                  163,
                  81,
                  202,
                  167,
                  87,
                  197,
                  134,
                  255,
                  7,
                  163,
                  111
                ])] ==
                null
            ? null
            : tzCnFmcD1pVR.fromJson(pSrBQibDnKWq[_obfStr(<int>[
                117,
                7,
                163,
                164,
                70,
                162,
                114,
                37,
                107,
                84,
                217,
                0
              ], <int>[
                174,
                90,
                85,
                90,
                183,
                43,
                12,
                227
              ], <int>[
                76,
                166,
                242,
                119,
                146,
                0,
                223,
                193,
                17,
                185,
                39,
                137,
                172,
                102,
                134,
                85
              ])] as Map<String, dynamic>),
        unreadGiftCount: pSrBQibDnKWq[_obfStr(<int>[
          208,
          148,
          238,
          161,
          66,
          195,
          153,
          179,
          88,
          72,
          126,
          207
        ], <int>[
          50,
          243,
          59,
          234,
          211,
          190,
          132,
          185,
          110,
          158,
          211,
          62,
          251,
          60,
          217,
          23,
          99
        ], <int>[
          178,
          152,
          255,
          14,
          244,
          236,
          114,
          250,
          163,
          140,
          168,
          49,
          161,
          117,
          5,
          224
        ])] as int?,
        unreadCount: pSrBQibDnKWq[_obfStr(<int>[
          23,
          58,
          173,
          114,
          61,
          159,
          57,
          143,
          51,
          221,
          204,
          227
        ], <int>[
          88,
          158,
          117,
          114,
          22,
          250,
          138,
          95,
          73,
          99,
          21,
          83
        ], <int>[
          47,
          17,
          130,
          154,
          230,
          122,
          86,
          205,
          158,
          116,
          248,
          52,
          62,
          168,
          49,
          69
        ])] as int?,
        unreadContent: pSrBQibDnKWq[_obfStr(<int>[
          25,
          94,
          76,
          170,
          110,
          74,
          33,
          169,
          173,
          123,
          124,
          134
        ], <int>[
          113,
          166,
          174,
          145,
          102,
          46,
          167,
          71,
          68,
          109,
          68,
          4,
          2,
          254
        ], <int>[
          175,
          102,
          144,
          52,
          186,
          94,
          109,
          95,
          92,
          35,
          60,
          181,
          136,
          139,
          209,
          42
        ])]
            ?.toString(),
        isOfficial: pSrBQibDnKWq[_obfStr(<int>[
          195,
          1,
          91,
          169,
          51,
          185,
          133,
          181,
          104,
          56,
          110,
          183
        ], <int>[
          192,
          194,
          240,
          158,
          98,
          198,
          164,
          187,
          138,
          110,
          217
        ], <int>[
          80,
          211,
          34,
          13,
          6,
          159,
          19,
          138,
          123,
          219,
          198,
          225,
          196,
          8,
          46,
          90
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
enum er5m1ucedQMj {
  evgqZekbnnsW2(1),
  ev30aI4Tlr68(2),
  evi2YOM0gHjk(3),
  ev4cJ71vS4LI(4),
  evb5zKUIlefR(5),
  evYhlzxEYt9K(6),
  evv085qbK6aIF(7),
  evMyxflb06fzW(8),
  ev2RClCbb6MMy(9),
  evnfDVNbtV9OX(10),
  evQL8CXbPTiWU(11);

  final int value;
  const er5m1ucedQMj(this.value);
  static er5m1ucedQMj? fromJson(dynamic pbCHftb8BZit) {
    if (pbCHftb8BZit is int) {
      return er5m1ucedQMj.values.firstWhere(
        (p5e8w6bgrfAp) => p5e8w6bgrfAp.value == pbCHftb8BZit,
        orElse: () => er5m1ucedQMj.evgqZekbnnsW2,
      );
    }
    return null;
  }
}

class tzCnFmcD1pVR {
  final int? contactId;
  final tH7Pkmcf9h2bb? sendUser;
  final int? senderUid;
  final tVpFkNr4kpdb? content;
  final tlnzPgFk8y5? meta;
  final bool? showRewardInfo;
  final num? diamondPrice;
  final String? liveId;
  final int? createTime;
  final int? createTimeMs;
  final int? msgId;
  final er5m1ucedQMj? msgType;
  final int? peerUid;
  final int? receiverUid;
  final int? updateTime;
  final int? updateTimeMs;

  const tzCnFmcD1pVR({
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

  factory tzCnFmcD1pVR.fromJson(Map<String, dynamic> pU3TGvEkP83) =>
      tzCnFmcD1pVR(
        contactId: pU3TGvEkP83[_obfStr(<int>[
          7,
          14,
          235,
          16,
          39,
          152,
          42,
          31,
          189,
          237,
          187,
          133
        ], <int>[
          3,
          149,
          58,
          186,
          69,
          128,
          122,
          78,
          189,
          168
        ], <int>[
          225,
          208,
          158,
          33,
          228,
          30,
          241,
          223,
          126,
          248,
          207,
          232,
          174,
          78,
          70,
          12
        ])] as int?,
        sendUser: pU3TGvEkP83[_obfStr(<int>[
                  47,
                  242,
                  118,
                  167,
                  243,
                  174,
                  55,
                  151,
                  114,
                  213,
                  206,
                  214
                ], <int>[
                  74,
                  237,
                  175,
                  160,
                  183,
                  178,
                  26,
                  192,
                  170
                ], <int>[
                  190,
                  155,
                  224,
                  12,
                  66,
                  88,
                  254,
                  210,
                  219,
                  123,
                  68,
                  238,
                  220,
                  189,
                  82,
                  4
                ])] ==
                null
            ? null
            : tH7Pkmcf9h2bb.fromJson(pU3TGvEkP83[_obfStr(<int>[
                182,
                144,
                117,
                24,
                2,
                240,
                231,
                32,
                171,
                126,
                192,
                74
              ], <int>[
                209,
                69,
                52,
                217,
                179,
                24,
                115,
                221,
                109
              ], <int>[
                161,
                187,
                145,
                195,
                19,
                121,
                228,
                9,
                79,
                13,
                73,
                35,
                32,
                152,
                184,
                198
              ])] as Map<String, dynamic>),
        senderUid: pU3TGvEkP83[_obfStr(<int>[
          53,
          109,
          230,
          183,
          41,
          52,
          112,
          188,
          18,
          230,
          91,
          249
        ], <int>[
          128,
          109,
          160,
          9,
          61,
          227,
          13,
          146,
          62,
          133
        ], <int>[
          56,
          66,
          47,
          159,
          105,
          116,
          117,
          234,
          141,
          245,
          119,
          224,
          76,
          56,
          255,
          119
        ])] as int?,
        content: pU3TGvEkP83[_obfStr(<int>[
                  244,
                  76,
                  209,
                  107,
                  7,
                  165,
                  223,
                  60,
                  48,
                  241,
                  203,
                  81
                ], <int>[
                  104,
                  114,
                  98,
                  92,
                  38,
                  187,
                  190
                ], <int>[
                  202,
                  63,
                  148,
                  110,
                  9,
                  203,
                  9,
                  139,
                  49,
                  109,
                  161,
                  253,
                  127,
                  27,
                  49,
                  240
                ])] ==
                null
            ? null
            : tVpFkNr4kpdb.fromJson(pU3TGvEkP83[_obfStr(<int>[
                225,
                9,
                100,
                114,
                159,
                187,
                225,
                204,
                192,
                134,
                58,
                25
              ], <int>[
                152,
                111,
                87,
                229,
                71,
                77,
                249
              ], <int>[
                50,
                193,
                21,
                154,
                54,
                229,
                57,
                0,
                129,
                221,
                64,
                108,
                126,
                10,
                170,
                255
              ])] as Map<String, dynamic>),
        meta: pU3TGvEkP83[_obfStr(<int>[
                  99,
                  20,
                  3,
                  121,
                  119,
                  170,
                  96,
                  84,
                  47,
                  64,
                  252,
                  161
                ], <int>[
                  243,
                  64,
                  34,
                  159
                ], <int>[
                  127,
                  105,
                  70,
                  19,
                  171,
                  166,
                  96,
                  137,
                  250,
                  223,
                  126,
                  67,
                  46,
                  200,
                  150,
                  203
                ])] ==
                null
            ? null
            : tlnzPgFk8y5.fromJson(pU3TGvEkP83[_obfStr(<int>[
                12,
                237,
                162,
                83,
                68,
                253,
                171,
                210,
                246,
                4,
                136,
                119
              ], <int>[
                115,
                121,
                252,
                149
              ], <int>[
                22,
                95,
                189,
                28,
                20,
                67,
                66,
                212,
                94,
                153,
                73,
                166,
                177,
                248,
                94,
                94
              ])] as Map<String, dynamic>),
        showRewardInfo: pU3TGvEkP83[_obfStr(<int>[
          87,
          77,
          133,
          208,
          194,
          212,
          147,
          85,
          84,
          108,
          247,
          3
        ], <int>[
          109,
          3,
          86,
          72,
          227,
          69,
          42,
          13,
          97,
          234,
          153,
          44,
          99,
          253,
          235,
          145
        ], <int>[
          209,
          202,
          193,
          107,
          55,
          14,
          140,
          119,
          199,
          101,
          243,
          129,
          229,
          212,
          207,
          110
        ])] as bool?,
        diamondPrice: pU3TGvEkP83[_obfStr(<int>[
          218,
          197,
          55,
          171,
          248,
          124,
          9,
          122,
          125,
          29,
          244,
          154
        ], <int>[
          191,
          174,
          106,
          32,
          224,
          67,
          7,
          126,
          7,
          129,
          37,
          72,
          57
        ], <int>[
          76,
          31,
          139,
          132,
          187,
          42,
          149,
          61,
          64,
          72,
          54,
          78,
          50,
          185,
          249,
          158
        ])] as num?,
        liveId: pU3TGvEkP83[_obfStr(<int>[
          165,
          217,
          233,
          50,
          147,
          136,
          101,
          1,
          252,
          76,
          150,
          197
        ], <int>[
          166,
          48,
          248,
          55,
          32,
          195,
          125
        ], <int>[
          13,
          232,
          224,
          198,
          211,
          152,
          172,
          220,
          61,
          129,
          244,
          129,
          110,
          227,
          237,
          16
        ])]
            ?.toString(),
        createTime: pU3TGvEkP83[_obfStr(<int>[
          58,
          59,
          70,
          126,
          104,
          28,
          182,
          129,
          216,
          252,
          205,
          153
        ], <int>[
          39,
          199,
          237,
          100,
          151,
          168,
          171,
          19,
          91,
          65,
          226
        ], <int>[
          228,
          128,
          53,
          80,
          104,
          128,
          74,
          202,
          46,
          113,
          172,
          84,
          196,
          187,
          144,
          64
        ])] as int?,
        createTimeMs: pU3TGvEkP83[_obfStr(<int>[
          237,
          133,
          233,
          142,
          21,
          102,
          103,
          167,
          241,
          65,
          8,
          132
        ], <int>[
          166,
          220,
          9,
          176,
          201,
          85,
          230,
          254,
          1,
          42,
          247,
          248,
          99,
          3
        ], <int>[
          61,
          43,
          68,
          115,
          245,
          202,
          193,
          121,
          27,
          101,
          43,
          211,
          14,
          241,
          65,
          229
        ])] as int?,
        msgId: pU3TGvEkP83[_obfStr(<int>[
          84,
          24,
          147,
          94,
          235,
          62,
          93,
          139,
          227,
          155,
          172,
          116
        ], <int>[
          97,
          116,
          78,
          121,
          251,
          209
        ], <int>[
          82,
          116,
          198,
          44,
          63,
          73,
          180,
          13,
          15,
          20,
          231,
          120,
          193,
          115,
          82,
          215
        ])] as int?,
        msgType: er5m1ucedQMj.fromJson(pU3TGvEkP83[_obfStr(<int>[
          185,
          98,
          123,
          104,
          196,
          160,
          19,
          230,
          89,
          220,
          207,
          148
        ], <int>[
          159,
          169,
          38,
          29,
          40,
          132,
          16,
          133
        ], <int>[
          12,
          150,
          137,
          141,
          3,
          192,
          129,
          162,
          18,
          215,
          169,
          230,
          157,
          183,
          88,
          242
        ])]),
        peerUid: pU3TGvEkP83[_obfStr(<int>[
          161,
          188,
          40,
          232,
          151,
          237,
          229,
          209,
          248,
          115,
          60,
          249
        ], <int>[
          106,
          11,
          142,
          132,
          188,
          115,
          245,
          111
        ], <int>[
          206,
          234,
          224,
          11,
          154,
          230,
          232,
          244,
          237,
          12,
          119,
          52,
          13,
          227,
          228,
          27
        ])] as int?,
        receiverUid: pU3TGvEkP83[_obfStr(<int>[
          202,
          110,
          59,
          82,
          17,
          119,
          41,
          136,
          58,
          43,
          243,
          48
        ], <int>[
          96,
          45,
          231,
          79,
          117,
          51,
          48,
          69,
          48,
          130,
          169,
          131
        ], <int>[
          200,
          85,
          242,
          38,
          95,
          149,
          102,
          2,
          202,
          100,
          66,
          42,
          15,
          233,
          169,
          207
        ])] as int?,
        updateTime: pU3TGvEkP83[_obfStr(<int>[
          142,
          202,
          57,
          25,
          156,
          16,
          236,
          247,
          243,
          206,
          125,
          38
        ], <int>[
          76,
          60,
          84,
          211,
          228,
          8,
          82,
          23,
          165,
          149,
          50
        ], <int>[
          182,
          198,
          198,
          233,
          34,
          195,
          130,
          63,
          66,
          96,
          128,
          150,
          129,
          173,
          158,
          227
        ])] as int?,
        updateTimeMs: pU3TGvEkP83[_obfStr(<int>[
          32,
          112,
          174,
          87,
          82,
          174,
          61,
          198,
          107,
          184,
          107,
          45
        ], <int>[
          218,
          210,
          49,
          16,
          124,
          101,
          86,
          150,
          7,
          167,
          114,
          240,
          192,
          189
        ], <int>[
          36,
          110,
          154,
          104,
          241,
          182,
          24,
          242,
          1,
          139,
          243,
          249,
          26,
          169,
          213,
          103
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

class tVpFkNr4kpdb {
  final tiBFcBNecWw? textContent;
  final t9AAPXonEFQ? imageContent;
  final t1u9UL29mAs? giftContent;
  final tlj94CgFzA4? audioContent;
  final t8pRHQ8qitgb? tipsContent;
  final tgB3wbcPSAcdb? cardContent;

  const tVpFkNr4kpdb({
    this.textContent,
    this.imageContent,
    this.giftContent,
    this.audioContent,
    this.tipsContent,
    this.cardContent,
  });

  factory tVpFkNr4kpdb.fromJson(Map<String, dynamic> pZ4IKMb6DOUp) =>
      tVpFkNr4kpdb(
        textContent: pZ4IKMb6DOUp[_obfStr(<int>[
                  77,
                  61,
                  113,
                  120,
                  220,
                  19,
                  66,
                  7,
                  68,
                  133,
                  54,
                  10
                ], <int>[
                  81,
                  134,
                  255,
                  140,
                  199,
                  107,
                  240,
                  41,
                  161,
                  152,
                  190,
                  184
                ], <int>[
                  72,
                  153,
                  83,
                  241,
                  219,
                  37,
                  143,
                  75,
                  40,
                  179,
                  200,
                  234,
                  132,
                  104,
                  92,
                  187
                ])] ==
                null
            ? null
            : tiBFcBNecWw.fromJson(pZ4IKMb6DOUp[_obfStr(<int>[
                146,
                189,
                69,
                223,
                222,
                115,
                46,
                161,
                10,
                115,
                115,
                8
              ], <int>[
                211,
                87,
                223,
                87,
                60,
                186,
                131,
                3,
                113,
                166,
                85,
                52
              ], <int>[
                212,
                246,
                138,
                219,
                153,
                85,
                130,
                95,
                35,
                200,
                90,
                61,
                174,
                157,
                248,
                34
              ])] as Map<String, dynamic>),
        imageContent: pZ4IKMb6DOUp[_obfStr(<int>[
                  101,
                  255,
                  239,
                  144,
                  229,
                  169,
                  152,
                  169,
                  192,
                  60,
                  48,
                  209
                ], <int>[
                  41,
                  152,
                  101,
                  126,
                  138,
                  171,
                  114,
                  216,
                  154,
                  174,
                  8,
                  243,
                  16
                ], <int>[
                  208,
                  72,
                  136,
                  11,
                  215,
                  1,
                  46,
                  195,
                  151,
                  196,
                  178,
                  63,
                  90,
                  188,
                  150,
                  155
                ])] ==
                null
            ? null
            : t9AAPXonEFQ.fromJson(pZ4IKMb6DOUp[_obfStr(<int>[
                30,
                243,
                118,
                9,
                244,
                35,
                155,
                242,
                93,
                87,
                189,
                125
              ], <int>[
                140,
                107,
                116,
                181,
                19,
                19,
                230,
                187,
                156,
                229,
                199,
                71,
                197
              ], <int>[
                38,
                115,
                179,
                42,
                1,
                100,
                72,
                82,
                82,
                156,
                44,
                99,
                223,
                42,
                86,
                119
              ])] as Map<String, dynamic>),
        giftContent: pZ4IKMb6DOUp[_obfStr(<int>[
                  214,
                  67,
                  122,
                  90,
                  112,
                  26,
                  123,
                  68,
                  91,
                  58,
                  168,
                  38
                ], <int>[
                  40,
                  117,
                  37,
                  229,
                  133,
                  186,
                  224,
                  242,
                  51,
                  202,
                  129,
                  30
                ], <int>[
                  106,
                  44,
                  84,
                  229,
                  68,
                  65,
                  70,
                  233,
                  40,
                  64,
                  247,
                  23,
                  45,
                  115,
                  9,
                  179
                ])] ==
                null
            ? null
            : t1u9UL29mAs.fromJson(pZ4IKMb6DOUp[_obfStr(<int>[
                35,
                114,
                204,
                223,
                104,
                96,
                4,
                102,
                240,
                98,
                246,
                7
              ], <int>[
                86,
                21,
                155,
                99,
                218,
                148,
                99,
                241,
                102,
                73,
                104,
                90
              ], <int>[
                126,
                82,
                4,
                151,
                90,
                238,
                193,
                10,
                72,
                245,
                112,
                90,
                196,
                210,
                194,
                167
              ])] as Map<String, dynamic>),
        audioContent: pZ4IKMb6DOUp[_obfStr(<int>[
                  39,
                  9,
                  190,
                  62,
                  153,
                  33,
                  124,
                  73,
                  174,
                  54,
                  238,
                  211
                ], <int>[
                  143,
                  116,
                  184,
                  73,
                  193,
                  124,
                  182,
                  168,
                  59,
                  70,
                  93,
                  175,
                  116
                ], <int>[
                  174,
                  24,
                  203,
                  27,
                  89,
                  40,
                  148,
                  117,
                  234,
                  190,
                  173,
                  232,
                  81,
                  156,
                  18,
                  254
                ])] ==
                null
            ? null
            : tlj94CgFzA4.fromJson(pZ4IKMb6DOUp[_obfStr(<int>[
                168,
                150,
                95,
                157,
                57,
                228,
                128,
                77,
                108,
                22,
                6,
                48
              ], <int>[
                182,
                35,
                123,
                92,
                122,
                184,
                148,
                171,
                227,
                178,
                59,
                19,
                9
              ], <int>[
                80,
                74,
                222,
                127,
                156,
                196,
                149,
                232,
                52,
                249,
                37,
                222,
                8,
                213,
                23,
                10
              ])] as Map<String, dynamic>),
        tipsContent: pZ4IKMb6DOUp[_obfStr(<int>[
                  181,
                  120,
                  227,
                  70,
                  50,
                  129,
                  61,
                  210,
                  139,
                  119,
                  98,
                  41
                ], <int>[
                  37,
                  99,
                  9,
                  102,
                  55,
                  103,
                  85,
                  130,
                  34,
                  128,
                  179,
                  73
                ], <int>[
                  229,
                  61,
                  44,
                  147,
                  229,
                  150,
                  173,
                  78,
                  135,
                  235,
                  186,
                  183,
                  7,
                  95,
                  54,
                  129
                ])] ==
                null
            ? null
            : t8pRHQ8qitgb.fromJson(pZ4IKMb6DOUp[_obfStr(<int>[
                144,
                126,
                42,
                122,
                117,
                74,
                20,
                254,
                61,
                31,
                225,
                49
              ], <int>[
                53,
                245,
                154,
                170,
                5,
                159,
                63,
                133,
                224,
                32,
                249,
                187
              ], <int>[
                68,
                134,
                169,
                204,
                72,
                85,
                144,
                59,
                237,
                231,
                149,
                205,
                170,
                91,
                196,
                131
              ])] as Map<String, dynamic>),
        cardContent: pZ4IKMb6DOUp[_obfStr(<int>[
                  146,
                  168,
                  167,
                  97,
                  255,
                  130,
                  211,
                  145,
                  36,
                  199,
                  75,
                  154
                ], <int>[
                  18,
                  27,
                  244,
                  9,
                  25,
                  98,
                  113,
                  29,
                  191,
                  224,
                  153,
                  103
                ], <int>[
                  251,
                  134,
                  74,
                  222,
                  45,
                  117,
                  149,
                  89,
                  45,
                  48,
                  31,
                  51,
                  206,
                  216,
                  3,
                  45
                ])] ==
                null
            ? null
            : tgB3wbcPSAcdb.fromJson(pZ4IKMb6DOUp[_obfStr(<int>[
                58,
                116,
                148,
                205,
                104,
                77,
                26,
                162,
                78,
                93,
                197,
                178
              ], <int>[
                139,
                184,
                38,
                196,
                123,
                113,
                243,
                179,
                2,
                157,
                79,
                241
              ], <int>[
                69,
                115,
                157,
                200,
                1,
                104,
                11,
                66,
                143,
                135,
                167,
                155,
                100,
                13,
                63,
                32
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

class tgB3wbcPSAcdb {
  final bool? fromOpt;
  final int? imageHeight;
  final int? imageWidth;
  final String? imageUrl;
  final String? title;
  final String? link;
  final String? text;

  const tgB3wbcPSAcdb({
    this.fromOpt,
    this.imageHeight,
    this.imageWidth,
    this.imageUrl,
    this.title,
    this.link,
    this.text,
  });

  factory tgB3wbcPSAcdb.fromJson(Map<String, dynamic> prGuvicB1VM5) =>
      tgB3wbcPSAcdb(
        fromOpt: prGuvicB1VM5[_obfStr(<int>[
          87,
          40,
          94,
          213,
          71,
          73,
          236,
          240,
          119,
          139,
          192,
          152
        ], <int>[
          203,
          225,
          97,
          118,
          66,
          177,
          209,
          97
        ], <int>[
          117,
          88,
          166,
          25,
          237,
          208,
          135,
          127,
          11,
          166,
          6,
          238,
          203,
          5,
          166,
          13
        ])] as bool?,
        imageHeight: prGuvicB1VM5[_obfStr(<int>[
          204,
          214,
          116,
          233,
          56,
          18,
          189,
          118,
          69,
          56,
          225,
          186
        ], <int>[
          68,
          74,
          222,
          42,
          105,
          105,
          220,
          176,
          149,
          146,
          143,
          20
        ], <int>[
          155,
          239,
          98,
          219,
          168,
          146,
          10,
          193,
          45,
          226,
          170,
          103,
          76,
          208,
          81,
          223
        ])] as int?,
        imageWidth: prGuvicB1VM5[_obfStr(<int>[
          130,
          130,
          98,
          114,
          242,
          5,
          186,
          142,
          187,
          106,
          243,
          34
        ], <int>[
          53,
          175,
          130,
          27,
          19,
          145,
          4,
          136,
          136,
          81,
          185
        ], <int>[
          24,
          108,
          23,
          186,
          135,
          59,
          102,
          213,
          136,
          232,
          252,
          8,
          97,
          108,
          24,
          155
        ])] as int?,
        imageUrl: prGuvicB1VM5[_obfStr(<int>[
          155,
          212,
          80,
          189,
          7,
          179,
          99,
          173,
          155,
          35,
          194,
          54
        ], <int>[
          137,
          42,
          178,
          89,
          7,
          28,
          165,
          81,
          151
        ], <int>[
          116,
          70,
          192,
          214,
          95,
          88,
          69,
          245,
          68,
          102,
          177,
          137,
          5,
          3,
          83,
          232
        ])]
            ?.toString(),
        title: prGuvicB1VM5[_obfStr(<int>[
          145,
          87,
          200,
          240,
          152,
          39,
          114,
          68,
          243,
          150,
          196,
          197
        ], <int>[
          97,
          127,
          74,
          174,
          126
        ], <int>[
          63,
          68,
          253,
          171,
          247,
          104,
          161,
          2,
          60,
          134,
          52,
          206,
          211,
          156,
          208,
          85
        ])]
            ?.toString(),
        link: prGuvicB1VM5[_obfStr(<int>[
          232,
          38,
          63,
          182,
          72,
          137,
          239,
          61,
          109,
          207,
          45,
          78
        ], <int>[
          169,
          8,
          234,
          81
        ], <int>[
          134,
          48,
          242,
          219,
          161,
          62,
          11,
          169,
          191,
          199,
          73,
          152,
          117,
          210,
          94,
          36
        ])]
            ?.toString(),
        text: prGuvicB1VM5[_obfStr(<int>[
          193,
          129,
          41,
          142,
          16,
          250,
          49,
          124,
          88,
          0,
          214,
          169
        ], <int>[
          206,
          82,
          218,
          243
        ], <int>[
          248,
          172,
          64,
          155,
          249,
          127,
          126,
          208,
          9,
          156,
          71,
          4,
          92,
          230,
          100,
          167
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

class tiBFcBNecWw {
  final String? content;
  final String? highlightContent;
  final List<tIxjNzw1s6D>? highlights;
  final List<String>? leading;

  const tiBFcBNecWw(
      {this.content, this.highlightContent, this.highlights, this.leading});

  factory tiBFcBNecWw.fromJson(Map<String, dynamic> pCFwbscrDnqC) =>
      tiBFcBNecWw(
        content: pCFwbscrDnqC[_obfStr(<int>[
          134,
          114,
          113,
          79,
          242,
          223,
          111,
          91,
          6,
          133,
          74,
          173
        ], <int>[
          212,
          195,
          78,
          156,
          181,
          46,
          39
        ], <int>[
          200,
          101,
          40,
          231,
          23,
          125,
          82,
          131,
          97,
          35,
          125,
          137,
          19,
          15,
          239,
          32
        ])]
            ?.toString(),
        highlightContent: pCFwbscrDnqC[_obfStr(<int>[
          114,
          45,
          84,
          102,
          90,
          216,
          212,
          31,
          192,
          199,
          208,
          98
        ], <int>[
          63,
          29,
          173,
          23,
          128,
          14,
          221,
          86,
          86,
          59,
          157,
          118,
          243,
          36,
          55,
          136,
          135
        ], <int>[
          155,
          176,
          13,
          10,
          0,
          141,
          105,
          126,
          128,
          16,
          231,
          151,
          24,
          158,
          162,
          105
        ])]
            ?.toString(),
        highlights: (pCFwbscrDnqC[_obfStr(<int>[
          253,
          227,
          68,
          48,
          219,
          245,
          52,
          223,
          67,
          238,
          63,
          23
        ], <int>[
          101,
          33,
          250,
          110,
          196,
          215,
          79,
          94,
          152,
          240
        ], <int>[
          69,
          1,
          214,
          75,
          75,
          254,
          54,
          62,
          59,
          19,
          72,
          4,
          82,
          149,
          252,
          216
        ])] as List?)
            ?.map((pJJT5yp7S8hb) =>
                tIxjNzw1s6D.fromJson(pJJT5yp7S8hb as Map<String, dynamic>))
            .toList(),
        leading: (pCFwbscrDnqC[_obfStr(<int>[
          154,
          69,
          28,
          167,
          6,
          108,
          231,
          62,
          62,
          202,
          37,
          121
        ], <int>[
          159,
          72,
          187,
          117,
          253,
          63,
          228
        ], <int>[
          167,
          233,
          193,
          99,
          117,
          206,
          92,
          86,
          99,
          34,
          114,
          140,
          172,
          188,
          236,
          144
        ])] as List?)
            ?.map((ppOeS7bPs4MB) => ppOeS7bPs4MB.toString())
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'content': content,
        'highlight_content': highlightContent,
        'highlights':
            highlights?.map((p3XRobF55Ag) => p3XRobF55Ag.toJson()).toList(),
        'leading': leading,
      };
}

class t9AAPXonEFQ {
  final String? url;
  final int? width;
  final int? height;

  const t9AAPXonEFQ({this.url, this.width, this.height});

  factory t9AAPXonEFQ.fromJson(Map<String, dynamic> p3tTTAbh2QxT) =>
      t9AAPXonEFQ(
        url: p3tTTAbh2QxT[_obfStr(<int>[
          165,
          220,
          232,
          152,
          196,
          48,
          101,
          119,
          188,
          168,
          249,
          73
        ], <int>[
          88,
          144,
          136
        ], <int>[
          158,
          17,
          126,
          159,
          23,
          232,
          52,
          179,
          87,
          145,
          190,
          203,
          54,
          193,
          78,
          16
        ])]
            ?.toString(),
        width: p3tTTAbh2QxT[_obfStr(<int>[
          163,
          254,
          95,
          135,
          162,
          211,
          138,
          116,
          238,
          75,
          184,
          29
        ], <int>[
          244,
          171,
          128,
          202,
          239
        ], <int>[
          221,
          77,
          123,
          166,
          18,
          46,
          92,
          155,
          79,
          26,
          63,
          207,
          233,
          80,
          228,
          174
        ])] as int?,
        height: p3tTTAbh2QxT[_obfStr(<int>[
          117,
          63,
          65,
          108,
          148,
          154,
          133,
          232,
          186,
          216,
          15,
          165
        ], <int>[
          82,
          6,
          239,
          51,
          58,
          132
        ], <int>[
          26,
          112,
          239,
          145,
          68,
          110,
          17,
          193,
          108,
          117,
          193,
          111,
          237,
          174,
          236,
          188
        ])] as int?,
      );

  Map<String, dynamic> toJson() =>
      {'url': url, 'width': width, 'height': height};
}

class tlj94CgFzA4 {
  final String? url;
  final int? duration;

  const tlj94CgFzA4({this.url, this.duration});

  factory tlj94CgFzA4.fromJson(Map<String, dynamic> pUQl9yyVsjt) => tlj94CgFzA4(
      url: pUQl9yyVsjt[_obfStr(<int>[
        2,
        150,
        122,
        43,
        68,
        38,
        242,
        23,
        193,
        183,
        189,
        80
      ], <int>[
        67,
        49,
        213
      ], <int>[
        213,
        211,
        3,
        99,
        122,
        117,
        245,
        138,
        80,
        216,
        142,
        47,
        77,
        133,
        167,
        152
      ])]
          ?.toString(),
      duration: pUQl9yyVsjt[_obfStr(<int>[
        40,
        64,
        115,
        16,
        70,
        82,
        10,
        228,
        251,
        248,
        247,
        235
      ], <int>[
        119,
        18,
        192,
        8,
        44,
        235,
        225,
        122
      ], <int>[
        16,
        184,
        103,
        252,
        166,
        221,
        57,
        141,
        236,
        48,
        137,
        47,
        186,
        36,
        121,
        196
      ])] as int?);

  Map<String, dynamic> toJson() => {'url': url, 'duration': duration};
}

class t1u9UL29mAs {
  final int? sender;
  final int? receiver;
  final tRWYgrc7A6hg? giftNameI18N;
  final String? giftPic;
  final int? giftId;
  final int? num;
  final int? resId;
  final int? giftPrice;
  final int? giftGold;
  final int? giftPoint;
  final String? content;
  final dynamic highlights;

  const t1u9UL29mAs({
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

  factory t1u9UL29mAs.fromJson(Map<String, dynamic> pb6dH9bwUdB9) =>
      t1u9UL29mAs(
        sender: pb6dH9bwUdB9[_obfStr(<int>[
          248,
          90,
          227,
          232,
          186,
          111,
          146,
          110,
          118,
          158,
          164,
          125
        ], <int>[
          234,
          244,
          211,
          143,
          111,
          85
        ], <int>[
          76,
          75,
          91,
          13,
          113,
          32,
          123,
          90,
          189,
          73,
          67,
          186,
          6,
          43,
          82,
          77
        ])] as int?,
        receiver: pb6dH9bwUdB9[_obfStr(<int>[
          55,
          191,
          57,
          99,
          98,
          94,
          106,
          160,
          171,
          74,
          181,
          16
        ], <int>[
          52,
          195,
          140,
          144,
          61,
          58,
          90,
          136
        ], <int>[
          21,
          104,
          92,
          186,
          79,
          142,
          6,
          226,
          122,
          103,
          50,
          151,
          5,
          106,
          185,
          206
        ])] as int?,
        giftNameI18N: pb6dH9bwUdB9[_obfStr(<int>[
                  120,
                  131,
                  119,
                  82,
                  190,
                  220,
                  212,
                  58,
                  50,
                  46,
                  186,
                  65
                ], <int>[
                  15,
                  176,
                  179,
                  56,
                  158,
                  227,
                  140,
                  196,
                  123,
                  12,
                  238,
                  114,
                  189,
                  84,
                  158
                ], <int>[
                  168,
                  112,
                  72,
                  118,
                  79,
                  228,
                  69,
                  87,
                  203,
                  36,
                  251,
                  50,
                  4,
                  26,
                  87,
                  252
                ])] ==
                null
            ? null
            : tRWYgrc7A6hg.fromJson(pb6dH9bwUdB9[_obfStr(<int>[
                173,
                24,
                201,
                230,
                41,
                142,
                108,
                38,
                88,
                251,
                21,
                63
              ], <int>[
                238,
                249,
                87,
                40,
                54,
                36,
                5,
                181,
                92,
                71,
                61,
                239,
                191,
                251,
                233
              ], <int>[
                61,
                130,
                11,
                57,
                184,
                252,
                8,
                117,
                239,
                64,
                147,
                82,
                67,
                120,
                65,
                106
              ])] as Map<String, dynamic>),
        giftPic: pb6dH9bwUdB9[_obfStr(<int>[
          241,
          253,
          136,
          229,
          51,
          40,
          215,
          243,
          51,
          197,
          109,
          217
        ], <int>[
          133,
          38,
          27,
          78,
          233,
          100,
          176,
          125
        ], <int>[
          242,
          201,
          70,
          186,
          213,
          147,
          205,
          52,
          77,
          199,
          214,
          207,
          109,
          213,
          79,
          110
        ])]
            ?.toString(),
        giftId: pb6dH9bwUdB9[_obfStr(<int>[
          115,
          180,
          16,
          118,
          229,
          53,
          188,
          143,
          84,
          136,
          116,
          50
        ], <int>[
          118,
          64,
          161,
          229,
          136,
          69,
          142
        ], <int>[
          242,
          253,
          162,
          222,
          7,
          96,
          91,
          234,
          164,
          195,
          39,
          201,
          214,
          156,
          224,
          85
        ])] as int?,
        num: pb6dH9bwUdB9[_obfStr(<int>[
          174,
          245,
          110,
          59,
          5,
          102,
          164,
          229,
          227,
          13,
          23,
          250
        ], <int>[
          130,
          69,
          25
        ], <int>[
          252,
          22,
          219,
          161,
          86,
          114,
          201,
          213,
          220,
          38,
          202,
          87,
          10,
          99,
          179,
          87
        ])] as int?,
        resId: pb6dH9bwUdB9[_obfStr(<int>[
          187,
          10,
          234,
          115,
          182,
          122,
          41,
          136,
          180,
          71,
          105,
          246
        ], <int>[
          208,
          49,
          32,
          82,
          251,
          97
        ], <int>[
          134,
          46,
          33,
          221,
          204,
          78,
          230,
          40,
          29,
          66,
          14,
          14,
          92,
          109,
          178,
          133
        ])] as int?,
        giftPrice: pb6dH9bwUdB9[_obfStr(<int>[
          248,
          32,
          191,
          0,
          18,
          63,
          75,
          175,
          125,
          32,
          130,
          198
        ], <int>[
          131,
          205,
          100,
          48,
          50,
          135,
          164,
          24,
          20,
          157
        ], <int>[
          171,
          235,
          131,
          93,
          173,
          5,
          253,
          96,
          100,
          223,
          152,
          198,
          11,
          11,
          64,
          239
        ])] as int?,
        giftGold: pb6dH9bwUdB9[_obfStr(<int>[
          251,
          11,
          115,
          38,
          52,
          171,
          50,
          207,
          228,
          237,
          76,
          69
        ], <int>[
          92,
          175,
          28,
          245,
          225,
          117,
          67,
          184,
          193
        ], <int>[
          158,
          67,
          29,
          238,
          55,
          106,
          190,
          201,
          176,
          66,
          113,
          80,
          247,
          7,
          157,
          111
        ])] as int?,
        giftPoint: pb6dH9bwUdB9[_obfStr(<int>[
          107,
          84,
          241,
          48,
          155,
          170,
          244,
          4,
          60,
          56,
          67,
          54
        ], <int>[
          119,
          32,
          66,
          244,
          158,
          208,
          176,
          239,
          133,
          134
        ], <int>[
          4,
          169,
          178,
          153,
          118,
          179,
          118,
          102,
          173,
          67,
          171,
          178,
          39,
          87,
          72,
          73
        ])] as int?,
        content: pb6dH9bwUdB9[_obfStr(<int>[
          160,
          104,
          23,
          146,
          187,
          165,
          111,
          98,
          239,
          186,
          91,
          77
        ], <int>[
          2,
          154,
          150,
          74,
          220,
          252,
          18
        ], <int>[
          176,
          183,
          38,
          135,
          45,
          31,
          209,
          73,
          224,
          67,
          157,
          128,
          77,
          194,
          8,
          38
        ])]
            ?.toString(),
        highlights: pb6dH9bwUdB9[_obfStr(<int>[
          77,
          162,
          147,
          89,
          226,
          205,
          248,
          93,
          207,
          173,
          205,
          127
        ], <int>[
          84,
          208,
          150,
          22,
          155,
          239,
          38,
          64,
          105,
          211
        ], <int>[
          182,
          42,
          74,
          91,
          8,
          123,
          209,
          161,
          172,
          140,
          79,
          53,
          16,
          103,
          142,
          88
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

class t8pRHQ8qitgb {
  final String? tips;
  final List<tIxjNzw1s6D>? highlights;
  const t8pRHQ8qitgb({this.tips, this.highlights});

  factory t8pRHQ8qitgb.fromJson(Map<String, dynamic> pMewEAvtKZ0) =>
      t8pRHQ8qitgb(
        tips: pMewEAvtKZ0[_obfStr(<int>[
          179,
          143,
          226,
          207,
          32,
          160,
          40,
          112,
          91,
          39,
          120,
          100
        ], <int>[
          28,
          203,
          54,
          223
        ], <int>[
          29,
          82,
          8,
          4,
          231,
          209,
          117,
          94,
          252,
          143,
          196,
          34,
          206,
          140,
          83,
          218
        ])]
            ?.toString(),
        highlights: (pMewEAvtKZ0[_obfStr(<int>[
          37,
          133,
          82,
          82,
          147,
          150,
          20,
          130,
          184,
          154,
          158,
          109
        ], <int>[
          190,
          67,
          39,
          161,
          7,
          192,
          230,
          41,
          8,
          170
        ], <int>[
          14,
          29,
          110,
          91,
          58,
          78,
          93,
          129,
          63,
          242,
          113,
          74,
          127,
          61,
          72,
          77
        ])] as List?)
            ?.map((pGzGxXN6VNO) =>
                tIxjNzw1s6D.fromJson(pGzGxXN6VNO as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'tips': tips,
        'highlights':
            highlights?.map((piyJPlb5LvgX) => piyJPlb5LvgX.toJson()).toList(),
      };
}

class tSDi6XOhAwM {
  final String? links;
  final String? textColor;
  const tSDi6XOhAwM({this.links, this.textColor});

  factory tSDi6XOhAwM.fromJson(Map<String, dynamic> pLR4l8brGSaU) =>
      tSDi6XOhAwM(
          links: pLR4l8brGSaU[_obfStr(<int>[
            120,
            145,
            91,
            83,
            64,
            28,
            60,
            177,
            181,
            150,
            51,
            26
          ], <int>[
            184,
            184,
            236,
            203,
            103
          ], <int>[
            196,
            41,
            223,
            97,
            255,
            23,
            227,
            126,
            154,
            67,
            68,
            149,
            32,
            90,
            153,
            111
          ])]
              ?.toString(),
          textColor: pLR4l8brGSaU[_obfStr(<int>[
            80,
            204,
            144,
            25,
            69,
            104,
            158,
            172,
            239,
            93,
            96,
            63
          ], <int>[
            137,
            152,
            39,
            77,
            234,
            99,
            51,
            80,
            242
          ], <int>[
            178,
            166,
            65,
            124,
            11,
            239,
            165,
            86,
            205,
            233,
            180,
            177,
            215,
            38,
            170,
            131
          ])]
              ?.toString());

  Map<String, dynamic> toJson() => {'links': links, 'textColor': textColor};
}

class tjOlnFbabKQhb {
  final String? name; // 'router' | 'color'
  final tSDi6XOhAwM? param;
  const tjOlnFbabKQhb({this.name, this.param});

  factory tjOlnFbabKQhb.fromJson(Map<String, dynamic> prdAUebl9Pbe) =>
      tjOlnFbabKQhb(
          name: prdAUebl9Pbe[_obfStr(<int>[
            208,
            222,
            144,
            6,
            40,
            10,
            206,
            24,
            200,
            13,
            120,
            72
          ], <int>[
            99,
            163,
            90,
            39
          ], <int>[
            136,
            94,
            129,
            227,
            105,
            22,
            52,
            54,
            142,
            15,
            189,
            67,
            37,
            232,
            150,
            254
          ])]
              ?.toString(),
          param: prdAUebl9Pbe[_obfStr(<int>[181, 43, 68, 62, 58, 190, 52, 91, 8, 252, 134, 134], <int>[47, 124, 115, 226, 156], <int>[2, 182, 82, 178, 37, 19, 165, 76, 253, 48, 8, 164, 216, 142, 165, 19])] == null
              ? null
              : tSDi6XOhAwM.fromJson(prdAUebl9Pbe[_obfStr(<int>[
                  2,
                  39,
                  230,
                  204,
                  44,
                  195,
                  229,
                  233,
                  220,
                  242,
                  89,
                  216
                ], <int>[
                  74,
                  115,
                  89,
                  171,
                  185
                ], <int>[
                  254,
                  95,
                  7,
                  135,
                  219,
                  36,
                  171,
                  176,
                  131,
                  227,
                  127,
                  250,
                  206,
                  30,
                  97,
                  109
                ])] as Map<String, dynamic>));

  Map<String, dynamic> toJson() => {'name': name, 'param': param?.toJson()};
}

class tIxjNzw1s6D {
  final List<tjOlnFbabKQhb>? actions;
  final List<tjOlnFbabKQhb>? baseActions;
  // 支持二维数组或长度为2的一维数组
  final List<List<int>>? ranges;

  const tIxjNzw1s6D({this.actions, this.baseActions, this.ranges});

  factory tIxjNzw1s6D.fromJson(Map<String, dynamic> pvifjiJOGYz) {
    List<List<int>>? parseRanges(dynamic ptOyUk8Kxq4) {
      if (ptOyUk8Kxq4 is List) {
        if (ptOyUk8Kxq4.isEmpty) return <List<int>>[];
        if (ptOyUk8Kxq4.isNotEmpty && ptOyUk8Kxq4.first is List) {
          return ptOyUk8Kxq4
              .map((pOK1BucvyT1w) => (pOK1BucvyT1w as List)
                  .map((pyaq5yOgZ84) => pyaq5yOgZ84 as int)
                  .toList())
              .toList();
        } else {
          final lr7kJ9bicjA8 =
              ptOyUk8Kxq4.map((p6S7uabhkt6d) => p6S7uabhkt6d as int).toList();
          return [lr7kJ9bicjA8];
        }
      }
      return null;
    }

    return tIxjNzw1s6D(
      actions: (pvifjiJOGYz[_obfStr(<int>[
        135,
        53,
        40,
        173,
        18,
        94,
        57,
        34,
        12,
        82,
        129,
        31
      ], <int>[
        115,
        203,
        197,
        220,
        172,
        61,
        170
      ], <int>[
        112,
        218,
        145,
        116,
        199,
        191,
        131,
        157,
        39,
        100,
        6,
        54,
        239,
        87,
        125,
        245
      ])] as List?)
          ?.map((p0dMgmb5BMWK) =>
              tjOlnFbabKQhb.fromJson(p0dMgmb5BMWK as Map<String, dynamic>))
          .toList(),
      baseActions: (pvifjiJOGYz[_obfStr(<int>[
        203,
        247,
        142,
        165,
        112,
        204,
        176,
        215,
        208,
        205,
        133,
        231
      ], <int>[
        157,
        128,
        254,
        188,
        94,
        67,
        24,
        140,
        248,
        121,
        98
      ], <int>[
        145,
        87,
        181,
        148,
        182,
        249,
        114,
        153,
        238,
        57,
        63,
        19,
        75,
        69,
        191,
        192
      ])] as List?)
          ?.map((poXuDecm5pShb) =>
              tjOlnFbabKQhb.fromJson(poXuDecm5pShb as Map<String, dynamic>))
          .toList(),
      ranges: parseRanges(pvifjiJOGYz[_obfStr(<int>[
        167,
        174,
        219,
        153,
        250,
        42,
        151,
        104,
        25,
        23,
        51,
        98
      ], <int>[
        123,
        40,
        206,
        70,
        126,
        171
      ], <int>[
        211,
        117,
        41,
        134,
        34,
        33,
        123,
        202,
        73,
        177,
        142,
        158,
        224,
        151,
        217,
        69
      ])]),
    );
  }

  Map<String, dynamic> toJson() => {
        'actions':
            actions?.map((przeCXb244Km) => przeCXb244Km.toJson()).toList(),
        'baseActions':
            baseActions?.map((pedIqiccljWU) => pedIqiccljWU.toJson()).toList(),
        'ranges': ranges,
      };
}

class tlnzPgFk8y5 {
  final int? diamondPrice;
  final bool? showRewardInfo;
  final int? rewardReceiverUid;
  final String? liveId;

  const tlnzPgFk8y5(
      {this.diamondPrice,
      this.showRewardInfo,
      this.rewardReceiverUid,
      this.liveId});

  factory tlnzPgFk8y5.fromJson(Map<String, dynamic> pWTOK3bxOQFbb) =>
      tlnzPgFk8y5(
        diamondPrice: pWTOK3bxOQFbb[_obfStr(<int>[
          200,
          125,
          134,
          15,
          194,
          97,
          80,
          175,
          207,
          154,
          106,
          249
        ], <int>[
          35,
          93,
          111,
          105,
          174,
          210,
          169,
          84,
          10,
          84,
          17,
          214,
          55
        ], <int>[
          164,
          196,
          101,
          49,
          112,
          0,
          110,
          133,
          70,
          21,
          196,
          130,
          227,
          142,
          54,
          11
        ])] as int?,
        showRewardInfo: pWTOK3bxOQFbb[_obfStr(<int>[
          239,
          45,
          20,
          28,
          163,
          220,
          160,
          78,
          119,
          48,
          209,
          157
        ], <int>[
          230,
          178,
          39,
          49,
          176,
          22,
          240,
          42,
          154,
          169,
          188,
          186,
          80,
          96,
          122,
          221
        ], <int>[
          35,
          207,
          22,
          32,
          224,
          20,
          210,
          2,
          21,
          108,
          168,
          203,
          86,
          28,
          212,
          26
        ])] as bool?,
        rewardReceiverUid: pWTOK3bxOQFbb[_obfStr(<int>[
          229,
          131,
          157,
          90,
          60,
          191,
          182,
          70,
          20,
          235,
          151,
          97
        ], <int>[
          170,
          113,
          42,
          161,
          208,
          127,
          51,
          12,
          62,
          178,
          17,
          198,
          255,
          83,
          1,
          173,
          228,
          118,
          135
        ], <int>[
          153,
          182,
          213,
          9,
          198,
          124,
          243,
          70,
          225,
          5,
          217,
          37,
          41,
          155,
          224,
          82
        ])] as int?,
        liveId: pWTOK3bxOQFbb[_obfStr(<int>[
          240,
          96,
          230,
          34,
          54,
          93,
          36,
          84,
          199,
          165,
          117,
          125
        ], <int>[
          32,
          224,
          165,
          159,
          166,
          109,
          101
        ], <int>[
          47,
          176,
          106,
          206,
          249,
          76,
          219,
          121,
          89,
          44,
          172,
          201,
          167,
          173,
          138,
          200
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

class tH7Pkmcf9h2bb {
  final dynamic headframe; // 结构不确定，保持动态
  final String? portrait;
  final int? uid;
  final String? nick;

  const tH7Pkmcf9h2bb({this.headframe, this.portrait, this.uid, this.nick});

  factory tH7Pkmcf9h2bb.fromJson(Map<String, dynamic> pxgtxdctH4zp) =>
      tH7Pkmcf9h2bb(
        headframe: pxgtxdctH4zp[_obfStr(<int>[
          128,
          162,
          96,
          203,
          88,
          224,
          208,
          235,
          77,
          30,
          55,
          72
        ], <int>[
          163,
          124,
          26,
          26,
          49,
          74,
          87,
          34,
          198
        ], <int>[
          114,
          191,
          37,
          159,
          98,
          16,
          224,
          139,
          193,
          107,
          98,
          243,
          200,
          5,
          172,
          86
        ])],
        portrait: pxgtxdctH4zp[_obfStr(<int>[
          66,
          237,
          160,
          134,
          222,
          177,
          218,
          245,
          64,
          197,
          165,
          36
        ], <int>[
          46,
          150,
          183,
          168,
          63,
          213,
          148,
          113
        ], <int>[
          60,
          255,
          149,
          252,
          204,
          144,
          178,
          11,
          246,
          9,
          182,
          57,
          217,
          149,
          252,
          104
        ])]
            ?.toString(),
        uid: pxgtxdctH4zp[_obfStr(<int>[
          174,
          12,
          250,
          185,
          177,
          146,
          223,
          155,
          73,
          23,
          144,
          19
        ], <int>[
          57,
          58,
          73
        ], <int>[
          17,
          216,
          134,
          156,
          212,
          136,
          19,
          98,
          117,
          95,
          38,
          53,
          41,
          72,
          52,
          19
        ])] as int?,
        nick: pxgtxdctH4zp[_obfStr(<int>[
          222,
          234,
          202,
          161,
          131,
          137,
          59,
          106,
          5,
          88,
          87,
          185
        ], <int>[
          55,
          156,
          12,
          179
        ], <int>[
          173,
          225,
          31,
          152,
          249,
          1,
          112,
          134,
          206,
          18,
          28,
          254,
          225,
          28,
          136,
          232
        ])]
            ?.toString(),
      );

  Map<String, dynamic> toJson() =>
      {'headframe': headframe, 'portrait': portrait, 'uid': uid, 'nick': nick};
}

class tIGBGl355j8 {
  final int? uid;
  final String? nick;
  final String? portrait;
  final dynamic headframe; // 结构不确定，保持动态

  const tIGBGl355j8({this.uid, this.nick, this.portrait, this.headframe});

  factory tIGBGl355j8.fromJson(Map<String, dynamic> pIepAkamsZH) => tIGBGl355j8(
        uid: pIepAkamsZH[_obfStr(<int>[
          178,
          255,
          230,
          127,
          45,
          249,
          4,
          54,
          101,
          233,
          165,
          1
        ], <int>[
          174,
          141,
          134
        ], <int>[
          224,
          216,
          220,
          114,
          191,
          105,
          202,
          183,
          250,
          6,
          227,
          36,
          79,
          113,
          96,
          226
        ])] as int?,
        nick: pIepAkamsZH[_obfStr(<int>[
          156,
          95,
          177,
          118,
          56,
          84,
          189,
          167,
          48,
          93,
          216,
          172
        ], <int>[
          4,
          107,
          206,
          15
        ], <int>[
          194,
          22,
          166,
          49,
          216,
          206,
          178,
          149,
          202,
          43,
          103,
          73,
          45,
          94,
          10,
          79
        ])]
            ?.toString(),
        portrait: pIepAkamsZH[_obfStr(<int>[
          28,
          40,
          51,
          149,
          136,
          39,
          138,
          242,
          52,
          23,
          63,
          253
        ], <int>[
          248,
          200,
          23,
          238,
          64,
          126,
          53,
          230
        ], <int>[
          37,
          52,
          52,
          250,
          18,
          128,
          94,
          190,
          67,
          229,
          82,
          89,
          185,
          69,
          62,
          81
        ])]
            ?.toString(),
        headframe: pIepAkamsZH[_obfStr(<int>[
          130,
          48,
          88,
          114,
          19,
          218,
          219,
          251,
          145,
          110,
          221,
          227
        ], <int>[
          51,
          109,
          243,
          28,
          22,
          143,
          88,
          143,
          97
        ], <int>[
          44,
          208,
          122,
          157,
          193,
          7,
          41,
          90,
          41,
          47,
          244,
          246,
          227,
          234,
          147,
          80
        ])],
      );

  Map<String, dynamic> toJson() =>
      {'uid': uid, 'nick': nick, 'portrait': portrait, 'headframe': headframe};
}

/// 媒体类型
enum eGAcQINTirG {
  evEgvbYbIcyPP(1),
  evI1xfTkMZWb(2);

  final int value;
  const eGAcQINTirG(this.value);
  static eGAcQINTirG? fromJson(dynamic pUd8svburF5v) {
    if (pUd8svburF5v is int) {
      return pUd8svburF5v == 2
          ? eGAcQINTirG.evI1xfTkMZWb
          : eGAcQINTirG.evEgvbYbIcyPP;
    }
    return null;
  }
}

/// 发送来源（与 TS 枚举一致）
enum epO7zncyptwjb {
  evqSzyccxjGCD(0),
  evikBAjbbKUlD(1),
  evCI5RSbXMBSL(2),
  ev3UARvbEFckb(3),
  evtpnS2bzm82db(4),
  evCOr3TmNKsN(5),
  evRjDR54wGTD(6);

  final int value;
  const epO7zncyptwjb(this.value);
  static epO7zncyptwjb? fromJson(dynamic pbfLEfbrTd2j) => pbfLEfbrTd2j is int
      ? epO7zncyptwjb.values.firstWhere(
          (pEl44QlDXnkb) => pEl44QlDXnkb.value == pbfLEfbrTd2j,
          orElse: () => epO7zncyptwjb.evqSzyccxjGCD,
        )
      : null;
}

/// 单聊下发 link_msg.tp
enum eCyB5OcWj8D {
  evxEtafck4Nuz('msg'),
  ev7BnR61xCVZ('msg_read');

  final String value;
  const eCyB5OcWj8D(this.value);
  static eCyB5OcWj8D? fromJson(dynamic p7I24PbSohlR) => p7I24PbSohlR is String
      ? eCyB5OcWj8D.values.firstWhere(
          (pIZHQDfvYaib) => pIZHQDfvYaib.value == p7I24PbSohlR,
          orElse: () => eCyB5OcWj8D.evxEtafck4Nuz,
        )
      : null;
}

/// 长链下发 link_msg.tp
enum eIYtxgc3bo5Z {
  evLWZ77bPoVPe('media.cancel'),
  evUteDrbXqwLt('media.call'),
  evR4jqsbFnfcg('media.answer'),
  evQrzZipkHlm('media.hung-up'),
  ev8oh2AbW6T33('msg_1v1'),
  evtgdRKnuhI2('media.connected'),
  evWA1vVbTTFvfb('media.toast');

  final String value;
  const eIYtxgc3bo5Z(this.value);
  static eIYtxgc3bo5Z? fromJson(dynamic pN6m36eXrGe) => pN6m36eXrGe is String
      ? eIYtxgc3bo5Z.values.firstWhere(
          (pxy4jM11RaJ) => pxy4jM11RaJ.value == pN6m36eXrGe,
          orElse: () => eIYtxgc3bo5Z.evWA1vVbTTFvfb,
        )
      : null;
}

// Socket 通用消息数据
class tlJ8wkbtLC0p {
  final String? b;
  final int? dest;
  final String? liveid;
  final String? messageId;
  final dynamic ms;
  final String? awData;
  final int? uid;
  final int? userid;

  const tlJ8wkbtLC0p({
    this.b,
    this.dest,
    this.liveid,
    this.messageId,
    this.ms,
    this.awData,
    this.uid,
    this.userid,
  });

  factory tlJ8wkbtLC0p.fromJson(Map<String, dynamic> pJ7QYAbrQokg) =>
      tlJ8wkbtLC0p(
        b: pJ7QYAbrQokg[_obfStr(<int>[
          34,
          117,
          127,
          146,
          161,
          143,
          167,
          195,
          232,
          46,
          116,
          12
        ], <int>[
          182
        ], <int>[
          192,
          4,
          84,
          199,
          154,
          100,
          254,
          106,
          72,
          54,
          221,
          4,
          19,
          24,
          153,
          244
        ])]
            ?.toString(),
        dest: pJ7QYAbrQokg[_obfStr(<int>[
          232,
          12,
          137,
          79,
          140,
          215,
          175,
          19,
          29,
          153,
          111,
          184
        ], <int>[
          51,
          48,
          66,
          250
        ], <int>[
          142,
          231,
          15,
          37,
          28,
          121,
          75,
          57,
          154,
          221,
          105,
          251,
          186,
          195,
          190,
          230
        ])] as int?,
        liveid: pJ7QYAbrQokg[_obfStr(<int>[
          68,
          247,
          18,
          224,
          203,
          31,
          197,
          121,
          132,
          97,
          195,
          234
        ], <int>[
          128,
          122,
          80,
          171,
          252,
          74
        ], <int>[
          245,
          210,
          36,
          27,
          143,
          103,
          32,
          197,
          81,
          221,
          99,
          217,
          105,
          18,
          81,
          28
        ])]
            ?.toString(),
        messageId: pJ7QYAbrQokg[_obfStr(<int>[
          21,
          35,
          126,
          162,
          109,
          55,
          229,
          103,
          194,
          223,
          153,
          110
        ], <int>[
          113,
          89,
          229,
          20,
          8,
          46,
          148,
          153,
          253
        ], <int>[
          8,
          232,
          99,
          38,
          250,
          223,
          136,
          78,
          80,
          228,
          86,
          165,
          131,
          120,
          95,
          186
        ])]
            ?.toString(),
        ms: pJ7QYAbrQokg[_obfStr(<int>[
          103,
          11,
          118,
          109,
          88,
          125,
          55,
          208,
          241,
          180,
          108,
          103
        ], <int>[
          187,
          175
        ], <int>[
          90,
          143,
          200,
          230,
          117,
          11,
          54,
          133,
          36,
          89,
          9,
          72,
          37,
          185,
          239,
          66
        ])],
        awData: pJ7QYAbrQokg[_obfStr(<int>[
          115,
          116,
          67,
          252,
          87,
          115,
          244,
          38,
          191,
          192,
          25,
          248
        ], <int>[
          122,
          178,
          95,
          1,
          112,
          23
        ], <int>[
          97,
          230,
          122,
          106,
          229,
          114,
          107,
          65,
          46,
          87,
          50,
          110,
          136,
          235,
          219,
          130
        ])]
            ?.toString(),
        uid: pJ7QYAbrQokg[_obfStr(<int>[
          54,
          212,
          215,
          13,
          151,
          6,
          119,
          171,
          98,
          154,
          134,
          179
        ], <int>[
          5,
          229,
          75
        ], <int>[
          71,
          36,
          40,
          189,
          222,
          196,
          209,
          62,
          66,
          85,
          205,
          172,
          109,
          15,
          229,
          2
        ])] as int?,
        userid: pJ7QYAbrQokg[_obfStr(<int>[
          88,
          190,
          4,
          121,
          12,
          110,
          186,
          111,
          154,
          178,
          57,
          181
        ], <int>[
          67,
          143,
          189,
          35,
          173,
          215
        ], <int>[
          160,
          158,
          173,
          27,
          205,
          131,
          92,
          140,
          241,
          166,
          238,
          19,
          132,
          128,
          54,
          148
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

class tWMBilbjEckk {
  final int? dest;
  final tC7hkkbJTgO8? linkMsg;
  final String? liveId;
  final int? priority;

  const tWMBilbjEckk({this.dest, this.linkMsg, this.liveId, this.priority});

  factory tWMBilbjEckk.fromJson(Map<String, dynamic> pBVy18bUShvU) =>
      tWMBilbjEckk(
        dest: pBVy18bUShvU[_obfStr(<int>[
          211,
          184,
          136,
          64,
          181,
          69,
          131,
          62,
          196,
          206,
          179,
          217
        ], <int>[
          179,
          18,
          134,
          32
        ], <int>[
          60,
          9,
          224,
          183,
          209,
          208,
          105,
          14,
          174,
          177,
          140,
          115,
          138,
          200,
          8,
          87
        ])] as int?,
        linkMsg: pBVy18bUShvU[_obfStr(<int>[
                  206,
                  47,
                  254,
                  14,
                  110,
                  169,
                  93,
                  19,
                  223,
                  36,
                  113,
                  200
                ], <int>[
                  135,
                  16,
                  197,
                  133,
                  61,
                  184,
                  107,
                  87
                ], <int>[
                  75,
                  53,
                  181,
                  179,
                  106,
                  130,
                  3,
                  58,
                  173,
                  118,
                  131,
                  13,
                  74,
                  13,
                  243,
                  30
                ])] ==
                null
            ? null
            : tC7hkkbJTgO8.fromJson(pBVy18bUShvU[_obfStr(<int>[
                69,
                153,
                97,
                30,
                142,
                70,
                187,
                115,
                235,
                153,
                123,
                117
              ], <int>[
                189,
                223,
                168,
                204,
                50,
                60,
                177,
                249
              ], <int>[
                235,
                107,
                61,
                72,
                28,
                33,
                215,
                192,
                173,
                73,
                87,
                52,
                35,
                53,
                98,
                82
              ])] as Map<String, dynamic>),
        liveId: pBVy18bUShvU[_obfStr(<int>[
          199,
          136,
          211,
          108,
          215,
          159,
          227,
          228,
          79,
          60,
          234,
          114
        ], <int>[
          12,
          97,
          223,
          63,
          204,
          218,
          190
        ], <int>[
          166,
          240,
          137,
          122,
          9,
          181,
          99,
          142,
          92,
          183,
          194,
          47,
          182,
          44,
          48,
          174
        ])]
            ?.toString(),
        priority: pBVy18bUShvU[_obfStr(<int>[
          158,
          228,
          117,
          191,
          160,
          168,
          208,
          156,
          61,
          49,
          131,
          38
        ], <int>[
          204,
          17,
          161,
          30,
          100,
          57,
          160,
          173
        ], <int>[
          187,
          211,
          9,
          77,
          126,
          156,
          198,
          84,
          10,
          226,
          8,
          119,
          73,
          251,
          68,
          9
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'link_msg': linkMsg?.toJson(),
        'live_id': liveId,
        'priority': priority,
      };
}

class tC7hkkbJTgO8 {
  final bool? accepte;
  final int? closer;
  final num? costUnit;
  final String? liveId;
  final eGAcQINTirG? mediaType; // 1 视频 2 音频
  final int? receiverUid;
  final int? senderUid;
  final int? toastType;
  final tzCnFmcD1pVR? info;
  final eCyB5OcWj8D? tp; // 'msg' | 'msg_read'

  const tC7hkkbJTgO8({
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

  factory tC7hkkbJTgO8.fromJson(Map<String, dynamic> pKrSlJIhW1db) =>
      tC7hkkbJTgO8(
        accepte: pKrSlJIhW1db[_obfStr(<int>[
          177,
          19,
          152,
          189,
          44,
          132,
          14,
          137,
          170,
          67,
          30,
          107
        ], <int>[
          90,
          249,
          90,
          217,
          40,
          30,
          223
        ], <int>[
          172,
          81,
          110,
          19,
          163,
          246,
          32,
          180,
          137,
          121,
          11,
          226,
          254,
          207,
          27,
          84
        ])] as bool?,
        closer: pKrSlJIhW1db[_obfStr(<int>[
          231,
          50,
          123,
          22,
          11,
          112,
          67,
          221,
          169,
          240,
          202,
          204
        ], <int>[
          141,
          44,
          253,
          93,
          251,
          57
        ], <int>[
          115,
          177,
          44,
          113,
          135,
          150,
          78,
          196,
          66,
          114,
          134,
          177,
          120,
          5,
          84,
          148
        ])] as int?,
        costUnit: pKrSlJIhW1db[_obfStr(<int>[
          26,
          117,
          121,
          119,
          190,
          244,
          89,
          68,
          164,
          179,
          207,
          99
        ], <int>[
          218,
          22,
          186,
          116,
          242,
          121,
          85,
          66,
          235
        ], <int>[
          222,
          151,
          141,
          164,
          246,
          0,
          160,
          88,
          119,
          238,
          74,
          244,
          228,
          37,
          177,
          56
        ])] as num?,
        liveId: pKrSlJIhW1db[_obfStr(<int>[
          83,
          210,
          56,
          109,
          254,
          220,
          219,
          159,
          6,
          73,
          185,
          206
        ], <int>[
          246,
          255,
          153,
          250,
          122,
          155,
          13
        ], <int>[
          164,
          214,
          6,
          116,
          6,
          51,
          188,
          18,
          81,
          199,
          212,
          196,
          227,
          110,
          235,
          190
        ])]
            ?.toString(),
        mediaType: eGAcQINTirG.fromJson(pKrSlJIhW1db[_obfStr(<int>[
          205,
          82,
          248,
          18,
          181,
          156,
          53,
          198,
          16,
          120,
          134,
          31
        ], <int>[
          52,
          33,
          168,
          119,
          210,
          137,
          11,
          29,
          66,
          61
        ], <int>[
          185,
          44,
          239,
          7,
          35,
          161,
          172,
          104,
          0,
          37,
          115,
          19,
          218,
          250,
          200,
          44
        ])]),
        receiverUid: pKrSlJIhW1db[_obfStr(<int>[
          197,
          32,
          52,
          212,
          194,
          56,
          0,
          86,
          223,
          92,
          33,
          38
        ], <int>[
          229,
          84,
          145,
          172,
          123,
          139,
          6,
          237,
          170,
          44,
          159,
          25
        ], <int>[
          12,
          153,
          69,
          121,
          214,
          50,
          106,
          88,
          225,
          42,
          102,
          110,
          177,
          248,
          2,
          226
        ])] as int?,
        senderUid: pKrSlJIhW1db[_obfStr(<int>[
          97,
          162,
          96,
          238,
          95,
          65,
          200,
          201,
          128,
          233,
          169,
          167
        ], <int>[
          251,
          127,
          249,
          244,
          98,
          16,
          231,
          0,
          226,
          113
        ], <int>[
          150,
          188,
          54,
          155,
          234,
          9,
          179,
          115,
          17,
          204,
          244,
          130,
          150,
          198,
          212,
          154
        ])] as int?,
        toastType: pKrSlJIhW1db[_obfStr(<int>[
          30,
          152,
          167,
          106,
          190,
          125,
          127,
          251,
          23,
          223,
          122,
          16
        ], <int>[
          164,
          140,
          238,
          111,
          64,
          242,
          39,
          53,
          36,
          118
        ], <int>[
          191,
          105,
          191,
          5,
          143,
          239,
          67,
          6,
          247,
          37,
          251,
          245,
          70,
          123,
          110,
          7
        ])] as int?,
        info: pKrSlJIhW1db[_obfStr(<int>[
                  187,
                  198,
                  216,
                  217,
                  97,
                  25,
                  244,
                  207,
                  40,
                  154,
                  76,
                  175
                ], <int>[
                  159,
                  31,
                  147,
                  71
                ], <int>[
                  87,
                  144,
                  189,
                  186,
                  125,
                  224,
                  202,
                  250,
                  143,
                  217,
                  166,
                  135,
                  156,
                  226,
                  232,
                  142
                ])] ==
                null
            ? null
            : tzCnFmcD1pVR.fromJson(pKrSlJIhW1db[_obfStr(<int>[
                104,
                17,
                116,
                72,
                165,
                227,
                34,
                250,
                8,
                30,
                24,
                43
              ], <int>[
                98,
                57,
                4,
                175
              ], <int>[
                112,
                9,
                44,
                81,
                65,
                251,
                245,
                141,
                181,
                239,
                221,
                171,
                98,
                176,
                93,
                217
              ])] as Map<String, dynamic>),
        tp: eCyB5OcWj8D.fromJson(pKrSlJIhW1db[_obfStr(<int>[
          115,
          206,
          83,
          132,
          125,
          84,
          123,
          116,
          38,
          90,
          58,
          251
        ], <int>[
          254,
          68
        ], <int>[
          178,
          7,
          238,
          29,
          24,
          161,
          190,
          108,
          172,
          1,
          18,
          127,
          105,
          218,
          158,
          93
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

class twYUkkbJcae2 {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tjjnxCb1Vjtu? linkMsg;
  const twYUkkbJcae2({this.dest, this.priority, this.liveId, this.linkMsg});

  factory twYUkkbJcae2.fromJson(Map<String, dynamic> pe9fnjc36fH3) =>
      twYUkkbJcae2(
        dest: pe9fnjc36fH3[_obfStr(<int>[
          222,
          147,
          222,
          72,
          185,
          235,
          93,
          98,
          113,
          236,
          228,
          77
        ], <int>[
          102,
          17,
          253,
          27
        ], <int>[
          238,
          53,
          177,
          147,
          86,
          116,
          51,
          125,
          186,
          158,
          48,
          105,
          169,
          186,
          88,
          236
        ])] as int?,
        priority: pe9fnjc36fH3[_obfStr(<int>[
          65,
          14,
          203,
          129,
          45,
          70,
          251,
          203,
          35,
          44,
          77,
          9
        ], <int>[
          73,
          212,
          60,
          165,
          148,
          200,
          83,
          240
        ], <int>[
          6,
          152,
          12,
          47,
          26,
          80,
          3,
          204,
          59,
          120,
          110,
          129,
          176,
          154,
          139,
          106
        ])] as int?,
        liveId: pe9fnjc36fH3[_obfStr(<int>[
          69,
          130,
          177,
          214,
          195,
          247,
          248,
          67,
          132,
          36,
          6,
          46
        ], <int>[
          243,
          214,
          105,
          69,
          253,
          25,
          158
        ], <int>[
          157,
          242,
          86,
          187,
          38,
          126,
          61,
          183,
          144,
          110,
          75,
          233,
          117,
          197,
          19,
          215
        ])]
            ?.toString(),
        linkMsg: pe9fnjc36fH3[_obfStr(<int>[
                  54,
                  97,
                  188,
                  90,
                  29,
                  208,
                  59,
                  26,
                  127,
                  182,
                  144,
                  236
                ], <int>[
                  72,
                  82,
                  122,
                  243,
                  42,
                  114,
                  29,
                  84
                ], <int>[
                  83,
                  80,
                  19,
                  10,
                  99,
                  233,
                  23,
                  183,
                  160,
                  93,
                  182,
                  110,
                  9,
                  241,
                  76,
                  129
                ])] ==
                null
            ? null
            : tjjnxCb1Vjtu.fromJson(pe9fnjc36fH3[_obfStr(<int>[
                162,
                94,
                127,
                72,
                60,
                58,
                71,
                230,
                195,
                192,
                159,
                127
              ], <int>[
                240,
                107,
                190,
                111,
                96,
                22,
                84,
                35
              ], <int>[
                16,
                230,
                48,
                113,
                83,
                99,
                169,
                67,
                205,
                216,
                84,
                161,
                39,
                100,
                79,
                167
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tjjnxCb1Vjtu {
  final eIYtxgc3bo5Z? tp;
  final int? receiverUid;
  final int? senderUid;
  final String? liveId;
  final taYuZ6b917VF? liveInfo;
  final eGAcQINTirG? mediaType; // 1:视频, 2:语音
  final bool? accepted;
  final num? costUnit;
  final int? closer;
  final int? toastType;
  final tRWYgrc7A6hg? sysTipsI18n;
  final tRWYgrc7A6hg? toastContentI18n;
  final tVpFkNr4kpdb? content;
  final tH7Pkmcf9h2bb? sendUser;

  const tjjnxCb1Vjtu({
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

  factory tjjnxCb1Vjtu.fromJson(Map<String, dynamic> p8i4IIRzNri) =>
      tjjnxCb1Vjtu(
        tp: eIYtxgc3bo5Z.fromJson(p8i4IIRzNri[_obfStr(<int>[
          87,
          226,
          221,
          153,
          249,
          152,
          195,
          33,
          224,
          28,
          211,
          48
        ], <int>[
          245,
          140
        ], <int>[
          137,
          1,
          189,
          206,
          213,
          78,
          220,
          15,
          46,
          62,
          192,
          48,
          254,
          117,
          209,
          243
        ])]),
        receiverUid: p8i4IIRzNri[_obfStr(<int>[
          32,
          38,
          235,
          236,
          94,
          197,
          138,
          123,
          63,
          86,
          242,
          37
        ], <int>[
          131,
          108,
          110,
          105,
          52,
          130,
          128,
          86,
          224,
          4,
          188,
          213
        ], <int>[
          247,
          115,
          200,
          33,
          115,
          205,
          153,
          87,
          85,
          40,
          213,
          174,
          92,
          240,
          209,
          242
        ])] as int?,
        senderUid: p8i4IIRzNri[_obfStr(<int>[
          164,
          4,
          58,
          134,
          142,
          114,
          194,
          115,
          107,
          178,
          131,
          93
        ], <int>[
          200,
          193,
          147,
          47,
          95,
          254,
          40,
          245,
          166,
          76
        ], <int>[
          41,
          216,
          209,
          183,
          214,
          202,
          217,
          202,
          47,
          33,
          230,
          165,
          131,
          3,
          221,
          160
        ])] as int?,
        liveId: p8i4IIRzNri[_obfStr(<int>[
          161,
          161,
          30,
          42,
          0,
          9,
          199,
          121,
          117,
          219,
          77,
          37
        ], <int>[
          221,
          183,
          214,
          230,
          159,
          92,
          129
        ], <int>[
          231,
          83,
          172,
          107,
          242,
          207,
          112,
          90,
          109,
          13,
          248,
          125,
          68,
          48,
          109,
          33
        ])]
            ?.toString(),
        liveInfo: p8i4IIRzNri[_obfStr(<int>[
                  56,
                  188,
                  158,
                  94,
                  236,
                  236,
                  44,
                  117,
                  191,
                  155,
                  4,
                  219
                ], <int>[
                  20,
                  94,
                  187,
                  118,
                  90,
                  160,
                  17,
                  249,
                  208
                ], <int>[
                  92,
                  208,
                  246,
                  110,
                  202,
                  126,
                  72,
                  26,
                  16,
                  144,
                  25,
                  88,
                  71,
                  123,
                  190,
                  96
                ])] ==
                null
            ? null
            : taYuZ6b917VF.fromJson(p8i4IIRzNri[_obfStr(<int>[
                125,
                110,
                116,
                185,
                68,
                206,
                176,
                140,
                88,
                244,
                124,
                47
              ], <int>[
                187,
                166,
                41,
                90,
                153,
                79,
                174,
                65,
                15
              ], <int>[
                248,
                206,
                99,
                226,
                108,
                93,
                243,
                129,
                224,
                150,
                33,
                49,
                182,
                178,
                175,
                165
              ])] as Map<String, dynamic>),
        mediaType: eGAcQINTirG.fromJson(p8i4IIRzNri[_obfStr(<int>[
          86,
          255,
          48,
          127,
          219,
          213,
          101,
          8,
          28,
          245,
          63,
          204
        ], <int>[
          54,
          239,
          24,
          74,
          248,
          47,
          58,
          226,
          192,
          249
        ], <int>[
          172,
          33,
          153,
          129,
          4,
          38,
          189,
          211,
          191,
          164,
          239,
          100,
          21,
          237,
          59,
          206
        ])]),
        accepted: p8i4IIRzNri[_obfStr(<int>[
          1,
          24,
          134,
          242,
          77,
          98,
          163,
          4,
          91,
          212,
          139,
          159
        ], <int>[
          248,
          19,
          120,
          40,
          165,
          253,
          164,
          8
        ], <int>[
          129,
          123,
          151,
          26,
          120,
          100,
          185,
          77,
          187,
          200,
          54,
          127,
          236,
          255,
          155,
          105
        ])] as bool?,
        costUnit: p8i4IIRzNri[_obfStr(<int>[
          16,
          162,
          93,
          128,
          148,
          77,
          246,
          24,
          11,
          170,
          35,
          236
        ], <int>[
          251,
          30,
          182,
          109,
          149,
          39,
          73,
          107,
          237
        ], <int>[
          138,
          115,
          58,
          180,
          83,
          66,
          76,
          12,
          140,
          136,
          208,
          171,
          128,
          23,
          127,
          74
        ])] as num?,
        closer: p8i4IIRzNri[_obfStr(<int>[
          184,
          104,
          255,
          133,
          130,
          36,
          154,
          156,
          244,
          199,
          9,
          67
        ], <int>[
          197,
          53,
          77,
          155,
          137,
          238
        ], <int>[
          211,
          41,
          198,
          42,
          142,
          75,
          198,
          123,
          168,
          58,
          197,
          21,
          68,
          69,
          168,
          117
        ])] as int?,
        toastType: p8i4IIRzNri[_obfStr(<int>[
          233,
          203,
          147,
          67,
          149,
          79,
          234,
          168,
          97,
          201,
          107,
          208
        ], <int>[
          23,
          48,
          72,
          192,
          136,
          32,
          159,
          95,
          60,
          184
        ], <int>[
          133,
          251,
          187,
          197,
          52,
          166,
          10,
          199,
          30,
          79,
          41,
          112,
          215,
          168,
          119,
          150
        ])] as int?,
        sysTipsI18n: p8i4IIRzNri[_obfStr(<int>[
                  215,
                  171,
                  125,
                  61,
                  57,
                  213,
                  78,
                  238,
                  222,
                  171,
                  151,
                  148
                ], <int>[
                  215,
                  88,
                  196,
                  8,
                  193,
                  223,
                  97,
                  198,
                  222,
                  238,
                  206,
                  109,
                  124
                ], <int>[
                  181,
                  4,
                  143,
                  88,
                  206,
                  144,
                  42,
                  253,
                  142,
                  107,
                  251,
                  124,
                  90,
                  7,
                  170,
                  163
                ])] ==
                null
            ? null
            : tRWYgrc7A6hg.fromJson(p8i4IIRzNri[_obfStr(<int>[
                188,
                173,
                199,
                151,
                100,
                28,
                121,
                164,
                8,
                92,
                162,
                221
              ], <int>[
                7,
                176,
                74,
                212,
                20,
                199,
                45,
                197,
                82,
                191,
                165,
                48,
                94
              ], <int>[
                210,
                47,
                88,
                8,
                140,
                76,
                101,
                214,
                8,
                121,
                46,
                86,
                185,
                148,
                72,
                220
              ])] as Map<String, dynamic>),
        toastContentI18n: p8i4IIRzNri[_obfStr(<int>[
                  211,
                  33,
                  39,
                  235,
                  195,
                  158,
                  158,
                  27,
                  114,
                  61,
                  40,
                  61
                ], <int>[
                  80,
                  62,
                  18,
                  220,
                  17,
                  122,
                  80,
                  225,
                  33,
                  27,
                  218,
                  136,
                  29,
                  158,
                  109,
                  115,
                  83,
                  106
                ], <int>[
                  31,
                  99,
                  141,
                  85,
                  141,
                  239,
                  78,
                  183,
                  105,
                  132,
                  43,
                  243,
                  237,
                  54,
                  39,
                  0
                ])] ==
                null
            ? null
            : tRWYgrc7A6hg.fromJson(p8i4IIRzNri[_obfStr(<int>[
                19,
                178,
                165,
                201,
                41,
                236,
                63,
                125,
                178,
                134,
                55,
                180
              ], <int>[
                132,
                241,
                201,
                172,
                28,
                146,
                132,
                119,
                97,
                76,
                55,
                120,
                46,
                63,
                146,
                41,
                177,
                61
              ], <int>[
                65,
                148,
                51,
                133,
                16,
                118,
                247,
                212,
                119,
                157,
                159,
                161,
                242,
                20,
                9,
                18
              ])] as Map<String, dynamic>),
        content: p8i4IIRzNri[_obfStr(<int>[
                  68,
                  42,
                  123,
                  68,
                  202,
                  94,
                  51,
                  150,
                  233,
                  156,
                  59,
                  173
                ], <int>[
                  48,
                  72,
                  57,
                  78,
                  191,
                  62,
                  5
                ], <int>[
                  35,
                  251,
                  212,
                  28,
                  199,
                  7,
                  136,
                  47,
                  113,
                  250,
                  17,
                  36,
                  80,
                  188,
                  139,
                  177
                ])] ==
                null
            ? null
            : tVpFkNr4kpdb.fromJson(p8i4IIRzNri[_obfStr(<int>[
                178,
                75,
                110,
                23,
                20,
                168,
                238,
                2,
                219,
                17,
                90,
                13
              ], <int>[
                17,
                156,
                195,
                52,
                241,
                177,
                145
              ], <int>[
                204,
                233,
                184,
                32,
                92,
                48,
                88,
                101,
                122,
                83,
                254,
                166,
                88,
                158,
                252,
                178
              ])] as Map<String, dynamic>),
        sendUser: p8i4IIRzNri[_obfStr(<int>[
                  95,
                  187,
                  24,
                  96,
                  15,
                  25,
                  215,
                  191,
                  19,
                  124,
                  44,
                  48
                ], <int>[
                  160,
                  224,
                  1,
                  38,
                  253,
                  190,
                  162,
                  99,
                  30
                ], <int>[
                  79,
                  224,
                  156,
                  236,
                  189,
                  79,
                  142,
                  188,
                  94,
                  135,
                  72,
                  143,
                  144,
                  7,
                  192,
                  167
                ])] ==
                null
            ? null
            : tH7Pkmcf9h2bb.fromJson(p8i4IIRzNri[_obfStr(<int>[
                33,
                85,
                22,
                79,
                162,
                61,
                152,
                98,
                85,
                218,
                249,
                0
              ], <int>[
                15,
                8,
                182,
                41,
                114,
                64,
                198,
                31,
                109
              ], <int>[
                232,
                191,
                245,
                157,
                127,
                72,
                182,
                40,
                138,
                145,
                228,
                28,
                44,
                89,
                139,
                19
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

class taYuZ6b917VF {
  final String? appName;
  final int? owner;
  final String? roomId;
  final int? roomStatus;
  final List<tNc04Ybn2iCM>? stream;
  const taYuZ6b917VF(
      {this.appName, this.owner, this.roomId, this.roomStatus, this.stream});

  factory taYuZ6b917VF.fromJson(Map<String, dynamic> pU56O50OBT2) =>
      taYuZ6b917VF(
        appName: pU56O50OBT2[_obfStr(<int>[
          154,
          150,
          245,
          1,
          183,
          63,
          37,
          168,
          51,
          220,
          57,
          141
        ], <int>[
          134,
          165,
          95,
          1,
          27,
          8,
          68,
          17
        ], <int>[
          208,
          161,
          163,
          236,
          234,
          132,
          0,
          221,
          167,
          143,
          110,
          100,
          174,
          90,
          143,
          188
        ])]
            ?.toString(),
        owner: pU56O50OBT2[_obfStr(<int>[
          37,
          76,
          192,
          34,
          118,
          201,
          8,
          204,
          77,
          184,
          51,
          14
        ], <int>[
          52,
          247,
          154,
          158,
          194
        ], <int>[
          168,
          47,
          96,
          226,
          79,
          163,
          206,
          243,
          192,
          16,
          147,
          86,
          152,
          244,
          233,
          73
        ])] as int?,
        roomId: pU56O50OBT2[_obfStr(<int>[
          235,
          182,
          171,
          183,
          31,
          112,
          80,
          45,
          40,
          172,
          79,
          181
        ], <int>[
          96,
          107,
          65,
          63,
          46,
          205,
          203
        ], <int>[
          204,
          177,
          223,
          172,
          198,
          151,
          3,
          21,
          101,
          90,
          193,
          154,
          225,
          146,
          69,
          146
        ])]
            ?.toString(),
        roomStatus: pU56O50OBT2[_obfStr(<int>[
          14,
          94,
          164,
          8,
          111,
          142,
          109,
          67,
          203,
          241,
          88,
          158
        ], <int>[
          210,
          9,
          71,
          234,
          187,
          54,
          31,
          125,
          35,
          173,
          168
        ], <int>[
          113,
          107,
          12,
          9,
          33,
          140,
          38,
          88,
          42,
          37,
          7,
          92,
          112,
          61,
          103,
          171
        ])] as int?,
        stream: (pU56O50OBT2[_obfStr(<int>[
          71,
          15,
          132,
          194,
          229,
          235,
          146,
          169,
          143,
          141,
          229,
          5
        ], <int>[
          215,
          177,
          228,
          192,
          118,
          88
        ], <int>[
          223,
          155,
          161,
          205,
          202,
          41,
          93,
          182,
          204,
          79,
          255,
          237,
          4,
          54,
          54,
          246
        ])] as List?)
            ?.map((pH4thy2OZjN) =>
                tNc04Ybn2iCM.fromJson(pH4thy2OZjN as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'app_name': appName,
        'owner': owner,
        'room_id': roomId,
        'room_status': roomStatus,
        'stream': stream?.map((pS9iF3bEZWaM) => pS9iF3bEZWaM.toJson()).toList(),
      };
}

class tNc04Ybn2iCM {
  final String? streamId;
  final int? uid;
  const tNc04Ybn2iCM({this.streamId, this.uid});

  factory tNc04Ybn2iCM.fromJson(Map<String, dynamic> pXBM3Kw9ZTm) =>
      tNc04Ybn2iCM(
          streamId: pXBM3Kw9ZTm[_obfStr(<int>[
            31,
            237,
            118,
            148,
            102,
            23,
            214,
            136,
            122,
            38,
            184,
            105
          ], <int>[
            203,
            157,
            140,
            239,
            41,
            233,
            127,
            40,
            201
          ], <int>[
            199,
            190,
            3,
            154,
            142,
            228,
            231,
            155,
            92,
            251,
            59,
            54,
            147,
            238,
            239,
            145
          ])]
              ?.toString(),
          uid: pXBM3Kw9ZTm[_obfStr(<int>[
            129,
            59,
            43,
            135,
            54,
            41,
            253,
            130,
            237,
            136,
            246,
            226
          ], <int>[
            204,
            160,
            71
          ], <int>[
            84,
            172,
            49,
            119,
            41,
            192,
            192,
            161,
            29,
            179,
            177,
            144,
            119,
            33,
            154,
            238
          ])] as int?);

  Map<String, dynamic> toJson() => {'stream_id': streamId, 'uid': uid};
}

class t4m2JfcXhJgD {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tBbPeSJ76Ob? linkMsg;

  const t4m2JfcXhJgD({this.dest, this.priority, this.liveId, this.linkMsg});

  factory t4m2JfcXhJgD.fromJson(Map<String, dynamic> pHX4ShceVSXE) =>
      t4m2JfcXhJgD(
        dest: pHX4ShceVSXE[_obfStr(<int>[
          62,
          147,
          106,
          149,
          18,
          101,
          62,
          80,
          18,
          161,
          207,
          101
        ], <int>[
          64,
          143,
          154,
          86
        ], <int>[
          19,
          172,
          111,
          210,
          130,
          220,
          94,
          67,
          63,
          90,
          219,
          206,
          181,
          179,
          46,
          76
        ])] as int?,
        priority: pHX4ShceVSXE[_obfStr(<int>[
          85,
          110,
          31,
          146,
          62,
          245,
          225,
          140,
          94,
          17,
          29,
          95
        ], <int>[
          168,
          107,
          4,
          7,
          143,
          150,
          29,
          10
        ], <int>[
          84,
          131,
          85,
          49,
          167,
          15,
          250,
          209,
          19,
          194,
          19,
          192,
          224,
          250,
          102,
          25
        ])] as int?,
        liveId: pHX4ShceVSXE[_obfStr(<int>[
          150,
          43,
          232,
          162,
          66,
          215,
          92,
          103,
          159,
          193,
          104,
          237
        ], <int>[
          192,
          34,
          60,
          124,
          248,
          91,
          71
        ], <int>[
          55,
          233,
          0,
          85,
          45,
          86,
          25,
          54,
          86,
          76,
          99,
          28,
          57,
          93,
          8,
          94
        ])]
            ?.toString(),
        linkMsg: pHX4ShceVSXE[_obfStr(<int>[
                  33,
                  229,
                  203,
                  162,
                  32,
                  28,
                  213,
                  179,
                  38,
                  188,
                  37,
                  221
                ], <int>[
                  156,
                  124,
                  149,
                  2,
                  168,
                  176,
                  147,
                  212
                ], <int>[
                  162,
                  214,
                  241,
                  91,
                  1,
                  122,
                  67,
                  151,
                  68,
                  9,
                  17,
                  21,
                  24,
                  163,
                  166,
                  213
                ])] ==
                null
            ? null
            : tBbPeSJ76Ob.fromJson(pHX4ShceVSXE[_obfStr(<int>[
                157,
                34,
                121,
                182,
                66,
                26,
                218,
                34,
                68,
                69,
                34,
                1
              ], <int>[
                72,
                68,
                217,
                28,
                222,
                117,
                153,
                213
              ], <int>[
                25,
                131,
                162,
                83,
                205,
                238,
                178,
                6,
                211,
                198,
                228,
                157,
                102,
                240,
                210,
                14
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tBbPeSJ76Ob {
  final String? tp; // 'gold_coin_update'
  final int? uid;
  const tBbPeSJ76Ob({this.tp, this.uid});

  factory tBbPeSJ76Ob.fromJson(Map<String, dynamic> pl58BpGBAkcb) =>
      tBbPeSJ76Ob(
          tp: pl58BpGBAkcb[_obfStr(<int>[
            67,
            12,
            82,
            43,
            26,
            153,
            209,
            234,
            77,
            31,
            245,
            120
          ], <int>[
            153,
            193
          ], <int>[
            188,
            220,
            225,
            70,
            112,
            23,
            91,
            158,
            235,
            240,
            202,
            11,
            209,
            179,
            232,
            241
          ])]
              ?.toString(),
          uid: pl58BpGBAkcb[_obfStr(<int>[
            193,
            127,
            187,
            219,
            108,
            77,
            36,
            150,
            141,
            5,
            230,
            116
          ], <int>[
            63,
            237,
            32
          ], <int>[
            181,
            247,
            205,
            74,
            128,
            205,
            232,
            62,
            134,
            224,
            119,
            106,
            5,
            37,
            172,
            229
          ])] as int?);

  Map<String, dynamic> toJson() => {'tp': tp, 'uid': uid};
}

class tmhDYYbG9J81 {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tCwRE1tId8? linkMsg;

  const tmhDYYbG9J81({this.dest, this.priority, this.liveId, this.linkMsg});

  factory tmhDYYbG9J81.fromJson(Map<String, dynamic> pgCFddid3Qt) =>
      tmhDYYbG9J81(
        dest: pgCFddid3Qt[_obfStr(<int>[
          184,
          252,
          66,
          181,
          167,
          24,
          142,
          14,
          171,
          144,
          8,
          238
        ], <int>[
          123,
          125,
          248,
          68
        ], <int>[
          93,
          254,
          219,
          124,
          173,
          184,
          252,
          17,
          186,
          244,
          74,
          146,
          16,
          186,
          160,
          87
        ])] as int?,
        priority: pgCFddid3Qt[_obfStr(<int>[
          2,
          158,
          154,
          231,
          177,
          67,
          74,
          199,
          127,
          159,
          233,
          77
        ], <int>[
          168,
          10,
          50,
          220,
          25,
          84,
          150,
          83
        ], <int>[
          148,
          252,
          171,
          254,
          129,
          23,
          208,
          4,
          118,
          2,
          27,
          151,
          248,
          90,
          211,
          161
        ])] as int?,
        liveId: pgCFddid3Qt[_obfStr(<int>[
          69,
          119,
          74,
          90,
          151,
          94,
          168,
          99,
          119,
          218,
          222,
          114
        ], <int>[
          135,
          49,
          160,
          121,
          218,
          80,
          51
        ], <int>[
          143,
          81,
          230,
          220,
          121,
          100,
          136,
          35,
          95,
          50,
          15,
          24,
          141,
          80,
          41,
          15
        ])]
            ?.toString(),
        linkMsg: pgCFddid3Qt[_obfStr(<int>[
                  47,
                  90,
                  17,
                  74,
                  170,
                  198,
                  20,
                  177,
                  126,
                  206,
                  114,
                  156
                ], <int>[
                  238,
                  156,
                  180,
                  169,
                  80,
                  134,
                  191,
                  5
                ], <int>[
                  113,
                  78,
                  158,
                  82,
                  4,
                  23,
                  125,
                  135,
                  79,
                  136,
                  131,
                  181,
                  149,
                  150,
                  228,
                  158
                ])] ==
                null
            ? null
            : tCwRE1tId8.fromJson(pgCFddid3Qt[_obfStr(<int>[
                77,
                100,
                166,
                43,
                196,
                203,
                129,
                102,
                23,
                27,
                121,
                145
              ], <int>[
                244,
                157,
                47,
                191,
                188,
                164,
                29,
                171
              ], <int>[
                251,
                7,
                22,
                154,
                31,
                198,
                139,
                14,
                246,
                223,
                136,
                107,
                160,
                141,
                196,
                224
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tCwRE1tId8 {
  final String? tp; // 'send_wishlist_gift_pop'
  final tO621KbuPikr? giftInfo;
  const tCwRE1tId8({this.tp, this.giftInfo});

  factory tCwRE1tId8.fromJson(Map<String, dynamic> p767Dkc6CBBR) => tCwRE1tId8(
        tp: p767Dkc6CBBR[_obfStr(<int>[
          226,
          168,
          250,
          196,
          223,
          170,
          174,
          30,
          165,
          255,
          251,
          168
        ], <int>[
          182,
          66
        ], <int>[
          207,
          251,
          162,
          121,
          27,
          209,
          138,
          79,
          53,
          11,
          245,
          199,
          218,
          117,
          54,
          20
        ])]
            ?.toString(),
        giftInfo: p767Dkc6CBBR[_obfStr(<int>[
                  223,
                  251,
                  84,
                  228,
                  129,
                  49,
                  187,
                  17,
                  128,
                  7,
                  233,
                  22
                ], <int>[
                  151,
                  36,
                  60,
                  122,
                  114,
                  220,
                  84,
                  130,
                  218
                ], <int>[
                  251,
                  113,
                  5,
                  153,
                  237,
                  232,
                  209,
                  75,
                  72,
                  4,
                  44,
                  8,
                  27,
                  204,
                  147,
                  128
                ])] ==
                null
            ? null
            : tO621KbuPikr.fromJson(p767Dkc6CBBR[_obfStr(<int>[
                121,
                204,
                52,
                48,
                68,
                181,
                1,
                45,
                97,
                65,
                63,
                252
              ], <int>[
                6,
                80,
                212,
                59,
                197,
                179,
                213,
                106,
                49
              ], <int>[
                48,
                97,
                191,
                146,
                28,
                241,
                108,
                143,
                90,
                25,
                59,
                112,
                121,
                112,
                238,
                8
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {'tp': tp, 'gift_info': giftInfo?.toJson()};
}

class tO621KbuPikr {
  final int? busiType;
  final int? giftAttr;
  final String? giftPic;
  final int? giftType;
  final tRWYgrc7A6hg? giftName;
  final int? iconId;
  final int? id;
  final num? price;
  final int? resId;
  final int? status;
  final List<dynamic>? vipConf;

  const tO621KbuPikr({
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

  factory tO621KbuPikr.fromJson(Map<String, dynamic> p8ecXouKyeq) =>
      tO621KbuPikr(
        busiType: p8ecXouKyeq[_obfStr(<int>[
          203,
          192,
          216,
          57,
          108,
          110,
          82,
          26,
          86,
          106,
          119,
          145
        ], <int>[
          8,
          51,
          43,
          228,
          56,
          13,
          3,
          51,
          149
        ], <int>[
          203,
          78,
          121,
          84,
          89,
          184,
          55,
          209,
          117,
          2,
          98,
          253,
          91,
          123,
          75,
          178
        ])] as int?,
        giftAttr: p8ecXouKyeq[_obfStr(<int>[
          90,
          142,
          128,
          181,
          121,
          122,
          92,
          37,
          241,
          206,
          26,
          112
        ], <int>[
          228,
          93,
          158,
          128,
          177,
          250,
          26,
          251,
          70
        ], <int>[
          69,
          137,
          95,
          38,
          98,
          37,
          201,
          164,
          98,
          59,
          135,
          216,
          192,
          86,
          193,
          60
        ])] as int?,
        giftPic: p8ecXouKyeq[_obfStr(<int>[
          46,
          103,
          16,
          176,
          93,
          153,
          22,
          223,
          196,
          115,
          172,
          85
        ], <int>[
          90,
          10,
          36,
          67,
          24,
          26,
          51,
          169
        ], <int>[
          246,
          8,
          191,
          129,
          213,
          35,
          153,
          240,
          106,
          74,
          183,
          245,
          161,
          41,
          89,
          207
        ])]
            ?.toString(),
        giftType: p8ecXouKyeq[_obfStr(<int>[
          40,
          65,
          47,
          73,
          132,
          209,
          223,
          96,
          150,
          4,
          122,
          41
        ], <int>[
          187,
          227,
          125,
          173,
          192,
          38,
          210,
          158,
          61
        ], <int>[
          238,
          64,
          148,
          68,
          72,
          173,
          171,
          71,
          0,
          9,
          64,
          139,
          130,
          43,
          156,
          195
        ])] as int?,
        giftName: p8ecXouKyeq[_obfStr(<int>[213, 98, 31, 199, 254, 100, 66, 148, 98, 185, 170, 22], <int>[80, 234, 82, 222, 182, 59, 229, 58, 85], <int>[145, 99, 213, 189, 11, 138, 37, 240, 22, 71, 144, 135, 228, 12, 163, 77])] == null
            ? null
            : tRWYgrc7A6hg.fromJson((p8ecXouKyeq[_obfStr(<int>[
                147,
                11,
                93,
                163,
                41,
                70,
                214,
                219,
                62,
                111,
                85,
                45
              ], <int>[
                36,
                156,
                233,
                151,
                5,
                190,
                158,
                249,
                196
              ], <int>[
                212,
                191,
                216,
                253,
                28,
                109,
                79,
                10,
                34,
                208,
                35,
                98,
                241,
                43,
                94,
                211
              ])] as Map<String, dynamic>)[_obfStr(
                <int>[47, 6, 209, 183, 162, 163, 230, 253, 113, 19, 79, 62],
                <int>[114, 73, 24, 157, 86, 229, 128, 73, 96],
                <int>[82, 34, 140, 232, 224, 11, 248, 121, 226, 187, 161, 186, 149, 138, 165, 11])] as Map<String, dynamic>),
        iconId: p8ecXouKyeq[_obfStr(<int>[
          45,
          183,
          149,
          28,
          222,
          67,
          100,
          136,
          38,
          71,
          229,
          37
        ], <int>[
          18,
          194,
          211,
          91,
          220,
          216,
          227
        ], <int>[
          227,
          76,
          199,
          164,
          233,
          12,
          210,
          82,
          9,
          163,
          94,
          103,
          92,
          26,
          78,
          211
        ])] as int?,
        id: p8ecXouKyeq[_obfStr(<int>[
          143,
          99,
          213,
          130,
          187,
          68,
          66,
          34,
          233,
          107,
          226,
          111
        ], <int>[
          89,
          57
        ], <int>[
          213,
          214,
          123,
          159,
          16,
          5,
          209,
          64,
          164,
          22,
          201,
          191,
          239,
          88,
          41,
          148
        ])] as int?,
        price: p8ecXouKyeq[_obfStr(<int>[
          237,
          182,
          119,
          99,
          70,
          206,
          97,
          61,
          184,
          235,
          207,
          130
        ], <int>[
          124,
          100,
          60,
          215,
          241
        ], <int>[
          146,
          215,
          33,
          238,
          50,
          179,
          86,
          49,
          19,
          139,
          222,
          110,
          123,
          31,
          20,
          244
        ])] as num?,
        resId: p8ecXouKyeq[_obfStr(<int>[
          181,
          212,
          88,
          100,
          224,
          163,
          119,
          96,
          60,
          155,
          104,
          253
        ], <int>[
          244,
          243,
          60,
          49,
          208,
          228
        ], <int>[
          249,
          112,
          225,
          96,
          165,
          43,
          105,
          163,
          12,
          241,
          228,
          225,
          33,
          184,
          220,
          238
        ])] as int?,
        status: p8ecXouKyeq[_obfStr(<int>[
          63,
          30,
          196,
          125,
          187,
          242,
          5,
          170,
          254,
          194,
          172,
          32
        ], <int>[
          151,
          58,
          198,
          146,
          9,
          125
        ], <int>[
          232,
          35,
          218,
          89,
          167,
          60,
          203,
          102,
          47,
          217,
          172,
          18,
          87,
          187,
          166,
          217
        ])] as int?,
        vipConf: (p8ecXouKyeq[_obfStr(<int>[
          153,
          163,
          26,
          117,
          152,
          18,
          148,
          90,
          27,
          48,
          123,
          96
        ], <int>[
          194,
          192,
          247,
          252,
          84,
          165,
          30,
          238
        ], <int>[
          3,
          142,
          228,
          207,
          189,
          135,
          207,
          230,
          116,
          201,
          54,
          69,
          182,
          68,
          235,
          203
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
