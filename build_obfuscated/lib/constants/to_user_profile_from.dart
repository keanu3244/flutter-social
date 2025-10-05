/// 导航到用户资料页的来源枚举（与 TS 枚举一致）
enum emIITncYZNOjb {
  ev9n0lSjYHwG(0), // 其它
  evJqrfH9g3Nh(1), // 首页-主播列表-封面
  evcxdErchgovz(2), // 首页-通话记录-头像
  evdk2BLbrTWmY(3), // 首页-亲密好友-头像
  evu7HKpcMaaJZ(4), // 会话列表-好友-头像
  evI6pWmTZ8w4(5), // 会话列表-关注-头像
  evndCxmeNstp(6), // 会话列表-粉丝-头像
  evKlzkFbve6gR(7), // 会话列表-访客-头像
  evvvEluc5srzu(8), // 会话列表-黑名单-头像
  evgmJjZbjdbJc(9), // 会话列表-头像
  evulQ06D2l1W(10), // 我的页面 - 信息编辑
  evYSUFic7EtAX(11), // 我的页面-好友-头像
  evPW6g0b6SCOF(12), // 我的页面-关注-头像
  evZBUELJYGBU(13), // 我的页面-粉丝-头像
  evSahzpYXpVL(14), // 我的页面-访客-头像
  evK8qpcb1ar5g(15), // 我的页面 - 黑名单 - 头像
  ev8RgCqBNzdI(16), // 私聊页面 - 用户卡片 - 头像
  evzy6ZqbRGTSP(17), // 私聊页面 - 用户卡片 - 照片墙
  evMTFDyqS7Nf(18), // 私聊页面 - 更多 - 查看用户详情
  evroHjNbJ8Jy0(19); // 私聊页面-消息-头像

  final int value;
  const emIITncYZNOjb(this.value);

  static emIITncYZNOjb? fromJson(dynamic pGjaJVbRruz) => pGjaJVbRruz is int
      ? emIITncYZNOjb.values.firstWhere(
          (pwVuNRbjK29w) => pwVuNRbjK29w.value == pGjaJVbRruz,
          orElse: () => emIITncYZNOjb.ev9n0lSjYHwG,
        )
      : null;
}
