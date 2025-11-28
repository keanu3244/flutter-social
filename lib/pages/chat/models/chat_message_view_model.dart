import '../../../data/models/im_local_models.dart';
import '../../../data/models/im_models.dart' as im;

/// 统一封装单条聊天消息的 UI 视图模型，便于在不同组件间复用。
class ChatMessageViewModel {
  const ChatMessageViewModel({
    required this.key,
    required this.message,
    this.status,
    required this.isMine,
    this.attachmentLocalPath,
    this.rowId,
  });

  /// 消息唯一 key，用于滚动定位、翻译等功能。
  final String key;

  /// 展示使用的远端消息结构。
  final im.ContactsMessageData message;

  /// 本地存储的发送状态（发送中/失败等），部分消息可能为空。
  final MessageStatus? status;

  /// 是否由当前用户发送，影响头像/气泡布局。
  final bool isMine;

  /// 本地附件路径（用于图片消息在上传前显示本地图片）。
  final String? attachmentLocalPath;

  /// 消息在本地数据库中的行 ID（用于重试等操作）。
  final int? rowId;
}
