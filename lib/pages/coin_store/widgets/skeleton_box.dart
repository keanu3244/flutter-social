import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';

/// 简单骨架块，用于占位文字或按钮
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({super.key, required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColor.fillColorFillGrey1.color.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(6.r),
      ),
    );
  }
}
