import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/to_user_profile_from.dart';
import '../../../../../data/models/intimate_models.dart';
import '../../../../../data/models/link_models.dart';
import '../../../../../features/call/service/call_service.dart';
import '../../../../../i18n/index.dart';
import '../../../../../routes/app_routes.dart';
import '../../../../../widgets/cached_image_helper.dart';
import 'call_tab_logic.dart';

/// 亲密好友列表组件
class CloseFriendList extends StatelessWidget {
  const CloseFriendList({super.key});

  @override
  Widget build(BuildContext context) {
    final CallTabLogic logic = Get.find<CallTabLogic>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 标题
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            TranslationKeys.closeFriend.tr,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColor.textColorText9.color,
            ),
          ),
        ),
        SizedBox(height: 12.w),
        // 列表容器
        SizedBox(
          height: 126.w,
          child: Obx(() {
            // 加载中状态
            if (logic.closeFriendsLoading.value &&
                logic.closeFriends.isEmpty) {
              return Center(
                child: SizedBox(
                  width: 24.w,
                  height: 24.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.w,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColor.primaryColorPrimary.color,
                    ),
                  ),
                ),
              );
            }

            // 空状态
            if (logic.closeFriends.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 45.w),
                  child: Text(
                    TranslationKeys.closeFriendEmptyTip.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColor.textColorText5.color,
                    ),
                  ),
                ),
              );
            }

            // 好友列表 - 使用 prototypeItem 优化布局计算
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: logic.closeFriends.length,
              // 固定宽度: item 88.w + 右侧间距 12.w = 100.w
              itemExtent: 100.w,
              // 禁用 KeepAlive 减少内存占用
              addAutomaticKeepAlives: false,
              itemBuilder: (context, index) {
                final friend = logic.closeFriends[index];
                return Padding(
                  padding: EdgeInsetsDirectional.only(end: 12.w),
                  child: _CloseFriendItem(friend: friend, logic: logic),
                );
              },
            );
          }),
        ),
        SizedBox(height: 12.w),
      ],
    );
  }
}

/// 亲密好友列表项
class _CloseFriendItem extends StatelessWidget {
  final IntimateListItem friend;
  final CallTabLogic logic;

  const _CloseFriendItem({
    required this.friend,
    required this.logic,
  });

  @override
  Widget build(BuildContext context) {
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
            AppColor.fillColorFillPrimary.color,
          ],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 头像
          GestureDetector(
            onTap: () => _onAvatarTap(friend),
            child: Stack(
              children: [
                CachedImageHelper.circleAvatar(
                  url: friend.portrait,
                  size: 48.w,
                ),
                // 在线状态指示器
                Obx(() {
                  final isOnline = logic.isOnline(friend.uid);
                  final isInCall = logic.isInCall(friend.uid);
                  final isBusy = logic.isBusy(friend.uid);
                  if (!isOnline && !isInCall && !isBusy) {
                    return const SizedBox.shrink();
                  }
                  return Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 14.w,
                      height: 14.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _getStatusColor(logic, friend.uid),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          SizedBox(height: 9.w),
          // 昵称
          Text(
            friend.nick,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.textColorText9.color,
            ),
          ),
          SizedBox(height: 9.w),
          // 呼叫按钮
          GestureDetector(
            onTap: () => _onCallTap(friend),
            child: Container(
              width: 64.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: AppColor.primaryColorPrimary.color,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Center(
                child: Text(
                  TranslationKeys.call.tr,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(CallTabLogic logic, int uid) {
    final status = logic.getStatus(uid);
    if (status?.clientShow?.statusColor.isNotEmpty == true) {
      final colorStr = status!.clientShow!.statusColor;
      return _parseColor(colorStr);
    }
    return AppColor.secondaryColorSecondaryGreen.color;
  }

  Color _parseColor(String colorStr) {
    if (colorStr.isEmpty) return AppColor.secondaryColorSecondaryGreen.color;
    try {
      String hex = colorStr.replaceFirst('#', '');
      if (hex.length == 6) {
        hex = 'FF$hex';
      }
      return Color(int.parse(hex, radix: 16));
    } catch (_) {
      return AppColor.secondaryColorSecondaryGreen.color;
    }
  }

  void _onAvatarTap(IntimateListItem friend) {
    AppRoute.userProfile.toNamed(arguments: {
      'toId': friend.uid,
      'from': ToUserProfileFrom.homeIntimateFriendAvatar,
    });
  }

  void _onCallTap(IntimateListItem friend) {
    CallService.to.callUser(
      peerUid: friend.uid,
      source: CallFrom.intimate,
    );
  }
}
