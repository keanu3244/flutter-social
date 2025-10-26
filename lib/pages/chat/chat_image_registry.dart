import 'dart:collection';

import '../../data/models/im_models.dart' as im;

/// 维护当前会话中图片消息的索引、顺序与 Hero tag。
///
/// 通过单独的 Registry，消息列表只需调用 `syncMessages` 即可获得稳定的图片序列，
/// 避免每次构建都重新遍历排序，亦能统一生成 Hero tag。
class ChatImageRegistry {
  ChatImageRegistry({required this.contactId});

  final int contactId;

  final SplayTreeMap<_MessageOrderingKey, _ImageEntry> _buffer =
      SplayTreeMap<_MessageOrderingKey, _ImageEntry>();
  final List<_ImageEntry> _ordered = <_ImageEntry>[];
  final Map<String, int> _indexByMessageKey = <String, int>{};

  /// 同步消息列表，提取其中的图片消息并保持时间顺序。
  void syncMessages(Iterable<im.ContactsMessageData> messages) {
    _buffer.clear();
    for (final im.ContactsMessageData message in messages) {
      final String? url = message.content?.imageContent?.url;
      if (url == null || url.isEmpty) continue;
      final String messageKey = buildMessageKey(message);
      final _MessageOrderingKey orderingKey = _MessageOrderingKey.fromMessage(
        message,
      );
      _buffer[orderingKey] = _ImageEntry(
        messageKey: messageKey,
        url: url,
        heroTag: _buildHeroTag(message, messageKey),
      );
    }

    _ordered
      ..clear()
      ..addAll(_buffer.values);
    _indexByMessageKey..clear();
    for (int index = 0; index < _ordered.length; index++) {
      _indexByMessageKey[_ordered[index].messageKey] = index;
    }
  }

  /// 返回所有图片消息的 URL 列表。
  List<String> get urls =>
      _ordered.map((entry) => entry.url).toList(growable: false);

  /// 根据消息实体获取对应 Hero tag。
  String? heroTagFor(im.ContactsMessageData message) {
    final int? index = indexOf(message);
    if (index == null) return null;
    return _ordered[index].heroTag;
  }

  /// 按索引获取 Hero tag，若原始 tag 缺失则 fallback 到 contactId + messageKey 组合。
  String? heroTagByIndex(int index) {
    if (index < 0 || index >= _ordered.length) return null;
    final String? hero = _ordered[index].heroTag;
    if (hero != null && hero.isNotEmpty) {
      return hero;
    }
    return 'chat-image-$contactId-${_ordered[index].messageKey}';
  }

  /// 返回消息在图片序列中的索引；若非图片消息则会返回 null。
  int? indexOf(im.ContactsMessageData message) {
    return _indexByMessageKey[buildMessageKey(message)];
  }

  /// 构建用于去重/索引的消息键，兼容本地临时消息。
  static String buildMessageKey(im.ContactsMessageData message) {
    final String msgId = (message.msgId ?? -1).toString();
    final int time =
        message.createTimeMs ??
        (message.createTime != null ? message.createTime! * 1000 : 0);
    return '${msgId}_$time';
  }

  static String _buildHeroTag(
    im.ContactsMessageData message,
    String messageKey,
  ) {
    return 'chat-image-${message.contactId}-$messageKey';
  }
}

/// 内部使用的数据结构，记录图片索引需要的最小字段。
class _ImageEntry {
  const _ImageEntry({
    required this.messageKey,
    required this.url,
    required this.heroTag,
  });

  final String messageKey;
  final String url;
  final String heroTag;
}

/// 使用时间戳 + msgId 排序的键，确保顺序稳定可控。
class _MessageOrderingKey implements Comparable<_MessageOrderingKey> {
  const _MessageOrderingKey(this.timestamp, this.msgId, this.identityHash);

  factory _MessageOrderingKey.fromMessage(im.ContactsMessageData message) {
    final int timestamp =
        message.createTimeMs ??
        (message.createTime != null ? message.createTime! * 1000 : 0);
    final int msgId = message.msgId ?? -1;
    return _MessageOrderingKey(timestamp, msgId, message.hashCode);
  }

  final int timestamp;
  final int msgId;
  final int identityHash;

  @override
  int compareTo(_MessageOrderingKey other) {
    final int timestampCompare = timestamp.compareTo(other.timestamp);
    if (timestampCompare != 0) return timestampCompare;
    final int idCompare = msgId.compareTo(other.msgId);
    if (idCompare != 0) return idCompare;
    return identityHash.compareTo(other.identityHash);
  }
}
