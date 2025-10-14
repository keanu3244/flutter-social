import 'socket_error.dart';

class SocketSendMessageResult {
  const SocketSendMessageResult({
    required this.respCode,
    this.responseDict,
  });

  final SocketError respCode;
  final Map<String, dynamic>? responseDict;
}
