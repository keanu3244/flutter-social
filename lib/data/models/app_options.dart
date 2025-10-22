class AgwEnvironmentOptions {
  /// 测试：73fe7f636022b0a7
  /// 生产：4e91132a88524f70
  final String secretKey;

  /// 测试：19fab7c61e16579c3d2d1558
  /// 生产：573be42da2306ace846fc067
  final String secretId;

  /// 测试：https://testagw.joinlumihihi.com
  /// 生产：https://agw.joinlumihihi.com
  final String host;

  const AgwEnvironmentOptions({
    required this.secretKey,
    required this.secretId,
    required this.host,
  });
}

