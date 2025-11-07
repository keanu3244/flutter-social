class MessageNotifyEvent {
  const MessageNotifyEvent({
    this.msgId,
    required this.senderUid,
    required this.senderName,
    required this.messagePreview,
    required this.timestamp,
    this.senderAvatar,
    this.contactId,
  });

  final int? msgId;
  final int senderUid;
  final String senderName;
  final String? senderAvatar;
  final String messagePreview;
  final DateTime timestamp;
  final int? contactId;
}
