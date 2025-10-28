import 'package:flutter/widgets.dart';

/// 聊天页面通用布局配置项。
///
/// 通过集中定义，便于未来根据设备尺寸或主题定制布局，不需要分散魔法数字。
class ChatLayoutConfig {
  const ChatLayoutConfig({
    this.bubbleWidthFactor = 0.7,
  });

  /// 单条气泡最大宽度相对于屏幕的比例。
  final double bubbleWidthFactor;

  /// 根据屏幕宽度计算气泡最大宽度。
  double bubbleMaxWidth(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return size.width * bubbleWidthFactor;
  }
}
