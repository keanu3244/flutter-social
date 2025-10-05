import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/im_models.dart' as im;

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

enum edO7SlbaaaOC {
  /// 向前
  evW0EmUQHD78,

  /// 向后
  evEZBKmbQg8qY,
}

class ttXZpOektdjb {
  static final tYUoGCb9bUFp _fhP1MHb41iFcb = tYUoGCb9bUFp();

  /// 拉取会话列表（typed 返回，失败抛异常）
  static Future<im.tg0NZibl5i4W> contactFetch({
    required int size,
    required int versionId,
    // 方向
    edO7SlbaaaOC direction = edO7SlbaaaOC.evW0EmUQHD78,

    /// 最后一条消息的bus_type
    int? lastBusType,
  }) async {
    return _fhP1MHb41iFcb.postDataOrThrow<im.tg0NZibl5i4W>(
      tCWXm5bUPtrX.contactFetch,
      data: {
        'size': size,
        'version_id': versionId,
        'direction': direction.index,
        'last_bus_type': lastBusType
      },
      fromJson: (pvQdvqbXghiL) =>
          im.tg0NZibl5i4W.fromJson(pvQdvqbXghiL as Map<String, dynamic>),
    );
  }

  /// 获取总会话/全局未读数
  static Future<im.tvL3CubDAD8> getUnreadTotal() async {
    return _fhP1MHb41iFcb.postDataOrThrow<im.tvL3CubDAD8>(
      tCWXm5bUPtrX.unreadTotal,
      fromJson: (pDwiJKdRcpN) =>
          im.tvL3CubDAD8.fromJson(pDwiJKdRcpN as Map<String, dynamic>),
    );
  }

  /// 删除会话
  static Future<dynamic> deleteConversation(
      {required int contactId, int? peerId}) async {
    return _fhP1MHb41iFcb.postDataOrThrow<dynamic>(
      tCWXm5bUPtrX.contactDelete,
      data: {'contact_id': contactId, if (peerId != null) 'peer_id': peerId},
      fromJson: (prhczqxJbMb) => prhczqxJbMb,
    );
  }

  /// 删除所有会话
  static Future<dynamic> deleteAllConversation() async {
    return _fhP1MHb41iFcb.postDataOrThrow<dynamic>(
      tCWXm5bUPtrX.contactDeleteAll,
      fromJson: (p1faEiYphKx) => p1faEiYphKx,
    );
  }

  /// 置顶/取消置顶会话 type: 1-置顶 2-取消置顶
  static Future<dynamic> topConversation(
      {required int contactId, required int type}) async {
    return _fhP1MHb41iFcb.postDataOrThrow<dynamic>(
      tCWXm5bUPtrX.contactTop,
      data: {'contact_id': contactId, 'type': type},
      fromJson: (p8ZwkforgtL) => p8ZwkforgtL,
    );
  }

  /// 清空会话未读数
  static Future<dynamic> clearUnreadCount({required int contactId}) async {
    return _fhP1MHb41iFcb.postDataOrThrow<dynamic>(
      tCWXm5bUPtrX.unreadClear,
      data: {'contact_id': contactId},
      fromJson: (p3tFot70LxU) => p3tFot70LxU,
    );
  }

  /// 清空所有会话未读数
  static Future<dynamic> clearAllUnreadCount() async {
    return _fhP1MHb41iFcb.postDataOrThrow<dynamic>(
      tCWXm5bUPtrX.unreadAllClear,
      fromJson: (pY3dEmcsxRnz) => pY3dEmcsxRnz,
    );
  }

  /// 清空会话消息
  static Future<dynamic> clearConversationMessage(
      {required int contactId}) async {
    return _fhP1MHb41iFcb.postDataOrThrow<dynamic>(
      tCWXm5bUPtrX.contactClearMessage,
      data: {'contact_id': contactId},
      fromJson: (pzy797qjgiF) => pzy797qjgiF,
    );
  }

  /// 获取消息列表
  /// direction: 0-更老, 1-更新
  static Future<im.tjnBUJysIIeb> getMessageList({
    required int direction,
    int? contactId,
    required int msgId,
    required int size,
    required int peerId,
    int? from,
  }) async {
    return _fhP1MHb41iFcb.postDataOrThrow<im.tjnBUJysIIeb>(
      tCWXm5bUPtrX.messageFetch,
      data: {
        'direction': direction,
        'contact_id': contactId,
        'msg_id': msgId,
        'size': size,
        'peer_id': peerId,
        if (from != null) 'from': from
      },
      fromJson: (pr4Upncds38v) =>
          im.tjnBUJysIIeb.fromJson(pr4Upncds38v as Map<String, dynamic>),
    );
  }

  /// 发送单聊消息
  static Future<im.t1S1ChcMDi2db> sendPeerMessage({
    required int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    required int from,
    String? roomId,
  }) async {
    return _fhP1MHb41iFcb.postDataOrThrow<im.t1S1ChcMDi2db>(
      tCWXm5bUPtrX.peerMessageSend,
      data: {
        'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        'from': from,
        if (roomId != null) 'room_id': roomId
      },
      fromJson: (pypMC5bfn3cB) =>
          im.t1S1ChcMDi2db.fromJson(pypMC5bfn3cB as Map<String, dynamic>),
    );
  }

