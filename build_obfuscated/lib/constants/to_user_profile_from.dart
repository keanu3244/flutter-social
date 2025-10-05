/// 导航到用户资料页的来源枚举（与 TS 枚举一致）
enum eKjFZlcBUW2V {
  evTFk1uMkrsk(0), // 其它
  evbFdvWRSVkd(1), // 首页-主播列表-封面
  evYtryDbjclY6(2), // 首页-通话记录-头像
  evUYLC6byXKUG(3), // 首页-亲密好友-头像
  evuj4llc0zH7ib(4), // 会话列表-好友-头像
  evYP5oibdQTkkb(5), // 会话列表-关注-头像
  ev3Q8tDx2bBp(6), // 会话列表-粉丝-头像
  evboMFObXB2ib(7), // 会话列表-访客-头像
  evOq1wtcW4QIy(8), // 会话列表-黑名单-头像
  evfKuYGbhcwZcb(9), // 会话列表-头像
  evlems2scr6ab(10), // 我的页面 - 信息编辑
  evFitc4b02qwH(11), // 我的页面-好友-头像
  evTqAZNbFFqYdb(12), // 我的页面-关注-头像
  evJn7eOfjr8h(13), // 我的页面-粉丝-头像
  evriznW0ctIJ(14), // 我的页面-访客-头像
  eviuqygLB6Dr(15), // 我的页面 - 黑名单 - 头像
  eva6TehbzsSAg(16), // 私聊页面 - 用户卡片 - 头像
  evEk173b9AG0A(17), // 私聊页面 - 用户卡片 - 照片墙
  evB8VDUm8yj(18), // 私聊页面 - 更多 - 查看用户详情
  evYoDWacHPNnJ(19); // 私聊页面-消息-头像

  final int value;
  const eKjFZlcBUW2V(this.value);

  static eKjFZlcBUW2V? fromJson(dynamic pUas57Ntc4p) => pUas57Ntc4p is int
      ? eKjFZlcBUW2V.values.firstWhere(
          (pWOyEJbCCj2L) => pWOyEJbCCj2L.value == pUas57Ntc4p,
          orElse: () => eKjFZlcBUW2V.evTFk1uMkrsk,
        )
      : null;
}
