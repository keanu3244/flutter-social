class H5WebArguments {
  const H5WebArguments({
    required this.url,
    this.isAppendedOriginalParams = false,
    this.navTitle,
    this.showBar,
  });

  /// 完整的 H5 地址（含协议/域名/路径，允许包含 query/fragment）
  final String url;

  /// 是否拼接原始业务参数（默认 false）
  final bool isAppendedOriginalParams;

  /// 原生导航栏标题（可选）
  final String? navTitle;

  /// 是否展示原生导航栏（可选，true 显示，false 隐藏，null 走默认）
  final bool? showBar;

  Map<String, dynamic> toMap() => <String, dynamic>{
        'url': url,
        'isAppendedOriginalParams': isAppendedOriginalParams,
        if (navTitle != null) 'navTitle': navTitle,
        if (showBar != null) 'show_bar': showBar! ? 1 : 0,
      };

  factory H5WebArguments.fromMap(Map<String, dynamic> map) {
    final dynamic rawUrl = map['url'];
    if (rawUrl is! String || rawUrl.isEmpty) {
      throw ArgumentError('H5WebArguments.url required');
    }
    final dynamic rawAppend = map['isAppendedOriginalParams'];
    final bool append = rawAppend is bool
        ? rawAppend
        : (rawAppend is int
            ? rawAppend == 1
            : (rawAppend?.toString().toLowerCase() == 'true'));
    final String? title =
        (map['navTitle'] ?? map['nav_title'] ?? map['title']) as String?;
    final dynamic rawShow = map['show_bar'] ?? map['showBar'] ?? map['showbar'];
    final bool? show = rawShow == null
        ? null
        : (rawShow is bool
            ? rawShow
            : (rawShow is int
                ? rawShow == 1
                : rawShow.toString().toLowerCase() == 'true'));
    return H5WebArguments(
      url: rawUrl,
      isAppendedOriginalParams: append,
      navTitle: title,
      showBar: show,
    );
  }
}

