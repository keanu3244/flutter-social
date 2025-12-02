import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../constants/to_user_profile_from.dart';
import '../../../../../core/utils/date/date_time_extensions.dart';
import '../../../../../data/models/im_models.dart' as im;
import '../../../../../data/models/link_models.dart';
import '../../../../../data/models/user_models.dart';
import '../../../../../features/call/service/call_service.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../i18n/index.dart';
import '../../../../../pages/chat/chat_arguments.dart';
import '../../../../../pages/user_profile/user_profile_route.dart';
import '../../../../../routes/app_routes.dart';
import '../../../../../widgets/cached_image_helper.dart';
import 'call_tab_logic.dart';

/// 通话记录列表组件
class CallRecordList extends StatelessWidget {
  const CallRecordList({super.key});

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
            TranslationKeys.callRecords.tr,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColor.textColorText9.color,
            ),
          ),
        ),
        SizedBox(height: 12.w),
        // 列表
        Obx(() {
          // 空状态
          if (logic.callRecords.isEmpty && !logic.callRecordsLoading.value) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 60.w),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Assets.images.emptyIco.image(
                      width: 140.w,
                      height: 140.w,
                    ),
                    SizedBox(height: 16.w),
                    Text(
                      TranslationKeys.noData.tr,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColor.textColorText5.color,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return Column(
            children: logic.callRecords.map((record) {
              return _CallRecordItem(record: record, logic: logic);
            }).toList(),
          );
        }),
      ],
    );
  }
}

/// 通话记录列表项
class _CallRecordItem extends StatelessWidget {
  final CallRecordData record;
  final CallTabLogic logic;

  const _CallRecordItem({
    required this.record,
    required this.logic,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _onRecordTap(),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.w),
        child: Row(
          children: [
            // 头像
            GestureDetector(
              onTap: () => _onAvatarTap(),
              child: Stack(
                children: [
                  CachedImageHelper.circleAvatar(
                    url: record.portrait,
                    size: 58.w,
                  ),
                  // 在线状态指示器
                  Obx(() {
                    final isOnline = logic.isOnline(record.uid);
                    final isInCall = logic.isInCall(record.uid);
                    final isBusy = logic.isBusy(record.uid);
                    if (!isOnline && !isInCall && !isBusy) {
                      return const SizedBox.shrink();
                    }
                    return Positioned(
                      right: 2.w,
                      top: 2.w,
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
                              color: _getStatusColor(),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            SizedBox(width: 16.w),
            // 信息区域
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 昵称 + 通话状态图标
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          record.nick,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColor.textColorText9.color,
                          ),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      _buildCallStatusIcon(),
                    ],
                  ),
                  SizedBox(height: 8.w),
                  // 通话描述
                  Text(
                    _buildCallDescription(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColor.textColorText7.color,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            // 右侧区域：时间 + 呼叫按钮
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // 时间
                Text(
                  formatSmartDate(record.callTime),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColor.textColorText4.color,
                  ),
                ),
                SizedBox(height: 8.w),
                // 呼叫按钮
                GestureDetector(
                  onTap: () => _onCallTap(),
                  child: Container(
                    width: 30.w,
                    height: 30.w,
                    decoration: BoxDecoration(
                      color: AppColor.primaryColorPrimary.color,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Assets.images.callTabCallIco.image(
                        width: 16.w,
                        height: 16.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 构建通话状态图标
  Widget _buildCallStatusIcon() {
    // 通话状态说明：
    // - 3: 别人给我打电话，我接听了（来电接通）
    // - 4: 我给别人打电话，别人接听了（去电接通）
    // - 1/2/5/6/7/8: 未接/挂断等
    final bool isSuccess = record.handUpType == 3 || record.handUpType == 4;
    final bool isIncoming = record.handUpType == 3 ||
        record.handUpType == 1 ||
        record.handUpType == 5 ||
        record.handUpType == 7;

    // 根据状态选择对应图标
    final AssetGenImage icon;
    if (isSuccess) {
      icon = isIncoming
          ? Assets.images.callIncomingSuccess
          : Assets.images.callOutgoingSuccess;
    } else {
      icon = Assets.images.callMissed;
    }

    return icon.image(width: 20.w, height: 20.w);
  }

  /// 构建通话描述文案
  String _buildCallDescription() {
    // 优先使用后端返回的国际化文案
    final textsContent = record.texts.showLang;
    if (textsContent.isNotEmpty) {
      if (record.calledDuration > 0) {
        return '$textsContent : ${_formatDuration(record.calledDuration)}';
      }
      return textsContent;
    }

    // 兜底文案
    final bool isIncoming = record.handUpType == 3 ||
        record.handUpType == 1 ||
        record.handUpType == 5 ||
        record.handUpType == 7;

    final String typeText =
        isIncoming ? TranslationKeys.ingoingCall.tr : TranslationKeys.outgoingCall.tr;

    if (record.calledDuration > 0) {
      return '$typeText : ${_formatDuration(record.calledDuration)}';
    }
    return typeText;
  }

  /// 格式化通话时长
  String _formatDuration(int seconds) {
    if (seconds < 60) {
      return '${seconds}s';
    } else {
      final minutes = seconds ~/ 60;
      final secs = seconds % 60;
      return '${minutes}m${secs}s';
    }
  }

  Color _getStatusColor() {
    final status = logic.getStatus(record.uid);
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

  void _onRecordTap() {
    AppRoute.chat.toNamed(
      arguments: ChatArguments(
        peerUid: record.uid,
        peerName: record.nick,
        peerAvatar: record.portrait,
        from: im.IMSendMessageFrom.other,
      ),
    );
  }

  void _onAvatarTap() {
    AppRoute.userProfile.toNamed(
      arguments: UserProfileArguments(
        uid: record.uid,
        from: ToUserProfileFrom.homeCallRecordAvatar,
      ),
    );
  }

  void _onCallTap() {
    CallService.to.callUser(
      peerUid: record.uid,
      source: CallFrom.callHistory,
    );
  }
}
