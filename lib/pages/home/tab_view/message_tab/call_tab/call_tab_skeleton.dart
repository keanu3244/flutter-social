import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../constants/app_colors.dart';

/// 亲密好友列表骨架屏
///
/// 横向滚动的好友卡片占位骨架，带呼吸动画效果
class CloseFriendListSkeleton extends StatefulWidget {
  const CloseFriendListSkeleton({super.key});

  @override
  State<CloseFriendListSkeleton> createState() =>
      _CloseFriendListSkeletonState();
}

class _CloseFriendListSkeletonState extends State<CloseFriendListSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 126.w,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4, // 显示 4 个骨架项
            itemExtent: 100.w,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsetsDirectional.only(end: 12.w),
                child: _CloseFriendSkeletonItem(animation: _animation),
              );
            },
          );
        },
      ),
    );
  }
}

/// 亲密好友骨架项
class _CloseFriendSkeletonItem extends StatelessWidget {
  final Animation<double> animation;

  const _CloseFriendSkeletonItem({required this.animation});

  @override
  Widget build(BuildContext context) {
    final double t = animation.value;
    final Color bgColor = Color.lerp(
      const Color(0xFFEDEDED),
      const Color(0xFFF5F5F5),
      t,
    )!;
    final Color avatarColor = Color.lerp(
      const Color(0xFFDDDDDD),
      const Color(0xFFEAEAEA),
      t,
    )!;
    final Color textColor = Color.lerp(
      const Color(0xFFE0E0E0),
      const Color(0xFFEEEEEE),
      t,
    )!;
    final Color buttonColor = Color.lerp(
      AppColor.primaryColorPrimary.color.withValues(alpha: 0.3),
      AppColor.primaryColorPrimary.color.withValues(alpha: 0.5),
      t,
    )!;

    return Container(
      width: 88.w,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            bgColor,
          ],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 头像占位
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: avatarColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(height: 9.w),
          // 昵称占位
          Container(
            width: 56.w,
            height: 12.sp,
            decoration: BoxDecoration(
              color: textColor,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          SizedBox(height: 9.w),
          // 呼叫按钮占位
          Container(
            width: 64.w,
            height: 24.w,
            decoration: BoxDecoration(
              color: buttonColor,
              borderRadius: BorderRadius.circular(100.r),
            ),
          ),
        ],
      ),
    );
  }
}

/// 通话记录列表骨架屏
///
/// 垂直滚动的通话记录占位骨架，带呼吸动画效果
class CallRecordListSkeleton extends StatefulWidget {
  /// 骨架项数量
  final int itemCount;

  const CallRecordListSkeleton({super.key, this.itemCount = 5});

  @override
  State<CallRecordListSkeleton> createState() => _CallRecordListSkeletonState();
}

class _CallRecordListSkeletonState extends State<CallRecordListSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Column(
          children: List.generate(
            widget.itemCount,
            (index) => _CallRecordSkeletonItem(animation: _animation),
          ),
        );
      },
    );
  }
}

/// 通话记录 Sliver 骨架屏（用于 CustomScrollView）
class CallRecordSliverSkeleton extends StatefulWidget {
  /// 骨架项数量
  final int itemCount;

  const CallRecordSliverSkeleton({super.key, this.itemCount = 5});

  @override
  State<CallRecordSliverSkeleton> createState() =>
      _CallRecordSliverSkeletonState();
}

class _CallRecordSliverSkeletonState extends State<CallRecordSliverSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 通话记录 item 高度: 80.w
    final double itemHeight = 80.w;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return SliverFixedExtentList.builder(
          itemExtent: itemHeight,
          itemCount: widget.itemCount,
          itemBuilder: (context, index) {
            return _CallRecordSkeletonItem(animation: _animation);
          },
        );
      },
    );
  }
}

/// 通话记录骨架项
class _CallRecordSkeletonItem extends StatelessWidget {
  final Animation<double> animation;

  const _CallRecordSkeletonItem({required this.animation});

  @override
  Widget build(BuildContext context) {
    final double t = animation.value;
    final Color avatarColor = Color.lerp(
      const Color(0xFFDDDDDD),
      const Color(0xFFEAEAEA),
      t,
    )!;
    final Color textColor1 = Color.lerp(
      const Color(0xFFE0E0E0),
      const Color(0xFFEEEEEE),
      t,
    )!;
    final Color textColor2 = Color.lerp(
      const Color(0xFFE8E8E8),
      const Color(0xFFF2F2F2),
      t,
    )!;
    final Color buttonColor = Color.lerp(
      AppColor.primaryColorPrimary.color.withValues(alpha: 0.3),
      AppColor.primaryColorPrimary.color.withValues(alpha: 0.5),
      t,
    )!;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.w),
      child: Row(
        children: [
          // 头像占位
          Container(
            width: 58.w,
            height: 58.w,
            decoration: BoxDecoration(
              color: avatarColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 16.w),
          // 信息区域
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 昵称占位
                Container(
                  width: 120.w,
                  height: 16.sp,
                  decoration: BoxDecoration(
                    color: textColor1,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(height: 8.w),
                // 通话描述占位
                Container(
                  width: 80.w,
                  height: 14.sp,
                  decoration: BoxDecoration(
                    color: textColor2,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          // 右侧区域
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 时间占位
              Container(
                width: 40.w,
                height: 12.sp,
                decoration: BoxDecoration(
                  color: textColor2,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              SizedBox(height: 8.w),
              // 呼叫按钮占位
              Container(
                width: 30.w,
                height: 30.w,
                decoration: BoxDecoration(
                  color: buttonColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
