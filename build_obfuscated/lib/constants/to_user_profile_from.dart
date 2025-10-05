/// 导航到用户资料页的来源枚举（与 TS 枚举一致）
enum ewBaIqc6mpJeb {
  evm67c7TvfFeb(0), // 其它
  evi8BCibh35a4(1), // 首页-主播列表-封面
  ev1ZGHsbebyQab(2), // 首页-通话记录-头像
  ev5uZy1bm34an(3), // 首页-亲密好友-头像
  evpHG3pcBsWaN(4), // 会话列表-好友-头像
  evnrEmdDFNTb(5), // 会话列表-关注-头像
  ev98FK4wkn1c(6), // 会话列表-粉丝-头像
  evltvmjcrxebm(7), // 会话列表-访客-头像
  evuOnaGbtrHGz(8), // 会话列表-黑名单-头像
  evHK5rGbn8GVfb(9), // 会话列表-头像
  evw1LZuU5Uly(10), // 我的页面 - 信息编辑
  evKjbmmbfkutl(11), // 我的页面-好友-头像
  evHw6pecWwhY6(12), // 我的页面-关注-头像
  evmp6i7CXgFN(13), // 我的页面-粉丝-头像
  evaQo3p5W0Lt(14), // 我的页面-访客-头像
  ev11l2DnAAUu(15), // 我的页面 - 黑名单 - 头像
  evglpQYLb0qy(16), // 私聊页面 - 用户卡片 - 头像
  evoGl3gccVcTT(17), // 私聊页面 - 用户卡片 - 照片墙
  evSxwDbbWno3C(18), // 私聊页面 - 更多 - 查看用户详情
  evyIKaJbt35Dt(19); // 私聊页面-消息-头像

  final int value;
  const ewBaIqc6mpJeb(this.value);

  static ewBaIqc6mpJeb? fromJson(dynamic plXDDxLlKo) => plXDDxLlKo is int
      ? ewBaIqc6mpJeb.values.firstWhere(
          (p33YYgcOzNJz) => p33YYgcOzNJz.value == plXDDxLlKo,
          orElse: () => ewBaIqc6mpJeb.evm67c7TvfFeb,
        )
      : null;
}
