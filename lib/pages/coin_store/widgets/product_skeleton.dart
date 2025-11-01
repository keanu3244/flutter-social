import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import 'skeleton_box.dart';

/// 商品骨架：加载阶段用于占位网格
class ProductGridSkeleton extends StatelessWidget {
  const ProductGridSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const int columns = 3;
        const int rows = 2;
        final double crossSpacing = 10.w;
        final double mainSpacing = 10.h;
        final double availableWidth =
            constraints.maxWidth - crossSpacing * (columns - 1);
        final double itemWidth = availableWidth / columns;
        final double itemHeight = 88.h;
        final double childAspectRatio = itemWidth / itemHeight;
        final double totalHeight =
            rows * itemHeight + (rows - 1) * mainSpacing;

        return SizedBox(
          height: totalHeight,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: crossSpacing,
              mainAxisSpacing: mainSpacing,
              childAspectRatio: childAspectRatio,
            ),
            itemCount: columns * rows,
            itemBuilder: (context, index) => const _ProductSkeletonCard(),
          ),
        );
      },
    );
  }
}

/// 单个商品骨架卡片
class _ProductSkeletonCard extends StatelessWidget {
  const _ProductSkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColor.borderColorBorder1.color,
          width: 1,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: SkeletonBox(width: 48.w, height: 10.h),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SkeletonBox(width: 42.w, height: 14.h),
                SizedBox(height: 8.h),
                SkeletonBox(width: 72.w, height: 12.h),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SkeletonBox(width: 80.w, height: 12.h),
          ),
        ],
      ),
    );
  }
}
