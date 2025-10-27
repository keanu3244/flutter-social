/// 通用空响应，占位使用
class EmptyResponse {
  /// 原始返回内容（通常为空对象）
  final Map<String, dynamic> raw;

  const EmptyResponse({this.raw = const {}});

  factory EmptyResponse.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return EmptyResponse(raw: json);
    }
    return const EmptyResponse();
  }

  Map<String, dynamic> toJson() => raw;
}
