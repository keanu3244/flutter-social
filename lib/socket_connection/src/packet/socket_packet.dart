abstract class SocketPacket {
  int sequence;
  int responseCode;
  Map<String, dynamic>? responseDict;
  bool isDuplicate;
  bool isTimeout;

  SocketPacket({
    required this.sequence,
    required this.responseCode,
    this.responseDict,
    this.isDuplicate = false,
    this.isTimeout = false,
  });

  List<int> toBytes();
}

class SocketPacketTimeout extends SocketPacket {
  SocketPacketTimeout({
    required int sequence,
  }) : super(
          sequence: sequence,
          responseCode: -1,
          isTimeout: true,
        );

  @override
  List<int> toBytes() => <int>[];
}
