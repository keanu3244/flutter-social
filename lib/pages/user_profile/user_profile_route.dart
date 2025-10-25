import '../../constants/to_user_profile_from.dart';

/// 用户资料页面的导航入参，用于保证参数结构清晰可控。
class UserProfileArguments {
  const UserProfileArguments({
    required this.uid,
    this.from = ToUserProfileFrom.other,
  });

  /// 目标用户 ID。
  final int uid;

  /// 路由来源，可影响页面展示或埋点。
  final ToUserProfileFrom from;

  /// 便捷的 Map 解析方法，兼容旧逻辑。
  factory UserProfileArguments.fromMap(Map<dynamic, dynamic> map) {
    final dynamic rawUid = map['uid'];
    final int parsedUid = rawUid is int
        ? rawUid
        : rawUid is num
            ? rawUid.toInt()
        : 0;

    final dynamic rawFrom = map['from'];
    final ToUserProfileFrom parsedFrom = switch (rawFrom) {
      ToUserProfileFrom value => value,
      int index => ToUserProfileFrom.fromJson(index) ?? ToUserProfileFrom.other,
      _ => ToUserProfileFrom.other,
    };

    return UserProfileArguments(uid: parsedUid, from: parsedFrom);
  }

  /// 转换为 Map，便于路由 pushNamed 传值。
  Map<String, dynamic> toMap() => {'uid': uid, 'from': from.value};
}

/// Hero 标签工厂，统一管理关键节点的标识，避免魔法字符串。
class HeroTagFactory {
  const HeroTagFactory._();

  /// 头像区域的 Hero tag。
  static String portrait(int uid) => 'user_profile_portrait_$uid';

  /// 相册图片的 Hero tag。
  static String album(int uid, int index) => 'user_profile_album_${uid}_$index';
}
