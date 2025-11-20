/// 游戏 H5 页面入参
class GameWebArguments {
  const GameWebArguments({required this.url, this.title});

  /// 游戏完整地址
  final String url;

  /// 原生导航栏标题，可选
  final String? title;
}
