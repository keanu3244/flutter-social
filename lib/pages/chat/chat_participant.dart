/// 表示当前聊天上下文中的参与方信息。
///
/// - [uid]：用户唯一标识，用于请求和 Hero tag 等。
/// - [displayName]：展示在 UI 的昵称。
/// - [avatarUrl]：头像资源地址（本地或网络），交由 UI 层加载。
/// - [isSelf]：区分本地用户与对端，简化 UI 判断逻辑。
class ChatParticipant {
  const ChatParticipant({
    required this.uid,
    required this.displayName,
    required this.avatarUrl,
    this.isSelf = false,
  });

  final int uid;
  final String displayName;
  final String avatarUrl;
  final bool isSelf;

  /// 返回带有新字段的参与者副本，保持对象不可变特性。
  ChatParticipant copyWith({
    int? uid,
    String? displayName,
    String? avatarUrl,
    bool? isSelf,
  }) {
    return ChatParticipant(
      uid: uid ?? this.uid,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isSelf: isSelf ?? this.isSelf,
    );
  }
}
