/// 亲密联系人条目
class IntimateListItem {
  /// 用户 UID
  final int uid;

  /// 头像地址
  final String portrait;

  /// 昵称
  final String nick;

  /// 是否在线
  final bool online;

  const IntimateListItem({
    required this.uid,
    required this.portrait,
    required this.nick,
    required this.online,
  });

  factory IntimateListItem.fromJson(Map<String, dynamic> json) =>
      IntimateListItem(
        uid: (json['uid'] as num? ?? 0).toInt(),
        portrait: (json['portrait'] ?? '') as String,
        nick: (json['nick'] ?? '') as String,
        online: (json['online'] ?? false) as bool,
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'portrait': portrait,
    'nick': nick,
    'online': online,
  };
}

/// 亲密联系人列表响应
class IntimateListResponseData {
  /// 亲密联系人集合
  final List<IntimateListItem> items;

  const IntimateListResponseData({required this.items});

  factory IntimateListResponseData.fromJson(dynamic json) {
    if (json is List<dynamic>) {
      return IntimateListResponseData(
        items: json
            .map((e) => IntimateListItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    }
    return const IntimateListResponseData(items: []);
  }

  List<Map<String, dynamic>> toJson() => items.map((e) => e.toJson()).toList();
}
