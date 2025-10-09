import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/im_models.dart' as im;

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

enum eKklImcsp6xz {
  /// 向前
  evBzxzcIEFE2,

  /// 向后
  evHCLHsc3pBbo,
}

class tylsn6vaxoA {
  static final tbm2p1bTu93c _fsnwWrbUUxSS = tbm2p1bTu93c();

  /// 拉取会话列表（typed 返回，失败抛异常）
  static Future<im.tx3TrBBAR8R> contactFetch({
    required int size,
    required int versionId,
    // 方向
    eKklImcsp6xz direction = eKklImcsp6xz.evBzxzcIEFE2,

    /// 最后一条消息的bus_type
    int? lastBusType,
  }) async {
    return _fsnwWrbUUxSS.postDataOrThrow<im.tx3TrBBAR8R>(
      t6N4b0brHvLcb.contactFetch,
      data: {
        'size': size,
        'version_id': versionId,
        'direction': direction.index,
        'last_bus_type': lastBusType
      },
      fromJson: (pSBilCbPBVvkb) =>
          im.tx3TrBBAR8R.fromJson(pSBilCbPBVvkb as Map<String, dynamic>),
    );
  }

  /// 获取总会话/全局未读数
  static Future<im.tEjt7pbQuslJ> getUnreadTotal() async {
    return _fsnwWrbUUxSS.postDataOrThrow<im.tEjt7pbQuslJ>(
      t6N4b0brHvLcb.unreadTotal,
      fromJson: (pwPww1tQ27p) =>
          im.tEjt7pbQuslJ.fromJson(pwPww1tQ27p as Map<String, dynamic>),
    );
  }

  /// 删除会话
  static Future<dynamic> deleteConversation(
      {required int contactId, int? peerId}) async {
    return _fsnwWrbUUxSS.postDataOrThrow<dynamic>(
      t6N4b0brHvLcb.contactDelete,
      data: {'contact_id': contactId, if (peerId != null) 'peer_id': peerId},
      fromJson: (ppgFNDMkxpA) => ppgFNDMkxpA,
    );
  }

  /// 删除所有会话
  static Future<dynamic> deleteAllConversation() async {
    return _fsnwWrbUUxSS.postDataOrThrow<dynamic>(
      t6N4b0brHvLcb.contactDeleteAll,
      fromJson: (pFZjtri7JYr) => pFZjtri7JYr,
    );
  }

  /// 置顶/取消置顶会话 type: 1-置顶 2-取消置顶
  static Future<dynamic> topConversation(
      {required int contactId, required int type}) async {
    return _fsnwWrbUUxSS.postDataOrThrow<dynamic>(
      t6N4b0brHvLcb.contactTop,
      data: {'contact_id': contactId, 'type': type},
      fromJson: (pC5pYPVdAz0) => pC5pYPVdAz0,
    );
  }

  /// 清空会话未读数
  static Future<dynamic> clearUnreadCount({required int contactId}) async {
    return _fsnwWrbUUxSS.postDataOrThrow<dynamic>(
      t6N4b0brHvLcb.unreadClear,
      data: {'contact_id': contactId},
      fromJson: (pIVqi5omtGeb) => pIVqi5omtGeb,
    );
  }

  /// 清空所有会话未读数
  static Future<dynamic> clearAllUnreadCount() async {
    return _fsnwWrbUUxSS.postDataOrThrow<dynamic>(
      t6N4b0brHvLcb.unreadAllClear,
      fromJson: (pnrGNxbLGqj4) => pnrGNxbLGqj4,
    );
  }

  /// 清空会话消息
  static Future<dynamic> clearConversationMessage(
      {required int contactId}) async {
    return _fsnwWrbUUxSS.postDataOrThrow<dynamic>(
      t6N4b0brHvLcb.contactClearMessage,
      data: {'contact_id': contactId},
      fromJson: (potCmB5k6MJ) => potCmB5k6MJ,
    );
  }

  /// 获取消息列表
  /// direction: 0-更老, 1-更新
  static Future<im.taKpFeEGdRe> getMessageList({
    required int direction,
    int? contactId,
    required int msgId,
    required int size,
    required int peerId,
    int? from,
  }) async {
    return _fsnwWrbUUxSS.postDataOrThrow<im.taKpFeEGdRe>(
      t6N4b0brHvLcb.messageFetch,
      data: {
        'direction': direction,
        'contact_id': contactId,
        'msg_id': msgId,
        'size': size,
        'peer_id': peerId,
        if (from != null) 'from': from
      },
      fromJson: (p0z8WjcbYX8B) =>
          im.taKpFeEGdRe.fromJson(p0z8WjcbYX8B as Map<String, dynamic>),
    );
  }

  /// 发送单聊消息
  static Future<im.tcXcGucbbWDbb> sendPeerMessage({
    required int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    required int from,
    String? roomId,
  }) async {
    return _fsnwWrbUUxSS.postDataOrThrow<im.tcXcGucbbWDbb>(
      t6N4b0brHvLcb.peerMessageSend,
      data: {
        'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        'from': from,
        if (roomId != null) 'room_id': roomId
      },
      fromJson: (p9JB5AbvFIn2) =>
          im.tcXcGucbbWDbb.fromJson(p9JB5AbvFIn2 as Map<String, dynamic>),
    );
  }

