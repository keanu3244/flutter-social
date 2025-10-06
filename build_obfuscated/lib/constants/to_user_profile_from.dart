/// 导航到用户资料页的来源枚举（与 TS 枚举一致）
enum eeA1fTb4Dwzfb {
  ev6BRq8ZsTNj(0), // 其它
  ev150XYjSKagb(1), // 首页-主播列表-封面
  evgqfIobZtsH(2), // 首页-通话记录-头像
  evEQzK5byN1eJ(3), // 首页-亲密好友-头像
  evt8HQHbkiP3A(4), // 会话列表-好友-头像
  evEx4MKU8OlZ(5), // 会话列表-关注-头像
  evPScEymbb0F(6), // 会话列表-粉丝-头像
  evIUQ7dceHMWo(7), // 会话列表-访客-头像
  evksvFjciwJsX(8), // 会话列表-黑名单-头像
  evGS16qbOM6Wb(9), // 会话列表-头像
  evpV9KDY9Kgl(10), // 我的页面 - 信息编辑
  evtz7Mcc3nwoc(11), // 我的页面-好友-头像
  evahpFJbDWic1(12), // 我的页面-关注-头像
  evqIk1QacSVW(13), // 我的页面-粉丝-头像
  ev4TRSfwD3L8(14), // 我的页面-访客-头像
  evCuwWibATFWR(15), // 我的页面 - 黑名单 - 头像
  ev1pgazV2B6U(16), // 私聊页面 - 用户卡片 - 头像
  evbbCP7boBzzw(17), // 私聊页面 - 用户卡片 - 照片墙
  evROZWBbVkxjb(18), // 私聊页面 - 更多 - 查看用户详情
  evL3wZAbZUQphb(19); // 私聊页面-消息-头像

  final int value;
  const eeA1fTb4Dwzfb(this.value);

  static eeA1fTb4Dwzfb? fromJson(dynamic p1adDabKKdqo) => p1adDabKKdqo is int
      ? eeA1fTb4Dwzfb.values.firstWhere(
          (pt3n0SblWxYe) => pt3n0SblWxYe.value == p1adDabKKdqo,
          orElse: () => eeA1fTb4Dwzfb.ev6BRq8ZsTNj,
        )
      : null;
}
