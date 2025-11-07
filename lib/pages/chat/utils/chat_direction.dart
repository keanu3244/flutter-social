import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 聊天页面 RTL/LTR 方向与通用圆角工具。
class ChatDirection {
  const ChatDirection._();

  /// 当前消息是否应该靠右对齐（与“自己发送”在 LTR 下靠右的习惯一致）。
  static bool alignRight(BuildContext context, {required bool isMine}) {
    final TextDirection dir = Directionality.of(context);
    return dir == TextDirection.ltr ? isMine : !isMine;
  }

  /// 根据方向返回带“尾巴”一侧的圆角（上边一侧小圆角，其他为大圆角）。
  static BorderRadius bubbleRadius(
    BuildContext context, {
    required bool isMine,
    double large = 16,
    double small = 4,
  }) {
    final bool right = alignRight(context, isMine: isMine);
    final bool tailOnStart = !right;
    final Radius big = Radius.circular(large.r);
    final Radius tiny = Radius.circular(small.r);
    return BorderRadius.only(
      topLeft: tailOnStart ? tiny : big,
      topRight: tailOnStart ? big : tiny,
      bottomLeft: big,
      bottomRight: big,
    );
  }
}

