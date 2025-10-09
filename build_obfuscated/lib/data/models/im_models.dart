// IM 相关数据模型（由 TS 接口转为 Dart）
// 说明：字段尽量与后端返回保持一致，均为可选，便于兼容

import 'user_models.dart';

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

// 获取快捷语返回数据
class tUzGPrzbN7fb {
  // 其它动态键值：任意 key -> 文本数组
  final Map<String, List<String>> entries;
  final List<String>? hiText;
  final List<String>? enText;
  final List<String>? arText;

  const tUzGPrzbN7fb({
    required this.entries,
    this.hiText,
    this.enText,
    this.arText,
  });

  factory tUzGPrzbN7fb.fromJson(Map<String, dynamic> p2vBSJPiQpV) {
    final lMOvEOaJjpfb = <String, List<String>>{};
    for (final e in p2vBSJPiQpV.entries) {
      final lmelj4byBmWp = e.value;
      if (lmelj4byBmWp is List) {
        lMOvEOaJjpfb[e.key] =
            lmelj4byBmWp.map((p1xOT0Jyesq) => p1xOT0Jyesq.toString()).toList();
      }
    }
    return tUzGPrzbN7fb(
      entries: lMOvEOaJjpfb,
      hiText: (p2vBSJPiQpV[_obfStr(<int>[
        166,
        118,
        140,
        51,
        23,
        17,
        106,
        112,
        139,
        2,
        62,
        254
      ], <int>[
        235,
        215,
        60,
        133,
        138,
        109,
        249
      ], <int>[
        64,
        49,
        80,
        72,
        92,
        100,
        253,
        35,
        110,
        190,
        121,
        216,
        107,
        101,
        166,
        121
      ])] as List?)
          ?.map((pivkfKUCbAO) => pivkfKUCbAO.toString())
          .toList(),
      enText: (p2vBSJPiQpV[_obfStr(<int>[
        178,
        220,
        133,
        208,
        255,
        243,
        186,
        94,
        171,
        92,
        129,
        24
      ], <int>[
        243,
        236,
        192,
        38,
        242,
        200,
        118
      ], <int>[
        231,
        155,
        140,
        12,
        26,
        11,
        174,
        61,
        141,
        14,
        35,
        70,
        193,
        47,
        219,
        43
      ])] as List?)
          ?.map((pnyr4lbxsepfb) => pnyr4lbxsepfb.toString())
          .toList(),
      arText: (p2vBSJPiQpV[_obfStr(<int>[
        104,
        27,
        159,
        195,
        214,
        221,
        123,
        122,
        143,
        182,
        27,
        51
      ], <int>[
        8,
        23,
        155,
        251,
        246,
        131,
        25
      ], <int>[
        90,
        167,
        65,
        127,
        0,
        80,
        205,
        255,
        32,
        98,
        124,
        162,
        93,
        185,
        92,
        208
      ])] as List?)
          ?.map((pEn6gjcZVbZfb) => pEn6gjcZVbZfb.toString())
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

class tEjt7pbQuslJ {
  final int? num;
  const tEjt7pbQuslJ({this.num});

  factory tEjt7pbQuslJ.fromJson(Map<String, dynamic> pK6PPVGU8Yh) =>
      tEjt7pbQuslJ(
          num: pK6PPVGU8Yh[_obfStr(<int>[
        31,
        3,
        176,
        47,
        67,
        40,
        243,
        208,
        9,
        105,
        43,
        66
      ], <int>[
        201,
        175,
        225
      ], <int>[
        66,
        154,
        225,
        224,
        55,
        101,
        61,
        211,
        87,
        83,
        2,
        133,
        182,
        67,
        71,
        220
      ])] as int?);

  Map<String, dynamic> toJson() => {'num': num};
}

// 会话是否有更多（1 有更多 0 没有更多）
enum e4ucYqbgq8X {
  evdJQksnvjDZ(1),
  evo5oVqbrBTwR(0);

  final int value;
  const e4ucYqbgq8X(this.value);

  static e4ucYqbgq8X? fromJson(dynamic ppil8CbN6PiJ) {
    if (ppil8CbN6PiJ is int) {
      return ppil8CbN6PiJ == 1
          ? e4ucYqbgq8X.evdJQksnvjDZ
          : e4ucYqbgq8X.evo5oVqbrBTwR;
    }
    return null;
  }
}

class tx3TrBBAR8R {
  final List<tIKKdZDKJCT>? contacts;
  final e4ucYqbgq8X? hasMore;
  final int? nextBusType;
  final int? nextVersionId;

  const tx3TrBBAR8R({
    this.contacts,
    this.hasMore,
    this.nextBusType,
    this.nextVersionId,
  });

  factory tx3TrBBAR8R.fromJson(Map<String, dynamic> p3L9iybUrjll) =>
      tx3TrBBAR8R(
        contacts: (p3L9iybUrjll[_obfStr(<int>[
          121,
          72,
          189,
          72,
          226,
          253,
          69,
          112,
          73,
          41,
          218,
          45
        ], <int>[
          100,
          62,
          250,
          30,
          0,
          209,
          147,
          186
        ], <int>[
          57,
          93,
          81,
          255,
          187,
          105,
          53,
          63,
          77,
          255,
          119,
          172,
          99,
          183,
          151,
          27
        ])] as List?)
            ?.map((pF4NH5M4fXgb) =>
                tIKKdZDKJCT.fromJson(pF4NH5M4fXgb as Map<String, dynamic>))
            .toList(),
        hasMore: e4ucYqbgq8X.fromJson(p3L9iybUrjll[_obfStr(<int>[
          142,
          80,
          242,
          53,
          40,
          201,
          216,
          35,
          171,
          80,
          8,
          54
        ], <int>[
          35,
          116,
          60,
          67,
          249,
          249,
          61,
          95
        ], <int>[
          155,
          115,
          111,
          196,
          6,
          103,
          236,
          11,
          64,
          245,
          228,
          41,
          23,
          243,
          86,
          42
        ])]),
        nextBusType: p3L9iybUrjll[_obfStr(<int>[
          230,
          57,
          67,
          159,
          32,
          23,
          197,
          141,
          62,
          95,
          147,
          137
        ], <int>[
          237,
          201,
          243,
          75,
          52,
          130,
          193,
          213,
          131,
          212,
          17,
          148,
          233
        ], <int>[
          125,
          212,
          68,
          152,
          7,
          177,
          250,
          150,
          190,
          54,
          182,
          107,
          197,
          52,
          12,
          126
        ])] as int?,
        nextVersionId: p3L9iybUrjll[_obfStr(<int>[
          96,
          46,
          177,
          216,
          32,
          231,
          237,
          95,
          158,
          252,
          36,
          201
        ], <int>[
          81,
          252,
          32,
          108,
          248,
          108,
          245,
          108,
          75,
          19,
          84,
          190,
          56,
          101,
          15
        ], <int>[
          196,
          205,
          206,
          169,
          195,
          80,
          202,
          133,
          57,
          91,
          88,
          214,
          30,
          28,
          95,
          24
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'contacts':
            contacts?.map((pRjWXncqzlI) => pRjWXncqzlI.toJson()).toList(),
        'has_more': hasMore?.value,
        'next_bus_type': nextBusType,
        'next_version_id': nextVersionId,
      };
}

class taKpFeEGdRe {
  final List<tcXcGucbbWDbb>? list;
  final int? hasMore; // 1 有更多 0 没有更多
  final int? nextVersionId;

  const taKpFeEGdRe({this.list, this.hasMore, this.nextVersionId});

  factory taKpFeEGdRe.fromJson(Map<String, dynamic> pjadlmcJNEkZ) =>
      taKpFeEGdRe(
        list: (pjadlmcJNEkZ[_obfStr(<int>[
          105,
          254,
          205,
          97,
          202,
          53,
          63,
          188,
          243,
          145,
          117,
          181
        ], <int>[
          177,
          124,
          31,
          239
        ], <int>[
          160,
          12,
          214,
          179,
          141,
          20,
          213,
          129,
          185,
          38,
          78,
          31,
          93,
          66,
          55,
          7
        ])] as List?)
            ?.map((pRI9CDH7468) =>
                tcXcGucbbWDbb.fromJson(pRI9CDH7468 as Map<String, dynamic>))
            .toList(),
        hasMore: pjadlmcJNEkZ[_obfStr(<int>[
          11,
          18,
          184,
          62,
          156,
          3,
          127,
          58,
          159,
          211,
          40,
          243
        ], <int>[
          60,
          101,
          130,
          253,
          91,
          94,
          69,
          223
        ], <int>[
          83,
          196,
          112,
          154,
          39,
          117,
          238,
          137,
          118,
          66,
          162,
          24,
          248,
          29,
          25,
          171
        ])] as int?,
        nextVersionId: pjadlmcJNEkZ[_obfStr(<int>[
          86,
          223,
          95,
          147,
          34,
          111,
          233,
          121,
          249,
          11,
          76,
          254
        ], <int>[
          239,
          216,
          133,
          60,
          89,
          40,
          139,
          196,
          140,
          161,
          155,
          185,
          154,
          146,
          130
        ], <int>[
          136,
          149,
          136,
          44,
          50,
          176,
          249,
          14,
          99,
          176,
          237,
          71,
          24,
          142,
          125,
          27
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'list': list?.map((pdi72Tb6FMpX) => pdi72Tb6FMpX.toJson()).toList(),
        'has_more': hasMore,
        'next_version_id': nextVersionId,
      };
}

// 1 单聊 2 群聊
enum eE0Qxkb4EWmf {
  evTevevbnYvPU(1),
  evWlb2CbQ27Bbb(2);

  final int value;
  const eE0Qxkb4EWmf(this.value);

  static eE0Qxkb4EWmf? fromJson(dynamic pOqMnDh9Vdx) {
    if (pOqMnDh9Vdx is int) {
      return pOqMnDh9Vdx == 2
          ? eE0Qxkb4EWmf.evWlb2CbQ27Bbb
          : eE0Qxkb4EWmf.evTevevbnYvPU;
    }
    return null;
  }
}

class tIKKdZDKJCT {
  final int? contactId;
  final eE0Qxkb4EWmf? contactType;
  final int? contactBusType;
  final tyNGjFadNzQ? peerUser;
  final int? versionId;
  final int? updateTime;
  final int? updateTimeMs;
  final tcXcGucbbWDbb? lastMsg;
  final int? unreadGiftCount;
  final int? unreadCount;
  final String? unreadContent;
  final bool? isOfficial;

  const tIKKdZDKJCT({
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

  factory tIKKdZDKJCT.fromJson(Map<String, dynamic> pNPdW8m8kqU) => tIKKdZDKJCT(
        contactId: pNPdW8m8kqU[_obfStr(<int>[
          8,
          117,
          171,
          180,
          240,
          51,
          132,
          186,
          107,
          33,
          63,
          146
        ], <int>[
          143,
          126,
          76,
          61,
          251,
          89,
          209,
          179,
          239,
          238
        ], <int>[
          130,
          143,
          218,
          254,
          213,
          98,
          112,
          129,
          218,
          252,
          163,
          147,
          220,
          198,
          106,
          57
        ])] as int?,
        contactType: eE0Qxkb4EWmf.fromJson(pNPdW8m8kqU[_obfStr(<int>[
          117,
          1,
          220,
          47,
          40,
          251,
          233,
          241,
          38,
          42,
          79,
          135
        ], <int>[
          193,
          27,
          212,
          55,
          234,
          222,
          24,
          43,
          22,
          143,
          88,
          162
        ], <int>[
          162,
          83,
          84,
          51,
          26,
          214,
          240,
          68,
          171,
          1,
          184,
          194,
          177,
          27,
          237,
          53
        ])]),
        contactBusType: pNPdW8m8kqU[_obfStr(<int>[
          132,
          195,
          19,
          219,
          42,
          190,
          155,
          180,
          154,
          8,
          103,
          14
        ], <int>[
          192,
          80,
          89,
          143,
          212,
          170,
          5,
          107,
          129,
          182,
          11,
          223,
          220,
          17,
          155,
          202
        ], <int>[
          244,
          48,
          90,
          179,
          99,
          1,
          232,
          1,
          43,
          63,
          158,
          143,
          161,
          231,
          221,
          141
        ])] as int?,
        peerUser: pNPdW8m8kqU[_obfStr(<int>[
                  229,
                  175,
                  174,
                  179,
                  4,
                  212,
                  164,
                  185,
                  117,
                  136,
                  32,
                  35
                ], <int>[
                  31,
                  63,
                  247,
                  88,
                  116,
                  176,
                  29,
                  139,
                  71
                ], <int>[
                  101,
                  202,
                  250,
                  36,
                  61,
                  83,
                  69,
                  2,
                  254,
                  11,
                  218,
                  214,
                  154,
                  158,
                  236,
                  89
                ])] ==
                null
            ? null
            : tyNGjFadNzQ.fromJson(pNPdW8m8kqU[_obfStr(<int>[
                111,
                115,
                109,
                196,
                177,
                125,
                83,
                221,
                8,
                125,
                31,
                227
              ], <int>[
                5,
                227,
                191,
                135,
                115,
                169,
                190,
                118,
                171
              ], <int>[
                80,
                180,
                178,
                225,
                3,
                62,
                212,
                141,
                99,
                223,
                6,
                14,
                215,
                11,
                92,
                116
              ])] as Map<String, dynamic>),
        versionId: pNPdW8m8kqU[_obfStr(<int>[
          185,
          224,
          33,
          204,
          63,
          65,
          198,
          64,
          14,
          249,
          109,
          29
        ], <int>[
          42,
          117,
          252,
          95,
          41,
          196,
          212,
          148,
          205,
          70
        ], <int>[
          202,
          224,
          255,
          112,
          59,
          114,
          236,
          56,
          154,
          172,
          37,
          170,
          95,
          131,
          22,
          175
        ])] as int?,
        updateTime: pNPdW8m8kqU[_obfStr(<int>[
          49,
          138,
          216,
          91,
          254,
          42,
          66,
          48,
          0,
          108,
          90,
          76
        ], <int>[
          116,
          214,
          206,
          69,
          245,
          204,
          130,
          116,
          251,
          108,
          187
        ], <int>[
          249,
          86,
          139,
          30,
          126,
          73,
          36,
          191,
          14,
          135,
          195,
          208,
          102,
          199,
          188,
          16
        ])] as int?,
        updateTimeMs: pNPdW8m8kqU[_obfStr(<int>[
          55,
          187,
          76,
          236,
          110,
          57,
          237,
          151,
          94,
          149,
          107,
          23
        ], <int>[
          2,
          67,
          117,
          122,
          179,
          95,
          26,
          57,
          75,
          122,
          99,
          87,
          60,
          211
        ], <int>[
          27,
          137,
          237,
          245,
          88,
          242,
          100,
          172,
          52,
          10,
          54,
          134,
          64,
          50,
          106,
          84
        ])] as int?,
        lastMsg: pNPdW8m8kqU[_obfStr(<int>[
                  131,
                  253,
                  80,
                  243,
                  33,
                  55,
                  141,
                  106,
                  1,
                  207,
                  192,
                  133
                ], <int>[
                  31,
                  56,
                  100,
                  92,
                  254,
                  163,
                  89,
                  107
                ], <int>[
                  56,
                  144,
                  23,
                  100,
                  11,
                  225,
                  202,
                  110,
                  15,
                  22,
                  57,
                  68,
                  113,
                  28,
                  183,
                  213
                ])] ==
                null
            ? null
            : tcXcGucbbWDbb.fromJson(pNPdW8m8kqU[_obfStr(<int>[
                136,
                178,
                32,
                202,
                195,
                162,
                89,
                210,
                93,
                199,
                223,
                207
              ], <int>[
                213,
                165,
                145,
                152,
                216,
                95,
                9,
                27
              ], <int>[
                67,
                85,
                183,
                28,
                240,
                89,
                111,
                101,
                83,
                235,
                186,
                207,
                56,
                156,
                252,
                233
              ])] as Map<String, dynamic>),
        unreadGiftCount: pNPdW8m8kqU[_obfStr(<int>[
          203,
          126,
          208,
          132,
          54,
          225,
          224,
          42,
          223,
          181,
          245,
          57
        ], <int>[
          155,
          148,
          251,
          157,
          109,
          95,
          97,
          217,
          152,
          84,
          137,
          209,
          73,
          72,
          115,
          92,
          227
        ], <int>[
          70,
          201,
          17,
          57,
          218,
          232,
          70,
          203,
          20,
          72,
          142,
          86,
          50,
          5,
          208,
          48
        ])] as int?,
        unreadCount: pNPdW8m8kqU[_obfStr(<int>[
          30,
          91,
          182,
          35,
          235,
          159,
          128,
          220,
          53,
          243,
          29,
          160
        ], <int>[
          30,
          66,
          132,
          139,
          52,
          63,
          132,
          85,
          225,
          143,
          170,
          203
        ], <int>[
          76,
          178,
          52,
          23,
          178,
          107,
          203,
          70,
          236,
          249,
          253,
          142,
          158,
          235,
          21,
          88
        ])] as int?,
        unreadContent: pNPdW8m8kqU[_obfStr(<int>[
          30,
          124,
          36,
          206,
          251,
          209,
          127,
          74,
          74,
          0,
          194,
          165
        ], <int>[
          131,
          161,
          253,
          24,
          10,
          156,
          211,
          174,
          80,
          30,
          60,
          187,
          185,
          111
        ], <int>[
          253,
          157,
          68,
          86,
          255,
          97,
          161,
          6,
          237,
          29,
          100,
          244,
          28,
          220,
          38,
          68
        ])]
            ?.toString(),
        isOfficial: pNPdW8m8kqU[_obfStr(<int>[
          194,
          165,
          157,
          228,
          154,
          59,
          251,
          156,
          107,
          69,
          205,
          132
        ], <int>[
          29,
          38,
          10,
          205,
          35,
          120,
          200,
          210,
          86,
          63,
          81
        ], <int>[
          77,
          87,
          79,
          136,
          111,
          45,
          20,
          111,
          11,
          73,
          218,
          33,
          181,
          120,
          35,
          175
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
enum ePJrmtbVDVPj {
  evvPzoybHszR(1),
  ev8Z1QbZUTMib(2),
  evNNQTYA2pHjb(3),
  evRjEnl6J3K9(4),
  evgC9AiyHVKE(5),
  evDK6xebJCH5r(6),
  evkQvNCbpOYqs(7),
  evDpvgZbeEYzC(8),
  evW9OZKbhU5bs(9),
  evu2BFEb2nejd(10),
  evmixoub34GLT(11);

  final int value;
  const ePJrmtbVDVPj(this.value);
  static ePJrmtbVDVPj? fromJson(dynamic pH9WjmbVekdS) {
    if (pH9WjmbVekdS is int) {
      return ePJrmtbVDVPj.values.firstWhere(
        (pNpv5lbvfAIl) => pNpv5lbvfAIl.value == pH9WjmbVekdS,
        orElse: () => ePJrmtbVDVPj.evvPzoybHszR,
      );
    }
    return null;
  }
}

class tcXcGucbbWDbb {
  final int? contactId;
  final tqU3F4bS62Lq? sendUser;
  final int? senderUid;
  final tprGlTnaW6S? content;
  final tD9rQgwuMBg? meta;
  final bool? showRewardInfo;
  final num? diamondPrice;
  final String? liveId;
  final int? createTime;
  final int? createTimeMs;
  final int? msgId;
  final ePJrmtbVDVPj? msgType;
  final int? peerUid;
  final int? receiverUid;
  final int? updateTime;
  final int? updateTimeMs;

  const tcXcGucbbWDbb({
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

  factory tcXcGucbbWDbb.fromJson(Map<String, dynamic> p4edbibDaNT8) =>
      tcXcGucbbWDbb(
        contactId: p4edbibDaNT8[_obfStr(<int>[
          138,
          254,
          127,
          9,
          163,
          41,
          48,
          172,
          115,
          115,
          190,
          119
        ], <int>[
          235,
          155,
          14,
          165,
          56,
          129,
          180,
          28,
          220,
          84
        ], <int>[
          79,
          98,
          180,
          5,
          184,
          162,
          40,
          53,
          142,
          0,
          140,
          171,
          207,
          190,
          164,
          167
        ])] as int?,
        sendUser: p4edbibDaNT8[_obfStr(<int>[
                  254,
                  192,
                  48,
                  158,
                  129,
                  102,
                  75,
                  153,
                  232,
                  102,
                  54,
                  190
                ], <int>[
                  67,
                  24,
                  233,
                  153,
                  56,
                  182,
                  190,
                  75,
                  179
                ], <int>[
                  17,
                  253,
                  203,
                  28,
                  80,
                  1,
                  8,
                  115,
                  233,
                  218,
                  136,
                  106,
                  245,
                  98,
                  118,
                  96
                ])] ==
                null
            ? null
            : tqU3F4bS62Lq.fromJson(p4edbibDaNT8[_obfStr(<int>[
                151,
                163,
                75,
                153,
                32,
                184,
                64,
                58,
                241,
                124,
                2,
                255
              ], <int>[
                205,
                196,
                66,
                37,
                132,
                87,
                152,
                82,
                220
              ], <int>[
                242,
                139,
                245,
                122,
                51,
                52,
                129,
                143,
                152,
                12,
                63,
                52,
                219,
                195,
                71,
                183
              ])] as Map<String, dynamic>),
        senderUid: p4edbibDaNT8[_obfStr(<int>[
          245,
          168,
          50,
          96,
          149,
          147,
          197,
          80,
          201,
          48,
          231,
          247
        ], <int>[
          77,
          76,
          82,
          195,
          173,
          76,
          227,
          192,
          58,
          252
        ], <int>[
          34,
          238,
          64,
          36,
          162,
          81,
          211,
          211,
          159,
          74,
          186,
          152,
          49,
          139,
          5,
          72
        ])] as int?,
        content: p4edbibDaNT8[_obfStr(<int>[
                  33,
                  165,
                  164,
                  96,
                  199,
                  122,
                  181,
                  183,
                  172,
                  57,
                  176,
                  249
                ], <int>[
                  16,
                  250,
                  201,
                  234,
                  36,
                  218,
                  202
                ], <int>[
                  40,
                  18,
                  143,
                  49,
                  5,
                  53,
                  196,
                  86,
                  197,
                  167,
                  210,
                  107,
                  46,
                  135,
                  28,
                  104
                ])] ==
                null
            ? null
            : tprGlTnaW6S.fromJson(p4edbibDaNT8[_obfStr(<int>[
                77,
                62,
                17,
                196,
                46,
                20,
                100,
                188,
                240,
                53,
                107,
                153
              ], <int>[
                241,
                102,
                131,
                148,
                87,
                172,
                4
              ], <int>[
                255,
                62,
                169,
                191,
                106,
                84,
                242,
                229,
                153,
                212,
                123,
                163,
                49,
                234,
                248,
                253
              ])] as Map<String, dynamic>),
        meta: p4edbibDaNT8[_obfStr(<int>[
                  206,
                  236,
                  40,
                  219,
                  108,
                  213,
                  52,
                  0,
                  253,
                  198,
                  194,
                  25
                ], <int>[
                  206,
                  105,
                  151,
                  162
                ], <int>[
                  142,
                  201,
                  180,
                  43,
                  10,
                  226,
                  241,
                  53,
                  154,
                  219,
                  218,
                  44,
                  34,
                  245,
                  79,
                  223
                ])] ==
                null
            ? null
            : tD9rQgwuMBg.fromJson(p4edbibDaNT8[_obfStr(<int>[
                194,
                17,
                230,
                56,
                25,
                140,
                52,
                144,
                130,
                77,
                56,
                187
              ], <int>[
                63,
                106,
                31,
                18
              ], <int>[
                244,
                156,
                129,
                72,
                180,
                106,
                70,
                29,
                41,
                126,
                85,
                162,
                11,
                150,
                181,
                222
              ])] as Map<String, dynamic>),
        showRewardInfo: p4edbibDaNT8[_obfStr(<int>[
          8,
          143,
          155,
          76,
          185,
          124,
          169,
          167,
          252,
          47,
          140,
          65
        ], <int>[
          118,
          246,
          199,
          18,
          250,
          86,
          232,
          209,
          230,
          67,
          178,
          138,
          145,
          42,
          100,
          0
        ], <int>[
          125,
          247,
          205,
          107,
          5,
          102,
          143,
          98,
          131,
          202,
          37,
          82,
          197,
          197,
          185,
          118
        ])] as bool?,
        diamondPrice: p4edbibDaNT8[_obfStr(<int>[
          129,
          35,
          193,
          232,
          12,
          187,
          144,
          64,
          254,
          105,
          200,
          72
        ], <int>[
          193,
          162,
          196,
          201,
          33,
          170,
          161,
          115,
          176,
          143,
          23,
          7,
          195
        ], <int>[
          66,
          234,
          224,
          207,
          4,
          181,
          9,
          55,
          64,
          176,
          80,
          197,
          255,
          130,
          108,
          99
        ])] as num?,
        liveId: p4edbibDaNT8[_obfStr(<int>[
          246,
          209,
          185,
          255,
          202,
          188,
          131,
          207,
          103,
          219,
          180,
          137
        ], <int>[
          125,
          10,
          133,
          112,
          162,
          120,
          22
        ], <int>[
          135,
          37,
          206,
          206,
          178,
          88,
          123,
          8,
          42,
          170,
          62,
          70,
          0,
          162,
          223,
          86
        ])]
            ?.toString(),
        createTime: p4edbibDaNT8[_obfStr(<int>[
          78,
          30,
          135,
          54,
          70,
          41,
          116,
          117,
          102,
          166,
          206,
          105
        ], <int>[
          111,
          125,
          13,
          108,
          163,
          107,
          46,
          190,
          10,
          215,
          12
        ], <int>[
          240,
          200,
          254,
          153,
          155,
          131,
          56,
          222,
          226,
          241,
          189,
          200,
          243,
          90,
          197,
          208
        ])] as int?,
        createTimeMs: p4edbibDaNT8[_obfStr(<int>[
          1,
          199,
          115,
          158,
          162,
          97,
          129,
          228,
          133,
          131,
          2,
          137
        ], <int>[
          87,
          78,
          210,
          215,
          215,
          207,
          177,
          159,
          191,
          45,
          156,
          240,
          139,
          146
        ], <int>[
          155,
          79,
          71,
          23,
          247,
          166,
          47,
          10,
          83,
          107,
          122,
          182,
          68,
          17,
          255,
          41
        ])] as int?,
        msgId: p4edbibDaNT8[_obfStr(<int>[
          233,
          170,
          225,
          7,
          180,
          198,
          33,
          101,
          107,
          148,
          158,
          88
        ], <int>[
          240,
          79,
          100,
          193,
          235,
          161
        ], <int>[
          136,
          123,
          153,
          143,
          194,
          162,
          188,
          175,
          97,
          0,
          199,
          28,
          21,
          140,
          157,
          171
        ])] as int?,
        msgType: ePJrmtbVDVPj.fromJson(p4edbibDaNT8[_obfStr(<int>[
          96,
          58,
          121,
          238,
          77,
          147,
          135,
          82,
          14,
          53,
          187,
          61
        ], <int>[
          117,
          119,
          68,
          223,
          89,
          113,
          54,
          192
        ], <int>[
          232,
          16,
          80,
          117,
          241,
          230,
          111,
          200,
          234,
          186,
          33,
          83,
          250,
          113,
          99,
          101
        ])]),
        peerUid: p4edbibDaNT8[_obfStr(<int>[
          19,
          213,
          158,
          243,
          77,
          156,
          187,
          192,
          167,
          42,
          179,
          200
        ], <int>[
          230,
          183,
          201,
          195,
          227,
          201,
          195,
          179
        ], <int>[
          21,
          64,
          229,
          166,
          134,
          1,
          211,
          248,
          242,
          28,
          205,
          223,
          122,
          14,
          51,
          219
        ])] as int?,
        receiverUid: p4edbibDaNT8[_obfStr(<int>[
          194,
          232,
          126,
          219,
          159,
          198,
          35,
          240,
          149,
          179,
          27,
          74
        ], <int>[
          242,
          53,
          201,
          200,
          135,
          199,
          85,
          58,
          125,
          35,
          30,
          112
        ], <int>[
          1,
          202,
          185,
          226,
          109,
          78,
          124,
          28,
          38,
          48,
          51,
          223,
          173,
          146,
          228,
          217
        ])] as int?,
        updateTime: p4edbibDaNT8[_obfStr(<int>[
          8,
          196,
          199,
          87,
          226,
          138,
          103,
          150,
          123,
          222,
          230,
          136
        ], <int>[
          14,
          223,
          101,
          6,
          17,
          219,
          211,
          184,
          118,
          249,
          101
        ], <int>[
          163,
          37,
          92,
          123,
          30,
          93,
          218,
          70,
          167,
          148,
          183,
          102,
          187,
          62,
          28,
          230
        ])] as int?,
        updateTimeMs: p4edbibDaNT8[_obfStr(<int>[
          181,
          48,
          137,
          138,
          62,
          117,
          58,
          158,
          199,
          150,
          100,
          210
        ], <int>[
          116,
          29,
          211,
          149,
          98,
          216,
          170,
          62,
          33,
          181,
          252,
          239,
          18,
          112
        ], <int>[
          65,
          23,
          104,
          160,
          131,
          108,
          176,
          79,
          240,
          110,
          19,
          199,
          67,
          112,
          234,
          190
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

class tprGlTnaW6S {
  final t7bAoLfjE9d? textContent;
  final tD1SUm4baX0? imageContent;
  final tc1nTRX8WRq? giftContent;
  final trDkfSbTc13? audioContent;
  final t15drabhic6I? tipsContent;
  final t1jIFocDwn0J? cardContent;

  const tprGlTnaW6S({
    this.textContent,
    this.imageContent,
    this.giftContent,
    this.audioContent,
    this.tipsContent,
    this.cardContent,
  });

  factory tprGlTnaW6S.fromJson(Map<String, dynamic> pRIMhHbIfq2C) =>
      tprGlTnaW6S(
        textContent: pRIMhHbIfq2C[_obfStr(<int>[
                  229,
                  82,
                  228,
                  212,
                  85,
                  184,
                  216,
                  52,
                  130,
                  237,
                  236,
                  175
                ], <int>[
                  155,
                  186,
                  98,
                  107,
                  78,
                  174,
                  201,
                  246,
                  175,
                  13,
                  61,
                  106
                ], <int>[
                  181,
                  247,
                  70,
                  183,
                  95,
                  196,
                  238,
                  33,
                  222,
                  174,
                  170,
                  253,
                  149,
                  217,
                  243,
                  246
                ])] ==
                null
            ? null
            : t7bAoLfjE9d.fromJson(pRIMhHbIfq2C[_obfStr(<int>[
                187,
                1,
                233,
                185,
                36,
                101,
                147,
                15,
                124,
                253,
                148,
                164
              ], <int>[
                219,
                128,
                123,
                218,
                5,
                52,
                248,
                99,
                209,
                90,
                60,
                158
              ], <int>[
                160,
                159,
                232,
                240,
                90,
                205,
                131,
                6,
                245,
                126,
                212,
                228,
                38,
                52,
                69,
                56
              ])] as Map<String, dynamic>),
        imageContent: pRIMhHbIfq2C[_obfStr(<int>[
                  177,
                  62,
                  82,
                  83,
                  80,
                  192,
                  45,
                  158,
                  116,
                  9,
                  4,
                  116
                ], <int>[
                  9,
                  255,
                  254,
                  232,
                  122,
                  254,
                  181,
                  183,
                  68,
                  250,
                  52,
                  101,
                  151
                ], <int>[
                  255,
                  227,
                  108,
                  15,
                  73,
                  124,
                  19,
                  61,
                  114,
                  77,
                  203,
                  238,
                  80,
                  57,
                  225,
                  197
                ])] ==
                null
            ? null
            : tD1SUm4baX0.fromJson(pRIMhHbIfq2C[_obfStr(<int>[
                210,
                61,
                89,
                122,
                80,
                229,
                118,
                70,
                122,
                197,
                166,
                54
              ], <int>[
                231,
                82,
                47,
                242,
                18,
                61,
                165,
                145,
                85,
                178,
                41,
                211,
                105
              ], <int>[
                254,
                248,
                106,
                123,
                99,
                192,
                94,
                194,
                134,
                249,
                201,
                98,
                225,
                71,
                237,
                18
              ])] as Map<String, dynamic>),
        giftContent: pRIMhHbIfq2C[_obfStr(<int>[
                  199,
                  171,
                  141,
                  139,
                  169,
                  22,
                  126,
                  120,
                  128,
                  179,
                  19,
                  179
                ], <int>[
                  240,
                  7,
                  50,
                  253,
                  51,
                  137,
                  34,
                  207,
                  145,
                  72,
                  218,
                  122
                ], <int>[
                  180,
                  26,
                  231,
                  202,
                  163,
                  31,
                  103,
                  188,
                  208,
                  218,
                  10,
                  84,
                  227,
                  105,
                  215,
                  237
                ])] ==
                null
            ? null
            : tc1nTRX8WRq.fromJson(pRIMhHbIfq2C[_obfStr(<int>[
                215,
                234,
                84,
                7,
                145,
                216,
                219,
                157,
                43,
                246,
                200,
                191
              ], <int>[
                98,
                197,
                52,
                137,
                196,
                223,
                59,
                75,
                132,
                198,
                207,
                63
              ], <int>[
                168,
                154,
                136,
                181,
                122,
                44,
                208,
                108,
                253,
                101,
                58,
                29,
                49,
                118,
                252,
                97
              ])] as Map<String, dynamic>),
        audioContent: pRIMhHbIfq2C[_obfStr(<int>[
                  126,
                  39,
                  92,
                  246,
                  67,
                  114,
                  199,
                  168,
                  100,
                  77,
                  69,
                  99
                ], <int>[
                  17,
                  235,
                  164,
                  98,
                  126,
                  141,
                  25,
                  25,
                  218,
                  243,
                  76,
                  19,
                  192
                ], <int>[
                  23,
                  167,
                  212,
                  241,
                  231,
                  26,
                  112,
                  109,
                  119,
                  20,
                  99,
                  39,
                  164,
                  87,
                  74,
                  132
                ])] ==
                null
            ? null
            : trDkfSbTc13.fromJson(pRIMhHbIfq2C[_obfStr(<int>[
                99,
                17,
                88,
                32,
                93,
                218,
                56,
                118,
                8,
                179,
                239,
                25
              ], <int>[
                197,
                177,
                10,
                250,
                115,
                140,
                108,
                208,
                201,
                128,
                247,
                121,
                55
              ], <int>[
                162,
                184,
                108,
                111,
                80,
                136,
                45,
                2,
                151,
                150,
                17,
                254,
                177,
                69,
                166,
                25
              ])] as Map<String, dynamic>),
        tipsContent: pRIMhHbIfq2C[_obfStr(<int>[
                  55,
                  109,
                  45,
                  185,
                  110,
                  202,
                  204,
                  184,
                  60,
                  45,
                  21,
                  219
                ], <int>[
                  60,
                  172,
                  150,
                  1,
                  4,
                  105,
                  231,
                  211,
                  192,
                  163,
                  221,
                  201
                ], <int>[
                  14,
                  196,
                  37,
                  149,
                  126,
                  222,
                  47,
                  85,
                  161,
                  113,
                  152,
                  254,
                  150,
                  204,
                  219,
                  250
                ])] ==
                null
            ? null
            : t15drabhic6I.fromJson(pRIMhHbIfq2C[_obfStr(<int>[
                40,
                157,
                228,
                114,
                201,
                225,
                193,
                185,
                62,
                191,
                255,
                85
              ], <int>[
                122,
                16,
                34,
                26,
                167,
                174,
                1,
                160,
                81,
                173,
                238,
                124
              ], <int>[
                201,
                228,
                140,
                43,
                158,
                174,
                214,
                42,
                38,
                79,
                249,
                44,
                179,
                122,
                170,
                229
              ])] as Map<String, dynamic>),
        cardContent: pRIMhHbIfq2C[_obfStr(<int>[
                  198,
                  130,
                  172,
                  168,
                  187,
                  120,
                  65,
                  49,
                  207,
                  143,
                  68,
                  42
                ], <int>[
                  178,
                  36,
                  8,
                  106,
                  109,
                  187,
                  190,
                  156,
                  220,
                  162,
                  35,
                  152
                ], <int>[
                  122,
                  187,
                  108,
                  123,
                  178,
                  144,
                  132,
                  60,
                  60,
                  160,
                  48,
                  86,
                  102,
                  35,
                  5,
                  40
                ])] ==
                null
            ? null
            : t1jIFocDwn0J.fromJson(pRIMhHbIfq2C[_obfStr(<int>[
                123,
                87,
                35,
                68,
                233,
                230,
                242,
                36,
                52,
                181,
                199,
                75
              ], <int>[
                84,
                190,
                125,
                135,
                46,
                54,
                27,
                138,
                173,
                123,
                36,
                35
              ], <int>[
                237,
                38,
                189,
                91,
                51,
                184,
                83,
                149,
                57,
                87,
                121,
                229,
                69,
                147,
                172,
                212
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

class t1jIFocDwn0J {
  final bool? fromOpt;
  final int? imageHeight;
  final int? imageWidth;
  final String? imageUrl;
  final String? title;
  final String? link;
  final String? text;

  const t1jIFocDwn0J({
    this.fromOpt,
    this.imageHeight,
    this.imageWidth,
    this.imageUrl,
    this.title,
    this.link,
    this.text,
  });

  factory t1jIFocDwn0J.fromJson(Map<String, dynamic> pWvFIkcd62M1) =>
      t1jIFocDwn0J(
        fromOpt: pWvFIkcd62M1[_obfStr(<int>[
          130,
          189,
          244,
          189,
          193,
          128,
          141,
          234,
          21,
          105,
          138,
          203
        ], <int>[
          3,
          2,
          218,
          84,
          171,
          147,
          53,
          93
        ], <int>[
          240,
          254,
          228,
          24,
          49,
          252,
          155,
          31,
          171,
          38,
          191,
          184,
          191,
          89,
          146,
          229
        ])] as bool?,
        imageHeight: pWvFIkcd62M1[_obfStr(<int>[
          67,
          175,
          126,
          60,
          175,
          162,
          248,
          233,
          53,
          146,
          220,
          210
        ], <int>[
          75,
          227,
          71,
          189,
          72,
          87,
          224,
          174,
          109,
          157,
          32,
          236
        ], <int>[
          185,
          137,
          110,
          4,
          158,
          104,
          2,
          127,
          85,
          77,
          174,
          188,
          48,
          71,
          68,
          95
        ])] as int?,
        imageWidth: pWvFIkcd62M1[_obfStr(<int>[
          190,
          97,
          244,
          208,
          11,
          66,
          150,
          202,
          32,
          1,
          46,
          104
        ], <int>[
          119,
          11,
          227,
          219,
          113,
          110,
          21,
          198,
          123,
          61,
          149
        ], <int>[
          202,
          232,
          216,
          125,
          101,
          157,
          73,
          232,
          250,
          57,
          77,
          202,
          99,
          96,
          42,
          156
        ])] as int?,
        imageUrl: pWvFIkcd62M1[_obfStr(<int>[
          122,
          14,
          51,
          99,
          204,
          33,
          89,
          61,
          6,
          29,
          218,
          38
        ], <int>[
          123,
          210,
          211,
          8,
          159,
          7,
          241,
          117,
          216
        ], <int>[
          217,
          128,
          127,
          107,
          97,
          187,
          92,
          1,
          94,
          201,
          122,
          186,
          114,
          2,
          54,
          153
        ])]
            ?.toString(),
        title: pWvFIkcd62M1[_obfStr(<int>[
          88,
          136,
          207,
          56,
          202,
          54,
          233,
          221,
          101,
          206,
          68,
          31
        ], <int>[
          237,
          11,
          222,
          70,
          2
        ], <int>[
          42,
          77,
          228,
          184,
          171,
          43,
          240,
          1,
          16,
          204,
          190,
          129,
          243,
          240,
          1,
          204
        ])]
            ?.toString(),
        link: pWvFIkcd62M1[_obfStr(<int>[
          174,
          221,
          194,
          31,
          171,
          93,
          85,
          62,
          133,
          198,
          202,
          175
        ], <int>[
          232,
          245,
          157,
          184
        ], <int>[
          205,
          80,
          147,
          129,
          156,
          70,
          14,
          205,
          122,
          101,
          77,
          6,
          74,
          49,
          88,
          227
        ])]
            ?.toString(),
        text: pWvFIkcd62M1[_obfStr(<int>[
          148,
          41,
          180,
          160,
          63,
          175,
          181,
          51,
          169,
          181,
          200,
          112
        ], <int>[
          172,
          95,
          85,
          176
        ], <int>[
          116,
          153,
          19,
          191,
          211,
          197,
          185,
          28,
          23,
          49,
          94,
          239,
          17,
          87,
          25,
          89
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

class t7bAoLfjE9d {
  final String? content;
  final String? highlightContent;
  final List<tM6IbUD9fiY>? highlights;
  final List<String>? leading;

  const t7bAoLfjE9d(
      {this.content, this.highlightContent, this.highlights, this.leading});

  factory t7bAoLfjE9d.fromJson(Map<String, dynamic> pmGJdCbVEecb) =>
      t7bAoLfjE9d(
        content: pmGJdCbVEecb[_obfStr(<int>[
          33,
          232,
          190,
          232,
          113,
          233,
          248,
          211,
          127,
          182,
          21,
          145
        ], <int>[
          203,
          120,
          190,
          234,
          229,
          90,
          23
        ], <int>[
          236,
          176,
          110,
          129,
          9,
          83,
          106,
          200,
          87,
          251,
          151,
          180,
          33,
          154,
          95,
          188
        ])]
            ?.toString(),
        highlightContent: pmGJdCbVEecb[_obfStr(<int>[
          12,
          124,
          114,
          235,
          118,
          44,
          202,
          159,
          249,
          50,
          0,
          95
        ], <int>[
          7,
          250,
          107,
          250,
          38,
          29,
          214,
          241,
          43,
          75,
          188,
          171,
          68,
          125,
          86,
          13,
          19
        ], <int>[
          168,
          222,
          116,
          157,
          11,
          129,
          52,
          149,
          201,
          223,
          186,
          236,
          191,
          235,
          114,
          205
        ])]
            ?.toString(),
        highlights: (pmGJdCbVEecb[_obfStr(<int>[
          136,
          87,
          66,
          226,
          212,
          78,
          103,
          62,
          120,
          233,
          255,
          106
        ], <int>[
          138,
          132,
          85,
          186,
          143,
          25,
          35,
          88,
          6,
          44
        ], <int>[
          62,
          111,
          69,
          23,
          11,
          228,
          216,
          153,
          46,
          33,
          122,
          154,
          220,
          78,
          246,
          0
        ])] as List?)
            ?.map((pLVpZiA8H9P) =>
                tM6IbUD9fiY.fromJson(pLVpZiA8H9P as Map<String, dynamic>))
            .toList(),
        leading: (pmGJdCbVEecb[_obfStr(<int>[
          9,
          180,
          148,
          61,
          131,
          148,
          190,
          155,
          223,
          180,
          100,
          142
        ], <int>[
          158,
          86,
          58,
          185,
          62,
          163,
          147
        ], <int>[
          4,
          11,
          23,
          238,
          73,
          241,
          50,
          96,
          155,
          6,
          44,
          129,
          251,
          160,
          158,
          51
        ])] as List?)
            ?.map((p6cuUBbt4YNK) => p6cuUBbt4YNK.toString())
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'content': content,
        'highlight_content': highlightContent,
        'highlights':
            highlights?.map((psQXc2arY5j) => psQXc2arY5j.toJson()).toList(),
        'leading': leading,
      };
}

class tD1SUm4baX0 {
  final String? url;
  final int? width;
  final int? height;

  const tD1SUm4baX0({this.url, this.width, this.height});

  factory tD1SUm4baX0.fromJson(Map<String, dynamic> pzhtffcB3EyC) =>
      tD1SUm4baX0(
        url: pzhtffcB3EyC[_obfStr(<int>[
          186,
          31,
          35,
          103,
          212,
          125,
          26,
          35,
          50,
          200,
          193,
          142
        ], <int>[
          24,
          44,
          184
        ], <int>[
          164,
          250,
          140,
          54,
          248,
          106,
          204,
          43,
          41,
          121,
          91,
          4,
          14,
          150,
          85,
          28
        ])]
            ?.toString(),
        width: pzhtffcB3EyC[_obfStr(<int>[
          113,
          252,
          221,
          223,
          112,
          185,
          28,
          247,
          91,
          58,
          56,
          2
        ], <int>[
          92,
          200,
          138,
          40,
          184
        ], <int>[
          20,
          66,
          236,
          150,
          28,
          21,
          206,
          199,
          136,
          142,
          149,
          237,
          83,
          234,
          159,
          77
        ])] as int?,
        height: pzhtffcB3EyC[_obfStr(<int>[
          45,
          90,
          171,
          77,
          213,
          209,
          148,
          235,
          103,
          238,
          141,
          229
        ], <int>[
          192,
          20,
          19,
          63,
          47,
          145
        ], <int>[
          225,
          166,
          7,
          22,
          208,
          0,
          41,
          23,
          61,
          90,
          139,
          238,
          107,
          225,
          20,
          76
        ])] as int?,
      );

  Map<String, dynamic> toJson() =>
      {'url': url, 'width': width, 'height': height};
}

class trDkfSbTc13 {
  final String? url;
  final int? duration;

  const trDkfSbTc13({this.url, this.duration});

  factory trDkfSbTc13.fromJson(Map<String, dynamic> p2dxMj60zss) => trDkfSbTc13(
      url: p2dxMj60zss[_obfStr(<int>[
        25,
        137,
        242,
        145,
        162,
        53,
        197,
        208,
        206,
        119,
        164,
        195
      ], <int>[
        129,
        248,
        12
      ], <int>[
        239,
        17,
        35,
        26,
        120,
        3,
        253,
        221,
        104,
        32,
        61,
        132,
        200,
        130,
        232,
        195
      ])]
          ?.toString(),
      duration: p2dxMj60zss[_obfStr(<int>[
        237,
        168,
        190,
        42,
        76,
        191,
        188,
        132,
        96,
        44,
        213,
        49
      ], <int>[
        243,
        194,
        131,
        213,
        131,
        178,
        156,
        14
      ], <int>[
        225,
        4,
        9,
        62,
        102,
        170,
        130,
        52,
        16,
        170,
        201,
        118,
        9,
        177,
        103,
        2
      ])] as int?);

  Map<String, dynamic> toJson() => {'url': url, 'duration': duration};
}

class tc1nTRX8WRq {
  final int? sender;
  final int? receiver;
  final tp5plZbjCEHs? giftNameI18N;
  final String? giftPic;
  final int? giftId;
  final int? num;
  final int? resId;
  final int? giftPrice;
  final int? giftGold;
  final int? giftPoint;
  final String? content;
  final dynamic highlights;

  const tc1nTRX8WRq({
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

  factory tc1nTRX8WRq.fromJson(Map<String, dynamic> pebqtecH3Hhfb) =>
      tc1nTRX8WRq(
        sender: pebqtecH3Hhfb[_obfStr(<int>[
          199,
          249,
          107,
          6,
          35,
          159,
          96,
          196,
          94,
          115,
          3,
          244
        ], <int>[
          40,
          73,
          119,
          84,
          178,
          40
        ], <int>[
          245,
          165,
          192,
          141,
          116,
          217,
          1,
          9,
          142,
          82,
          109,
          80,
          116,
          46,
          25,
          204
        ])] as int?,
        receiver: pebqtecH3Hhfb[_obfStr(<int>[
          210,
          72,
          135,
          32,
          76,
          158,
          75,
          230,
          71,
          147,
          106,
          201
        ], <int>[
          153,
          58,
          35,
          214,
          197,
          143,
          110,
          127
        ], <int>[
          27,
          204,
          51,
          70,
          193,
          230,
          101,
          255,
          10,
          158,
          200,
          90,
          196,
          186,
          27,
          215
        ])] as int?,
        giftNameI18N: pebqtecH3Hhfb[_obfStr(<int>[
                  249,
                  114,
                  84,
                  38,
                  39,
                  190,
                  127,
                  236,
                  192,
                  125,
                  24,
                  22
                ], <int>[
                  185,
                  238,
                  39,
                  153,
                  97,
                  205,
                  11,
                  12,
                  0,
                  214,
                  89,
                  234,
                  140,
                  23,
                  94
                ], <int>[
                  120,
                  64,
                  39,
                  169,
                  26,
                  123,
                  47,
                  211,
                  80,
                  37,
                  34,
                  208,
                  196,
                  2,
                  31,
                  35
                ])] ==
                null
            ? null
            : tp5plZbjCEHs.fromJson(pebqtecH3Hhfb[_obfStr(<int>[
                144,
                254,
                157,
                68,
                145,
                179,
                232,
                247,
                166,
                216,
                127,
                192
              ], <int>[
                180,
                83,
                197,
                110,
                31,
                228,
                37,
                170,
                32,
                64,
                147,
                238,
                166,
                89,
                112
              ], <int>[
                60,
                72,
                89,
                253,
                203,
                86,
                167,
                187,
                211,
                181,
                108,
                8,
                233,
                88,
                197,
                218
              ])] as Map<String, dynamic>),
        giftPic: pebqtecH3Hhfb[_obfStr(<int>[
          220,
          195,
          112,
          55,
          189,
          72,
          235,
          45,
          34,
          158,
          82,
          176
        ], <int>[
          248,
          64,
          73,
          211,
          22,
          18,
          109,
          161
        ], <int>[
          147,
          65,
          95,
          7,
          198,
          133,
          27,
          183,
          84,
          77,
          67,
          133,
          99,
          198,
          62,
          62
        ])]
            ?.toString(),
        giftId: pebqtecH3Hhfb[_obfStr(<int>[
          196,
          14,
          86,
          82,
          88,
          138,
          210,
          92,
          243,
          216,
          6,
          239
        ], <int>[
          225,
          29,
          209,
          178,
          40,
          102,
          180
        ], <int>[
          181,
          162,
          197,
          157,
          37,
          159,
          71,
          232,
          101,
          193,
          17,
          17,
          88,
          42,
          72,
          70
        ])] as int?,
        num: pebqtecH3Hhfb[_obfStr(<int>[
          40,
          250,
          128,
          205,
          121,
          55,
          41,
          102,
          39,
          3,
          192,
          45
        ], <int>[
          187,
          51,
          125
        ], <int>[
          192,
          24,
          142,
          89,
          155,
          224,
          222,
          31,
          84,
          117,
          251,
          106,
          164,
          155,
          250,
          67
        ])] as int?,
        resId: pebqtecH3Hhfb[_obfStr(<int>[
          97,
          152,
          41,
          136,
          145,
          47,
          42,
          67,
          229,
          195,
          128,
          254
        ], <int>[
          94,
          204,
          1,
          76,
          26,
          233
        ], <int>[
          179,
          84,
          92,
          28,
          216,
          172,
          254,
          107,
          145,
          49,
          177,
          163,
          122,
          161,
          33,
          235
        ])] as int?,
        giftPrice: pebqtecH3Hhfb[_obfStr(<int>[
          186,
          254,
          117,
          208,
          108,
          71,
          138,
          5,
          245,
          176,
          255,
          192
        ], <int>[
          241,
          136,
          157,
          127,
          37,
          110,
          250,
          33,
          230,
          219
        ], <int>[
          15,
          123,
          18,
          96,
          169,
          140,
          182,
          37,
          84,
          193,
          82,
          189,
          77,
          40,
          22,
          107
        ])] as int?,
        giftGold: pebqtecH3Hhfb[_obfStr(<int>[
          68,
          139,
          111,
          197,
          95,
          92,
          170,
          217,
          121,
          207,
          139,
          174
        ], <int>[
          190,
          20,
          197,
          243,
          124,
          106,
          38,
          84,
          166
        ], <int>[
          84,
          61,
          27,
          78,
          43,
          16,
          136,
          4,
          18,
          203,
          19,
          154,
          129,
          46,
          84,
          47
        ])] as int?,
        giftPoint: pebqtecH3Hhfb[_obfStr(<int>[
          98,
          202,
          73,
          136,
          84,
          170,
          159,
          246,
          2,
          133,
          127,
          131
        ], <int>[
          128,
          62,
          97,
          58,
          92,
          145,
          72,
          28,
          123,
          38
        ], <int>[
          6,
          75,
          99,
          241,
          207,
          135,
          34,
          24,
          121,
          32,
          248,
          222,
          0,
          71,
          17,
          147
        ])] as int?,
        content: pebqtecH3Hhfb[_obfStr(<int>[
          46,
          17,
          200,
          20,
          180,
          214,
          21,
          29,
          195,
          102,
          53,
          14
        ], <int>[
          69,
          85,
          2,
          189,
          174,
          174,
          224
        ], <int>[
          235,
          153,
          227,
          99,
          103,
          147,
          211,
          154,
          228,
          73,
          175,
          183,
          32,
          73,
          84,
          24
        ])]
            ?.toString(),
        highlights: pebqtecH3Hhfb[_obfStr(<int>[
          209,
          113,
          209,
          188,
          195,
          140,
          19,
          191,
          249,
          224,
          10,
          243
        ], <int>[
          157,
          246,
          206,
          170,
          124,
          234,
          85,
          94,
          129,
          249
        ], <int>[
          52,
          43,
          66,
          197,
          43,
          111,
          185,
          187,
          225,
          22,
          12,
          134,
          130,
          84,
          148,
          197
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

class t15drabhic6I {
  final String? tips;
  final List<tM6IbUD9fiY>? highlights;
  const t15drabhic6I({this.tips, this.highlights});

  factory t15drabhic6I.fromJson(Map<String, dynamic> pQCaUFHax5) =>
      t15drabhic6I(
        tips: pQCaUFHax5[_obfStr(<int>[
          123,
          201,
          8,
          172,
          18,
          201,
          54,
          11,
          81,
          235,
          59,
          62
        ], <int>[
          5,
          203,
          52,
          34
        ], <int>[
          205,
          21,
          127,
          11,
          225,
          27,
          141,
          154,
          158,
          159,
          149,
          176,
          237,
          173,
          168,
          85
        ])]
            ?.toString(),
        highlights: (pQCaUFHax5[_obfStr(<int>[
          199,
          62,
          172,
          61,
          6,
          48,
          34,
          45,
          70,
          155,
          173,
          58
        ], <int>[
          81,
          45,
          212,
          182,
          155,
          90,
          240,
          98,
          31,
          201
        ], <int>[
          7,
          16,
          233,
          190,
          140,
          58,
          141,
          65,
          97,
          67,
          197,
          22,
          174,
          68,
          111,
          229
        ])] as List?)
            ?.map((pHJ8Okbh3e81) =>
                tM6IbUD9fiY.fromJson(pHJ8Okbh3e81 as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'tips': tips,
        'highlights':
            highlights?.map((pWwO2Vbk94cjb) => pWwO2Vbk94cjb.toJson()).toList(),
      };
}

class t06WXZ9hd1Y {
  final String? links;
  final String? textColor;
  const t06WXZ9hd1Y({this.links, this.textColor});

  factory t06WXZ9hd1Y.fromJson(Map<String, dynamic> pbsvLfcE2Zcz) =>
      t06WXZ9hd1Y(
          links: pbsvLfcE2Zcz[_obfStr(<int>[
            86,
            192,
            47,
            224,
            42,
            47,
            45,
            27,
            113,
            153,
            74,
            50
          ], <int>[
            197,
            68,
            182,
            62,
            32
          ], <int>[
            157,
            213,
            133,
            203,
            74,
            104,
            217,
            163,
            32,
            175,
            127,
            30,
            49,
            64,
            104,
            163
          ])]
              ?.toString(),
          textColor: pbsvLfcE2Zcz[_obfStr(<int>[
            109,
            190,
            138,
            1,
            244,
            175,
            208,
            29,
            172,
            73,
            45,
            244
          ], <int>[
            50,
            137,
            240,
            43,
            217,
            207,
            232,
            194,
            246
          ], <int>[
            64,
            232,
            225,
            81,
            97,
            23,
            43,
            210,
            50,
            15,
            253,
            28,
            40,
            101,
            138,
            208
          ])]
              ?.toString());

  Map<String, dynamic> toJson() => {'links': links, 'textColor': textColor};
}

class tdzwgMb3IlP8 {
  final String? name; // 'router' | 'color'
  final t06WXZ9hd1Y? param;
  const tdzwgMb3IlP8({this.name, this.param});

  factory tdzwgMb3IlP8.fromJson(Map<String, dynamic> pQ7inUaq20Z) => tdzwgMb3IlP8(
      name: pQ7inUaq20Z[_obfStr(<int>[
        222,
        248,
        227,
        83,
        196,
        64,
        130,
        25,
        56,
        71,
        234,
        41
      ], <int>[
        198,
        190,
        227,
        223
      ], <int>[
        138,
        123,
        131,
        105,
        102,
        245,
        179,
        2,
        58,
        241,
        40,
        101,
        192,
        198,
        151,
        11
      ])]
          ?.toString(),
      param: pQ7inUaq20Z[_obfStr(<int>[89, 89, 76, 33, 3, 66, 30, 160, 150, 104, 93, 226], <int>[55, 122, 218, 24, 244], <int>[64, 236, 173, 202, 218, 198, 210, 96, 154, 150, 50, 96, 235, 65, 63, 88])] == null
          ? null
          : t06WXZ9hd1Y.fromJson(pQ7inUaq20Z[_obfStr(<int>[
              163,
              225,
              166,
              240,
              108,
              79,
              91,
              182,
              72,
              179,
              177,
              35
            ], <int>[
              106,
              243,
              228,
              48,
              141
            ], <int>[
              121,
              139,
              66,
              34,
              210,
              185,
              225,
              10,
              208,
              127,
              245,
              202,
              108,
              166,
              217,
              129
            ])] as Map<String, dynamic>));

  Map<String, dynamic> toJson() => {'name': name, 'param': param?.toJson()};
}

class tM6IbUD9fiY {
  final List<tdzwgMb3IlP8>? actions;
  final List<tdzwgMb3IlP8>? baseActions;
  // 支持二维数组或长度为2的一维数组
  final List<List<int>>? ranges;

  const tM6IbUD9fiY({this.actions, this.baseActions, this.ranges});

  factory tM6IbUD9fiY.fromJson(Map<String, dynamic> pXAG6fbqrxWq) {
    List<List<int>>? parseRanges(dynamic pDD8vNOOplib) {
      if (pDD8vNOOplib is List) {
        if (pDD8vNOOplib.isEmpty) return <List<int>>[];
        if (pDD8vNOOplib.isNotEmpty && pDD8vNOOplib.first is List) {
          return pDD8vNOOplib
              .map((pTZMVjcnT7Tbb) => (pTZMVjcnT7Tbb as List)
                  .map((pe9xgf2vvQV) => pe9xgf2vvQV as int)
                  .toList())
              .toList();
        } else {
          final l77ylNbCvegcb =
              pDD8vNOOplib.map((patUsw6l0Wdb) => patUsw6l0Wdb as int).toList();
          return [l77ylNbCvegcb];
        }
      }
      return null;
    }

    return tM6IbUD9fiY(
      actions: (pXAG6fbqrxWq[_obfStr(<int>[
        76,
        211,
        91,
        33,
        198,
        161,
        36,
        195,
        230,
        244,
        173,
        173
      ], <int>[
        116,
        2,
        125,
        76,
        195,
        242,
        76
      ], <int>[
        230,
        63,
        255,
        215,
        151,
        132,
        127,
        197,
        88,
        0,
        100,
        143,
        15,
        254,
        125,
        199
      ])] as List?)
          ?.map((pXvyPrb1oIKG) =>
              tdzwgMb3IlP8.fromJson(pXvyPrb1oIKG as Map<String, dynamic>))
          .toList(),
      baseActions: (pXAG6fbqrxWq[_obfStr(<int>[
        186,
        8,
        67,
        71,
        221,
        189,
        56,
        253,
        41,
        146,
        233,
        4
      ], <int>[
        142,
        172,
        92,
        251,
        38,
        190,
        232,
        187,
        168,
        231,
        28
      ], <int>[
        43,
        204,
        36,
        8,
        70,
        208,
        212,
        226,
        208,
        158,
        52,
        247,
        19,
        114,
        69,
        28
      ])] as List?)
          ?.map((pIU2vBbfIXNG) =>
              tdzwgMb3IlP8.fromJson(pIU2vBbfIXNG as Map<String, dynamic>))
          .toList(),
      ranges: parseRanges(pXAG6fbqrxWq[_obfStr(<int>[
        155,
        216,
        132,
        56,
        53,
        69,
        172,
        160,
        155,
        84,
        95,
        125
      ], <int>[
        249,
        62,
        76,
        42,
        4,
        207
      ], <int>[
        228,
        145,
        179,
        26,
        189,
        141,
        112,
        162,
        204,
        137,
        85,
        163,
        213,
        43,
        99,
        211
      ])]),
    );
  }

  Map<String, dynamic> toJson() => {
        'actions':
            actions?.map((p7tgSUb1XisP) => p7tgSUb1XisP.toJson()).toList(),
        'baseActions':
            baseActions?.map((p2XIsnbNnxLL) => p2XIsnbNnxLL.toJson()).toList(),
        'ranges': ranges,
      };
}

class tD9rQgwuMBg {
  final int? diamondPrice;
  final bool? showRewardInfo;
  final int? rewardReceiverUid;
  final String? liveId;

  const tD9rQgwuMBg(
      {this.diamondPrice,
      this.showRewardInfo,
      this.rewardReceiverUid,
      this.liveId});

  factory tD9rQgwuMBg.fromJson(Map<String, dynamic> pWx5jlcgKjehb) =>
      tD9rQgwuMBg(
        diamondPrice: pWx5jlcgKjehb[_obfStr(<int>[
          152,
          60,
          168,
          175,
          70,
          12,
          251,
          22,
          162,
          42,
          237,
          82
        ], <int>[
          51,
          45,
          95,
          222,
          237,
          226,
          81,
          52,
          120,
          210,
          101,
          30,
          33
        ], <int>[
          208,
          48,
          89,
          151,
          149,
          158,
          96,
          112,
          85,
          75,
          254,
          27,
          221,
          19,
          197,
          228
        ])] as int?,
        showRewardInfo: pWx5jlcgKjehb[_obfStr(<int>[
          47,
          172,
          231,
          223,
          156,
          169,
          89,
          77,
          26,
          184,
          29,
          60
        ], <int>[
          92,
          173,
          215,
          188,
          4,
          225,
          133,
          0,
          24,
          104,
          5,
          170,
          248,
          213,
          11,
          200
        ], <int>[
          175,
          214,
          248,
          6,
          33,
          56,
          161,
          59,
          37,
          137,
          117,
          244,
          166,
          135,
          126,
          223
        ])] as bool?,
        rewardReceiverUid: pWx5jlcgKjehb[_obfStr(<int>[
          207,
          135,
          233,
          177,
          16,
          221,
          58,
          28,
          241,
          26,
          236,
          94
        ], <int>[
          158,
          193,
          203,
          111,
          74,
          72,
          140,
          187,
          32,
          50,
          159,
          183,
          50,
          110,
          242,
          53,
          216,
          208,
          104
        ], <int>[
          190,
          173,
          168,
          210,
          139,
          194,
          91,
          253,
          180,
          168,
          253,
          199,
          29,
          200,
          188,
          122
        ])] as int?,
        liveId: pWx5jlcgKjehb[_obfStr(<int>[
          135,
          28,
          99,
          8,
          187,
          211,
          249,
          228,
          241,
          189,
          74,
          6
        ], <int>[
          132,
          213,
          91,
          247,
          106,
          204,
          179
        ], <int>[
          90,
          122,
          210,
          104,
          20,
          96,
          45,
          148,
          76,
          216,
          32,
          199,
          38,
          210,
          139,
          112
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

class tqU3F4bS62Lq {
  final dynamic headframe; // 结构不确定，保持动态
  final String? portrait;
  final int? uid;
  final String? nick;

  const tqU3F4bS62Lq({this.headframe, this.portrait, this.uid, this.nick});

  factory tqU3F4bS62Lq.fromJson(Map<String, dynamic> pnq5SZbOnRJF) =>
      tqU3F4bS62Lq(
        headframe: pnq5SZbOnRJF[_obfStr(<int>[
          126,
          180,
          172,
          63,
          158,
          103,
          140,
          205,
          218,
          126,
          98,
          110
        ], <int>[
          153,
          186,
          44,
          187,
          153,
          237,
          91,
          66,
          136
        ], <int>[
          117,
          53,
          79,
          33,
          33,
          170,
          77,
          239,
          47,
          39,
          242,
          59,
          92,
          84,
          4,
          70
        ])],
        portrait: pnq5SZbOnRJF[_obfStr(<int>[
          92,
          45,
          133,
          9,
          229,
          184,
          55,
          239,
          164,
          93,
          5,
          193
        ], <int>[
          88,
          253,
          244,
          173,
          86,
          128,
          206,
          218
        ], <int>[
          43,
          167,
          7,
          52,
          7,
          196,
          126,
          76,
          20,
          72,
          1,
          95,
          72,
          8,
          166,
          57
        ])]
            ?.toString(),
        uid: pnq5SZbOnRJF[_obfStr(<int>[
          146,
          134,
          37,
          119,
          147,
          58,
          176,
          175,
          54,
          220,
          153,
          181
        ], <int>[
          241,
          114,
          193
        ], <int>[
          30,
          64,
          96,
          16,
          191,
          245,
          138,
          163,
          88,
          174,
          187,
          86,
          144,
          168,
          243,
          204
        ])] as int?,
        nick: pnq5SZbOnRJF[_obfStr(<int>[
          82,
          121,
          82,
          193,
          25,
          134,
          114,
          102,
          47,
          149,
          102,
          125
        ], <int>[
          44,
          128,
          154,
          47
        ], <int>[
          129,
          222,
          22,
          70,
          119,
          72,
          29,
          236,
          174,
          95,
          176,
          39,
          230,
          72,
          82,
          112
        ])]
            ?.toString(),
      );

  Map<String, dynamic> toJson() =>
      {'headframe': headframe, 'portrait': portrait, 'uid': uid, 'nick': nick};
}

class tyNGjFadNzQ {
  final int? uid;
  final String? nick;
  final String? portrait;
  final dynamic headframe; // 结构不确定，保持动态

  const tyNGjFadNzQ({this.uid, this.nick, this.portrait, this.headframe});

  factory tyNGjFadNzQ.fromJson(Map<String, dynamic> pUhccdS4nO0) => tyNGjFadNzQ(
        uid: pUhccdS4nO0[_obfStr(<int>[
          112,
          162,
          167,
          249,
          114,
          58,
          22,
          245,
          77,
          71,
          33,
          113
        ], <int>[
          136,
          46,
          11
        ], <int>[
          238,
          171,
          193,
          70,
          205,
          248,
          107,
          212,
          127,
          151,
          139,
          51,
          235,
          91,
          255,
          70
        ])] as int?,
        nick: pUhccdS4nO0[_obfStr(<int>[
          75,
          1,
          117,
          251,
          38,
          85,
          48,
          204,
          43,
          178,
          243,
          182
        ], <int>[
          131,
          71,
          222,
          205
        ], <int>[
          183,
          196,
          147,
          231,
          64,
          162,
          83,
          209,
          182,
          52,
          30,
          221,
          79,
          18,
          85,
          98
        ])]
            ?.toString(),
        portrait: pUhccdS4nO0[_obfStr(<int>[
          255,
          223,
          234,
          217,
          218,
          2,
          87,
          174,
          114,
          129,
          197,
          194
        ], <int>[
          99,
          139,
          152,
          131,
          129,
          33,
          60,
          137
        ], <int>[
          246,
          150,
          40,
          73,
          214,
          3,
          166,
          129,
          52,
          51,
          164,
          63,
          93,
          204,
          60,
          87
        ])]
            ?.toString(),
        headframe: pUhccdS4nO0[_obfStr(<int>[
          124,
          24,
          180,
          230,
          237,
          175,
          31,
          117,
          196,
          42,
          115,
          218
        ], <int>[
          131,
          209,
          114,
          231,
          8,
          176,
          31,
          216,
          64
        ], <int>[
          137,
          169,
          7,
          217,
          47,
          70,
          79,
          17,
          115,
          248,
          241,
          234,
          140,
          177,
          254,
          234
        ])],
      );

  Map<String, dynamic> toJson() =>
      {'uid': uid, 'nick': nick, 'portrait': portrait, 'headframe': headframe};
}

/// 媒体类型
enum etpvR7QYt1U {
  evZUK4kccGNb1(1),
  evdV6ChyyRlE(2);

  final int value;
  const etpvR7QYt1U(this.value);
  static etpvR7QYt1U? fromJson(dynamic p2NGRpcDdV0o) {
    if (p2NGRpcDdV0o is int) {
      return p2NGRpcDdV0o == 2
          ? etpvR7QYt1U.evdV6ChyyRlE
          : etpvR7QYt1U.evZUK4kccGNb1;
    }
    return null;
  }
}

/// 发送来源（与 TS 枚举一致）
enum evBIxdcH0VBn {
  evQbp45b2WxwS(0),
  evCACf5VaQ72(1),
  evfl5VkcMEFpt(2),
  evwlaLpcQRJaR(3),
  evdoQ5sczKb6m(4),
  evD8keXnON7hb(5),
  evSqdRdbvkRAS(6);

  final int value;
  const evBIxdcH0VBn(this.value);
  static evBIxdcH0VBn? fromJson(dynamic pocDjSnWOOA) => pocDjSnWOOA is int
      ? evBIxdcH0VBn.values.firstWhere(
          (p2kWHjbxJkmbb) => p2kWHjbxJkmbb.value == pocDjSnWOOA,
          orElse: () => evBIxdcH0VBn.evQbp45b2WxwS,
        )
      : null;
}

/// 单聊下发 link_msg.tp
enum e4eKvcbwhb06 {
  evPXnwAb2FIUab('msg'),
  evGvRlMzfb6R('msg_read');

  final String value;
  const e4eKvcbwhb06(this.value);
  static e4eKvcbwhb06? fromJson(dynamic pGhU2lcGHvt2) => pGhU2lcGHvt2 is String
      ? e4eKvcbwhb06.values.firstWhere(
          (pER4LMei4Vfb) => pER4LMei4Vfb.value == pGhU2lcGHvt2,
          orElse: () => e4eKvcbwhb06.evPXnwAb2FIUab,
        )
      : null;
}

/// 长链下发 link_msg.tp
enum ejKZMschANrL {
  evp6TxMbBMgof('media.cancel'),
  evC8cDecspsnU('media.call'),
  evCuI9KbOerkf('media.answer'),
  evkiLkPntwGe('media.hung-up'),
  ev2P2JncCXioO('msg_1v1'),
  evC09c79LAWu('media.connected'),
  evNdPMTbLbNt0('media.toast');

  final String value;
  const ejKZMschANrL(this.value);
  static ejKZMschANrL? fromJson(dynamic pbJZ8dH5BOs) => pbJZ8dH5BOs is String
      ? ejKZMschANrL.values.firstWhere(
          (pvKqT58UvOhb) => pvKqT58UvOhb.value == pbJZ8dH5BOs,
          orElse: () => ejKZMschANrL.evNdPMTbLbNt0,
        )
      : null;
}

// Socket 通用消息数据
class tkgafRzdrep {
  final String? b;
  final int? dest;
  final String? liveid;
  final String? messageId;
  final dynamic ms;
  final String? awData;
  final int? uid;
  final int? userid;

  const tkgafRzdrep({
    this.b,
    this.dest,
    this.liveid,
    this.messageId,
    this.ms,
    this.awData,
    this.uid,
    this.userid,
  });

  factory tkgafRzdrep.fromJson(Map<String, dynamic> pwcQKlcMEa4B) =>
      tkgafRzdrep(
        b: pwcQKlcMEa4B[_obfStr(<int>[
          11,
          83,
          41,
          86,
          72,
          4,
          106,
          243,
          140,
          147,
          238,
          234
        ], <int>[
          32
        ], <int>[
          101,
          94,
          61,
          213,
          126,
          193,
          182,
          131,
          52,
          234,
          11,
          199,
          248,
          202,
          198,
          152
        ])]
            ?.toString(),
        dest: pwcQKlcMEa4B[_obfStr(<int>[
          146,
          145,
          43,
          47,
          88,
          151,
          91,
          244,
          192,
          76,
          147,
          146
        ], <int>[
          29,
          70,
          117,
          76
        ], <int>[
          199,
          133,
          58,
          245,
          222,
          237,
          252,
          101,
          10,
          216,
          66,
          25,
          252,
          139,
          133,
          238
        ])] as int?,
        liveid: pwcQKlcMEa4B[_obfStr(<int>[
          136,
          20,
          190,
          16,
          35,
          209,
          142,
          219,
          0,
          153,
          75,
          184
        ], <int>[
          192,
          196,
          229,
          223,
          242,
          130
        ], <int>[
          156,
          238,
          0,
          200,
          243,
          157,
          89,
          187,
          136,
          201,
          217,
          253,
          51,
          96,
          228,
          124
        ])]
            ?.toString(),
        messageId: pwcQKlcMEa4B[_obfStr(<int>[
          34,
          104,
          22,
          157,
          106,
          243,
          28,
          242,
          113,
          24,
          46,
          50
        ], <int>[
          255,
          95,
          162,
          113,
          109,
          44,
          163,
          55,
          98
        ], <int>[
          237,
          128,
          176,
          73,
          35,
          66,
          242,
          80,
          94,
          105,
          112,
          15,
          13,
          145,
          89,
          112
        ])]
            ?.toString(),
        ms: pwcQKlcMEa4B[_obfStr(<int>[
          167,
          125,
          182,
          242,
          92,
          182,
          15,
          234,
          200,
          136,
          237,
          103
        ], <int>[
          47,
          236
        ], <int>[
          160,
          241,
          64,
          67,
          168,
          23,
          103,
          184,
          47,
          22,
          153,
          124,
          11,
          75,
          179,
          117
        ])],
        awData: pwcQKlcMEa4B[_obfStr(<int>[
          174,
          133,
          109,
          221,
          164,
          61,
          69,
          173,
          48,
          164,
          155,
          113
        ], <int>[
          49,
          82,
          71,
          87,
          248,
          216
        ], <int>[
          238,
          175,
          201,
          200,
          203,
          27,
          10,
          30,
          156,
          117,
          240,
          51,
          155,
          215,
          99,
          183
        ])]
            ?.toString(),
        uid: pwcQKlcMEa4B[_obfStr(<int>[
          47,
          163,
          188,
          13,
          220,
          6,
          6,
          78,
          244,
          150,
          191,
          253
        ], <int>[
          58,
          153,
          101
        ], <int>[
          10,
          113,
          57,
          31,
          91,
          199,
          44,
          189,
          62,
          147,
          26,
          193,
          185,
          218,
          93,
          147
        ])] as int?,
        userid: pwcQKlcMEa4B[_obfStr(<int>[
          196,
          205,
          78,
          48,
          203,
          98,
          48,
          86,
          84,
          38,
          246,
          230
        ], <int>[
          101,
          116,
          249,
          85,
          129,
          21
        ], <int>[
          0,
          188,
          66,
          224,
          154,
          203,
          121,
          98,
          101,
          230,
          174,
          108,
          66,
          181,
          109,
          249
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

class tFntpxbt4gD2 {
  final int? dest;
  final tybt2G9sKVjb? linkMsg;
  final String? liveId;
  final int? priority;

  const tFntpxbt4gD2({this.dest, this.linkMsg, this.liveId, this.priority});

  factory tFntpxbt4gD2.fromJson(Map<String, dynamic> p8G7pNbRWdOk) =>
      tFntpxbt4gD2(
        dest: p8G7pNbRWdOk[_obfStr(<int>[
          19,
          116,
          182,
          159,
          25,
          142,
          142,
          82,
          143,
          203,
          216,
          8
        ], <int>[
          139,
          38,
          43,
          184
        ], <int>[
          132,
          34,
          151,
          0,
          0,
          114,
          233,
          58,
          79,
          58,
          77,
          200,
          216,
          228,
          198,
          143
        ])] as int?,
        linkMsg: p8G7pNbRWdOk[_obfStr(<int>[
                  63,
                  214,
                  15,
                  44,
                  83,
                  192,
                  26,
                  73,
                  253,
                  131,
                  64,
                  127
                ], <int>[
                  193,
                  38,
                  241,
                  131,
                  24,
                  191,
                  46,
                  91
                ], <int>[
                  135,
                  251,
                  9,
                  115,
                  75,
                  29,
                  245,
                  123,
                  94,
                  82,
                  94,
                  184,
                  76,
                  22,
                  225,
                  191
                ])] ==
                null
            ? null
            : tybt2G9sKVjb.fromJson(p8G7pNbRWdOk[_obfStr(<int>[
                173,
                243,
                33,
                55,
                180,
                194,
                110,
                106,
                77,
                152,
                44,
                103
              ], <int>[
                69,
                68,
                244,
                199,
                124,
                69,
                181,
                27
              ], <int>[
                251,
                198,
                155,
                162,
                60,
                251,
                246,
                166,
                106,
                237,
                69,
                31,
                143,
                107,
                126,
                73
              ])] as Map<String, dynamic>),
        liveId: p8G7pNbRWdOk[_obfStr(<int>[
          230,
          71,
          44,
          26,
          100,
          99,
          216,
          162,
          196,
          13,
          5,
          45
        ], <int>[
          209,
          66,
          156,
          72,
          242,
          191,
          23
        ], <int>[
          176,
          71,
          250,
          40,
          54,
          236,
          81,
          91,
          187,
          207,
          200,
          137,
          159,
          183,
          166,
          140
        ])]
            ?.toString(),
        priority: p8G7pNbRWdOk[_obfStr(<int>[
          213,
          15,
          50,
          38,
          171,
          64,
          78,
          58,
          20,
          233,
          18,
          187
        ], <int>[
          199,
          125,
          73,
          245,
          204,
          165,
          222,
          181
        ], <int>[
          111,
          55,
          171,
          27,
          172,
          248,
          115,
          64,
          203,
          181,
          125,
          99,
          24,
          222,
          71,
          151
        ])] as int?,
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'link_msg': linkMsg?.toJson(),
        'live_id': liveId,
        'priority': priority,
      };
}

class tybt2G9sKVjb {
  final bool? accepte;
  final int? closer;
  final num? costUnit;
  final String? liveId;
  final etpvR7QYt1U? mediaType; // 1 视频 2 音频
  final int? receiverUid;
  final int? senderUid;
  final int? toastType;
  final tcXcGucbbWDbb? info;
  final e4eKvcbwhb06? tp; // 'msg' | 'msg_read'

  const tybt2G9sKVjb({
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

  factory tybt2G9sKVjb.fromJson(Map<String, dynamic> p1BcNh5oDTG) =>
      tybt2G9sKVjb(
        accepte: p1BcNh5oDTG[_obfStr(<int>[
          103,
          215,
          59,
          58,
          121,
          232,
          166,
          87,
          195,
          204,
          173,
          90
        ], <int>[
          123,
          73,
          239,
          212,
          33,
          165,
          14
        ], <int>[
          27,
          223,
          202,
          127,
          147,
          163,
          152,
          211,
          128,
          83,
          184,
          166,
          118,
          145,
          214,
          216
        ])] as bool?,
        closer: p1BcNh5oDTG[_obfStr(<int>[
          192,
          87,
          64,
          194,
          1,
          199,
          253,
          125,
          252,
          48,
          163,
          209
        ], <int>[
          216,
          9,
          9,
          8,
          140,
          127
        ], <int>[
          216,
          180,
          51,
          65,
          119,
          0,
          188,
          201,
          148,
          164,
          13,
          107,
          76,
          188,
          235,
          66
        ])] as int?,
        costUnit: p1BcNh5oDTG[_obfStr(<int>[
          28,
          75,
          99,
          191,
          207,
          126,
          126,
          85,
          10,
          9,
          75,
          232
        ], <int>[
          192,
          155,
          227,
          49,
          190,
          185,
          178,
          114,
          110
        ], <int>[
          243,
          98,
          83,
          234,
          142,
          173,
          214,
          14,
          117,
          15,
          118,
          201,
          105,
          181,
          65,
          135
        ])] as num?,
        liveId: p1BcNh5oDTG[_obfStr(<int>[
          204,
          70,
          179,
          72,
          116,
          210,
          218,
          63,
          1,
          77,
          24,
          96
        ], <int>[
          50,
          135,
          243,
          210,
          179,
          173,
          249
        ], <int>[
          124,
          86,
          46,
          36,
          173,
          145,
          188,
          214,
          156,
          55,
          120,
          126,
          221,
          186,
          250,
          183
        ])]
            ?.toString(),
        mediaType: etpvR7QYt1U.fromJson(p1BcNh5oDTG[_obfStr(<int>[
          114,
          230,
          81,
          230,
          58,
          213,
          151,
          132,
          162,
          107,
          173,
          133
        ], <int>[
          29,
          139,
          174,
          139,
          241,
          159,
          9,
          177,
          68,
          21
        ], <int>[
          57,
          237,
          162,
          106,
          25,
          184,
          110,
          82,
          225,
          228,
          224,
          180,
          219,
          19,
          92,
          162
        ])]),
        receiverUid: p1BcNh5oDTG[_obfStr(<int>[
          159,
          104,
          28,
          158,
          103,
          219,
          144,
          225,
          9,
          240,
          189,
          129
        ], <int>[
          75,
          97,
          167,
          88,
          18,
          146,
          134,
          223,
          225,
          149,
          43,
          142
        ], <int>[
          250,
          165,
          20,
          103,
          234,
          97,
          164,
          118,
          16,
          78,
          226,
          176,
          5,
          132,
          172,
          231
        ])] as int?,
        senderUid: p1BcNh5oDTG[_obfStr(<int>[
          168,
          227,
          77,
          159,
          230,
          95,
          239,
          76,
          54,
          198,
          60,
          52
        ], <int>[
          97,
          83,
          184,
          203,
          162,
          167,
          213,
          110,
          198,
          192
        ], <int>[
          52,
          49,
          104,
          211,
          62,
          143,
          8,
          192,
          159,
          167,
          81,
          243,
          28,
          8,
          81,
          136
        ])] as int?,
        toastType: p1BcNh5oDTG[_obfStr(<int>[
          132,
          211,
          89,
          174,
          0,
          165,
          184,
          102,
          152,
          222,
          5,
          246
        ], <int>[
          1,
          63,
          45,
          5,
          139,
          21,
          254,
          89,
          86,
          33
        ], <int>[
          125,
          163,
          64,
          193,
          33,
          30,
          86,
          89,
          179,
          140,
          7,
          234,
          189,
          59,
          36,
          225
        ])] as int?,
        info: p1BcNh5oDTG[_obfStr(<int>[
                  138,
                  233,
                  115,
                  131,
                  254,
                  73,
                  207,
                  73,
                  17,
                  184,
                  240,
                  166
                ], <int>[
                  223,
                  139,
                  28,
                  228
                ], <int>[
                  103,
                  136,
                  21,
                  54,
                  49,
                  90,
                  180,
                  228,
                  155,
                  165,
                  116,
                  41,
                  184,
                  0,
                  125,
                  238
                ])] ==
                null
            ? null
            : tcXcGucbbWDbb.fromJson(p1BcNh5oDTG[_obfStr(<int>[
                252,
                250,
                72,
                156,
                109,
                224,
                34,
                13,
                136,
                240,
                230,
                9
              ], <int>[
                96,
                66,
                228,
                224
              ], <int>[
                132,
                21,
                138,
                54,
                5,
                249,
                188,
                73,
                98,
                35,
                254,
                0,
                93,
                141,
                218,
                252
              ])] as Map<String, dynamic>),
        tp: e4eKvcbwhb06.fromJson(p1BcNh5oDTG[_obfStr(<int>[
          234,
          207,
          19,
          242,
          100,
          168,
          224,
          168,
          64,
          8,
          200,
          1
        ], <int>[
          163,
          95
        ], <int>[
          82,
          147,
          131,
          148,
          242,
          254,
          171,
          1,
          59,
          17,
          154,
          100,
          208,
          126,
          92,
          164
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

class tO8hMVW8BRbb {
  final int? dest;
  final int? priority;
  final String? liveId;
  final t6nkaxbyr8xe? linkMsg;
  const tO8hMVW8BRbb({this.dest, this.priority, this.liveId, this.linkMsg});

  factory tO8hMVW8BRbb.fromJson(Map<String, dynamic> puMz4rct3Jgkb) =>
      tO8hMVW8BRbb(
        dest: puMz4rct3Jgkb[_obfStr(<int>[
          26,
          218,
          182,
          148,
          122,
          28,
          190,
          55,
          175,
          120,
          86,
          19
        ], <int>[
          178,
          205,
          204,
          84
        ], <int>[
          45,
          45,
          254,
          89,
          133,
          253,
          207,
          228,
          251,
          59,
          142,
          90,
          226,
          166,
          75,
          193
        ])] as int?,
        priority: puMz4rct3Jgkb[_obfStr(<int>[
          6,
          252,
          241,
          211,
          225,
          223,
          40,
          71,
          198,
          55,
          51,
          67
        ], <int>[
          184,
          110,
          41,
          238,
          0,
          177,
          139,
          89
        ], <int>[
          187,
          142,
          83,
          165,
          161,
          170,
          53,
          231,
          0,
          93,
          47,
          216,
          174,
          231,
          192,
          224
        ])] as int?,
        liveId: puMz4rct3Jgkb[_obfStr(<int>[
          209,
          114,
          145,
          114,
          112,
          135,
          116,
          84,
          137,
          28,
          240,
          135
        ], <int>[
          66,
          212,
          65,
          209,
          128,
          116,
          235
        ], <int>[
          115,
          140,
          27,
          119,
          71,
          135,
          142,
          194,
          66,
          227,
          242,
          39,
          174,
          81,
          113,
          140
        ])]
            ?.toString(),
        linkMsg: puMz4rct3Jgkb[_obfStr(<int>[
                  190,
                  75,
                  101,
                  41,
                  246,
                  51,
                  28,
                  162,
                  241,
                  223,
                  163,
                  92
                ], <int>[
                  94,
                  118,
                  26,
                  218,
                  191,
                  33,
                  180,
                  24
                ], <int>[
                  183,
                  134,
                  221,
                  95,
                  127,
                  243,
                  75,
                  219,
                  79,
                  76,
                  158,
                  105,
                  195,
                  172,
                  94,
                  17
                ])] ==
                null
            ? null
            : t6nkaxbyr8xe.fromJson(puMz4rct3Jgkb[_obfStr(<int>[
                157,
                32,
                87,
                194,
                174,
                85,
                63,
                77,
                119,
                171,
                199,
                210
              ], <int>[
                233,
                202,
                213,
                97,
                56,
                14,
                200,
                205
              ], <int>[
                106,
                90,
                38,
                157,
                89,
                93,
                223,
                246,
                84,
                121,
                42,
                255,
                21,
                49,
                162,
                124
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class t6nkaxbyr8xe {
  final ejKZMschANrL? tp;
  final int? receiverUid;
  final int? senderUid;
  final String? liveId;
  final tHcU2rbIewaS? liveInfo;
  final etpvR7QYt1U? mediaType; // 1:视频, 2:语音
  final bool? accepted;
  final num? costUnit;
  final int? closer;
  final int? toastType;
  final tp5plZbjCEHs? sysTipsI18n;
  final tp5plZbjCEHs? toastContentI18n;
  final tprGlTnaW6S? content;
  final tqU3F4bS62Lq? sendUser;

  const t6nkaxbyr8xe({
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

  factory t6nkaxbyr8xe.fromJson(Map<String, dynamic> prxzE9AICbA) =>
      t6nkaxbyr8xe(
        tp: ejKZMschANrL.fromJson(prxzE9AICbA[_obfStr(<int>[
          138,
          155,
          240,
          68,
          253,
          248,
          41,
          144,
          141,
          242,
          119,
          9
        ], <int>[
          71,
          105
        ], <int>[
          98,
          201,
          209,
          9,
          197,
          62,
          251,
          127,
          195,
          227,
          152,
          53,
          117,
          100,
          173,
          50
        ])]),
        receiverUid: prxzE9AICbA[_obfStr(<int>[
          1,
          102,
          80,
          41,
          76,
          101,
          72,
          239,
          13,
          168,
          65,
          214
        ], <int>[
          211,
          3,
          188,
          78,
          163,
          52,
          166,
          100,
          62,
          147,
          45,
          105
        ], <int>[
          61,
          236,
          60,
          28,
          200,
          109,
          44,
          57,
          8,
          81,
          47,
          55,
          142,
          78,
          227,
          65
        ])] as int?,
        senderUid: prxzE9AICbA[_obfStr(<int>[
          104,
          166,
          156,
          188,
          77,
          133,
          233,
          224,
          235,
          131,
          243,
          90
        ], <int>[
          20,
          104,
          68,
          106,
          242,
          127,
          163,
          96,
          164,
          173
        ], <int>[
          68,
          188,
          10,
          2,
          106,
          14,
          78,
          253,
          33,
          34,
          248,
          110,
          212,
          234,
          33,
          212
        ])] as int?,
        liveId: prxzE9AICbA[_obfStr(<int>[
          72,
          32,
          150,
          20,
          49,
          100,
          243,
          243,
          163,
          195,
          67,
          68
        ], <int>[
          127,
          8,
          39,
          11,
          173,
          36,
          254
        ], <int>[
          184,
          4,
          142,
          214,
          171,
          31,
          145,
          14,
          231,
          169,
          55,
          210,
          201,
          62,
          200,
          81
        ])]
            ?.toString(),
        liveInfo: prxzE9AICbA[_obfStr(<int>[
                  103,
                  103,
                  245,
                  78,
                  150,
                  232,
                  19,
                  160,
                  38,
                  75,
                  50,
                  126
                ], <int>[
                  200,
                  20,
                  232,
                  169,
                  21,
                  151,
                  230,
                  26,
                  164
                ], <int>[
                  15,
                  62,
                  143,
                  245,
                  60,
                  149,
                  58,
                  129,
                  114,
                  143,
                  17,
                  83,
                  127,
                  43,
                  75,
                  142
                ])] ==
                null
            ? null
            : tHcU2rbIewaS.fromJson(prxzE9AICbA[_obfStr(<int>[
                60,
                89,
                10,
                18,
                245,
                75,
                245,
                203,
                179,
                132,
                241,
                246
              ], <int>[
                184,
                94,
                153,
                237,
                118,
                249,
                21,
                18,
                192
              ], <int>[
                147,
                181,
                195,
                148,
                154,
                142,
                244,
                115,
                208,
                10,
                234,
                59,
                11,
                65,
                211,
                52
              ])] as Map<String, dynamic>),
        mediaType: etpvR7QYt1U.fromJson(prxzE9AICbA[_obfStr(<int>[
          37,
          137,
          10,
          241,
          111,
          2,
          131,
          78,
          48,
          210,
          160,
          8
        ], <int>[
          140,
          68,
          166,
          110,
          40,
          216,
          136,
          219,
          145,
          130
        ], <int>[
          129,
          120,
          43,
          111,
          121,
          8,
          103,
          80,
          193,
          74,
          154,
          69,
          127,
          70,
          235,
          181
        ])]),
        accepted: prxzE9AICbA[_obfStr(<int>[
          198,
          147,
          242,
          214,
          129,
          3,
          226,
          128,
          203,
          105,
          134,
          166
        ], <int>[
          219,
          20,
          146,
          22,
          193,
          47,
          34,
          232
        ], <int>[
          112,
          254,
          209,
          112,
          103,
          198,
          134,
          59,
          11,
          132,
          117,
          237,
          103,
          106,
          151,
          96
        ])] as bool?,
        costUnit: prxzE9AICbA[_obfStr(<int>[
          33,
          177,
          127,
          126,
          226,
          246,
          54,
          240,
          124,
          168,
          68,
          173
        ], <int>[
          187,
          9,
          62,
          38,
          227,
          50,
          183,
          80,
          158
        ], <int>[
          169,
          119,
          188,
          0,
          17,
          96,
          164,
          150,
          206,
          77,
          158,
          156,
          247,
          199,
          227,
          95
        ])] as num?,
        closer: prxzE9AICbA[_obfStr(<int>[
          87,
          210,
          63,
          72,
          25,
          25,
          222,
          22,
          44,
          248,
          39,
          89
        ], <int>[
          240,
          36,
          184,
          86,
          217,
          229
        ], <int>[
          162,
          141,
          10,
          179,
          142,
          103,
          255,
          113,
          206,
          33,
          91,
          84,
          115,
          41,
          29,
          6
        ])] as int?,
        toastType: prxzE9AICbA[_obfStr(<int>[
          118,
          31,
          209,
          204,
          18,
          108,
          92,
          184,
          154,
          181,
          163,
          136
        ], <int>[
          163,
          138,
          170,
          213,
          121,
          137,
          34,
          228,
          114,
          47
        ], <int>[
          181,
          25,
          147,
          241,
          81,
          17,
          252,
          137,
          111,
          169,
          249,
          80,
          23,
          247,
          106,
          132
        ])] as int?,
        sysTipsI18n: prxzE9AICbA[_obfStr(<int>[
                  79,
                  186,
                  187,
                  216,
                  180,
                  246,
                  172,
                  85,
                  93,
                  135,
                  208,
                  96
                ], <int>[
                  168,
                  50,
                  108,
                  219,
                  55,
                  3,
                  255,
                  6,
                  255,
                  223,
                  117,
                  40,
                  21
                ], <int>[
                  228,
                  81,
                  30,
                  207,
                  59,
                  126,
                  116,
                  255,
                  12,
                  180,
                  20,
                  189,
                  73,
                  85,
                  5,
                  113
                ])] ==
                null
            ? null
            : tp5plZbjCEHs.fromJson(prxzE9AICbA[_obfStr(<int>[
                135,
                32,
                31,
                79,
                250,
                194,
                198,
                87,
                115,
                75,
                157,
                185
              ], <int>[
                254,
                241,
                21,
                224,
                59,
                67,
                139,
                122,
                145,
                156,
                13,
                76,
                237
              ], <int>[
                170,
                36,
                49,
                91,
                143,
                175,
                157,
                202,
                69,
                119,
                72,
                27,
                193,
                108,
                59,
                82
              ])] as Map<String, dynamic>),
        toastContentI18n: prxzE9AICbA[_obfStr(<int>[
                  83,
                  32,
                  93,
                  100,
                  45,
                  68,
                  37,
                  184,
                  76,
                  80,
                  155,
                  21
                ], <int>[
                  109,
                  187,
                  227,
                  28,
                  146,
                  223,
                  154,
                  128,
                  178,
                  71,
                  213,
                  225,
                  223,
                  147,
                  182,
                  59,
                  133,
                  125
                ], <int>[
                  76,
                  162,
                  172,
                  148,
                  209,
                  126,
                  138,
                  116,
                  41,
                  69,
                  44,
                  225,
                  103,
                  206,
                  83,
                  138
                ])] ==
                null
            ? null
            : tp5plZbjCEHs.fromJson(prxzE9AICbA[_obfStr(<int>[
                225,
                161,
                185,
                232,
                113,
                35,
                11,
                251,
                47,
                129,
                40,
                172
              ], <int>[
                124,
                73,
                144,
                47,
                40,
                195,
                2,
                141,
                9,
                222,
                242,
                74,
                28,
                93,
                131,
                127,
                228,
                22
              ], <int>[
                59,
                39,
                91,
                227,
                88,
                113,
                215,
                178,
                74,
                35,
                10,
                158,
                83,
                242,
                54,
                223
              ])] as Map<String, dynamic>),
        content: prxzE9AICbA[_obfStr(<int>[
                  101,
                  127,
                  172,
                  189,
                  64,
                  158,
                  210,
                  10,
                  34,
                  62,
                  56,
                  138
                ], <int>[
                  176,
                  162,
                  86,
                  245,
                  139,
                  138,
                  150
                ], <int>[
                  46,
                  110,
                  28,
                  203,
                  44,
                  63,
                  132,
                  167,
                  247,
                  142,
                  139,
                  157,
                  1,
                  57,
                  101,
                  169
                ])] ==
                null
            ? null
            : tprGlTnaW6S.fromJson(prxzE9AICbA[_obfStr(<int>[
                24,
                200,
                120,
                180,
                72,
                122,
                135,
                138,
                164,
                244,
                22,
                70
              ], <int>[
                39,
                224,
                128,
                79,
                25,
                135,
                179
              ], <int>[
                17,
                168,
                187,
                41,
                25,
                139,
                150,
                26,
                228,
                90,
                150,
                7,
                83,
                248,
                67,
                117
              ])] as Map<String, dynamic>),
        sendUser: prxzE9AICbA[_obfStr(<int>[
                  127,
                  80,
                  146,
                  10,
                  93,
                  7,
                  191,
                  98,
                  85,
                  144,
                  18,
                  51
                ], <int>[
                  58,
                  142,
                  69,
                  96,
                  214,
                  233,
                  246,
                  170,
                  143
                ], <int>[
                  39,
                  207,
                  155,
                  23,
                  29,
                  52,
                  189,
                  54,
                  190,
                  61,
                  15,
                  147,
                  154,
                  102,
                  39,
                  200
                ])] ==
                null
            ? null
            : tqU3F4bS62Lq.fromJson(prxzE9AICbA[_obfStr(<int>[
                94,
                187,
                101,
                106,
                36,
                138,
                32,
                242,
                26,
                79,
                213,
                4
              ], <int>[
                96,
                187,
                213,
                82,
                231,
                26,
                17,
                162,
                84
              ], <int>[
                231,
                173,
                159,
                24,
                253,
                82,
                159,
                9,
                69,
                213,
                43,
                176,
                204,
                242,
                245,
                120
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

class tHcU2rbIewaS {
  final String? appName;
  final int? owner;
  final String? roomId;
  final int? roomStatus;
  final List<tY3mCBb1yrjjb>? stream;
  const tHcU2rbIewaS(
      {this.appName, this.owner, this.roomId, this.roomStatus, this.stream});

  factory tHcU2rbIewaS.fromJson(Map<String, dynamic> pzJGVgb8yPY2) =>
      tHcU2rbIewaS(
        appName: pzJGVgb8yPY2[_obfStr(<int>[
          155,
          31,
          111,
          183,
          254,
          157,
          4,
          126,
          242,
          13,
          52,
          206
        ], <int>[
          63,
          252,
          254,
          113,
          163,
          45,
          115,
          183
        ], <int>[
          195,
          65,
          36,
          223,
          134,
          89,
          21,
          132,
          125,
          133,
          207,
          160,
          83,
          195,
          198,
          77
        ])]
            ?.toString(),
        owner: pzJGVgb8yPY2[_obfStr(<int>[
          98,
          247,
          74,
          108,
          135,
          24,
          234,
          126,
          55,
          220,
          190,
          40
        ], <int>[
          103,
          221,
          142,
          112,
          165
        ], <int>[
          37,
          26,
          151,
          224,
          141,
          168,
          34,
          70,
          232,
          99,
          91,
          33,
          203,
          251,
          82,
          194
        ])] as int?,
        roomId: pzJGVgb8yPY2[_obfStr(<int>[
          133,
          223,
          168,
          199,
          187,
          177,
          164,
          223,
          23,
          223,
          74,
          172
        ], <int>[
          68,
          144,
          96,
          244,
          77,
          0,
          165
        ], <int>[
          72,
          17,
          87,
          38,
          211,
          65,
          185,
          10,
          66,
          255,
          97,
          223,
          215,
          130,
          235,
          26
        ])]
            ?.toString(),
        roomStatus: pzJGVgb8yPY2[_obfStr(<int>[
          146,
          103,
          121,
          245,
          169,
          147,
          63,
          76,
          198,
          97,
          191,
          27
        ], <int>[
          38,
          98,
          41,
          235,
          115,
          195,
          79,
          16,
          139,
          38,
          135
        ], <int>[
          87,
          216,
          223,
          160,
          89,
          212,
          18,
          195,
          0,
          142,
          141,
          104,
          39,
          48,
          100,
          45
        ])] as int?,
        stream: (pzJGVgb8yPY2[_obfStr(<int>[
          245,
          78,
          39,
          197,
          160,
          200,
          165,
          173,
          100,
          175,
          130,
          81
        ], <int>[
          137,
          186,
          77,
          237,
          150,
          139
        ], <int>[
          39,
          147,
          213,
          2,
          45,
          129,
          160,
          198,
          224,
          14,
          120,
          154,
          125,
          231,
          58,
          13
        ])] as List?)
            ?.map((pmVZqezykoc) =>
                tY3mCBb1yrjjb.fromJson(pmVZqezykoc as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'app_name': appName,
        'owner': owner,
        'room_id': roomId,
        'room_status': roomStatus,
        'stream':
            stream?.map((pw9HV7bQXDKbb) => pw9HV7bQXDKbb.toJson()).toList(),
      };
}

class tY3mCBb1yrjjb {
  final String? streamId;
  final int? uid;
  const tY3mCBb1yrjjb({this.streamId, this.uid});

  factory tY3mCBb1yrjjb.fromJson(Map<String, dynamic> pkncL4l1vjbb) =>
      tY3mCBb1yrjjb(
          streamId: pkncL4l1vjbb[_obfStr(<int>[
            230,
            118,
            57,
            134,
            204,
            139,
            22,
            114,
            209,
            176,
            231,
            57
          ], <int>[
            218,
            98,
            76,
            88,
            9,
            138,
            230,
            34,
            180
          ], <int>[
            244,
            135,
            7,
            210,
            168,
            221,
            68,
            105,
            224,
            126,
            80,
            208,
            50,
            114,
            253,
            55
          ])]
              ?.toString(),
          uid: pkncL4l1vjbb[_obfStr(<int>[
            90,
            158,
            138,
            163,
            225,
            250,
            110,
            215,
            251,
            140,
            144,
            57
          ], <int>[
            133,
            85,
            84
          ], <int>[
            91,
            91,
            243,
            251,
            176,
            81,
            22,
            6,
            23,
            27,
            102,
            33,
            187,
            129,
            206,
            77
          ])] as int?);

  Map<String, dynamic> toJson() => {'stream_id': streamId, 'uid': uid};
}

class tplJdpcJkYMab {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tLLWgxbZQWB? linkMsg;

  const tplJdpcJkYMab({this.dest, this.priority, this.liveId, this.linkMsg});

  factory tplJdpcJkYMab.fromJson(Map<String, dynamic> pqBQorbVUi2k) =>
      tplJdpcJkYMab(
        dest: pqBQorbVUi2k[_obfStr(<int>[
          66,
          73,
          45,
          55,
          45,
          223,
          245,
          115,
          40,
          140,
          177,
          138
        ], <int>[
          212,
          123,
          125,
          68
        ], <int>[
          171,
          224,
          174,
          105,
          77,
          146,
          252,
          11,
          217,
          205,
          246,
          191,
          119,
          108,
          86,
          149
        ])] as int?,
        priority: pqBQorbVUi2k[_obfStr(<int>[
          208,
          20,
          70,
          151,
          113,
          160,
          123,
          6,
          22,
          193,
          23,
          12
        ], <int>[
          125,
          156,
          170,
          214,
          114,
          171,
          192,
          41
        ], <int>[
          74,
          219,
          48,
          121,
          81,
          54,
          252,
          1,
          1,
          161,
          176,
          33,
          90,
          245,
          131,
          84
        ])] as int?,
        liveId: pqBQorbVUi2k[_obfStr(<int>[
          151,
          250,
          80,
          235,
          106,
          250,
          48,
          124,
          186,
          75,
          94,
          152
        ], <int>[
          53,
          93,
          166,
          94,
          202,
          82,
          14
        ], <int>[
          10,
          6,
          169,
          69,
          177,
          204,
          107,
          78,
          131,
          160,
          102,
          191,
          73,
          187,
          88,
          27
        ])]
            ?.toString(),
        linkMsg: pqBQorbVUi2k[_obfStr(<int>[
                  51,
                  0,
                  84,
                  166,
                  130,
                  170,
                  19,
                  48,
                  89,
                  109,
                  65,
                  62
                ], <int>[
                  221,
                  109,
                  8,
                  138,
                  185,
                  92,
                  160,
                  156
                ], <int>[
                  144,
                  28,
                  146,
                  232,
                  125,
                  175,
                  209,
                  169,
                  219,
                  56,
                  246,
                  211,
                  206,
                  33,
                  201,
                  149
                ])] ==
                null
            ? null
            : tLLWgxbZQWB.fromJson(pqBQorbVUi2k[_obfStr(<int>[
                178,
                50,
                46,
                181,
                68,
                212,
                252,
                231,
                70,
                226,
                177,
                44
              ], <int>[
                147,
                212,
                14,
                114,
                14,
                109,
                148,
                235
              ], <int>[
                56,
                205,
                171,
                164,
                43,
                234,
                87,
                53,
                200,
                239,
                44,
                5,
                121,
                131,
                56,
                173
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tLLWgxbZQWB {
  final String? tp; // 'gold_coin_update'
  final int? uid;
  const tLLWgxbZQWB({this.tp, this.uid});

  factory tLLWgxbZQWB.fromJson(Map<String, dynamic> pOFMrBNeH13) => tLLWgxbZQWB(
      tp: pOFMrBNeH13[_obfStr(<int>[
        40,
        4,
        58,
        68,
        210,
        91,
        70,
        86,
        151,
        159,
        111,
        162
      ], <int>[
        60,
        211
      ], <int>[
        250,
        101,
        209,
        26,
        129,
        71,
        157,
        250,
        91,
        106,
        96,
        170,
        118,
        130,
        22,
        41
      ])]
          ?.toString(),
      uid: pOFMrBNeH13[_obfStr(<int>[
        236,
        85,
        41,
        55,
        224,
        224,
        125,
        19,
        86,
        126,
        155,
        246
      ], <int>[
        145,
        196,
        179
      ], <int>[
        24,
        48,
        48,
        255,
        85,
        182,
        45,
        1,
        136,
        199,
        137,
        21,
        189,
        23,
        48,
        199
      ])] as int?);

  Map<String, dynamic> toJson() => {'tp': tp, 'uid': uid};
}

class t68EkbckTOVZ {
  final int? dest;
  final int? priority;
  final String? liveId;
  final tqf5UcwTxiY? linkMsg;

  const t68EkbckTOVZ({this.dest, this.priority, this.liveId, this.linkMsg});

  factory t68EkbckTOVZ.fromJson(Map<String, dynamic> pLJj9ebifi34) =>
      t68EkbckTOVZ(
        dest: pLJj9ebifi34[_obfStr(<int>[
          75,
          175,
          177,
          71,
          26,
          30,
          145,
          242,
          225,
          95,
          80,
          185
        ], <int>[
          41,
          120,
          185,
          145
        ], <int>[
          62,
          198,
          167,
          115,
          61,
          181,
          35,
          16,
          114,
          129,
          255,
          156,
          156,
          72,
          222,
          124
        ])] as int?,
        priority: pLJj9ebifi34[_obfStr(<int>[
          218,
          248,
          83,
          132,
          127,
          78,
          73,
          185,
          228,
          140,
          113,
          234
        ], <int>[
          57,
          27,
          88,
          46,
          33,
          57,
          54,
          115
        ], <int>[
          146,
          208,
          191,
          3,
          26,
          216,
          125,
          185,
          102,
          153,
          197,
          67,
          194,
          143,
          115,
          80
        ])] as int?,
        liveId: pLJj9ebifi34[_obfStr(<int>[
          215,
          74,
          5,
          105,
          156,
          204,
          115,
          174,
          230,
          248,
          123,
          54
        ], <int>[
          3,
          115,
          95,
          27,
          244,
          29,
          29
        ], <int>[
          194,
          202,
          245,
          153,
          112,
          154,
          196,
          183,
          55,
          55,
          5,
          3,
          174,
          3,
          44,
          237
        ])]
            ?.toString(),
        linkMsg: pLJj9ebifi34[_obfStr(<int>[
                  82,
                  122,
                  137,
                  130,
                  108,
                  243,
                  193,
                  63,
                  4,
                  154,
                  235,
                  255
                ], <int>[
                  194,
                  51,
                  80,
                  59,
                  140,
                  180,
                  243,
                  175
                ], <int>[
                  42,
                  224,
                  151,
                  241,
                  208,
                  109,
                  131,
                  85,
                  59,
                  187,
                  118,
                  193,
                  7,
                  47,
                  62,
                  68
                ])] ==
                null
            ? null
            : tqf5UcwTxiY.fromJson(pLJj9ebifi34[_obfStr(<int>[
                167,
                232,
                188,
                70,
                5,
                91,
                176,
                225,
                66,
                121,
                30,
                141
              ], <int>[
                201,
                37,
                86,
                164,
                60,
                6,
                49,
                120
              ], <int>[
                145,
                18,
                172,
                41,
                229,
                13,
                10,
                97,
                100,
                248,
                73,
                8,
                166,
                172,
                74,
                129
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'dest': dest,
        'priority': priority,
        'live_id': liveId,
        'link_msg': linkMsg?.toJson(),
      };
}

class tqf5UcwTxiY {
  final String? tp; // 'send_wishlist_gift_pop'
  final tV2x4qbKcksR? giftInfo;
  const tqf5UcwTxiY({this.tp, this.giftInfo});

  factory tqf5UcwTxiY.fromJson(Map<String, dynamic> pNUPuecgOl0c) =>
      tqf5UcwTxiY(
        tp: pNUPuecgOl0c[_obfStr(<int>[
          35,
          134,
          87,
          87,
          111,
          84,
          116,
          229,
          32,
          184,
          182,
          193
        ], <int>[
          185,
          224
        ], <int>[
          202,
          23,
          164,
          139,
          208,
          110,
          29,
          203,
          33,
          227,
          20,
          51,
          59,
          27,
          9,
          36
        ])]
            ?.toString(),
        giftInfo: pNUPuecgOl0c[_obfStr(<int>[
                  157,
                  133,
                  179,
                  250,
                  24,
                  178,
                  171,
                  207,
                  226,
                  25,
                  161,
                  226
                ], <int>[
                  70,
                  39,
                  140,
                  163,
                  115,
                  153,
                  250,
                  92,
                  40
                ], <int>[
                  168,
                  127,
                  2,
                  111,
                  192,
                  78,
                  183,
                  233,
                  183,
                  32,
                  132,
                  1,
                  202,
                  6,
                  251,
                  250
                ])] ==
                null
            ? null
            : tV2x4qbKcksR.fromJson(pNUPuecgOl0c[_obfStr(<int>[
                228,
                200,
                95,
                24,
                111,
                112,
                57,
                150,
                19,
                77,
                151,
                115
              ], <int>[
                199,
                148,
                161,
                189,
                22,
                237,
                183,
                67,
                55
              ], <int>[
                2,
                245,
                96,
                179,
                37,
                134,
                56,
                156,
                196,
                220,
                76,
                249,
                182,
                148,
                140,
                64
              ])] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {'tp': tp, 'gift_info': giftInfo?.toJson()};
}

class tV2x4qbKcksR {
  final int? busiType;
  final int? giftAttr;
  final String? giftPic;
  final int? giftType;
  final tp5plZbjCEHs? giftName;
  final int? iconId;
  final int? id;
  final num? price;
  final int? resId;
  final int? status;
  final List<dynamic>? vipConf;

  const tV2x4qbKcksR({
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

  factory tV2x4qbKcksR.fromJson(Map<String, dynamic> p1h5qabv35hG) =>
      tV2x4qbKcksR(
        busiType: p1h5qabv35hG[_obfStr(<int>[
          126,
          167,
          18,
          147,
          181,
          223,
          239,
          11,
          245,
          70,
          196,
          228
        ], <int>[
          165,
          156,
          32,
          27,
          102,
          11,
          114,
          118,
          86
        ], <int>[
          1,
          220,
          57,
          154,
          159,
          94,
          244,
          196,
          27,
          12,
          26,
          222,
          161,
          42,
          179,
          173
        ])] as int?,
        giftAttr: p1h5qabv35hG[_obfStr(<int>[
          232,
          254,
          207,
          225,
          249,
          5,
          92,
          248,
          65,
          145,
          16,
          75
        ], <int>[
          236,
          99,
          143,
          219,
          153,
          223,
          54,
          163,
          64
        ], <int>[
          108,
          43,
          98,
          245,
          46,
          234,
          15,
          71,
          209,
          241,
          199,
          228,
          82,
          99,
          65,
          41
        ])] as int?,
        giftPic: p1h5qabv35hG[_obfStr(<int>[
          154,
          246,
          207,
          105,
          109,
          99,
          0,
          110,
          87,
          244,
          0,
          213
        ], <int>[
          233,
          131,
          247,
          245,
          195,
          178,
          23,
          13
        ], <int>[
          203,
          2,
          105,
          234,
          183,
          114,
          173,
          70,
          171,
          29,
          175,
          115,
          31,
          67,
          83,
          149
        ])]
            ?.toString(),
        giftType: p1h5qabv35hG[_obfStr(<int>[
          200,
          241,
          197,
          115,
          4,
          134,
          94,
          98,
          223,
          181,
          43,
          182
        ], <int>[
          34,
          21,
          31,
          200,
          120,
          94,
          4,
          255,
          23
        ], <int>[
          160,
          223,
          183,
          68,
          254,
          52,
          225,
          68,
          40,
          79,
          16,
          38,
          236,
          219,
          139,
          172
        ])] as int?,
        giftName: p1h5qabv35hG[_obfStr(<int>[152, 244, 72, 124, 17, 219, 134, 61, 239, 1, 87, 41], <int>[145, 107, 86, 24, 57, 131, 214, 183, 214], <int>[219, 240, 247, 186, 201, 58, 1, 145, 232, 199, 96, 3, 169, 133, 107, 209])] == null
            ? null
            : tp5plZbjCEHs.fromJson((p1h5qabv35hG[_obfStr(<int>[
                238,
                247,
                239,
                34,
                136,
                179,
                191,
                210,
                247,
                104,
                72,
                233
              ], <int>[
                33,
                151,
                156,
                23,
                154,
                18,
                107,
                29,
                175
              ], <int>[
                203,
                88,
                226,
                61,
                91,
                164,
                144,
                37,
                61,
                73,
                100,
                223,
                40,
                179,
                66,
                101
              ])] as Map<String, dynamic>)[_obfStr(
                <int>[182, 166, 104, 17, 24, 254, 153, 157, 50, 79, 101, 53],
                <int>[89, 40, 248, 0, 6, 149, 172, 242, 178],
                <int>[8, 188, 206, 143, 138, 150, 139, 231, 24, 0, 38, 138, 229, 190, 143, 81])] as Map<String, dynamic>),
        iconId: p1h5qabv35hG[_obfStr(<int>[
          214,
          94,
          176,
          30,
          122,
          7,
          160,
          7,
          113,
          197,
          209,
          37
        ], <int>[
          117,
          229,
          223,
          36,
          18,
          18,
          204
        ], <int>[
          79,
          60,
          63,
          93,
          151,
          152,
          156,
          222,
          150,
          254,
          124,
          37,
          11,
          38,
          12,
          255
        ])] as int?,
        id: p1h5qabv35hG[_obfStr(<int>[
          73,
          121,
          59,
          211,
          246,
          186,
          124,
          168,
          150,
          152,
          185,
          192
        ], <int>[
          39,
          10
        ], <int>[
          148,
          137,
          63,
          177,
          116,
          217,
          59,
          232,
          60,
          160,
          180,
          16,
          152,
          191,
          232,
          78
        ])] as int?,
        price: p1h5qabv35hG[_obfStr(<int>[
          67,
          195,
          114,
          120,
          98,
          148,
          192,
          213,
          197,
          136,
          213,
          47
        ], <int>[
          173,
          91,
          57,
          234,
          15
        ], <int>[
          160,
          46,
          213,
          150,
          48,
          40,
          88,
          183,
          167,
          206,
          165,
          137,
          156,
          6,
          187,
          172
        ])] as num?,
        resId: p1h5qabv35hG[_obfStr(<int>[
          87,
          196,
          208,
          93,
          220,
          213,
          122,
          130,
          152,
          150,
          58,
          248
        ], <int>[
          173,
          34,
          177,
          239,
          50,
          207
        ], <int>[
          117,
          151,
          236,
          68,
          42,
          80,
          160,
          33,
          164,
          129,
          231,
          172,
          248,
          93,
          14,
          50
        ])] as int?,
        status: p1h5qabv35hG[_obfStr(<int>[
          197,
          23,
          7,
          64,
          134,
          33,
          139,
          231,
          7,
          70,
          176,
          38
        ], <int>[
          147,
          153,
          204,
          30,
          136,
          219
        ], <int>[
          189,
          101,
          206,
          197,
          247,
          172,
          66,
          173,
          155,
          108,
          202,
          26,
          195,
          210,
          145,
          152
        ])] as int?,
        vipConf: (p1h5qabv35hG[_obfStr(<int>[
          217,
          208,
          16,
          27,
          16,
          167,
          213,
          0,
          186,
          231,
          158,
          106
        ], <int>[
          32,
          57,
          2,
          152,
          193,
          164,
          115,
          74
        ], <int>[
          167,
          9,
          216,
          241,
          182,
          14,
          164,
          5,
          107,
          184,
          166,
          215,
          214,
          148,
          204,
          49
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
