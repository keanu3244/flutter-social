class GiftNotifyEvent {
  const GiftNotifyEvent({
    this.msgId,
    required this.senderUid,
    required this.senderName,
    required this.giftName,
    required this.giftImageUrl,
    required this.giftCount,
    required this.timestamp,
    this.senderAvatar,
    this.contactId,
  });

  final int? msgId;
  final int senderUid;
  final String senderName;
  final String? senderAvatar;
  final String giftName;
  final String giftImageUrl;
  final int giftCount;
  final DateTime timestamp;
  final int? contactId;
}