  /// 查询关系对会话信息
  static Future<txlpZN80JOp> contactPeerQuery(
      {required int uid, required int peerId}) async {
    return _fsnwWrbUUxSS.postDataOrThrow<txlpZN80JOp>(
      t6N4b0brHvLcb.contactPeerQuery,
      data: {'uid': uid, 'peer_id': peerId},
      fromJson: (pHnAfvckOgZA) =>
          txlpZN80JOp.fromJson(pHnAfvckOgZA as Map<String, dynamic>),
    );
  }

  /// 1v1 发送单聊消息
  static Future<im.tcXcGucbbWDbb> send1v1PeerMessage({
    int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    int? from,
  }) async {
    return _fsnwWrbUUxSS.postDataOrThrow<im.tcXcGucbbWDbb>(
      t6N4b0brHvLcb.peer1v1MessageSend,
      data: {
        if (contactId != null) 'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        if (from != null) 'from': from,
      },
      fromJson: (pDpUX0bUgjd6) =>
          im.tcXcGucbbWDbb.fromJson(pDpUX0bUgjd6 as Map<String, dynamic>),
    );
  }

  /// 单聊消息已读回执
  static Future<dynamic> peerReadReceipt({
    required int contactId,
    required int peerId,
    required int msgId,
  }) async {
    return _fsnwWrbUUxSS.postDataOrThrow<dynamic>(
      t6N4b0brHvLcb.peerReadReceipt,
      data: {'contact_id': contactId, 'peer_id': peerId, 'msg_id': msgId},
      fromJson: (pzpM0Hy7r3) => pzpM0Hy7r3,
    );
  }

  /// 视频 IM 发送消息
  static Future<dynamic> sendVideoMessage({
    required int msgType,
    required Map<String, dynamic> content,
    required int receiverUid,
    required int from,
    required String liveId,
  }) async {
    return _fsnwWrbUUxSS.postDataOrThrow<dynamic>(
      t6N4b0brHvLcb.videoMessageSend,
      data: {
        'msg_type': msgType,
        'content': content,
        'receiver_uid': receiverUid,
        'from': from,
        'live_id': liveId,
      },
      fromJson: (pGmm4Ebx0d9i) => pGmm4Ebx0d9i,
    );
  }

  /// 获取快捷语
  static Future<im.tUzGPrzbN7fb> getQuickMessage({
    required int peerUid,
    required int pageType, // 1 - IM页 2 - 视频页
  }) async {
    return _fsnwWrbUUxSS.postDataOrThrow<im.tUzGPrzbN7fb>(
      t6N4b0brHvLcb.quickMessageQuery,
      data: {
        'peer_uid': peerUid,
        'page_type': pageType,
      },
      fromJson: (pbzXRicq5h3A) =>
          im.tUzGPrzbN7fb.fromJson(pbzXRicq5h3A as Map<String, dynamic>),
    );
  }
}

/// 查询关系对会话信息响应
class txlpZN80JOp {
  final int? contactId;
  final int? lastReadMsgId;
  final bool? isOfficial;

  const txlpZN80JOp({this.contactId, this.lastReadMsgId, this.isOfficial});

  factory txlpZN80JOp.fromJson(Map<String, dynamic> pio99BbLrx7f) =>
      txlpZN80JOp(
        contactId: pio99BbLrx7f[_obfStr(<int>[
          23,
          111,
          207,
          95,
          208,
          218,
          200,
          80,
          29,
          0,
          241,
          195
        ], <int>[
          148,
          138,
          154,
          27,
          228,
          153,
          101,
          41,
          31,
          209
        ], <int>[
          251,
          224,
          152,
          35,
          215,
          158,
          23,
          236,
          119,
          225,
          40,
          118,
          250,
          173,
          117,
          168
        ])] as int?,
        lastReadMsgId: pio99BbLrx7f[_obfStr(<int>[
          21,
          242,
          33,
          245,
          240,
          56,
          244,
          184,
          23,
          86,
          54,
          178
        ], <int>[
          215,
          183,
          192,
          125,
          22,
          91,
          89,
          159,
          45,
          220,
          79,
          67,
          251,
          218,
          253,
          21
        ], <int>[
          57,
          36,
          149,
          161,
          28,
          30,
          117,
          212,
          190,
          200,
          141,
          172,
          93,
          135,
          192,
          118
        ])] as int?,
        isOfficial: pio99BbLrx7f[_obfStr(<int>[
          108,
          236,
          194,
          94,
          225,
          97,
          75,
          169,
          20,
          251,
          115,
          181
        ], <int>[
          92,
          195,
          12,
          155,
          251,
          92,
          217,
          153,
          79,
          67,
          19
        ], <int>[
          29,
          191,
          193,
          101,
          228,
          249,
          33,
          12,
          11,
          177,
          213,
          96,
          201,
          246,
          253,
          184
        ])] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'contact_id': contactId,
        'last_read_msg_id': lastReadMsgId,
        'is_official': isOfficial,
      };
}
