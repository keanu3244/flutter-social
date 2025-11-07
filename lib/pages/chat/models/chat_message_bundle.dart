import '../../../data/models/im_local_models.dart';
import '../../../data/models/im_models.dart' as im;

/// 聚合单条消息的本地与远端数据，便于服务层复用。
class ChatMessageBundle {
  const ChatMessageBundle({
    required this.key,
    required this.local,
    required this.remote,
  });

  /// 消息唯一 key。
  final String key;

  /// 本地消息实体（含缓存状态、翻译等）。
  final LocalMessage local;

  /// UI 展示所需的远端消息结构。
  final im.ContactsMessageData remote;
}
