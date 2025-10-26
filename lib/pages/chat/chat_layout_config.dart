import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 聊天页面通用布局配置项。
///
/// 通过集中定义，便于未来根据设备尺寸或主题定制布局，不需要分散魔法数字。
class ChatLayoutConfig {
  const ChatLayoutConfig({
    this.bubbleWidthFactor = 0.7,
    this.listHorizontalPadding = 12.0,
    this.listVerticalPadding = 16.0,
  });

  /// 单条气泡最大宽度相对于屏幕的比例。
  final double bubbleWidthFactor;

  /// 列表左右 padding（逻辑像素，需适配到 ScreenUtil）。
  final double listHorizontalPadding;

  /// 列表上下 padding。
  final double listVerticalPadding;

  /// 生成列表统一的 padding。
  EdgeInsets listPadding() => EdgeInsets.symmetric(
    horizontal: listHorizontalPadding.w,
    vertical: listVerticalPadding.h,
  );

  /// 根据屏幕宽度计算气泡最大宽度。
  double bubbleMaxWidth(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return size.width * bubbleWidthFactor;
  }
}
