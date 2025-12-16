import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../constants/app_colors.dart';
import '../../../../../../data/models/anchor_models.dart';
import '../anchor_list_logic.dart';

/// 状态徽标组件
///
/// 显示主播在线状态（在线、忙碌、通话中等）
class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.logic,
    required this.uid,
    this.fallback,
  });

  final AnchorListLogic logic;
  final int uid;
  final StatusClientShow? fallback;

  /// 颜色解析缓存
  static final Map<String, Color> _colorCache = <String, Color>{};

  Color? _parseColor(String? hex) {
    if (hex == null || hex.isEmpty) return null;
    return _colorCache.putIfAbsent(hex, () {
      try {
        return Color(int.parse(hex.replaceFirst('#', '0xff')));
      } catch (_) {
        return const Color(0xFF01DF85);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final StatusClientShow? s = logic.statusFor(uid) ?? fallback;
      if (s == null) {
        return const SizedBox.shrink();
      }

      final String text = s.showText.trim();
      final bool showDot = s.status == ClientShowStatus.online ||
          s.status == ClientShowStatus.busy ||
          s.status == ClientShowStatus.inCall;
      final Color? dotColor = _parseColor(s.statusColor);

      return Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
        decoration: BoxDecoration(
          color: AppColor.opacityColorBlack30.color,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6.w,
          children: [
            if (showDot)
              Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            if (text.isNotEmpty)
              Text(
                text,
                style: TextStyle(color: Colors.white, fontSize: 12.sp),
              ),
          ],
        ),
      );
    });
  }
}
