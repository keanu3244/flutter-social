/// 导航到用户资料页的来源枚举（与 TS 枚举一致）
enum epltJlblN1Bb {
  evmZT8hbNx9uD(0), // 其它
  evJKJg7TLawc(1), // 首页-主播列表-封面
  evcAjbTb2YjYK(2), // 首页-通话记录-头像
  evaaE8sblwMVW(3), // 首页-亲密好友-头像
  evUtBONb5q0pO(4), // 会话列表-好友-头像
  ev0o13db38wfo(5), // 会话列表-关注-头像
  evFanKfbBtCNfb(6), // 会话列表-粉丝-头像
  evaJFEsbK1kee(7), // 会话列表-访客-头像
  ev7fCVuckQucgb(8), // 会话列表-黑名单-头像
  evCtEGpcJCaOfb(9), // 会话列表-头像
  ev14aFY13Bas(10), // 我的页面 - 信息编辑
  evf9RQKb77Ocz(11), // 我的页面-好友-头像
  ev7aIEncRZLqq(12), // 我的页面-关注-头像
  ev1HA1ZLxEvv(13), // 我的页面-粉丝-头像
  evBFJEE6Ok5J(14), // 我的页面-访客-头像
  evYlsbbr2xGH(15), // 我的页面 - 黑名单 - 头像
  evbajxE2ef1W(16), // 私聊页面 - 用户卡片 - 头像
  evdAuEzbJiFQ9(17), // 私聊页面 - 用户卡片 - 照片墙
  evYzOEhbEKgst(18), // 私聊页面 - 更多 - 查看用户详情
  ev3FE57bVMLME(19); // 私聊页面-消息-头像

  final int value;
  const epltJlblN1Bb(this.value);

  static epltJlblN1Bb? fromJson(dynamic plPl5ZyvDhjb) => plPl5ZyvDhjb is int
      ? epltJlblN1Bb.values.firstWhere(
          (pOfjNpbRnDJ1) => pOfjNpbRnDJ1.value == plPl5ZyvDhjb,
          orElse: () => epltJlblN1Bb.evmZT8hbNx9uD,
        )
      : null;
}
