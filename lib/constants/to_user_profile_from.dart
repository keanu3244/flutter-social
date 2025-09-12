/// 导航到用户资料页的来源枚举（与 TS 枚举一致）
enum ToUserProfileFrom {
  other(0), // 其它
  homeAnchorCover(1), // 首页-主播列表-封面
  homeCallRecordAvatar(2), // 首页-通话记录-头像
  homeIntimateFriendAvatar(3), // 首页-亲密好友-头像
  sessionFriendAvatar(4), // 会话列表-好友-头像
  sessionFollowAvatar(5), // 会话列表-关注-头像
  sessionFansAvatar(6), // 会话列表-粉丝-头像
  sessionVisitorAvatar(7), // 会话列表-访客-头像
  sessionBlacklistAvatar(8), // 会话列表-黑名单-头像
  sessionAvatar(9), // 会话列表-头像
  mineInfoEdit(10), // 我的页面 - 信息编辑
  mineFriendAvatar(11), // 我的页面-好友-头像
  mineFollowAvatar(12), // 我的页面-关注-头像
  mineFansAvatar(13), // 我的页面-粉丝-头像
  mineVisitorAvatar(14), // 我的页面-访客-头像
  mineBlacklistAvatar(15), // 我的页面 - 黑名单 - 头像
  chatUserCardAvatar(16), // 私聊页面 - 用户卡片 - 头像
  chatUserCardPhotoWall(17), // 私聊页面 - 用户卡片 - 照片墙
  chatMoreUserDetail(18), // 私聊页面 - 更多 - 查看用户详情
  chatMessageAvatar(19); // 私聊页面-消息-头像

  final int value;
  const ToUserProfileFrom(this.value);

  static ToUserProfileFrom? fromJson(dynamic v) => v is int
      ? ToUserProfileFrom.values.firstWhere(
          (e) => e.value == v,
          orElse: () => ToUserProfileFrom.other,
        )
      : null;
}

