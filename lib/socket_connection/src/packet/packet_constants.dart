enum MarkType {
  normal(0x09),
  extend(0x89);

  const MarkType(this.rawValue);

  final int rawValue;
}

enum CmdType {
  handshake(0x4003),
  login(0x4004),
  heartbeat(0x4002),
  unicast(0xB001),
  broadcast(0xB002),
  subscribe(0x4c04),
  push(0x4c05),
  pushClientAck(0x4011),
  pushServerSync(0x4012);

  const CmdType(this.rawValue);

  final int rawValue;
}

enum ResCodeType {
  success(0),
  needHandshake(113),
  needLogin(114),
  connectionLimit(115);

  const ResCodeType(this.rawValue);

  final int rawValue;
}
