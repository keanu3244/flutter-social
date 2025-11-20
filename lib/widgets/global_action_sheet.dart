import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';
import '../i18n/index.dart';

/// 全局底部菜单弹窗，统一管理外观与交互。
class GlobalActionSheet {
  const GlobalActionSheet._();

  /// 关闭当前已展示的 ActionSheet。
  static void dismiss(BuildContext context, [int? result]) {
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop(result);
    }
  }

  /// 显示底部菜单。
  ///
  /// [items] 按顺序展示，点击后返回所选索引并触发 [onItemTap]。
  /// [showCancel] 控制底部取消按钮是否展示，默认展示。
  /// [cancelText] 可自定义取消按钮文案，默认使用多语言“取消”。
  /// [barrierDismissible] 控制点击遮罩是否关闭弹窗，默认 true。
  /// [barrierColor] 覆盖遮罩颜色，默认半透明黑色。
  static Future<int?> show({
    required BuildContext context,
    required List<String> items,
    ValueChanged<int>? onItemTap,
    bool showCancel = true,
    String? cancelText,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) async {
    if (items.isEmpty) return null;

    final result = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.5),
      isDismissible: barrierDismissible,
      enableDrag: barrierDismissible,
      builder: (BuildContext sheetContext) {
        return _ActionSheetBody(
          items: items,
          onItemTap: (index) {
            Navigator.of(sheetContext).pop(index);
          },
          showCancel: showCancel,
          cancelText: cancelText ?? TranslationKeys.commonCancel.tr,
        );
      },
    );

    if (result != null) {
      onItemTap?.call(result);
    }
    return result;
  }
}

class _ActionSheetBody extends StatelessWidget {
  const _ActionSheetBody({
    required this.items,
    required this.onItemTap,
    required this.showCancel,
    required this.cancelText,
  });

  final List<String> items;
  final ValueChanged<int> onItemTap;
  final bool showCancel;
  final String cancelText;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16.r),
        topRight: Radius.circular(16.r),
      ),
      child: Container(
        color: Colors.white,
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildMenu(context),
              if (showCancel) ...[
                Container(
                  height: 6.w,
                  color: AppColor.fillColorFillGrey1.color,
                ),
                _buildCancelButton(context),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, index) =>
          Container(height: 1, color: AppColor.borderColorBorder1.color),
      itemBuilder: (context, index) {
        final String text = items[index];
        return _SheetItem(text: text, onTap: () => onItemTap(index));
      },
    );
  }

  Widget _buildCancelButton(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: () => GlobalActionSheet.dismiss(context),
        child: Container(
          height: 54.w,
          alignment: Alignment.center,
          child: Text(
            cancelText,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColor.textColorText5.color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetItem extends StatelessWidget {
  const _SheetItem({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 54.w,
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColor.textColorText9.color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
