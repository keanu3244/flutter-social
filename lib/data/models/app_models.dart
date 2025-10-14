/// 应用相关数据模型
class WsNodesResponseData {
  final List<String> singleIps;

  WsNodesResponseData({required this.singleIps});

  factory WsNodesResponseData.fromJson(Map<String, dynamic> json) =>
      WsNodesResponseData(
        singleIps: (json['single_ips'] as List<dynamic>? ?? [])
            .map((e) => (e ?? '').toString())
            .toList(),
      );

  Map<String, dynamic> toJson() => {'single_ips': singleIps};
}