  /// 查询关系对会话信息
  static Future<tmDE8KitwFY> contactPeerQuery(
      {required int uid, required int peerId}) async {
    return _fhP1MHb41iFcb.postDataOrThrow<tmDE8KitwFY>(
      tCWXm5bUPtrX.contactPeerQuery,
      data: {'uid': uid, 'peer_id': peerId},
      fromJson: (p3jEl4bnKWeH) =>
          tmDE8KitwFY.fromJson(p3jEl4bnKWeH as Map<String, dynamic>),
    );
  }

  /// 1v1 发送单聊消息
  static Future<im.t1S1ChcMDi2db> send1v1PeerMessage({
    int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    int? from,
  }) async {
    return _fhP1MHb41iFcb.postDataOrThrow<im.t1S1ChcMDi2db>(
      tCWXm5bUPtrX.peer1v1MessageSend,
      data: {
        if (contactId != null) 'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        if (from != null) 'from': from,
      },
      fromJson: (pUwPOFbDoYKM) =>
          im.t1S1ChcMDi2db.fromJson(pUwPOFbDoYKM as Map<String, dynamic>),
    );
  }

  /// 单聊消息已读回执
  static Future<dynamic> peerReadReceipt({
    required int contactId,
    required int peerId,
    required int msgId,
  }) async {
    return _fhP1MHb41iFcb.postDataOrThrow<dynamic>(
      tCWXm5bUPtrX.peerReadReceipt,
      data: {'contact_id': contactId, 'peer_id': peerId, 'msg_id': msgId},
      fromJson: (pAAlLfbyEXzc) => pAAlLfbyEXzc,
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
    return _fhP1MHb41iFcb.postDataOrThrow<dynamic>(
      tCWXm5bUPtrX.videoMessageSend,
      data: {
        'msg_type': msgType,
        'content': content,
        'receiver_uid': receiverUid,
        'from': from,
        'live_id': liveId,
      },
      fromJson: (p0GexYbIha0y) => p0GexYbIha0y,
    );
  }

  /// 获取快捷语
  static Future<im.tC0mmuYKy8i> getQuickMessage({
    required int peerUid,
    required int pageType, // 1 - IM页 2 - 视频页
  }) async {
    return _fhP1MHb41iFcb.postDataOrThrow<im.tC0mmuYKy8i>(
      tCWXm5bUPtrX.quickMessageQuery,
      data: {
        'peer_uid': peerUid,
        'page_type': pageType,
      },
      fromJson: (pFHj2qczEQDV) =>
          im.tC0mmuYKy8i.fromJson(pFHj2qczEQDV as Map<String, dynamic>),
    );
  }
}

/// 查询关系对会话信息响应
class tmDE8KitwFY {
  final int? contactId;
  final int? lastReadMsgId;
  final bool? isOfficial;

  const tmDE8KitwFY({this.contactId, this.lastReadMsgId, this.isOfficial});

  factory tmDE8KitwFY.fromJson(Map<String, dynamic> pjlfnvbiRsUF) =>
      tmDE8KitwFY(
        contactId: pjlfnvbiRsUF[_obfStr(<int>[
          189,
          174,
          145,
          187,
          80,
          15,
          255,
          88,
          244,
          186,
          178,
          173
        ], <int>[
          94,
          106,
          177,
          228,
          105,
          49,
          105,
          43,
          244,
          102
        ], <int>[
          206,
          155,
          80,
          146,
          44,
          56,
          93,
          217,
          141,
          24,
          142,
          234,
          31,
          255,
          234,
          183
        ])] as int?,
        lastReadMsgId: pjlfnvbiRsUF[_obfStr(<int>[
          56,
          17,
          196,
          130,
          221,
          251,
          147,
          133,
          93,
          47,
          59,
          247
        ], <int>[
          131,
          66,
          211,
          2,
          132,
          209,
          38,
          143,
          240,
          89,
          220,
          187,
          31,
          247,
          111,
          52
        ], <int>[
          84,
          180,
          4,
          160,
          75,
          74,
          71,
          134,
          21,
          17,
          214,
          207,
          101,
          165,
          91,
          88
        ])] as int?,
        isOfficial: pjlfnvbiRsUF[_obfStr(<int>[
          0,
          234,
          3,
          170,
          122,
          205,
          159,
          147,
          64,
          113,
          239,
          15
        ], <int>[
          147,
          104,
          199,
          129,
          112,
          27,
          151,
          132,
          65,
          27,
          224
        ], <int>[
          0,
          209,
          150,
          48,
          180,
          183,
          176,
          93,
          108,
          105,
          199,
          182,
          211,
          233,
          172,
          96
        ])] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'contact_id': contactId,
        'last_read_msg_id': lastReadMsgId,
        'is_official': isOfficial,
      };
}
