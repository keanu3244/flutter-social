/// 通话页公屏消息模型（长链 msg_1v1 文本 & 本地发送的快捷语）。
class CallPublicMessage {
  CallPublicMessage({
    required this.id,
    required this.text,
    required this.isMine,
    this.senderName,
    this.avatarUrl,
    required this.timestamp,
    this.translatedText,
    this.isTranslating = false,
    this.showTranslateButton = false,
  });

  final String id;
  final String text;
  final bool isMine;
  final String? senderName;
  final String? avatarUrl;
  final DateTime timestamp;
  String? translatedText;
  bool isTranslating;
  bool showTranslateButton;
}

